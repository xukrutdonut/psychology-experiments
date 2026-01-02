# Psychology Experiments Platform Collection

## 🐳 Inicio Rápido con Docker

```bash
# Iniciar todas las aplicaciones
./start.sh

# Acceder al portal web
http://localhost
```

**Documentación completa:** [DOCKER_SETUP.md](DOCKER_SETUP.md)

## 📁 Directory Structure
```
psychology-experiments/
├── docker-compose.yml   # 🐳 Configuración Docker principal
├── start.sh            # Script de inicio rápido
├── nginx/              # Portal web y proxy inverso
├── tatool-web/         # Complete experiment platform with database
├── jsPsych/            # JavaScript-based experiment framework
├── pebl/               # Psychology Experiment Building Language
└── OpenSesame/         # Visual experiment builder
```

## 🎯 Available Systems

### 🌐 **Portal Web Principal**
- **URL**: http://localhost
- **Descripción**: Portal unificado de acceso a todas las aplicaciones
- **Tecnología**: Nginx + Proxy Inverso

### 1. **Tatool Web** 
- **URL**: http://localhost/tatool
- **Puerto directo**: 3003
- **Status**: ✅ Dockerizado
- **Type**: Complete web-based platform
- **Language**: JavaScript/Node.js
- **Database**: MongoDB (port 27017)

### 2. **jsPsych**
- **URL**: http://localhost/jspsych
- **Puerto directo**: 3004
- **Status**: ✅ Dockerizado
- **Type**: JavaScript framework
- **Language**: JavaScript/HTML/CSS
- **Database**: Not included (flexible)

### 3. **PEBL (Psychology Experiment Building Language)**
- **URL**: http://localhost:3005
- **Status**: ✅ Running 
- **Type**: Source code browser
- **Language**: C++ (source viewing)
- **Database**: File-based

### 4. **OpenSesame** *(Downloading)*
- **URL**: TBD
- **Status**: 📥 Downloading
- **Type**: Visual experiment builder
- **Language**: Python
- **Database**: Various formats

## 🔍 System Comparison

| Feature | Tatool Web | jsPsych | PEBL | OpenSesame |
|---------|------------|---------|------|------------|
| **Web-based** | ✅ Full | ✅ Full | ❌ Desktop | 🟡 Partial |
| **Ease of Use** | 🟢 High | 🟡 Medium | 🔴 Advanced | 🟢 High |
| **Learning Curve** | 🟢 Low | 🟡 Medium | 🔴 High | 🟢 Low |
| **Customization** | 🟡 Medium | 🟢 High | 🟢 High | 🟡 Medium |
| **Community** | 🟡 Small | 🟢 Large | 🟡 Medium | 🟢 Large |
| **Documentation** | 🟡 Good | 🟢 Excellent | 🟡 Good | 🟢 Excellent |
| **Online Data Collection** | ✅ | ✅ | ❌ | 🟡 |
| **Real-time Collaboration** | ✅ | ❌ | ❌ | ❌ |
| **Built-in Analytics** | ✅ | ❌ | ❌ | 🟡 |
| **Visual Editor** | ✅ | ❌ | ❌ | ✅ |
| **Code Required** | 🟡 Minimal | 🟢 Yes | 🟢 Yes | ❌ None |

## 🎓 Academic References

### Primary Research
- **PMID: 32344671** - "Software packages for online behavioural experiments"
- Comprehensive review of web-based psychology experiment tools
- Evaluates effectiveness, usability, and research applications

### Platform-Specific Research
- **Tatool**: Originally Java-based, now web-modernized
- **jsPsych**: Most cited web experiment framework (1000+ papers)
- **PEBL**: Established desktop solution, extensive test battery
- **OpenSesame**: Visual programming paradigm, 500+ citations

## 💡 Recommendations by Use Case

### 🔰 **Beginners**
1. **Tatool Web** - Complete solution with GUI
2. **OpenSesame** - Visual drag-and-drop interface

### 👨‍💻 **Programmers**
1. **jsPsych** - Maximum flexibility and control
2. **PEBL** - Desktop applications and precise timing

### 🌐 **Online Studies**
1. **jsPsych** - Industry standard for web experiments
2. **Tatool Web** - Built-in participant management

### 🏫 **Academic Research**
1. **jsPsych** - Highest citation rate and community
2. **OpenSesame** - Established academic tool

## 🚀 Quick Start Guide

### Tatool Web
```bash
# Already running at http://localhost:3003
# Login and create experiments through web interface
# Data automatically stored in MongoDB
```

### jsPsych
```bash
# Building... will be available at http://localhost:3004
# Browse examples and documentation
# Create experiments with JavaScript
```

### PEBL
```bash
# View at http://localhost:3005
# Browse source code and examples
# For full functionality, install desktop version
```

## 📊 Feature Matrix

| Capability | Tatool | jsPsych | PEBL | OpenSesame |
|------------|--------|---------|------|------------|
| Reaction Time | ✅ | ✅ | ✅ | ✅ |
| Survey Tools | ✅ | 🟡 Plugin | ❌ | ✅ |
| Eye Tracking | ❌ | 🟡 Plugin | ✅ | ✅ |
| Audio/Video | ✅ | ✅ | ✅ | ✅ |
| Mobile Support | ✅ | ✅ | ❌ | 🟡 |
| Offline Mode | ❌ | 🟡 | ✅ | ✅ |
| Data Export | ✅ CSV/JSON | ✅ JSON | ✅ Text | ✅ Multiple |
| Randomization | ✅ | ✅ | ✅ | ✅ |
| Counterbalancing | ✅ | ✅ | ✅ | ✅ |

## 🔧 Technical Details

### Port Assignments
- **3003**: Tatool Web + MongoDB (27017)
- **3004**: jsPsych Examples
- **3005**: PEBL Documentation
- **3006**: OpenSesame (planned)

### System Requirements
- **Docker**: All platforms containerized
- **Browser**: Modern web browser (Chrome, Firefox, Safari)
- **Network**: Internet connection for initial setup
- **Storage**: ~2GB for all platforms

## 📚 Additional Resources

### Official Websites
- **Tatool**: https://www.tatool-web.com
- **jsPsych**: https://www.jspsych.org
- **PEBL**: http://pebl.sourceforge.net
- **OpenSesame**: https://osdoc.cogsci.nl

### Alternative Platforms
- **PsyToolkit**: https://www.psytoolkit.org (online only)
- **Lab.js**: https://lab.js.org (browser-based builder)
- **PsychoPy**: https://www.psychopy.org (Python with web export)
- **Cognition.run**: https://cognition.run (commercial)

---
*Updated: December 15, 2024*
*Collection maintained for research and educational purposes*