package emp.dept.contrler;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import emp.dept.dao.Emp_Dept_dao;
import emp.dept.dto.Dept_dto;
import emp.dept.dto.EmpDept_dto;
import emp.dept.dto.Emp_dto;

@WebServlet("/")
public class Emp_Dept_Contrler extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public Emp_Dept_Contrler() {
        super();
    }
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String view = null;
		String uri = request.getRequestURI();
		String conPath = request.getContextPath();
		String com = uri.substring(conPath.length());
		
		if(com.equals("/empeptlist") || com.equals("/")) {
			Emp_Dept_dao dempt = new Emp_Dept_dao();
			List<EmpDept_dto> demptlist = dempt.selectEmpDept();
			request.setAttribute("demptlist", demptlist);
			view = "Eempt_list.jsp";
		}
		
		else if(com.equals("/emplist")) {
			Emp_Dept_dao emp = new Emp_Dept_dao();
			List<Emp_dto> emplist = emp.selectEmp();
			request.setAttribute("emplist", emplist);
			view = "Emp_list.jsp";
			
		} else if (com.equals("/deptlist")) {
			Emp_Dept_dao dept = new Emp_Dept_dao();
			List<Dept_dto> deptlist = dept.selectDept();
			request.setAttribute("deptlist", deptlist);
			view = "Dept_list.jsp";
			
		} else if (com.equals("/insertEmpForm")) {
			view = "insertEmpFrom.jsp";
			
		}else if (com.equals("/insertEmp")) {
			
			int empno = Integer.parseInt(request.getParameter("empno"));
	        String ename = request.getParameter("ename");
	        String job = request.getParameter("job");
	        int mgr = Integer.parseInt(request.getParameter("mgr")); 
	        String hiredate = request.getParameter("hiredate");
	        int sal = Integer.parseInt(request.getParameter("sal"));
	        int comm = Integer.parseInt(request.getParameter("comm"));
	        int deptno = Integer.parseInt(request.getParameter("deptno"));
	        Emp_dto dto = new Emp_dto(empno, ename, job, mgr, hiredate, sal, comm, deptno);
	        Emp_Dept_dao edao = new Emp_Dept_dao();
	        
	        edao.insertEmp(dto);
	        view = "redirect:empeptlist";
	        
		}else if (com.equals("/deleteEmp")) {
			String empno = request.getParameter("empno");
			Emp_Dept_dao edao = new Emp_Dept_dao();
			edao.deleteEmp(empno);
			view = "redirect:emplist";
		}
		
		if (view.startsWith("redirect:")) {
			response.sendRedirect(view.substring(9));
		} else {
			request.getRequestDispatcher(view).forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}
