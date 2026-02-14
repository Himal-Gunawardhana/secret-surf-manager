# User Guide - Secret Surf Operations Manager

## Table of Contents
1. [Getting Started](#getting-started)
2. [User Roles](#user-roles)
3. [Creating Requests](#creating-requests)
4. [Request Lifecycle](#request-lifecycle)
5. [Role-Specific Features](#role-specific-features)
6. [Analytics Dashboard](#analytics-dashboard)
7. [Tips & Best Practices](#tips--best-practices)

---

## Getting Started

### First Login

1. **Register an Account**
   - Open the app in your browser
   - Click "Don't have an account? Register"
   - Fill in your details:
     - Full Name
     - Email
     - Password (minimum 6 characters)
     - Select your Role (User, Manager, Chief, Director)
     - Optional: Phone and Department
   - Click "Register"

2. **After Registration**
   - You'll be automatically logged in
   - You'll see the Home Screen with:
     - Requests tab (active by default)
     - Analytics tab
     - Notifications tab
     - Profile tab

---

## User Roles

### 👤 User Level
**What you can do:**
- Submit suggestions, concerns, and issues
- View all your submitted requests
- Add comments to your requests
- Track request status and progress
- View analytics for your submissions

**What you cannot do:**
- Approve or reject requests
- Access other users' requests
- Change request status

**Time Limits:** None (you can submit anytime)

---

### 👔 Manager Level
**What you can do:**
- Everything a User can do, PLUS:
- View all requests in the system
- Approve or reject requests (limited authority)
- Submit suggestions to Chief level
- Add notes when approving/rejecting

**What you cannot do:**
- Escalate to Director level (only Chiefs can)
- View Chief/Director decision-making process

**Time Limits:** None specified

---

### 🎖️ Chief Level
**What you can do:**
- Everything a Manager can do, PLUS:
- Review complex operational issues
- Make business risk decisions
- Research and provide optimal solutions
- Resolve requests independently
- Escalate critical issues to Directors (with justification)
- Manage complete request lifecycle

**Key Responsibility:**
- You have **1 WEEK** to research and resolve issues
- You should escalate to Directors only when absolutely necessary
- You must provide a reason when escalating

**Time Limits:** 7 days to resolve or escalate

---

### 👑 Director Level
**What you can do:**
- View ALL operations and decisions
- Review escalated requests from Chiefs
- Approve or reject escalated items
- Monitor business performance
- Access comprehensive analytics dashboard
- See complete decision history

**Key Responsibility:**
- You have **3 DAYS** to respond to escalated requests
- Your decisions are final
- Monitor overall operational health

**Time Limits:** 3 days to respond to escalations

---

## Creating Requests

### Step-by-Step

1. **Click the "New Request" Button**
   - Located at the bottom right (floating action button)
   - Only visible on the Requests tab

2. **Fill in the Form**
   
   **Title** (Required)
   - Brief, clear description
   - Example: "Need approval for new supplier contract"
   
   **Description** (Required)
   - Detailed explanation
   - Include all relevant information
   - Be specific about what you need
   
   **Type** (Required)
   - **Suggestion**: Ideas for improvement
   - **Concern**: Issues that need attention
   - **Issue**: Problems requiring resolution
   - **Decision Required**: Needs managerial decision
   - **Escalation**: Critical matters for higher level
   
   **Priority** (Required)
   - **Low**: Can wait, not urgent
   - **Medium**: Normal priority (default)
   - **High**: Needs attention soon
   - **Critical**: Urgent, immediate action required

3. **Submit**
   - Click "Submit Request"
   - You'll see a confirmation message
   - Request appears in your list immediately

---

## Request Lifecycle

### Status Flow

```
PENDING
   ↓
UNDER REVIEW (Manager/Chief reviews)
   ↓
┌──────────────┬──────────────┐
│ APPROVED     │ ESCALATED    │ REJECTED
│ (Minor)      │ (to Chief/   │
│              │  Director)   │
└──────────────┴──────────────┘
   ↓              ↓
RESOLVED      DIRECTOR
              DECISION
```

### Status Meanings

| Status | Description | Who Can Set |
|--------|-------------|-------------|
| **Pending** | Just submitted, awaiting review | System (automatic) |
| **Under Review** | Being evaluated | Manager/Chief |
| **Manager Approved** | Manager has approved | Manager |
| **Manager Rejected** | Manager has rejected | Manager |
| **Chief Reviewing** | Chief is researching | Chief |
| **Chief Resolved** | Chief has resolved | Chief |
| **Escalated to Director** | Sent to Director level | Chief |
| **Director Approved** | Director has approved | Director |
| **Director Rejected** | Director has rejected | Director |
| **Closed** | Request completed | System |

---

## Role-Specific Features

### For Users

**Dashboard View:**
- See only YOUR requests
- Quick stats: Total, Pending, In Progress, Closed

**Actions Available:**
- ✅ Create new requests
- ✅ View request details
- ✅ Add comments
- ✅ Check status updates
- ❌ Cannot change status
- ❌ Cannot approve/reject

**Tips:**
- Be clear and detailed in descriptions
- Choose appropriate priority
- Add comments for clarifications
- Check analytics to see your request patterns

---

### For Managers

**Dashboard View:**
- See ALL requests in the system
- Filter by status
- Search by keyword

**Actions Available:**
- ✅ All User actions
- ✅ Approve requests (limited scope)
- ✅ Reject requests with reasons
- ✅ Review team submissions

**How to Approve/Reject:**
1. Click on a request
2. Click the three-dot menu (⋮) in top right
3. Select "Approve" or "Reject"
4. Optionally add a note
5. Confirm action

**Tips:**
- Add notes explaining your decisions
- Respond quickly to keep workflow moving
- Escalate complex issues to Chiefs

---

### For Chiefs

**Dashboard View:**
- See ALL requests
- Focus on escalated and complex items
- Track your 1-week deadline

**Actions Available:**
- ✅ All Manager actions
- ✅ Start reviewing complex issues
- ✅ Resolve requests independently
- ✅ Escalate to Directors (with reason)

**How to Escalate:**
1. Click on a request
2. Click three-dot menu (⋮)
3. Select "Escalate to Director"
4. **IMPORTANT:** Provide detailed reason
5. Confirm escalation

**Escalation Guidelines:**
- Only escalate when truly necessary
- Provide thorough research in your reason
- Include recommendations for Director
- Explain why you couldn't resolve it

**Tips:**
- You have 7 days to research and decide
- Try to resolve without escalating
- Document your research in comments
- Chiefs are the problem-solvers!

---

### For Directors

**Dashboard View:**
- See ALL operations
- Focus on escalated items
- Monitor overdue requests
- Comprehensive analytics

**Actions Available:**
- ✅ Approve escalated requests
- ✅ Reject escalated requests
- ✅ View complete history
- ✅ Access full analytics
- ✅ Monitor business performance

**How to Respond:**
1. Review escalation reason from Chief
2. Check request history
3. Click three-dot menu (⋮)
4. Select "Approve" or "Reject"
5. Add decision notes
6. Confirm

**Tips:**
- You have 3 days to respond
- Your decision is FINAL
- Review Chief's research carefully
- Use analytics to see patterns
- Monitor team performance

---

## Analytics Dashboard

### Available Metrics

**Request Statistics:**
- Total Requests
- Pending Count
- In Progress Count
- Closed Count
- Overdue Count (⚠️ if any)

**Visual Charts:**
- **Pie Chart**: Status distribution
  - See breakdown of Pending/In Progress/Closed
  - Percentages for each category

**Overdue Warnings:**
- Red alert cards for overdue items
- Shows count and urgency

### How to Use Analytics

**For Users:**
- Track your submission patterns
- See resolution rates
- Monitor response times

**For Managers:**
- Identify bottlenecks
- See pending workload
- Track team performance

**For Chiefs:**
- Monitor research time
- Track escalation rates
- Identify recurring issues

**For Directors:**
- Overall business health
- Response time metrics
- Decision impact analysis

---

## Tips & Best Practices

### Writing Good Requests

✅ **DO:**
- Use clear, concise titles
- Provide detailed descriptions
- Choose correct priority level
- Include relevant context
- Add supporting information
- Update via comments if situation changes

❌ **DON'T:**
- Use vague titles like "Need help"
- Submit duplicate requests
- Mark everything as "Critical"
- Forget to check status updates

---

### Communication Best Practices

**Adding Comments:**
- Click on a request
- Scroll to bottom
- Type your comment
- Click send icon

**When to Comment:**
- To provide additional information
- To answer questions
- To update on progress
- To clarify requirements

**Comment Etiquette:**
- Be professional
- Be concise
- Be constructive
- Tag updates clearly

---

### Time Management

**For Chiefs:**
- Start reviewing immediately
- Don't wait until day 6
- Document progress in comments
- Escalate early if needed

**For Directors:**
- Check escalations daily
- Respond within 3 days
- Prioritize by urgency
- Provide clear decisions

**For Everyone:**
- Check notifications regularly
- Respond to comments promptly
- Monitor overdue items
- Keep requests updated

---

### Common Workflows

**Simple Approval Flow:**
```
User submits → Manager reviews → Manager approves → Closed
Time: Usually 1-2 days
```

**Standard Resolution:**
```
User submits → Manager escalates → Chief reviews → Chief resolves → Closed
Time: Up to 7 days
```

**Full Escalation:**
```
User submits → Manager escalates → Chief researches → 
Chief escalates with reason → Director decides → Closed
Time: Up to 10 days (7 for Chief + 3 for Director)
```

---

## Keyboard Shortcuts & Tips

**Navigation:**
- Use bottom tabs to switch views
- Pull down to refresh
- Tap cards to see details

**Filtering:**
- Use search bar for quick find
- Apply status filters
- Clear filters to see all

**Profile Management:**
- Click Profile tab
- View your information
- Access settings (coming soon)
- Logout when done

---

## Troubleshooting

**Can't create request:**
- Check all required fields are filled
- Verify you're logged in
- Refresh the page

**Don't see updates:**
- Pull down to refresh
- Check your internet connection
- Try logging out and back in

**Status not changing:**
- Verify you have permission for that action
- Check if request is already closed
- Contact system administrator

---

## Need Help?

**For Technical Issues:**
- Contact your IT team
- Check Firebase connection
- Review browser console

**For Process Questions:**
- Ask your supervisor
- Review role permissions above
- Check request workflow

**For Training:**
- Review this guide
- Practice with test requests
- Observe experienced users

---

**Happy Managing! 🏄‍♂️**

*Secret Surf Operations Manager - Making waves in operational efficiency!*
