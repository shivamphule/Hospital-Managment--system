package com.nt.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.nt.dao.EmpDao;
import com.nt.entity.Doctor;


@Controller
public class DoctorController {


    EmpDao dao = new EmpDao();



    // Open Doctor Insert Page

    @RequestMapping("/doctorInsert")
    public String doctorInsert() {

        return "doctorInsert";
    }





    // Insert Doctor

    @RequestMapping("/insertDoctor")
    public String insertDoctor(HttpServletRequest request) {


        Doctor d = new Doctor();


        d.setId(Integer.parseInt(request.getParameter("id")));
        d.setName(request.getParameter("name"));
        d.setDegree(request.getParameter("degree"));
        d.setSpecialisation(request.getParameter("specialisation"));
        d.setExperience(request.getParameter("experience"));
        d.setContact(request.getParameter("contact"));
        d.setTime(request.getParameter("time"));


        dao.insertDoctor(d);


        return "redirect:/viewDoctors";

    }





    // Display All Doctors

    @RequestMapping("/viewDoctors")
    public String viewDoctors(Model model) {


        List<Doctor> list = dao.allDoctors();


        model.addAttribute("doctorList", list);


        return "displayAllDoctor";

    }





    // Open Doctor Update Search Page

    @RequestMapping("/doctorUpdate")
    public String doctorUpdate() {


        return "doctorUpdate";

    }





    // Search Doctor By ID

    @RequestMapping("/searchDoctor")
    public String searchDoctor(HttpServletRequest request, Model model) {


        int id = Integer.parseInt(request.getParameter("id"));


        Doctor d = dao.selectDoctorById(id);


        model.addAttribute("doctor", d);


        return "doctorUpdateForm";

    }





    // Update Doctor

    @RequestMapping("/updateDoctor")
    public String updateDoctor(HttpServletRequest request) {


        Doctor d = new Doctor();


        d.setId(Integer.parseInt(request.getParameter("id")));
        d.setName(request.getParameter("name"));
        d.setDegree(request.getParameter("degree"));
        d.setSpecialisation(request.getParameter("specialisation"));
        d.setExperience(request.getParameter("experience"));
        d.setContact(request.getParameter("contact"));
        d.setTime(request.getParameter("time"));



        dao.updateDoctor(d);



        return "redirect:/viewDoctors";

    }
    @RequestMapping("/doctorDelete")
    public String doctorDelete() {

        return "doctorDelete";

    }
    
    @RequestMapping("/deleteDoctor")
    public String deleteDoctor(HttpServletRequest request) {


        int id = Integer.parseInt(request.getParameter("id"));


        dao.deleteDoctor(id);


        return "redirect:/viewDoctors";

    }

}