package com.nt.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.nt.connection.ConnectionFactory;
import com.nt.entity.Doctor;
import com.nt.entity.Patient;


public class EmpDao {

    Connection con = ConnectionFactory.getConnection();



    // ================= Patient Select All =================

    public List<Patient> allRecords() {

        List<Patient> list = new ArrayList<Patient>();

        try {

            PreparedStatement ps = con.prepareStatement("select * from Patient");

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                Patient p = new Patient();

                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setAge(rs.getInt("age"));
                p.setContact(rs.getString("contact"));
                p.setWeight(rs.getDouble("weight"));
                p.setGender(rs.getString("gender"));

                list.add(p);
            }


        } catch(Exception e) {

            e.printStackTrace();
        }


        return list;
    }





    // ================= Doctor Insert =================

    public int insertDoctor(Doctor d) {

        int i = 0;

        try {

            PreparedStatement ps = con.prepareStatement(
            "insert into doctor(id,name,degree,specialisation,experience,contact,time) values(?,?,?,?,?,?,?)");


            ps.setInt(1, d.getId());
            ps.setString(2, d.getName());
            ps.setString(3, d.getDegree());
            ps.setString(4, d.getSpecialisation());
            ps.setString(5, d.getExperience());
            ps.setString(6, d.getContact());
            ps.setString(7, d.getTime());


            i = ps.executeUpdate();


        } catch(Exception e) {

            e.printStackTrace();
        }


        return i;
    }





    // ================= Doctor Select All =================

    public List<Doctor> allDoctors() {


        List<Doctor> list = new ArrayList<Doctor>();


        try {


            PreparedStatement ps = con.prepareStatement("select * from doctor");


            ResultSet rs = ps.executeQuery();


            while(rs.next()) {


                Doctor d = new Doctor();


                d.setId(rs.getInt("id"));
                d.setName(rs.getString("name"));
                d.setDegree(rs.getString("degree"));
                d.setSpecialisation(rs.getString("specialisation"));
                d.setExperience(rs.getString("experience"));
                d.setContact(rs.getString("contact"));
                d.setTime(rs.getString("time"));


                list.add(d);

            }


        } catch(Exception e) {

            e.printStackTrace();
        }


        return list;
    }






    // ================= Doctor Update =================


    public int updateDoctor(Doctor d) {


        int i = 0;


        try {


            PreparedStatement ps = con.prepareStatement(
            "update doctor set name=?,degree=?,specialisation=?,experience=?,contact=?,time=? where id=?");


            ps.setString(1, d.getName());
            ps.setString(2, d.getDegree());
            ps.setString(3, d.getSpecialisation());
            ps.setString(4, d.getExperience());
            ps.setString(5, d.getContact());
            ps.setString(6, d.getTime());

            ps.setInt(7, d.getId());


            i = ps.executeUpdate();



        } catch(Exception e) {

            e.printStackTrace();
        }


        return i;
    }





    // ================= Doctor Select By ID =================


    public Doctor selectDoctorById(int id) {


        Doctor d = null;


        try {


            PreparedStatement ps = con.prepareStatement(
            "select * from doctor where id=?");


            ps.setInt(1, id);


            ResultSet rs = ps.executeQuery();



            if(rs.next()) {


                d = new Doctor();


                d.setId(rs.getInt("id"));
                d.setName(rs.getString("name"));
                d.setDegree(rs.getString("degree"));
                d.setSpecialisation(rs.getString("specialisation"));
                d.setExperience(rs.getString("experience"));
                d.setContact(rs.getString("contact"));
                d.setTime(rs.getString("time"));

            }



        } catch(Exception e) {

            e.printStackTrace();
        }


        return d;

    }
    public int deleteDoctor(int id) {

        int i = 0;

        try {

            PreparedStatement ps = con.prepareStatement(
            "delete from doctor where id=?");

            ps.setInt(1, id);

            i = ps.executeUpdate();

        } catch(Exception e) {

            e.printStackTrace();
        }

        return i;
    }

    
    
    
 // ================= Patient Insert =================

    public int insertPatient(Patient p) {

        int i = 0;

        try {

            PreparedStatement ps = con.prepareStatement(
            "insert into patient(id,name,age,contact,weight,gender) values(?,?,?,?,?,?)");


            ps.setInt(1, p.getId());
            ps.setString(2, p.getName());
            ps.setInt(3, p.getAge());
            ps.setString(4, p.getContact());
            ps.setDouble(5, p.getWeight());
            ps.setString(6, p.getGender());


            i = ps.executeUpdate();


        } catch(Exception e) {

            e.printStackTrace();
        }


        return i;
    }

    
    public Patient selectPatientById(int id) {

        Patient p = null;

        try {

            PreparedStatement ps = con.prepareStatement(
            "select * from patient where id=?");

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();


            if(rs.next()) {

                p = new Patient();

                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setAge(rs.getInt("age"));
                p.setContact(rs.getString("contact"));
                p.setWeight(rs.getDouble("weight"));
                p.setGender(rs.getString("gender"));

            }


        } catch(Exception e) {

            e.printStackTrace();
        }


        return p;
    }
    
    
    
 // ================= Patient Update =================

    public int updatePatient(Patient p) {

        int i = 0;

        try {

            PreparedStatement ps = con.prepareStatement(
            "update patient set name=?,age=?,contact=?,weight=?,gender=? where id=?");


            ps.setString(1, p.getName());
            ps.setInt(2, p.getAge());
            ps.setString(3, p.getContact());
            ps.setDouble(4, p.getWeight());
            ps.setString(5, p.getGender());

            ps.setInt(6, p.getId());


            i = ps.executeUpdate();


        } catch(Exception e) {

            e.printStackTrace();
        }


        return i;
    }
    
 // ================= Patient Delete =================

    public int deletePatient(int id) {

        int i = 0;

        try {

            PreparedStatement ps = con.prepareStatement(
            "delete from patient where id=?");


            ps.setInt(1, id);


            i = ps.executeUpdate();


        } catch(Exception e) {

            e.printStackTrace();
        }


        return i;
    }
}