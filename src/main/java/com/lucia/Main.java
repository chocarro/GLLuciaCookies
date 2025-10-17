package com.lucia;

import org.apache.catalina.startup.Tomcat;

public class Main {
    public static void main(String[] args) throws Exception {
        Tomcat tomcat = new Tomcat();
        tomcat.setPort(8080);

        // Conectar Tomcat al directorio webapp
        tomcat.addWebapp("", "src/main/webapp/");

        System.out.println("Servidor iniciado en http://localhost:8080");
        tomcat.start();
        tomcat.getServer().await();
    }
}
