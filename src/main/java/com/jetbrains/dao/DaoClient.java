package com.jetbrains.dao;

import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.jetbrains.model.Client;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;

public class DaoClient {
    private ArrayList<Client> clients;
    private final String path = getClass().getClassLoader().getResource("Clients.json").getPath();



    public ArrayList<Client> getClient() {
        try {
            ObjectMapper object = new ObjectMapper();
            object.configure(DeserializationFeature.USE_JAVA_ARRAY_FOR_JSON_ARRAY, true);
            Client[] clientArray = object.readValue(new File(path), Client[].class);
            this.clients = new ArrayList<>(Arrays.asList(clientArray));
            System.out.println("✅ Loaded " + clients.size() + " clients from " + path);
        } catch (IOException e) {
            System.out.println(" Error loading JSON file: " + e.getMessage());
            e.printStackTrace();
            this.clients = new ArrayList<>();
        }
        return clients;
    }


    public void addclient(Client client){
        clients.add(client);
        saveinfo();
    }
    public void deleteclient(Client c){
        clients.remove(c);
        saveinfo();

    }

    public Client search(Client c){
        Iterator<Client> iterator = clients.iterator();

        while(iterator.hasNext()){
            Client a = iterator.next();
            if(a.equals(c)){
                return a;
            }

        }
        return null;

    }
    public void saveinfo(){
        ObjectMapper obj = new ObjectMapper();
        try{
            obj.writeValue(new File(path),clients);
        }catch(IOException e){
            e.printStackTrace();
        }
    }


}
