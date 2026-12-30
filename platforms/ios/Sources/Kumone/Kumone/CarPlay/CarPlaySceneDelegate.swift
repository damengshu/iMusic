import CarPlay
import UIKit

final class CarPlaySceneDelegate: UIResponder, CPTemplateApplicationSceneDelegate {

    private var interfaceController: CPInterfaceController?

    func templateApplicationScene(_ scene: CPTemplateApplicationScene,
                                  didConnect interfaceController: CPInterfaceController,
                                  to window: CPWindow) {

        self.interfaceController = interfaceController

        let root = CarPlayTemplates.createSongListTemplate()
        interfaceController.setRootTemplate(root, animated: true)

        // 加载 Now Playing
        interfaceController.setLeadingNavigationBarButtons([
            CPBarButton(type: .text, text: "正在播放", handler: { [weak self] _ in
                guard let self = self else { return }
                self.interfaceController?.pushTemplate(CPNowPlayingTemplate.shared, animated: true)
            })
        ])
    }

    func templateApplicationScene(_ scene: CPTemplateApplicationScene,
                                  didDisconnect interfaceController: CPInterfaceController,
                                  from window: CPWindow) {
        self.interfaceController = nil
    }
}
