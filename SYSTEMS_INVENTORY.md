# Psychology Experiment Systems - Complete Inventory

## 🏛️ **INSTALLED SYSTEMS**

### 🧠 **Tatool Web**
- **Container**: `tatool-web` + `tatool-mongo`
- **Access**: http://localhost:3003
- **Type**: Full-stack web application
- **Architecture**: Node.js + MongoDB + Angular
- **Strengths**:
  - Complete participant management system
  - Built-in experiment builder GUI
  - Automatic data collection and storage
  - Real-time experiment monitoring
  - Multi-language support
- **Weaknesses**:
  - Limited customization compared to code-based solutions
  - Smaller community than jsPsych
  - Less flexible than pure JavaScript approaches
- **Best For**: Researchers who want a complete solution without coding

### 📊 **jsPsych**
- **Container**: `jspsych-web` (building)
- **Access**: http://localhost:3004 (when ready)
- **Type**: JavaScript framework/library
- **Architecture**: Pure JavaScript + HTML5 + CSS3
- **Strengths**:
  - Largest community and ecosystem
  - Extensive plugin library (50+ plugins)
  - Highly flexible and customizable
  - Excellent documentation and tutorials
  - Industry standard for web experiments
  - Active development and support
- **Weaknesses**:
  - Requires JavaScript programming knowledge
  - No built-in participant management
  - Manual data handling setup needed
- **Best For**: Researchers comfortable with coding who need maximum flexibility

### 🔬 **PEBL (Psychology Experiment Building Language)**
- **Container**: `pebl-web`
- **Access**: http://localhost:3005
- **Type**: Source code repository browser
- **Architecture**: C++ application (web view only)
- **Strengths**:
  - Precise timing control (desktop version)
  - Extensive pre-built test battery
  - Cross-platform desktop support
  - Long-established in academic community
  - No licensing fees
- **Weaknesses**:
  - Desktop-only (not web-based)
  - Steeper learning curve
  - Custom scripting language
  - Limited modern web features
- **Best For**: Desktop experiments requiring precise timing control

### 🎨 **OpenSesame** *(Downloading)*
- **Container**: TBD
- **Access**: TBD
- **Type**: Visual experiment builder
- **Architecture**: Python + Qt GUI
- **Strengths**:
  - Visual drag-and-drop interface
  - No programming required
  - Python scripting available for advanced users
  - Large academic community
  - Excellent for teaching
- **Weaknesses**:
  - Primarily desktop-based
  - Web export limited
  - Can be resource intensive
- **Best For**: Visual learners and teaching environments

## 🌐 **RELATED SYSTEMS** (Not Installed)

### **PsyToolkit**
- **Type**: Online commercial platform
- **Access**: https://www.psytoolkit.org
- **Architecture**: Web-based SaaS
- **Status**: External service only
- **Features**: Complete online experiment platform, no local installation available

### **Lab.js**
- **Type**: Browser-based experiment builder
- **Repository**: https://github.com/FelixHenninger/lab.js
- **Architecture**: JavaScript + Visual Builder
- **Status**: Could be added to collection

### **PsychoPy**
- **Type**: Python experiment framework
- **Repository**: https://github.com/psychopy/psychopy
- **Architecture**: Python + Web export capability
- **Status**: Desktop primarily, web export available

### **Expyriment**
- **Type**: Python experiment library
- **Repository**: https://github.com/expyriment/expyriment
- **Architecture**: Pure Python
- **Status**: Desktop-focused

## 📈 **USAGE STATISTICS & ADOPTION**

| Platform | GitHub Stars | Academic Citations | Community Size | Last Update |
|----------|-------------|-------------------|----------------|-------------|
| jsPsych | 1,900+ | 1,000+ papers | Very Large | Active |
| OpenSesame | 900+ | 500+ papers | Large | Active |
| Tatool Web | 50+ | 100+ papers | Small | Active |
| PEBL | 100+ | 200+ papers | Medium | Stable |
| Lab.js | 600+ | 100+ papers | Medium | Active |
| PsychoPy | 1,500+ | 2,000+ papers | Very Large | Active |

## 🔧 **TECHNICAL SPECIFICATIONS**

### **Performance Comparison**
| System | Timing Precision | Browser Compat | Mobile Support | Offline Capable |
|--------|------------------|-----------------|----------------|-----------------|
| Tatool Web | Good (60Hz) | Modern | Yes | No |
| jsPsych | Excellent (<1ms) | All | Yes | Yes |
| PEBL | Excellent (<1ms) | N/A | No | Yes |
| OpenSesame | Good (1-5ms) | Limited | No | Yes |

### **Data Management**
| System | Export Formats | Real-time | Cloud Storage | Analysis Tools |
|--------|---------------|-----------|---------------|----------------|
| Tatool Web | CSV, JSON | Yes | Optional | Basic |
| jsPsych | JSON, CSV | No | Manual | None |
| PEBL | TXT, CSV | No | No | Basic |
| OpenSesame | Multiple | No | Optional | Integrated |

## 🎯 **DEPLOYMENT OPTIONS**

### **Current Setup**
```
Docker Network: psychology-experiments
├── tatool-web:3003 (+ MongoDB:27017)
├── jspsych-web:3004 (building)
├── pebl-web:3005
└── [Available ports: 3006-3010]
```

### **Scalability**
- **Load Balancing**: Not currently configured
- **Database Clustering**: MongoDB single instance
- **CDN Integration**: Not configured
- **SSL/HTTPS**: Not configured (development mode)

## 🔒 **Security Considerations**

### **Current Status**
- ❌ No HTTPS encryption
- ❌ No authentication required
- ❌ No data encryption at rest
- ❌ No access logging
- ✅ Isolated Docker containers
- ✅ No external network exposure (localhost only)

### **Production Recommendations**
1. Implement SSL/TLS certificates
2. Add authentication system
3. Configure proper logging
4. Set up database backup
5. Implement data retention policies
6. Add rate limiting

## 📊 **RESEARCH COMPLIANCE**

### **Ethics & Privacy**
| System | GDPR Ready | Anonymization | Consent Management | Data Retention |
|--------|-----------|---------------|-------------------|----------------|
| Tatool Web | Partial | Manual | Basic | Manual |
| jsPsych | Manual | Manual | Manual | Manual |
| PEBL | Manual | Manual | None | Manual |
| OpenSesame | Partial | Manual | Plugin | Manual |

### **Academic Requirements**
- **IRB Compliance**: Manual setup required for all platforms
- **Data Sovereignty**: Local hosting available for all
- **Audit Trails**: Limited (Tatool Web only)
- **Reproducibility**: Version control recommended

## 🚀 **ROADMAP & EXPANSION**

### **Planned Additions**
1. **Lab.js** - Visual experiment builder
2. **Gorilla** - Alternative commercial platform
3. **JATOS** - Just Another Tool for Online Studies
4. **Pavlovia** - PsychoPy's web platform

### **Infrastructure Improvements**
1. HTTPS/SSL implementation
2. Authentication system
3. Automated backups
4. Monitoring dashboard
5. API gateway
6. Documentation portal

### **Integration Possibilities**
1. Single sign-on across platforms
2. Unified data export
3. Cross-platform experiment import/export
4. Centralized participant management
5. Integrated analysis pipeline

---
*Last Updated: December 15, 2024*
*Maintained by: Psychology Research Infrastructure Team*