/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.entities;

import java.io.Serializable;
import java.util.Date;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;

/**
 *
 * @author NKULULEKO
 */
@Entity
public class AssetIssue implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;
    
    @ManyToOne
    private Asset asset;
    @ManyToOne
    private StaffMember staffMember;
    @Temporal(TemporalType.DATE)
    private Date issueDate;
    @Temporal(TemporalType.DATE)
    private Date expectedReturnDate;
    @Temporal(TemporalType.DATE)
    private Date returnDate;
    private String conditionWhenIssued;
    private String conditionWhenReturned;
    private String remarks;
    private Boolean active;
    private String conditionWhenTransferred;
    private String transferReason;

    public AssetIssue() {
    }

    public AssetIssue(Long id, Asset asset, StaffMember staffMember, Date issueDate, Date expectedReturnDate, Date returnDate, String conditionWhenIssued, String conditionWhenReturned, String remarks, Boolean active, String conditionWhenTransferred, String transferReason) {
        this.id = id;
        this.asset = asset;
        this.staffMember = staffMember;
        this.issueDate = issueDate;
        this.expectedReturnDate = expectedReturnDate;
        this.returnDate = returnDate;
        this.conditionWhenIssued = conditionWhenIssued;
        this.conditionWhenReturned = conditionWhenReturned;
        this.remarks = remarks;
        this.active = active;
        this.conditionWhenTransferred = conditionWhenTransferred;
        this.transferReason = transferReason;
    }

    public String getConditionWhenTransferred() {
        return conditionWhenTransferred;
    }

    public void setConditionWhenTransferred(String conditionWhenTransferred) {
        this.conditionWhenTransferred = conditionWhenTransferred;
    }

    public String getTransferReason() {
        return transferReason;
    }

    public void setTransferReason(String transferReason) {
        this.transferReason = transferReason;
    }

    

    public Boolean getActive() {
        return active;
    }

    public void setActive(Boolean active) {
        this.active = active;
    }

    

    public String getConditionWhenIssued() {
        return conditionWhenIssued;
    }

    public void setConditionWhenIssued(String conditionWhenIssued) {
        this.conditionWhenIssued = conditionWhenIssued;
    }

    public String getConditionWhenReturned() {
        return conditionWhenReturned;
    }

    public void setConditionWhenReturned(String conditionWhenReturned) {
        this.conditionWhenReturned = conditionWhenReturned;
    }

    public String getRemarks() {
        return remarks;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }

    

    public Asset getAsset() {
        return asset;
    }

    public void setAsset(Asset asset) {
        this.asset = asset;
    }

    public StaffMember getStaffMember() {
        return staffMember;
    }

    public void setStaffMember(StaffMember staffMember) {
        this.staffMember = staffMember;
    }

    public Date getIssueDate() {
        return issueDate;
    }

    public void setIssueDate(Date issueDate) {
        this.issueDate = issueDate;
    }

    public Date getExpectedReturnDate() {
        return expectedReturnDate;
    }

    public void setExpectedReturnDate(Date expectedReturnDate) {
        this.expectedReturnDate = expectedReturnDate;
    }

    public Date getReturnDate() {
        return returnDate;
    }

    public void setReturnDate(Date returnDate) {
        this.returnDate = returnDate;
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
        if (!(object instanceof AssetIssue)) {
            return false;
        }
        AssetIssue other = (AssetIssue) object;
        if ((this.id == null && other.id != null) || (this.id != null && !this.id.equals(other.id))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "za.ac.tut.entities.AssetIssue[ id=" + id + " ]";
    }
    
}
