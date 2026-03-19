//
//  InfoPredictionVC.swift
//  Grintafy
//
//  Created by admin on 29/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class InfoPredictionVC: UIViewController {

    @IBOutlet weak var viewBg: UIView!
    @IBOutlet weak var textViewInfo: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3, execute: {[self] in
            viewBg.backgroundColor = UIColor.black.withAlphaComponent(0.75)
        })
        
        viewBg.addTapGesture { tap in
            self.dismiss(animated: true)
        }
        textViewInfo.font = UIFont(name: "CircularStd-Medium", size: 16)
        if L102Language.isRTL{
            textViewInfo?.textAlignment = .right
            textViewInfo?.text = """
1. يتم فتح كل جولة مباشرة بعد انتهاء الجولة السابقة.\n
2. يقدم اللاعب توقعاته لكل مباراة في الجولة. يُسمح بالتعديل حتى بداية المباراة المحددة.\n
3. يحصل اللاعب على 200 جي كوينز عند توقع نتيجة المباراة بشكل صحيح (فوز، تعادل أو خسارة).\n
4. يحصل اللاعب على 500 جي كوينز عند توقع النتيجة الصحيحة للمباراة (أهداف الفريقين بشكل صحيح).\n
5. في حال توقع النتيجة الصحيحة، تكون المكافأة 500 جي كوينز فقط (وليس 200 + 500).\n
6. التوقعات غير الصحيحة لا تمنح أي جي كوينز (0 جي كوينز).\n
7. تُمنح النقاط بعد ساعتين من بدء المباراة.\n
8. يتم تحديث لوائح المتصدرين للجولات والمواسم يومياً عند الساعة 12:00 صباحاً.\n
9. تم تصميم نظام النقاط ليكون بسيطًا، واضحًا، وجذابًا لجميع اللاعبين.\n
ملاحظة: الجي كوينز للاستخدام داخل التطبيق فقط وليس لها أي قيمة نقدية.
""".localized
        }else if L102Language.isSpanish{
            textViewInfo?.text = """
1. Cada ronda se abre tan pronto como finaliza la ronda anterior.

2. Los jugadores envían un marcador para cada partido de la ronda. Se permiten ediciones hasta el inicio del partido correspondiente.

3. Los jugadores ganarán 200 G Coins por predecir correctamente el resultado de un partido (victoria, empate o derrota).

4. Los jugadores ganarán 500 G Coins por predecir correctamente el marcador exacto de un partido (goles de ambos equipos).

5. Si se predice correctamente el marcador exacto, la recompensa será de 500 G Coins únicamente (no 200 + 500).

6. Las predicciones incorrectas resultarán en 0 G Coins.

7. Los puntos se otorgan 2 horas después del inicio del partido.

8. Las clasificaciones de rondas y temporadas se actualizan cada día a las 12:00 AM.

9. El sistema de puntuación está diseñado para ser simple, claro y atractivo para todos los jugadores.

Nota: Los G Coins son solo para uso dentro de la aplicación y no tienen valor monetario.
""".localized
        }
        else{
            textViewInfo?.text = """
1. Players submit a score for every match in the round. Edits are allowed until the specific match kickoff.

2. Players will earn 200 G Coins for correctly predicting the outcome of a match (win, draw, or loss).

3. Players will earn 500 G Coins for correctly predicting the exact score of a match (both team goals).

4. If the exact score is predicted correctly, the reward is 500 G Coins only (not 200 + 500).

5. Incorrect predictions will result in 0 G Coins.

6. Points are awarded 2 hours after the match starts.

7. Leaderboards are updated for Rounds and Seasons daily at 12:00 AM.

8. The scoring system is designed to be simple, clear, and engaging for all players.

Note: G Coins are for in-app use only and have no cash value.
""".localized
        }
    }

    @IBAction func crossClicked(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
}
