# Producer Service Web Interface

The producer service now includes a modern web interface that provides easy access to both the web forms and REST API documentation.

## 🚀 Getting Started

1. **Start the services:**

   ```bash
   make up
   ```

2. **Access the web interface:**

   - **Home Page**: <http://localhost:8080>
   - **Publish Form**: <http://localhost:8080/publish-form>
   - **API Documentation**: <http://localhost:8080/swagger-ui.html>
   - **Health Check**: <http://localhost:8080/actuator/health>

## 🌐 Web Interface Features

### Home Page (`/`)

- **Modern, responsive design** with gradient background
- **Quick action buttons** for publishing messages and viewing API docs
- **Feature overview** explaining the service capabilities
- **System status** with health check links

### Publish Form (`/publish-form`)

- **Interactive form** to publish messages to ActiveMQ
- **Input validation** (1-100 messages)
- **Real-time feedback** with success/error messages
- **Async form submission** with loading states
- **Responsive design** for mobile and desktop

### REST API (`/api/*`)

- **Full REST API** for programmatic access
- **OpenAPI documentation** with Swagger UI
- **Health endpoints** via Spring Boot Actuator
- **JSON responses** for integration

## 🎨 Design Features

- **Modern UI/UX** with smooth animations and hover effects
- **Responsive design** that works on all device sizes
- **Accessible** with proper labels and keyboard navigation
- **Professional styling** with consistent color scheme
- **Interactive elements** with visual feedback

## 🔧 Technical Implementation

### Dependencies Added

- `spring-boot-starter-thymeleaf` for HTML templating
- Modern CSS with flexbox and grid layouts
- Vanilla JavaScript for form handling

### Controllers

- `WebController` - Handles web page requests
- `PublishController` - Handles REST API requests
- Both use the same `MessagePublishingService`

### Templates

- `home.html` - Landing page with navigation
- `publish-form.html` - Message publishing form
- Thymeleaf integration for dynamic content

## 📱 Usage Examples

### Via Web Interface

1. Navigate to <http://localhost:8080>
2. Click "Publish Messages" button
3. Enter the number of messages (1-100)
4. Click "Publish Messages"
5. View the result message

### Via REST API

```bash
# Publish 5 messages
curl -X POST "http://localhost:8080/api/publish?count=5"

# Response: {"queued": 5, "queue": "work.queue"}
```

### Via Makefile

```bash
# Publish 10 messages
make pub N=10

# Scale workers
make scale WORKERS=5
```

## 🔍 Monitoring

- **ActiveMQ Admin Console**: <http://localhost:8161> (admin/admin)
- **Elasticsearch**: <http://localhost:9200>
- **Kibana**: <http://localhost:5601>
- **Logstash**: <http://localhost:9600>

## 🚀 Benefits

1. **User-Friendly**: Non-technical users can easily publish messages
2. **Developer Experience**: REST API with full documentation
3. **Visual Feedback**: Clear success/error messages
4. **Professional Look**: Modern, polished interface
5. **Easy Navigation**: Clear paths between different interfaces

The web interface makes the producer service much more accessible while maintaining all the power of the REST API for programmatic use.
