package com.ntt.petstore.runner;

import com.intuit.karate.junit5.Karate;

public class StoreRunnerTest {

    @Karate.Test
    Karate testStore() {
        return Karate.run("classpath:com/ntt/petstore/features/store_lifecycle.feature");
    }
}
