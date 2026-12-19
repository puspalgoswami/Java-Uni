package com.college.registration.action;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.apache.struts.action.Action;
import org.apache.struts.action.ActionForm;
import org.apache.struts.action.ActionForward;
import org.apache.struts.action.ActionMapping;
import com.college.registration.dao.RegistrationDAO;
import com.college.registration.form.RegistrationForm;

public class RegistrationAction extends Action {
    @Override
    public ActionForward execute(ActionMapping mapping, ActionForm form,
            HttpServletRequest request, HttpServletResponse response) throws Exception {
        RegistrationForm registration = (RegistrationForm) form;
        RegistrationDAO dao = new RegistrationDAO();
        dao.save(registration.getStudentName().trim(), registration.getEmail().trim());
        return mapping.findForward("success");
    }
}
