import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="passenger-form"
export default class extends Controller {
  static targets = ["passengerContainer"]
  connect() {
    
  }

  appendPassenger() {
  
    if (this.passengerContainerTarget.children.length == 1) {
      this.passengerContainerTarget.children[0].querySelector('button').removeAttribute('disabled')
    }

    const newPassengerInputs = document.createElement("div")
    newPassengerInputs.setAttribute('bis_skin_checked', 1)
    newPassengerInputs.setAttribute('style', 'text-align: center')
    newPassengerInputs.setAttribute('data-passenger-index', this.newPassengerIndex)
    newPassengerInputs.innerHTML = `<h3>Passenger ${this.newPassengerIndex + 1}</h3>
                                    <div bis_skin_checked="1">
                                      <label for="booking_passengers_attributes_${this.newPassengerIndex}_email">Email</label>
                                      <input type="text" name="booking[passengers_attributes][${this.newPassengerIndex}][email]"
                                                         id="booking_passengers_attributes_${this.newPassengerIndex}_email"
                                                         required="required"
                                      >
                                    </div>
                                    <div bis_skin_checked="1">
                                      <label for="booking_passengers_attributes_${this.newPassengerIndex}_name">Name</label>
                                      <input type="text" name="booking[passengers_attributes][${this.newPassengerIndex}][name]" 
                                                         id="booking_passengers_attributes_${this.newPassengerIndex}_name" 
                                                         required="required"
                                      >
                                    </div>
                                    <button name="button" type="button" data-action="click->passenger-form#removePassenger">Remove this Passenger</button>`
    this.passengerContainerTarget.appendChild(newPassengerInputs)
  }

  removePassenger(event) {
    const topParent = event.currentTarget.parentNode.parentNode
  
    event.currentTarget.parentNode.remove()
    this.renumberPassengers()
    

    if (topParent.children.length == 1) {
      topParent.children[0].querySelector('button').setAttribute('disabled', 'true')
    }
  }

  renumberPassengers() {
    for (const [index, passenger] of Array.from(this.passengerContainerTarget.children).entries()) {
      if (passenger.getAttribute('data-passenger-index') != index) {

        passenger.setAttribute('data-passenger-index', index)
        passenger.firstElementChild.textContent = `Passenger ${index + 1}`
        
        for (const div of passenger.querySelectorAll('div')) {
          div.querySelectorAll('label, input').forEach((el) => {
            if (el.hasAttribute("for")) {
              el.setAttribute("for", el.getAttribute("for").replace(/\d+/, index));
            }
            if (el.hasAttribute("id")) {
              el.setAttribute("id", el.getAttribute("id").replace(/\d+/, index));
            }
            if (el.hasAttribute("name")) {
              el.setAttribute("name", el.getAttribute("name").replace(/\d+/, index));
            }
          })
        }
      }

    }
  }


  get newPassengerIndex() {
    return Number(this.passengerContainerTarget.lastElementChild.getAttribute('data-passenger-index')) + 1
  }


}