/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.entities;

import java.io.Serializable;
import java.util.List;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;

/**
 *
 * @author NKULULEKO
 */
@Entity
public class StaffMember implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @Column(name = "STAFF_NUMBER")
    private Long id;
    private String name;
    private String surname;
    @Column(unique = true)
    private String email;
    private String department;
    @OneToMany(mappedBy = "staffMember")
    private List<AssetIssue> issues;
    @OneToMany(mappedBy = "staffMember")
    private List<AssetAuditLog> auditLogs;

    public StaffMember() {
    }

    public StaffMember(Long id, String name, String surname, String email, String department, List<AssetIssue> issues, List<AssetAuditLog> auditLogs) {
        this.id = id;
        this.name = name;
        this.surname = surname;
        this.email = email;
        this.department = department;
        this.issues = issues;
        this.auditLogs = auditLogs;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public List<AssetAuditLog> getAuditLogs() {
        return auditLogs;
    }

    public void setAuditLogs(List<AssetAuditLog> auditLogs) {
        this.auditLogs = auditLogs;
    }

    

    public List<AssetIssue> getIssues() {
        return issues;
    }

    public void setIssues(List<AssetIssue> issues) {
        this.issues = issues;
    }


    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getSurname() {
        return surname;
    }

    public void setSurname(String surname) {
        this.surname = surname;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }
    
    

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (id != null ? id.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof StaffMember)) {
            return false;
        }
        StaffMember other = (StaffMember) object;
        if ((this.id == null && other.id != null) || (this.id != null && !this.id.equals(other.id))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "za.ac.tut.entities.StaffMember[ id=" + id + " ]";
    }
    
}
