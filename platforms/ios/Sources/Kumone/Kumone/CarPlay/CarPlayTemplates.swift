import CarPlay
import Foundation

enum CarPlayTemplates {

    static func createSongListTemplate() -> CPListTemplate {

        let songs = Library.shared.songs   // ← iMusic 的歌曲列表

        let items = songs.map { song in
            CPListItem(text: song.title,
                       detailText: song.artist) { _, completion in

                Player.shared.play(song)   // ← iMusic 的播放器
                completion()
            }
        }

        let section = CPListSection(items: items)
        let template = CPListTemplate(title: "iMusic", sections: [section])

        template.tabImage = UIImage(systemName: "music.note.list")
        return template
    }
}
