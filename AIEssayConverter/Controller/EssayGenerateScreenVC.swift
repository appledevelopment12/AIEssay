import UIKit

final class EssayGenerateScreenVC: UIViewController, UITableViewDelegate, UITableViewDataSource, UIGestureRecognizerDelegate {

    @IBOutlet weak var essayTypeBtn: UIButton!
    @IBOutlet weak var essayToneBtn: UIButton!
    @IBOutlet weak var essayLanguageBtn: UIButton!
    @IBOutlet weak var essayLenthBtn: UIButton!
    @IBOutlet weak var essayTypeLabel: UILabel!
    @IBOutlet weak var essayToneLabel: UILabel!
    @IBOutlet weak var essayLanguageLabel: UILabel!
    @IBOutlet weak var essayLenthLabel: UILabel!
    @IBOutlet weak var textView: UITextView!
    private var selectedEssayType     = "Formal"
    private var selectedEssayTone     = "Academic"
    private var selectedEssayLanguage = "English"
    private var selectedEssayLength   = "250 words"
    private var overlayView: UIView?
    private var dropdownTable: UITableView?
    private var dropdownOptions: [String] = []
    private var selectedOption: String?
    private var currentFieldTag: Int = 0
    var selectedTemplate = ""
   // var title = ""
    

    override func viewDidLoad() {
        super.viewDidLoad()

          self.navigationController?.isNavigationBarHidden = false
        //  self.navigationController?.navigationBar.isHidden = false

        
        // Set initial UI from defaults
        essayTypeBtn.setTitle(selectedEssayType, for: .normal)
        essayToneBtn.setTitle(selectedEssayTone, for: .normal)
        essayLanguageBtn.setTitle(selectedEssayLanguage, for: .normal)
        essayLenthBtn.setTitle(selectedEssayLength, for: .normal)

        essayTypeLabel.text     = selectedEssayType
        essayToneLabel.text     = selectedEssayTone
        essayLanguageLabel.text = selectedEssayLanguage
        essayLenthLabel.text    = selectedEssayLength
        textView.text = "Write essay on "
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.navigationController?.setNavigationBarHidden(false, animated: false)
    }

    @IBAction func backActionBtn(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }
    @IBAction func essayGenerateActionBtn(_ sender: UIButton) {
        showLoader()
        let enteredTitle = textView.text ?? ""
        
        let api = EssayAPI()
        api.generateEssay(
            topic: enteredTitle,
            selectedEssayLanguage: selectedEssayLanguage,
            selectedEssayTone: selectedEssayTone,
            selectedEssayType: selectedEssayType,
            selectedEssayLength: selectedEssayLength
        ) { essay in
            self.stopLoader()
            if let essay = essay {
                DispatchQueue.main.async {
                    self.textView.text = essay
                    self.saveData(title: enteredTitle, content: essay, date: Date())
                }
            }
        }
    }

    func saveData(title: String, content: String, date: Date) {
        let essay = EssayGenerateModel(context: CoreDataManager.shared.context)
        essay.title = title
        essay.content = content
        essay.date = date   // ✅ Direct Date assign करेंगे
        CoreDataManager.shared.saveContext()
    }



    func formattedDate() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a, dd/MM/yyyy"  // 4:30 PM, 21/05/2025
        return formatter.string(from: Date())
    }

    @IBAction func essayButtonTapped(_ sender: UIButton) {
        currentFieldTag = sender.tag

        switch sender.tag {
        case 1:
            showDropdown(anchorButton: sender,
                         options: ["Formal", "Argumentative", "Informal", "Narrative", "Descriptive", "Expository"],
                         currentSelection: selectedEssayType)
        case 2:
            showDropdown(anchorButton: sender,
                         options: ["Academic", "Professional", "Casual", "Creative"],
                         currentSelection: selectedEssayTone)
        case 3:
            showDropdown(anchorButton: sender,
                         options: ["English", "Spanish", "French", "German", "Hindi"],
                         currentSelection: selectedEssayLanguage)
        case 4:
            showDropdown(anchorButton: sender,
                         options: ["150 words", "250 words", "500 words", "1000 words"],
                         currentSelection: selectedEssayLength)
        default:
            break
        }
    }

    private func showDropdown(anchorButton: UIButton, options: [String], currentSelection: String?) {
        dismissDropdown()

        dropdownOptions = options
        selectedOption  = currentSelection ?? options.first
        let table = UITableView(frame: .zero, style: .plain)
        table.delegate = self
        table.dataSource = self
        table.rowHeight = 60
        table.separatorStyle = .none
        table.isScrollEnabled = false
        table.backgroundColor = .clear
        table.layer.cornerRadius = 12
        table.layer.masksToBounds = true

        // ---------- Position ----------
        let buttonFrame = anchorButton.superview?.convert(anchorButton.frame, to: view) ?? .zero
        let height = CGFloat(options.count) * table.rowHeight

        var yPosition = buttonFrame.maxY + 25   // default: below button
        if currentFieldTag == 3 || currentFieldTag == 4 {
            // ✅ Language (3) and Length (4) ke liye upar shift karo
            yPosition = buttonFrame.minY - height + 200
        }

        table.frame = CGRect(x: buttonFrame.minX,
                             y: yPosition,
                             width: buttonFrame.width,
                             height: height)

        // Overlay
        let overlay = UIView(frame: view.bounds)
        overlay.backgroundColor = UIColor.black.withAlphaComponent(0.12)
        overlay.addSubview(table)

        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissDropdownTap))
        tapGesture.cancelsTouchesInView = false
        tapGesture.delegate = self
        overlay.addGestureRecognizer(tapGesture)

        view.addSubview(overlay)

        overlayView = overlay
        dropdownTable = table

        // fade-in animation
        table.alpha = 0
        UIView.animate(withDuration: 0.15) { table.alpha = 1 }
    }



    @objc private func dismissDropdownTap() {
        dismissDropdown()
    }

    private func dismissDropdown() {
        guard let overlay = overlayView else { return }
        UIView.animate(withDuration: 0.15, animations: { overlay.alpha = 0 }) { _ in
            overlay.removeFromSuperview()
        }
        overlayView = nil
        dropdownTable = nil
        dropdownOptions = []
        selectedOption = nil
        currentFieldTag = 0
    }

    // MARK: - UIGestureRecognizerDelegate
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        // ✅ Ignore taps inside the dropdown table
        if let table = dropdownTable, let touched = touch.view, touched.isDescendant(of: table) {
            return false
        }
        return true
    }

    // MARK: - UITableViewDataSource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        dropdownOptions.count
    }


    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let id = "dropdownCell"
        let cell = tableView.dequeueReusableCell(withIdentifier: id) ??
                   UITableViewCell(style: .default, reuseIdentifier: id)

        let option = dropdownOptions[indexPath.row]
        cell.selectionStyle = .none

        let bgViewTag = 999
        var wrapper = cell.contentView.viewWithTag(bgViewTag) as? UIView
        var checkImageView: UIImageView!
        var titleLabel: UILabel!

        if wrapper == nil {
            wrapper = UIView()
            wrapper!.tag = bgViewTag
            wrapper!.translatesAutoresizingMaskIntoConstraints = false
            wrapper!.layer.cornerRadius = 10
            wrapper!.layer.borderWidth = 1
            wrapper!.layer.borderColor = hexStringToUIColor(hex: "C7C0FD").cgColor
            wrapper!.backgroundColor = UIColor.white.withAlphaComponent(0.96)
            wrapper!.layer.shadowColor = hexStringToUIColor(hex: "C7C0FD").cgColor
            wrapper!.layer.shadowOpacity = 0.15
            wrapper!.layer.shadowOffset = CGSize(width: 0, height: 2)
            wrapper!.layer.shadowRadius = 4
            wrapper!.layer.masksToBounds = false

            cell.contentView.addSubview(wrapper!)

            // wrapper constraints
            NSLayoutConstraint.activate([
                wrapper!.topAnchor.constraint(equalTo: cell.contentView.topAnchor, constant: 8),
                wrapper!.bottomAnchor.constraint(equalTo: cell.contentView.bottomAnchor, constant: -8),
                wrapper!.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor, constant: 16),
                wrapper!.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor, constant: -16)
            ])

            // ✅ Checkbox
            checkImageView = UIImageView()
            checkImageView.tag = 1001
            checkImageView.contentMode = .scaleAspectFit
            checkImageView.translatesAutoresizingMaskIntoConstraints = false
            wrapper!.addSubview(checkImageView)

            // ✅ Label
            titleLabel = UILabel()
            titleLabel.tag = 1002
            titleLabel.font = UIFont.systemFont(ofSize: 16)
            titleLabel.textColor = .black
            titleLabel.translatesAutoresizingMaskIntoConstraints = false
            wrapper!.addSubview(titleLabel)

            // constraints
            NSLayoutConstraint.activate([
                checkImageView.leadingAnchor.constraint(equalTo: wrapper!.leadingAnchor, constant: 12),
                checkImageView.centerYAnchor.constraint(equalTo: wrapper!.centerYAnchor),
                checkImageView.widthAnchor.constraint(equalToConstant: 22),
                checkImageView.heightAnchor.constraint(equalToConstant: 22),

                titleLabel.leadingAnchor.constraint(equalTo: checkImageView.trailingAnchor, constant: 12),
                titleLabel.trailingAnchor.constraint(equalTo: wrapper!.trailingAnchor, constant: -12),
                titleLabel.centerYAnchor.constraint(equalTo: wrapper!.centerYAnchor)
            ])
        } else {
            checkImageView = wrapper!.viewWithTag(1001) as? UIImageView
            titleLabel     = wrapper!.viewWithTag(1002) as? UILabel
        }

        // ✅ Text set karo
        titleLabel.text = option

        // ✅ Checkbox state
        let icon = (option == selectedOption) ? "checkmark.circle.fill" : "circle"
        checkImageView.image = UIImage(systemName: icon)
        checkImageView.tintColor = (option == selectedOption) ? .systemBlue : .lightGray

        return cell
    }


    // MARK: - UITableViewDelegate
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selected = dropdownOptions[indexPath.row]
        selectedOption = selected

        // ✅ Update model + UI based on which field is open
        switch currentFieldTag {
        case 1:
            selectedEssayType = selected
            essayTypeBtn.setTitle(selected, for: .normal)
            essayTypeLabel.text = selected
        case 2:
            selectedEssayTone = selected
            essayToneBtn.setTitle(selected, for: .normal)
            essayToneLabel.text = selected
        case 3:
            selectedEssayLanguage = selected
            essayLanguageBtn.setTitle(selected, for: .normal)
            essayLanguageLabel.text = selected
        case 4:
            selectedEssayLength = selected
            essayLenthBtn.setTitle(selected, for: .normal)
            essayLenthLabel.text = selected
        default:
            break
        }

        tableView.reloadData()   // refresh checkmarks

        // Small delay so user sees the tick, then dismiss
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
            self.dismissDropdown()
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60 // yaha ap apne hisaab se height increase kar sakte ho
    }

}
