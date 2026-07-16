package com.aicourse.runner;

import cn.hutool.core.util.StrUtil;
import com.aicourse.entity.User;
import com.aicourse.service.UserService;
import com.aicourse.util.PasswordUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.context.ApplicationContext;
import org.springframework.stereotype.Component;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

import java.io.File;
import java.io.InputStream;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import javax.xml.parsers.DocumentBuilderFactory;

@Component
public class StudentImportRunner implements ApplicationRunner {

    @Value("${student.import.enabled:false}")
    private boolean importEnabled;

    @Value("${student.import.file:../students.xlsx}")
    private String importFile;

    @Autowired
    private UserService userService;

    @Autowired
    private ApplicationContext applicationContext;

    @Override
    public void run(ApplicationArguments args) {
        if (!importEnabled) {
            return;
        }

        ImportSummary summary = importStudents();
        printSummary(summary);

        int exitCode = summary.failedCount > 0 ? 1 : 0;
        int springExitCode = SpringApplication.exit(applicationContext, () -> exitCode);
        System.exit(springExitCode);
    }

    private ImportSummary importStudents() {
        ImportSummary summary = new ImportSummary();
        File file = new File(importFile);

        if (!file.exists() || !file.isFile()) {
            summary.failures.add("File not found: " + file.getAbsolutePath());
            summary.failedCount++;
            return summary;
        }

        try {
            List<List<String>> rows = readXlsxRows(file);
            if (rows == null || rows.size() <= 1) {
                summary.failures.add("No student rows found in: " + file.getAbsolutePath());
                summary.failedCount++;
                return summary;
            }

            for (int i = 1; i < rows.size(); i++) {
                int excelRowNumber = i + 1;
                List<String> row = rows.get(i);
                try {
                    importRow(row, excelRowNumber, summary);
                } catch (Exception ex) {
                    summary.failedCount++;
                    summary.failures.add("Row " + excelRowNumber + ": " + ex.getMessage());
                }
            }
        } catch (Exception ex) {
            summary.failures.add("Read Excel failed: " + ex.getMessage());
            summary.failedCount++;
        }

        return summary;
    }

    private void importRow(List<String> row, int excelRowNumber, ImportSummary summary) {
        String studentNo = getCellText(row, 0);
        String password = getCellText(row, 1);

        if (StrUtil.isBlank(studentNo) && StrUtil.isBlank(password)) {
            summary.skippedCount++;
            return;
        }
        if (StrUtil.isBlank(studentNo)) {
            throw new IllegalArgumentException("student number is blank");
        }
        if (StrUtil.isBlank(password)) {
            throw new IllegalArgumentException("password is blank for student " + studentNo);
        }

        String encodedPassword = PasswordUtil.encode(password);
        User existing = userService.getByUsername(studentNo);
        if (existing == null) {
            User user = new User();
            user.setUsername(studentNo);
            user.setPassword(encodedPassword);
            user.setRole(0);
            user.setStatus(1);
            user.setPoints(0);
            userService.save(user);
            summary.createdCount++;
            return;
        }

        User user = new User();
        user.setId(existing.getId());
        user.setPassword(encodedPassword);
        user.setRole(0);
        user.setStatus(1);
        userService.updateById(user);
        summary.updatedCount++;
    }

    private String getCellText(List<String> row, int index) {
        if (row == null || row.size() <= index) {
            return "";
        }
        String value = row.get(index);
        if (value == null) {
            return "";
        }
        return normalizeCellText(value);
    }

    private List<List<String>> readXlsxRows(File file) throws Exception {
        try (ZipFile zipFile = new ZipFile(file)) {
            List<String> sharedStrings = readSharedStrings(zipFile);
            Document sheet = readXml(zipFile, "xl/worksheets/sheet1.xml");
            List<List<String>> rows = new ArrayList<>();
            NodeList rowNodes = sheet.getElementsByTagNameNS("*", "row");

            for (int i = 0; i < rowNodes.getLength(); i++) {
                Element rowElement = (Element) rowNodes.item(i);
                List<String> row = new ArrayList<>();
                NodeList children = rowElement.getChildNodes();
                for (int j = 0; j < children.getLength(); j++) {
                    Node child = children.item(j);
                    if (!(child instanceof Element) || !"c".equals(child.getLocalName())) {
                        continue;
                    }

                    Element cell = (Element) child;
                    int columnIndex = getColumnIndex(cell.getAttribute("r"));
                    while (row.size() <= columnIndex) {
                        row.add("");
                    }
                    row.set(columnIndex, getCellValue(cell, sharedStrings));
                }
                rows.add(row);
            }

            return rows;
        }
    }

    private List<String> readSharedStrings(ZipFile zipFile) throws Exception {
        ZipEntry entry = zipFile.getEntry("xl/sharedStrings.xml");
        List<String> sharedStrings = new ArrayList<>();
        if (entry == null) {
            return sharedStrings;
        }

        Document document = readXml(zipFile, entry.getName());
        NodeList nodes = document.getElementsByTagNameNS("*", "si");
        for (int i = 0; i < nodes.getLength(); i++) {
            Element item = (Element) nodes.item(i);
            NodeList textNodes = item.getElementsByTagNameNS("*", "t");
            StringBuilder text = new StringBuilder();
            for (int j = 0; j < textNodes.getLength(); j++) {
                text.append(textNodes.item(j).getTextContent());
            }
            sharedStrings.add(text.toString());
        }
        return sharedStrings;
    }

    private Document readXml(ZipFile zipFile, String entryName) throws Exception {
        ZipEntry entry = zipFile.getEntry(entryName);
        if (entry == null) {
            throw new IllegalArgumentException("Missing xlsx entry: " + entryName);
        }

        DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
        factory.setNamespaceAware(true);
        factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
        factory.setFeature("http://xml.org/sax/features/external-general-entities", false);
        factory.setFeature("http://xml.org/sax/features/external-parameter-entities", false);
        factory.setXIncludeAware(false);
        factory.setExpandEntityReferences(false);

        try (InputStream inputStream = zipFile.getInputStream(entry)) {
            return factory.newDocumentBuilder().parse(inputStream);
        }
    }

    private String getCellValue(Element cell, List<String> sharedStrings) {
        String type = cell.getAttribute("t");
        if ("inlineStr".equals(type)) {
            NodeList textNodes = cell.getElementsByTagNameNS("*", "t");
            StringBuilder text = new StringBuilder();
            for (int i = 0; i < textNodes.getLength(); i++) {
                text.append(textNodes.item(i).getTextContent());
            }
            return text.toString();
        }

        String rawValue = getFirstChildText(cell, "v");
        if (StrUtil.isBlank(rawValue)) {
            return "";
        }
        if ("s".equals(type)) {
            int index = Integer.parseInt(rawValue);
            return index >= 0 && index < sharedStrings.size() ? sharedStrings.get(index) : "";
        }
        return rawValue;
    }

    private String getFirstChildText(Element element, String localName) {
        NodeList nodes = element.getElementsByTagNameNS("*", localName);
        if (nodes.getLength() == 0) {
            return "";
        }
        return nodes.item(0).getTextContent();
    }

    private int getColumnIndex(String cellReference) {
        if (StrUtil.isBlank(cellReference)) {
            return 0;
        }
        int column = 0;
        for (int i = 0; i < cellReference.length(); i++) {
            char ch = cellReference.charAt(i);
            if (ch < 'A' || ch > 'Z') {
                break;
            }
            column = column * 26 + (ch - 'A' + 1);
        }
        return Math.max(column - 1, 0);
    }

    private String normalizeCellText(String value) {
        String text = value.trim();
        if (!text.matches("-?\\d+(\\.0+)?")) {
            return text;
        }
        try {
            return new BigDecimal(text).stripTrailingZeros().toPlainString();
        } catch (NumberFormatException ex) {
            return text;
        }
    }

    private void printSummary(ImportSummary summary) {
        System.out.println("========================================");
        System.out.println(" Student import finished");
        System.out.println(" File: " + new File(importFile).getAbsolutePath());
        System.out.println(" Created: " + summary.createdCount);
        System.out.println(" Updated: " + summary.updatedCount);
        System.out.println(" Skipped: " + summary.skippedCount);
        System.out.println(" Failed: " + summary.failedCount);
        if (!summary.failures.isEmpty()) {
            System.out.println(" Failures:");
            summary.failures.forEach(message -> System.out.println("  - " + message));
        }
        System.out.println("========================================");
    }

    private static class ImportSummary {
        private int createdCount;
        private int updatedCount;
        private int skippedCount;
        private int failedCount;
        private final List<String> failures = new ArrayList<>();
    }
}
