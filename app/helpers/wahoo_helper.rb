module WahooHelper

  ROMANIAN_DAYS = %w[
    Duminică
    Luni
    Marți
    Miercuri
    Joi
    Vineri
    Sâmbătă
  ].freeze

  ROMANIAN_MONTHS = {
    1 => "ianuarie",
    2 => "februarie",
    3 => "martie",
    4 => "aprilie",
    5 => "mai",
    6 => "iunie",
    7 => "iulie",
    8 => "august",
    9 => "septembrie",
    10 => "octombrie",
    11 => "noiembrie",
    12 => "decembrie"
  }.freeze
  # Vârsta din data nașterii (Wahoo trimite `birth` ca Date).
  def wahoo_age(birth)
    return nil if birth.blank?

    d     = birth.to_date
    today = Date.current
    age   = today.year - d.year
    age  -= 1 if today.strftime("%m%d") < d.strftime("%m%d")
    age
  end

  def wahoo_height_label(height)
    return "—" if height.blank?

    format("%.2f m", height.to_f)
  end

  def wahoo_weight_label(weight)
    return "—" if weight.blank?

    "#{weight.to_f.round(1)} kg"
  end

  GENDER_LABELS_RO = {
    0 => "Masculin",
    1 => "Feminin",
    2 => "Altul",
    3 => "Nespecificat"
  }.freeze

  def wahoo_gender_label(gender)
    GENDER_LABELS_RO[gender] || "—"
  end

  # Data unui workout, în română (ex: "Sâmbătă, 13 decembrie").
  def wahoo_workout_date(workout)
    t = workout.starts || workout.created_at
    return "—" if t.blank?

    t = t.to_time
    "#{ROMANIAN_DAYS[t.wday]}, #{t.day} #{ROMANIAN_MONTHS[t.month]}"
  end
end
