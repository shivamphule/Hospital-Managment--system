package com.nt.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.nt.dao.EmpDao;
import com.nt.entity.Patient;


@Controller
public class PatientController {


    EmpDao dao = new EmpDao();



    // Open Patient Insert Page

    @RequestMapping("/patientInsert")
    public String patientInsert() {

        return "patientInsert";

    }





    // Insert Patient

    @RequestMapping("/insertPatient")
    public String insertPatient(HttpServletRequest request) {


        Patient p = new Patient();


        p.setId(Integer.parseInt(request.getParameter("id")));

        p.setName(request.getParameter("name"));

        p.setAge(Integer.parseInt(request.getParameter("age")));

        p.setContact(request.getParameter("contact"));

        p.setWeight(Double.parseDouble(request.getParameter("weight")));

        p.setGender(request.getParameter("gender"));



        dao.insertPatient(p);



        return "redirect:/viewPatients";

    }





    // View All Patients

    @RequestMapping("/viewPatients")
    public String viewPatients(Model model) {


        List<Patient> list = dao.allRecords();


        model.addAttribute("patientList", list);


        return "displayAllPatient";

    }
 // Open Patient Update Page

    @RequestMapping("/patientUpdate")
    public String patientUpdate() {

        return "patientUpdate";

    }




    // Search Patient By ID

    @RequestMapping("/searchPatient")
    public String searchPatient(HttpServletRequest request, Model model) {


        int id = Integer.parseInt(request.getParameter("id"));


        Patient p = dao.selectPatientById(id);


        model.addAttribute("patient", p);


        return "patientUpdateForm";

    }




    // Update Patient

    @RequestMapping("/updatePatient")
    public String updatePatient(HttpServletRequest request) {


        Patient p = new Patient();


        p.setId(Integer.parseInt(request.getParameter("id")));

        p.setName(request.getParameter("name"));

        p.setAge(Integer.parseInt(request.getParameter("age")));

        p.setContact(request.getParameter("contact"));

        p.setWeight(Double.parseDouble(request.getParameter("weight")));

        p.setGender(request.getParameter("gender"));



        dao.updatePatient(p);



        return "redirect:/viewPatients";

    }
    
 // Open Patient Delete Page

    @RequestMapping("/patientDelete")
    public String patientDelete() {

        return "patientDelete";

    }




    // Delete Patient By ID

    @RequestMapping("/deletePatient")
    public String deletePatient(HttpServletRequest request) {


        int id = Integer.parseInt(request.getParameter("id"));


        dao.deletePatient(id);


        return "redirect:/viewPatients";

    }

}