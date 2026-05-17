import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["group", "member"]

  loadMembers() {
    const groupId = this.groupTarget.value
    const memberSelect = this.memberTarget

    if (!groupId) {
      memberSelect.innerHTML = '<option value="">First select a group</option>'
      return
    }

    memberSelect.disabled = true
    memberSelect.innerHTML = '<option value="">Loading...</option>'

    fetch(`/groups/${groupId}/members.json`)
      .then(r => r.json())
      .then(members => {
        memberSelect.disabled = false
        memberSelect.innerHTML = ''
        if (members.length === 0) {
          memberSelect.innerHTML = '<option value="">No members</option>'
        } else {
          memberSelect.innerHTML = '<option value="">Select a member</option>'
          members.forEach(m => {
            const option = document.createElement('option')
            option.value = m.id
            option.textContent = m.name
            memberSelect.appendChild(option)
          })
        }
      })
  }
}