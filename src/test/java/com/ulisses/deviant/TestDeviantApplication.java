package com.ulisses.deviant;

import org.springframework.boot.SpringApplication;

public class TestDeviantApplication {

	public static void main(String[] args) {
		SpringApplication.from(DeviantApplication::main).with(TestcontainersConfiguration.class).run(args);
	}

}
