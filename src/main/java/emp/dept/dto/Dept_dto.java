package emp.dept.dto;

public class Dept_dto {
	private int deptno;
	private String dname;
	private String loc;
	
	public Dept_dto(int deptno, String dname, String loc) {
		super();
		this.deptno = deptno;
		this.dname = dname;
		this.loc = loc;
	}
	
	public int getDeptno() {
		return deptno;
	}
	public void setDeptno(int deptno) {
		this.deptno = deptno;
	}
	
	public String getDname() {
		return dname;
	}
	public void setDname(String dname) {
		this.dname = dname;
	}
	
	public String getLoc() {
		return loc;
	}
	public void setLoc(String loc) {
		this.loc = loc;
	}
	
	@Override
	public String toString() {
		return "Dept_dto [deptno=" + deptno + ", dname=" + dname + ", loc=" + loc + "]";
	}
	
}
