import Foundation

final class ClubStore {
    static let shared = ClubStore()

    let clubs: [Club] = [
        Club(name: "Driver", typicalCarry: 245, category: "Woods", notes: "Tee shots, prioritize center contact."),
        Club(name: "3 Wood", typicalCarry: 225, category: "Woods", notes: "Good off the tee on tight holes."),
        Club(name: "5 Wood", typicalCarry: 210, category: "Woods", notes: "Easier launch than long irons."),
        Club(name: "4 Iron", typicalCarry: 195, category: "Irons", notes: "Good for low runners and wind."),
        Club(name: "5 Iron", typicalCarry: 185, category: "Irons", notes: "Solid strike, ball-first contact."),
        Club(name: "6 Iron", typicalCarry: 175, category: "Irons", notes: "Reliable mid-iron yardage."),
        Club(name: "7 Iron", typicalCarry: 165, category: "Irons", notes: "Dial in distance control."),
        Club(name: "8 Iron", typicalCarry: 155, category: "Irons", notes: "Smooth tempo, predictable flight."),
        Club(name: "9 Iron", typicalCarry: 145, category: "Irons", notes: "Scoring club."),
        Club(name: "Pitching Wedge", typicalCarry: 130, category: "Wedges", notes: "Crisp contact and spin."),
        Club(name: "Sand Wedge", typicalCarry: 105, category: "Wedges", notes: "Bunkers + short approaches."),
        Club(name: "Lob Wedge", typicalCarry: 85, category: "Wedges", notes: "High soft shots; commit.")
    ]
}
