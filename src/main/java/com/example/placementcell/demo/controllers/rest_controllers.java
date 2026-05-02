package com.example.placementcell.demo.controllers;

import com.example.placementcell.demo.files.DBLoader;
import com.example.placementcell.demo.files.RDBMS_TO_JSON;
import jakarta.servlet.http.HttpSession;
import java.io.FileOutputStream;
import java.sql.ResultSet;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

@RestController
public class rest_controllers {

    ////////////////////////////////////////////////////////////////////////////
    @PostMapping("/signupdetails")
    String signup(@RequestParam String firstname,
            @RequestParam String lastname,
            @RequestParam String email,
            @RequestParam String mobile,
            @RequestParam String password,
            @RequestParam String deptid,
            @RequestPart MultipartFile photo) {

        String original_name = photo.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = photo.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Signup details submitted in DB
        try {
            ResultSet rs = DBLoader.executeSQL("select * from students where email='" + email + "'");

            String ans = "";

            if (rs.next()) {
                ans = ans + "Fail";
                return ans;
            } else {
                // 1. create a blank row
                rs.moveToInsertRow();

                // 2. fill row
                rs.updateString("email", email);
                rs.updateString("first_name", firstname);
                rs.updateString("last_name", lastname);
                rs.updateString("mobile_no", mobile);
                rs.updateString("password", password);
                rs.updateString("department_id", deptid);
                rs.updateString("photo", photo.getOriginalFilename());

                // 3. insert row
                rs.insertRow();

                ans = ans + "Success";
                return ans;
            }
        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/getdepartments")
    String getdepartments() {

        String s = new RDBMS_TO_JSON().generateJSON("SELECT * FROM department");
        return s;
    }

    @PostMapping("/logincheck")
    String studentlogin(@RequestParam String name,
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session) {

        String ans = "";

        try {
            ResultSet rs = DBLoader.executeSQL("select * from students where email='" + email + "' and password='" + password + "'");

            if (rs.next()) {

                session.setAttribute("name", name);
                session.setAttribute("email", email);

                ans = ans + "success";
                return ans;

            } else {
                ans = ans + "fail";
                return ans;
            }
        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/getprofiledetails")
    String profiledetails(HttpSession session) {

        String email = (String) session.getAttribute("email");
        String s = new RDBMS_TO_JSON().generateJSON("select * from students where email='" + email + "'");
        return s;
    }

    @PostMapping("/updateprofile")
    String updateprofile(@RequestParam String fname,
            @RequestParam String lname,
            @RequestParam String mobile,
            @RequestPart MultipartFile photo,
            HttpSession session) {

        String original_name = photo.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = photo.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Update Category in DB
        try {

            String email = (String) session.getAttribute("email");
            ResultSet rs = DBLoader.executeSQL("select * from students where email='" + email + "'");

            String ans = "";

            if (rs.next()) {
                rs.updateString("email", email);
                rs.updateString("first_name", fname);
                rs.updateString("last_name", lname);
                rs.updateString("mobile_no", mobile);
                rs.updateString("photo", photo.getOriginalFilename());
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/studentcheckoldpassword")
    String studentcheckoldpassword(@RequestParam String password) {
        String ans = "";

        try {
            ResultSet rs = DBLoader.executeSQL("select * from students where password='" + password + "'");

            if (rs.next()) {
                ans = ans + "success";
                return ans;

            } else {
                ans = ans + "fail";
                return ans;
            }
        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @PostMapping("/studentchangepassword")
    String studentchangepassword(@RequestParam String email,
            @RequestParam String newpassword) {

        try {

            ResultSet rs = DBLoader.executeSQL("select * from students where email='" + email + "'");

            String ans = "";

            if (rs.next()) {
                rs.updateString("password", newpassword);
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    ////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////
    @PostMapping("/adminlogincheck")
    String adminlogin(@RequestParam String email,
            @RequestParam String password,
            HttpSession session) {

        String ans = "";

        try {
            ResultSet rs = DBLoader.executeSQL("select * from admin where email='" + email + "' and password='" + password + "'");

            if (rs.next()) {

                session.setAttribute("adminemail", email);

                ans = ans + "success";
                return ans;

            } else {
                ans = ans + "fail";
                return ans;
            }
        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/getcategoriesfromDB")
    String categories() {
        String s = new RDBMS_TO_JSON().generateJSON("select * from category");
        return s;
    }

    @PostMapping("/addcategory")
    String addcat(@RequestParam String categoryname,
            @RequestParam String categorydescription,
            @RequestPart MultipartFile categoryphoto) {

        String original_name = categoryphoto.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = categoryphoto.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Add Category in DB
        try {

            ResultSet rs = DBLoader.executeSQL("select * from category where category_name='" + categoryname + "'");

            String ans = "";
            if (rs.next()) {
                ans = ans + "fail";
                return ans;
            } else {
                // 1. create a blank row
                rs.moveToInsertRow();

                // 2. fill row
                rs.updateString("category_name", categoryname);
                rs.updateString("category_description", categorydescription);
                rs.updateString("category_photo", categoryphoto.getOriginalFilename());

                // 3. insert row
                rs.insertRow();

                ans = ans + "success";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/delcategoryinDB")
    String delcategory(@RequestParam int id) {

        try {
            ResultSet rs = DBLoader.executeSQL("select * from category where category_id=" + id);

            String ans = "";
            if (rs.next()) {
                rs.deleteRow();
                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }

    }

    @GetMapping("/editcategoryinDB")
    String editcategory(@RequestParam int id) {

        String s = new RDBMS_TO_JSON().generateJSON("select * from category where category_id=" + id);
        return s;

    }

    @PostMapping("/updatecategoryinDB")
    String updatecat(@RequestParam int categoryid,
            @RequestParam String categoryname,
            @RequestParam String categorydescription,
            @RequestPart MultipartFile categoryphoto) {

        String original_name = categoryphoto.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = categoryphoto.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Update Category in DB
        try {

            ResultSet rs = DBLoader.executeSQL("select * from category where category_id=" + categoryid);

            String ans = "";

            if (rs.next()) {
                rs.updateInt("category_id", categoryid);
                rs.updateString("category_name", categoryname);
                rs.updateString("category_description", categorydescription);
                rs.updateString("category_photo", categoryphoto.getOriginalFilename());
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/getstudentsfromDB")
    String allstudents() {
        String s = new RDBMS_TO_JSON().generateJSON("select * from students");
        return s;
    }

    @GetMapping("/delstudentinDB")
    String delstudent(@RequestParam String email) {

        try {
            ResultSet rs = DBLoader.executeSQL("select * from students where email='" + email + "'");

            String ans = "";
            if (rs.next()) {
                rs.deleteRow();
                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }

    }

    @GetMapping("/editstudentinDB")
    String editcategory(@RequestParam String email) {

        String s = new RDBMS_TO_JSON().generateJSON("select * from students where email='" + email + "'");
        return s;

    }

    @PostMapping("/updatestudentinDB")
    String updatestudent(@RequestParam int departmentid,
            @RequestParam String firstname,
            @RequestParam String lastname,
            @RequestParam String email,
            @RequestParam String mobileno,
            @RequestPart MultipartFile photo) {

        String original_name = photo.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = photo.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Update Category in DB
        try {

            ResultSet rs = DBLoader.executeSQL("select * from students where email='" + email + "'");

            String ans = "";

            if (rs.next()) {
                rs.updateInt("department_id", departmentid);
                rs.updateString("first_name", firstname);
                rs.updateString("last_name", lastname);
                rs.updateString("email", email);
                rs.updateString("mobile_no", mobileno);
                rs.updateString("photo", photo.getOriginalFilename());
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/getjobsfromDB")
    String alljobs() {
        String s = new RDBMS_TO_JSON().generateJSON("select * from jobs");
        return s;
    }

    @GetMapping("/getjobs")
    String getalljobs() {
        String s = new RDBMS_TO_JSON().generateJSON("SELECT * FROM jobs j, recruiter r WHERE j.recruiter_id=r.recruiter_id");
        return s;
    }

    @GetMapping("/getrecruiterjobs")
    String recruiterjobs(HttpSession session) {

        String name = (String) session.getAttribute("recruitername");
        String s = new RDBMS_TO_JSON().generateJSON("SELECT * FROM jobs j, recruiter r WHERE j.recruiter_id=r.recruiter_id and r.in_charge_name='" + name + "'");
        return s;
    }

    @PostMapping("/addjob")
    String addjob(@RequestParam String title,
            @RequestParam String location,
            @RequestParam String vacancy,
            @RequestParam String experience,
            @RequestParam String salary,
            @RequestParam String qualification,
            @RequestParam String industrytype,
            @RequestParam String funcationalarea,
            @RequestParam String gender,
            @RequestParam String country,
            @RequestParam String lastdate,
            @RequestParam String keyskills,
            @RequestParam String description,
            @RequestParam String categoryid,
            @RequestParam String recruiterid) {

        try {

            ResultSet rs = DBLoader.executeSQL("select * from jobs");

            String ans = "";

            // 1. create a blank row
            rs.moveToInsertRow();

            // 2. fill row
            rs.updateString("title", title);
            rs.updateString("location", location);
            rs.updateString("vacancy", vacancy);
            rs.updateString("experience", experience);
            rs.updateString("salary", salary);
            rs.updateString("qualification", qualification);
            rs.updateString("industry_type", industrytype);
            rs.updateString("functional_area", funcationalarea);
            rs.updateString("gender", gender);
            rs.updateString("country", country);
            rs.updateString("key_skills", keyskills);
            rs.updateString("job_description", description);
            rs.updateString("last_date", lastdate);
            rs.updateString("category_id", categoryid);
            rs.updateString("recruiter_id", recruiterid);

            // 3. insert row
            rs.insertRow();

            ans = ans + "success";
            return ans;

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/deljobinDB")
    String deljob(@RequestParam int id) {

        try {
            ResultSet rs = DBLoader.executeSQL("select * from jobs where job_id=" + id);

            String ans = "";
            if (rs.next()) {
                rs.deleteRow();
                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }

    }

    @GetMapping("/editjobinDB")
    String editjob(@RequestParam int id) {

        String s = new RDBMS_TO_JSON().generateJSON("select * from jobs where job_id=" + id);
        return s;

    }

    @PostMapping("/updatejobinDB")
    String updatejob(@RequestParam String title,
            @RequestParam String location,
            @RequestParam String vacancy,
            @RequestParam String experience,
            @RequestParam String salary,
            @RequestParam String qualification,
            @RequestParam String industrytype,
            @RequestParam String functionalarea,
            @RequestParam String gender,
            @RequestParam String country,
            @RequestParam String keyskills,
            @RequestParam String description,
            @RequestParam String lastdate,
            @RequestParam String jobid) {

        try {

            ResultSet rs = DBLoader.executeSQL("select * from jobs where job_id=" + jobid);

            String ans = "";

            if (rs.next()) {
                rs.updateString("job_id", jobid);
                rs.updateString("title", title);
                rs.updateString("location", location);
                rs.updateString("vacancy", vacancy);
                rs.updateString("experience", experience);
                rs.updateString("salary", salary);
                rs.updateString("qualification", qualification);
                rs.updateString("industry_type", industrytype);
                rs.updateString("functional_area", functionalarea);
                rs.updateString("gender", gender);
                rs.updateString("country", country);
                rs.updateString("key_skills", keyskills);
                rs.updateString("job_description", description);
                rs.updateString("last_date", lastdate);
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/getsearchjobs")
    String searchjobs(@RequestParam String search) {
        String s = new RDBMS_TO_JSON().generateJSON("SELECT * FROM jobs j, recruiter r WHERE j.recruiter_id=r.recruiter_id and j.title like '" + search + "%'");
        return s;
    }

    @GetMapping("/getrecruitersfromDB")
    String allrecruiters() {
        String s = new RDBMS_TO_JSON().generateJSON("select * from recruiter");
        return s;
    }

    @GetMapping("/getsinglerecruiter")
    String getrecruiter(HttpSession session) {

        String name = (String) session.getAttribute("recruitername");
        String s = new RDBMS_TO_JSON().generateJSON("select * from recruiter where in_charge_name='" + name + "'");
        return s;
    }

    @GetMapping("/getrecruiterbyid")
    String getrecruiterbyid(@RequestParam String recruiterid) {
        String s = new RDBMS_TO_JSON().generateJSON("select * from recruiter where recruiter_id=" + recruiterid);
        return s;
    }

    @PostMapping("/addrecruiter")
    String addrecruiter(@RequestParam String name,
            @RequestParam String incharge,
            @RequestParam String email,
            @RequestParam String mobile,
            @RequestParam String password,
            @RequestParam String address,
            @RequestPart MultipartFile photo) {

        String original_name = photo.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = photo.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Signup details submitted in DB
        try {
            ResultSet rs = DBLoader.executeSQL("select * from recruiter where full_name='" + name + "'");

            String ans = "";

            if (rs.next()) {
                ans = ans + "Fail";
                return ans;
            } else {
                // 1. create a blank row
                rs.moveToInsertRow();

                // 2. fill row
                rs.updateString("full_name", name);
                rs.updateString("in_charge_name", incharge);
                rs.updateString("address", address);
                rs.updateString("mobile_no", mobile);
                rs.updateString("email", email);
                rs.updateString("password", password);
                rs.updateString("photo", photo.getOriginalFilename());

                // 3. insert row
                rs.insertRow();

                ans = ans + "Success";
                return ans;
            }
        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/delrecruiterinDB")
    String delrecruiter(@RequestParam int id) {

        try {
            ResultSet rs = DBLoader.executeSQL("select * from recruiter where recruiter_id=" + id);

            String ans = "";
            if (rs.next()) {
                rs.deleteRow();
                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }

    }

    @GetMapping("/editrecruiterinDB")
    String editrecruiter(@RequestParam int id) {

        String s = new RDBMS_TO_JSON().generateJSON("select * from recruiter where recruiter_id=" + id);
        return s;

    }

    @PostMapping("/updaterecruiterinDB")
    String updaterecruiter(@RequestParam int recruiterid,
            @RequestParam String name,
            @RequestParam String incharge,
            @RequestParam String email,
            @RequestParam String mobileno,
            @RequestParam String address,
            @RequestPart MultipartFile photo) {

        String original_name = photo.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = photo.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Update Category in DB
        try {

            ResultSet rs = DBLoader.executeSQL("select * from recruiter where recruiter_id=" + recruiterid);

            String ans = "";

            if (rs.next()) {
                rs.updateInt("recruiter_id", recruiterid);
                rs.updateString("full_name", name);
                rs.updateString("in_charge_name", incharge);
                rs.updateString("email", email);
                rs.updateString("mobile_no", mobileno);
                rs.updateString("address", address);
                rs.updateString("photo", photo.getOriginalFilename());
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @PostMapping("/adddepartment")
    String adddepartment(@RequestParam String name,
            @RequestParam String description,
            @RequestPart MultipartFile photo) {

        String original_name = photo.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = photo.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Add Category in DB
        try {

            ResultSet rs = DBLoader.executeSQL("select * from department where department_name='" + name + "'");

            String ans = "";
            if (rs.next()) {
                ans = ans + "fail";
                return ans;
            } else {
                // 1. create a blank row
                rs.moveToInsertRow();

                // 2. fill row
                rs.updateString("department_name", name);
                rs.updateString("department_description", description);
                rs.updateString("department_photo", photo.getOriginalFilename());

                // 3. insert row
                rs.insertRow();

                ans = ans + "success";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/deldepartmentinDB")
    String deldepartment(@RequestParam int id) {

        try {
            ResultSet rs = DBLoader.executeSQL("select * from department where department_id=" + id);

            String ans = "";
            if (rs.next()) {
                rs.deleteRow();
                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }

    }

    @GetMapping("/editdepartmentinDB")
    String editdepartment(@RequestParam int id) {

        String s = new RDBMS_TO_JSON().generateJSON("select * from department where department_id=" + id);
        return s;

    }

    @PostMapping("/updatedepartmentinDB")
    String updatedepartment(@RequestParam int departmentid,
            @RequestParam String name,
            @RequestParam String description,
            @RequestPart MultipartFile photo) {

        String original_name = photo.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = photo.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Update Category in DB
        try {

            ResultSet rs = DBLoader.executeSQL("select * from department where department_id=" + departmentid);

            String ans = "";

            if (rs.next()) {
                rs.updateInt("department_id", departmentid);
                rs.updateString("department_name", name);
                rs.updateString("department_description", description);
                rs.updateString("department_photo", photo.getOriginalFilename());
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/checkoldpassword")
    String checkoldpassword(@RequestParam String password) {
        String ans = "";

        try {
            ResultSet rs = DBLoader.executeSQL("select * from admin where password='" + password + "'");

            if (rs.next()) {
                ans = ans + "success";
                return ans;

            } else {
                ans = ans + "fail";
                return ans;
            }
        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @PostMapping("/adminchangepassword")
    String adminchangepassword(@RequestParam String email,
            @RequestParam String newpassword) {

        try {

            ResultSet rs = DBLoader.executeSQL("select * from admin where email='" + email + "'");

            String ans = "";

            if (rs.next()) {
                rs.updateString("password", newpassword);
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    ////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////
    @GetMapping("/studentremovesession")
    String studentsession(HttpSession session) {

        String ans = "";
        session.removeAttribute("name");
        session.removeAttribute("email");
        ans = ans + "true";
        return ans;
    }

    @GetMapping("/adminremovesession")
    String adminsession(HttpSession session) {

        String ans = "";
        session.removeAttribute("adminemail");
        ans = ans + "true";
        return ans;
    }

    @GetMapping("/recruiterremovesession")
    String recruitersession(HttpSession session) {

        String ans = "";
        session.removeAttribute("recruiteremail");
        session.removeAttribute("recruitername");
        ans = ans + "true";
        return ans;
    }

    ////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////
    @PostMapping("/recruitersignup")
    String recruitersignup(@RequestParam String fullname,
            @RequestParam String incharge,
            @RequestParam String email,
            @RequestParam String mobile,
            @RequestParam String password,
            @RequestParam String address,
            @RequestParam String description,
            @RequestPart MultipartFile photo) {

        String original_name = photo.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = photo.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Signup details submitted in DB
        try {
            ResultSet rs = DBLoader.executeSQL("select * from recruiter where full_name='" + fullname + "'");

            String ans = "";

            if (rs.next()) {
                ans = ans + "Fail";
                return ans;
            } else {
                // 1. create a blank row
                rs.moveToInsertRow();

                // 2. fill row
                rs.updateString("email", email);
                rs.updateString("full_name", fullname);
                rs.updateString("in_charge_name", incharge);
                rs.updateString("mobile_no", mobile);
                rs.updateString("password", password);
                rs.updateString("address", address);
                rs.updateString("company_description", description);
                rs.updateString("photo", photo.getOriginalFilename());

                // 3. insert row
                rs.insertRow();

                ans = ans + "Success";
                return ans;
            }
        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @PostMapping("/recruiterlogin")
    String recruiterlogin(@RequestParam String name,
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session) {

        String ans = "";

        try {
            ResultSet rs = DBLoader.executeSQL("select * from recruiter where email='" + email + "' and password='" + password + "'");

            if (rs.next()) {

                session.setAttribute("recruitername", name);
                session.setAttribute("recruiteremail", email);

                ans = ans + "success";
                return ans;

            } else {
                ans = ans + "fail";
                return ans;
            }
        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/getrecruiterprofiledetails")
    String recruiterprofiledetails(HttpSession session) {

        String recruiteremail = (String) session.getAttribute("recruiteremail");
        String s = new RDBMS_TO_JSON().generateJSON("select * from recruiter where email='" + recruiteremail + "'");
        return s;
    }

    @PostMapping("/updaterecruiterprofile")
    String updaterecruiterprofile(@RequestParam String companyname,
            @RequestParam String inchargename,
            @RequestParam String mobile,
            @RequestParam String address,
            @RequestPart MultipartFile photo,
            HttpSession session) {

        String original_name = photo.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = photo.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Update Category in DB
        try {

            String recruiteremail = (String) session.getAttribute("recruiteremail");
            ResultSet rs = DBLoader.executeSQL("select * from recruiter where email='" + recruiteremail + "'");

            String ans = "";

            if (rs.next()) {
                rs.updateString("email", recruiteremail);
                rs.updateString("full_name", companyname);
                rs.updateString("in_charge_name", inchargename);
                rs.updateString("mobile_no", mobile);
                rs.updateString("address", address);
                rs.updateString("photo", photo.getOriginalFilename());
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/recruitercheckoldpassword")
    String recruitercheckoldpassword(@RequestParam String password) {
        String ans = "";

        try {
            ResultSet rs = DBLoader.executeSQL("select * from recruiter where password='" + password + "'");

            if (rs.next()) {
                ans = ans + "success";
                return ans;

            } else {
                ans = ans + "fail";
                return ans;
            }
        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @PostMapping("/recruiterchangepassword")
    String recruiterchangepassword(@RequestParam String email,
            @RequestParam String newpassword) {

        try {

            ResultSet rs = DBLoader.executeSQL("select * from recruiter where email='" + email + "'");

            String ans = "";

            if (rs.next()) {
                rs.updateString("password", newpassword);
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    ////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////
    @GetMapping("/countstudents")
    String students() {
        String s = new RDBMS_TO_JSON().generateJSON("SELECT COUNT(email) as students FROM students");
        return s;
    }

    @GetMapping("/countrecruiters")
    String recruiters() {
        String s = new RDBMS_TO_JSON().generateJSON("SELECT COUNT(recruiter_id) as recruiters FROM recruiter");
        return s;
    }

    @GetMapping("/countjobs")
    String jobs() {
        String s = new RDBMS_TO_JSON().generateJSON("SELECT COUNT(job_id) as jobs FROM jobs");
        return s;
    }

    @GetMapping("/countcategories")
    String totalcategories() {
        String s = new RDBMS_TO_JSON().generateJSON("SELECT COUNT(category_id) as categories FROM category");
        return s;
    }

    @GetMapping("/countdepartments")
    String departments() {
        String s = new RDBMS_TO_JSON().generateJSON("SELECT COUNT(department_id) as departments FROM department");
        return s;
    }

    @GetMapping("/total_jobs_in_category")
    String category_jobs() {
        String s = new RDBMS_TO_JSON().generateJSON("select c.category_name, COUNT(*) as total from  category c left outer join jobs j on j.category_id = c.category_id group by c.category_name");
        return s;
    }

    ////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////
    @GetMapping("/viewjobdetails")
    String viewjobdetails(@RequestParam int jobid) {
        String s = new RDBMS_TO_JSON().generateJSON("SELECT * FROM jobs j, recruiter r WHERE j.recruiter_id=r.recruiter_id and j.job_id=" + jobid);
        return s;
    }

    ////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////
    @PostMapping("/applyjob")
    String applyjob(@RequestParam String firstname,
            @RequestParam String lastname,
            @RequestParam String email,
            @RequestParam String mobile,
            @RequestParam String jobid,
            @RequestParam String applydate,
            @RequestParam String status,
            @RequestPart MultipartFile resume) {

        String original_name = resume.getOriginalFilename();

        // Now Save File On Server //
        try {
            byte b[] = resume.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
        } catch (Exception ex) {
            return ex.toString();
        }

        //Signup details submitted in DB
        try {
            ResultSet rs = DBLoader.executeSQL("select * from applyjobs where email='" + email + "' and job_id=" + jobid);

            String ans = "";

            if (rs.next()) {
                ans = ans + "fail";
                return ans;
            } else {
                // 1. create a blank row
                rs.moveToInsertRow();

                // 2. fill row
                rs.updateString("email", email);
                rs.updateString("first_name", firstname);
                rs.updateString("last_name", lastname);
                rs.updateString("mobile_no", mobile);
                rs.updateString("mobile_no", mobile);
                rs.updateString("job_id", jobid);
                rs.updateString("apply_date", applydate);
                rs.updateString("status", status);
                rs.updateString("resume", resume.getOriginalFilename());

                // 3. insert row
                rs.insertRow();

                ans = ans + "success";
                return ans;
            }
        } catch (Exception ex) {
            return ex.toString();
        }
    }

    ////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////
    @GetMapping("/viewjobsincategory")
    String viewjobsincategory(@RequestParam int categoryid) {
        String s = new RDBMS_TO_JSON().generateJSON("SELECT * FROM jobs j JOIN recruiter r ON j.recruiter_id = r.recruiter_id JOIN category c ON j.category_id = c.category_id and j.category_id=" + categoryid);
        return s;
    }

    @GetMapping("/viewjobsincompany")
    String viewjobsincompany(@RequestParam int recruiterid) {
        String s = new RDBMS_TO_JSON().generateJSON("SELECT * FROM jobs j JOIN recruiter r ON j.recruiter_id = r.recruiter_id JOIN category c ON j.category_id = c.category_id and j.recruiter_id=" + recruiterid);
        return s;
    }

    ////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////
    @PostMapping("/saveresumephoto")
    String saveresumephoto(@RequestPart MultipartFile photo) {

        String original_name = photo.getOriginalFilename();

        String ans = "";
        // Now Save File On Server //
        try {
            byte b[] = photo.getBytes();

            String abspath = "src/main/resources/static/myuploads";

            FileOutputStream fos = new FileOutputStream(abspath + "/" + original_name);

            fos.write(b);
            String filename = photo.getOriginalFilename();
            ans = ans + filename;
            return ans;
        } catch (Exception ex) {
            return ex.toString();
        }

    }

    ////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////
    @GetMapping("/viewappliedjobs")
    String viewappliedjobs(HttpSession session) {
        String email = (String) session.getAttribute("email");
        String s = new RDBMS_TO_JSON().generateJSON("SELECT * FROM applyjobs a, jobs j WHERE a.job_id=j.job_id and a.email='" + email + "'");
        return s;
    }

    ////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////
    @GetMapping("/viewapplyjobsincompany")
    String viewapplyjobsincompany(HttpSession session) {
        String recruitername = (String) session.getAttribute("recruitername");
        String s = new RDBMS_TO_JSON().generateJSON("SELECT * FROM applyjobs a JOIN jobs j ON a.job_id = j.job_id JOIN recruiter r ON j.recruiter_id = r.recruiter_id and r.in_charge_name='" + recruitername + "' and a.status ='pending'");
        return s;
    }

    @GetMapping("/approvestatus")
    String approvestatus(@RequestParam String id) {

        try {

            ResultSet rs = DBLoader.executeSQL("select * from applyjobs where applyjobs_id=" + id);

            String ans = "";

            if (rs.next()) {
                rs.updateString("status", "Approved");
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/rejectstatus")
    String rejectstatus(@RequestParam String id) {

        try {

            ResultSet rs = DBLoader.executeSQL("select * from applyjobs where applyjobs_id=" + id);

            String ans = "";

            if (rs.next()) {
                rs.updateString("status", "Rejected");
                rs.updateRow();

                ans = ans + "success";
                return ans;
            } else {
                ans = ans + "fail";
                return ans;
            }

        } catch (Exception ex) {
            return ex.toString();
        }
    }

    @GetMapping("/viewallapplyjobsincompany")
    String viewallapplyjobsincompany(HttpSession session) {
        String recruitername = (String) session.getAttribute("recruitername");
        String s = new RDBMS_TO_JSON().generateJSON("SELECT * FROM applyjobs a JOIN jobs j ON a.job_id = j.job_id JOIN recruiter r ON j.recruiter_id = r.recruiter_id and r.in_charge_name='" + recruitername + "'");
        return s;
    }

    @GetMapping("/viewqueries")
    String viewqueries(HttpSession session) {
        String recruitername = (String) session.getAttribute("recruitername");
        String s = new RDBMS_TO_JSON().generateJSON("SELECT * FROM company_queries c JOIN recruiter r ON c.recruiter_id = r.recruiter_id and r.in_charge_name='" + recruitername + "'");
        return s;
    }

    ////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////
    @PostMapping("/sendquery")
    String sendquery(@RequestParam String name,
            @RequestParam String email,
            @RequestParam String mobile,
            @RequestParam String location,
            @RequestParam String query,
            @RequestParam String id) {

        try {
            ResultSet rs = DBLoader.executeSQL("select * from company_queries where email='" + email + "' and recruiter_id=" + id);

            String ans = "";

            if (rs.next()) {
                ans = ans + "Fail";
                return ans;
            } else {
                // 1. create a blank row
                rs.moveToInsertRow();

                // 2. fill row
                rs.updateString("email", email);
                rs.updateString("name", name);
                rs.updateString("mobile_no", mobile);
                rs.updateString("location", location);
                rs.updateString("query", query);
                rs.updateString("recruiter_id", id);

                // 3. insert row
                rs.insertRow();

                ans = ans + "Success";
                return ans;
            }
        } catch (Exception ex) {
            return ex.toString();
        }
    }

    ////////////////////////////////////////////////////////////////////////////
}
