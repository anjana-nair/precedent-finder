# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

LegalDocument.create([
  {
    title: "Indian Penal Code, Section 302",
    content: "Punishment for murder. Whoever commits murder shall be punished with death, or imprisonment for life, and shall also be liable to fine.",
    section: "302",
    category: "statute"
  },
  {
    title: "Indian Penal Code, Section 307",
    content: "Attempt to murder. Whoever does any act with such intention or knowledge, and under such circumstances that, if he by that act caused death, he would be guilty of qatl-i-amd, shall be punished with imprisonment for life, or imprisonment of either description for a term which may extend to ten years, and shall also be liable to fine.",
    section: "307",
    category: "statute"
  },
  {
    title: "Bharatiya Nyaya Sanhita, Section 103",
    content: "Whoever causes death by doing an act with the intention of causing death, or with the intention of causing such bodily injury as is likely to cause death, or with the knowledge that he is likely by such act to cause death, commits the offence of murder.",
    section: "103",
    category: "statute"
  },
  {
    title: "Case: State of Maharashtra v. Salman Khan",
    content: "This case discusses Section 302 IPC in the context of hit and run cases. The Supreme Court held that rash and negligent driving can amount to culpable homicide.",
    section: "302",
    category: "case"
  },
  {
    title: "Case: Bachan Singh v. State of Punjab",
    content: "This landmark case on the death penalty under Section 302 IPC. The Supreme Court laid down rarest of rare cases doctrine for awarding death penalty.",
    section: "302",
    category: "case"
  },
  {
    title: "Constitution of India, Article 21",
    content: "No person shall be deprived of his life or personal liberty except according to procedure established by law.",
    section: "Article 21",
    category: "statute"
  },
  {
    title: "Case: Maneka Gandhi v. Union of India",
    content: "Expanded the scope of Article 21 to include right to live with dignity, right to privacy, etc.",
    section: "Article 21",
    category: "case"
  }
])
