/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_UNLP6;

/**
 *
 * @author romanmalvido
 */
public class mainProgramUNLP {
    public static void main(String[] args) {
    SistemaPorAño a1 = new SistemaPorAño("apu"," Informatica",2000,2);
    SistemaPorTrimestre t1 = new SistemaPorTrimestre("ing comp"," Facu de Ingenieria",2000,2);
    
    a1.registrarUnTrimestre(2000, 1, 10);
    a1.registrarUnTrimestre(2000, 2, 10);
    a1.registrarUnTrimestre(2000, 3, 10);
    a1.registrarUnTrimestre(2000, 4, 10);
    
    a1.registrarUnTrimestre(2001, 1, 5);
    a1.registrarUnTrimestre(2001, 2, 5);
    a1.registrarUnTrimestre(2001, 3, 5);
    a1.registrarUnTrimestre(2001, 4, 5);
    
        System.out.println(a1);
        
    t1.registrarUnTrimestre(2000, 1, 10);
    t1.registrarUnTrimestre(2000, 2, 10);
    t1.registrarUnTrimestre(2000, 3, 10);
    t1.registrarUnTrimestre(2000, 4, 10);
    
    t1.registrarUnTrimestre(2001, 1, 5);
    t1.registrarUnTrimestre(2001, 2, 5);
    t1.registrarUnTrimestre(2001, 3, 5);
    t1.registrarUnTrimestre(2001, 4, 5);
    
        System.out.println(t1);
}}
