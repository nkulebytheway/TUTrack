/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.entities;

import java.io.Serializable;
import java.util.Date;
import java.util.List;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;

/**
 *
 * @author NKULULEKO
 */
@Entity
public class Asset implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    @Column(name = "ASSET_NUMBER")
    private Long id;
    @Column(unique = true)
    private String serialNumber;
    private String manufacturer;
    private String model;
    private String building;
    private String officeNumber;
    @Temporal(TemporalType.DATE)
    private Date purchaseDate;
    @Temporal(TemporalType.DATE)
    private Date receivedDate;
    @Temporal(TemporalType.DATE)
    private Date expiryDate;
    private Integer lifespanYears=4;
    private String imagePath;
    private String status;
    private String assetType; 
    @OneToMany(mappedBy = "asset")
    private List<AssetIssue> issues;
    @OneToMany(mappedBy = "asset")
    private List<AssetAuditLog> auditLogs;

    public Asset() {
    }

    public Asset(Long id, String serialNumber, String manufacturer, String model, String building, String officeNumber, Date purchaseDate, Date receivedDate, Date expiryDate, String imagePath, String status, String assetType, List<AssetIssue> issues, List<AssetAuditLog> auditLogs) {
        this.id = id;
        this.serialNumber = serialNumber;
        this.manufacturer = manufacturer;
        this.model = model;
        this.building = building;
        this.officeNumber = officeNumber;
        this.purchaseDate = purchaseDate;
        this.receivedDate = receivedDate;
        this.expiryDate = expiryDate;
        this.imagePath = imagePath;
        this.status = status;
        this.assetType = assetType;
        this.issues = issues;
        this.auditLogs = auditLogs;
    }

    public Date getExpiryDate() {
        return expiryDate;
    }

    public void setExpiryDate(Date expiryDate) {
        this.expiryDate = expiryDate;
    }

    

    public Date getPurchaseDate() {
        return purchaseDate;
    }

    public void setPurchaseDate(Date purchaseDate) {
        this.purchaseDate = purchaseDate;
    }

    

    public List<AssetAuditLog> getAuditLogs() {
        return auditLogs;
    }

    public void setAuditLogs(List<AssetAuditLog> auditLogs) {
        this.auditLogs = auditLogs;
    }

    public String getAssetType() {
        return assetType;
    }

    public void setAssetType(String assetType) {
        this.assetType = assetType;
    }

    

    public String getBuilding() {
        return building;
    }

    public void setBuilding(String building) {
        this.building = building;
    }

    public String getOfficeNumber() {
        return officeNumber;
    }

    public void setOfficeNumber(String officeNumber) {
        this.officeNumber = officeNumber;
    }

    

    public List<AssetIssue> getIssues() {
        return issues;
    }

    public void setIssues(List<AssetIssue> issues) {
        this.issues = issues;
    }

    public String getSerialNumber() {
        return serialNumber;
    }

    public void setSerialNumber(String serialNumber) {
        this.serialNumber = serialNumber;
    }

    public String getManufacturer() {
        return manufacturer;
    }

    public void setManufacturer(String manufacturer) {
        this.manufacturer = manufacturer;
    }

    public String getModel() {
        return model;
    }

    public void setModel(String model) {
        this.model = model;
    }

    

    public Date getReceivedDate() {
        return receivedDate;
    }

    public void setReceivedDate(Date receivedDate) {
        this.receivedDate = receivedDate;
    }

    public Integer getLifespanYears() {
        return lifespanYears;
    }

    public void setLifespanYears(Integer lifespanYears) {
        this.lifespanYears = lifespanYears;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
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
        if (!(object instanceof Asset)) {
            return false;
        }
        Asset other = (Asset) object;
        if ((this.id == null && other.id != null) || (this.id != null && !this.id.equals(other.id))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "za.ac.tut.entities.Asset[ id=" + id + " ]";
    }
    
}
