package model;

public class Student {
    private String sno;
    private String sname;
    private String ssex;
    private int sage;
    private String dno;

    public Student() {}

    public Student(String sno, String sname, String ssex, int sage, String dno) {
        this.sno = sno;
        this.sname = sname;
        this.ssex = ssex;
        this.sage = sage;
        this.dno = dno;
    }

    public String getSno() { return sno; }
    public void setSno(String sno) { this.sno = sno; }
    public String getSname() { return sname; }
    public void setSname(String sname) { this.sname = sname; }
    public String getSsex() { return ssex; }
    public void setSsex(String ssex) { this.ssex = ssex; }
    public int getSage() { return sage; }
    public void setSage(int sage) { this.sage = sage; }
    public String getDno() { return dno; }
    public void setDno(String dno) { this.dno = dno; }
}
