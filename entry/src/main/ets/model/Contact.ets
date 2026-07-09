// model/Contact.ets
export class Contact {
  id: number
  name: string
  phones: string[]
  remark: string
  address: string

  constructor(id: number, name: string, phones: string[], remark: string, address: string) {
    this.id = id
    this.name = name
    this.phones = phones
    this.remark = remark
    this.address = address
  }
}