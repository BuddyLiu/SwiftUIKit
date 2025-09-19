//
//  CGMComponentTableView.swift
//  SwiftUIKit
//
//  Created by LiuBo on 2025/5/5.
//

// CGMComponentTableView.swift
import SwiftUI
import UIKit
import MJRefresh

// MARK: - Section Wrapper
struct CGMSection<Item>: Identifiable {
    var id: String
    var items: [Item]
}

// MARK: - MJRefresh Configuration
struct MJRefreshConfig {
    var header: MJRefreshHeader = MJRefreshNormalHeader()
    var footer: MJRefreshFooter = MJRefreshAutoNormalFooter()
    var autoEndRefreshing: Bool = true
    var hasMoreData: Bool = true
}

// MARK: - Main Component
struct CGMComponentTableView<Item: Identifiable, Cell: View, Header: View, Footer: View>: UIViewRepresentable {
    // 配置项
    var style: UITableView.Style = .plain
    
    // MARK: - Data
    var sections: [CGMSection<Item>]

    // MARK: - Views
    var cellBuilder: (Item) -> Cell
    var headerBuilder: ((CGMSection<Item>, Int) -> Header)?
    var footerBuilder: ((CGMSection<Item>, Int) -> Footer)?
    var emptyView: (() -> UIView)? = nil
    var errorView: (() -> UIView)? = nil

    // MARK: - Events
    var onSelect: ((IndexPath, Item) -> Void)?
    var onRefresh: (() -> Void)?
    var onLoadMore: (() -> Void)?
    var onScrollEnd: (() -> Void)?

    // MARK: - State
    @Binding var isLoading: Bool
    @Binding var isError: Bool
    @Binding var scrollToIndexPath: IndexPath?

    // MARK: - Config
    var mjRefreshConfig: MJRefreshConfig = MJRefreshConfig()

    // MARK: - UIKit Delegate Overrides
    var tableViewDelegate: UITableViewDelegate?
    var tableViewDataSource: UITableViewDataSource?

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> UITableView {
        let tableView = UITableView(frame: .zero, style: style)
        tableView.separatorStyle = .singleLine
        tableView.delegate = tableViewDelegate ?? context.coordinator
        tableView.dataSource = tableViewDataSource ?? context.coordinator

        // Refresh
        if onRefresh != nil {
            mjRefreshConfig.header.refreshingBlock = { self.onRefresh?() }
            tableView.mj_header = mjRefreshConfig.header
        }
        if onLoadMore != nil {
            mjRefreshConfig.footer.refreshingBlock = { self.onLoadMore?() }
            tableView.mj_footer = mjRefreshConfig.footer
        }

        return tableView
    }

    func updateUIView(_ tableView: UITableView, context: Context) {
        if isError {
            tableView.backgroundView = errorView?()
        } else if sections.isEmpty {
            tableView.backgroundView = emptyView?()
        } else {
            tableView.backgroundView = nil
        }
        if !isLoading {
            tableView.reloadData()
        }
        // End refreshing if needed
        if mjRefreshConfig.autoEndRefreshing {
            tableView.mj_header?.endRefreshing()
            tableView.mj_footer?.endRefreshing()
        }

        // Scroll to index path if requested
        if let indexPath = scrollToIndexPath,
           indexPath.section < tableView.numberOfSections,
           indexPath.row < tableView.numberOfRows(inSection: indexPath.section) {
            tableView.scrollToRow(at: indexPath, at: .middle, animated: true)
        }
    }

    // MARK: - Coordinator
    class Coordinator: NSObject, UITableViewDelegate, UITableViewDataSource, UIScrollViewDelegate {
        let parent: CGMComponentTableView

        init(_ parent: CGMComponentTableView) {
            self.parent = parent
        }

        func numberOfSections(in tableView: UITableView) -> Int {
            parent.sections.count
        }

        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            parent.sections[section].items.count
        }

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let item = parent.sections[indexPath.section].items[indexPath.row]
            let host = UIHostingController(rootView: parent.cellBuilder(item))
            host.view.backgroundColor = .clear

            let cell = UITableViewCell()
            cell.selectionStyle = .none
            host.view.translatesAutoresizingMaskIntoConstraints = false
            cell.contentView.addSubview(host.view)
            NSLayoutConstraint.activate([
                host.view.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor),
                host.view.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor),
                host.view.topAnchor.constraint(equalTo: cell.contentView.topAnchor),
                host.view.bottomAnchor.constraint(equalTo: cell.contentView.bottomAnchor),
            ])
            return cell
        }

        func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
            let item = parent.sections[indexPath.section].items[indexPath.row]
            parent.onSelect?(indexPath, item)
        }

        func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
            guard let headerBuilder = parent.headerBuilder else { return nil }
            let view = UIHostingController(rootView: headerBuilder(parent.sections[section], section)).view
            view?.backgroundColor = .clear
            return view
        }

        func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
            guard let footerBuilder = parent.footerBuilder else { return nil }
            let view = UIHostingController(rootView: footerBuilder(parent.sections[section], section)).view
            view?.backgroundColor = .clear
            return view
        }

        func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
            let offsetY = scrollView.contentOffset.y
            let contentHeight = scrollView.contentSize.height
            let frameHeight = scrollView.frame.size.height
            if offsetY + frameHeight >= contentHeight - 50 {
                parent.onScrollEnd?()
            }
        }
    }
}

struct User: Identifiable {
    let id: Int
    let name: String
}

struct DemoTableView: View {
    @State private var users: [User] = []
    @State private var isLoading = false
    @State private var isError = false
    @State private var scrollTo: IndexPath? = nil
    @State private var hasMoreData = true
    
    var body: some View {
        CGMComponentTableView(
            style: .grouped,
            sections: [CGMSection(id: "main", items: users)],
            cellBuilder: { item in
                Text(item.name).padding()
            }, headerBuilder: { section, index in
                Text("Header for section \(index)")
                    .font(.headline)
                    .padding(0)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 44)
                    .background(Color.gray.opacity(0.2))
            }, footerBuilder: { section, index in
                Text("Footer for section \(index)")
                    .font(.footnote)
                    .padding(0)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 44)
                    .background(Color.gray.opacity(0.1))
            },
            emptyView: {
                let label = UILabel()
                label.text = "No Data"
                label.textAlignment = .center
                return label
            },
            errorView: {
                let label = UILabel()
                label.text = "Error occurred"
                label.textAlignment = .center
                return label
            },
            onRefresh: {
                isLoading = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    users = (1...20).map { User(id: $0, name: "User \($0)") }
                    isLoading = false
                    hasMoreData = true
                }
            },
            onLoadMore: {
                isLoading = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    let next = users.count + 1
                    users.append(User(id: next, name: "User\(next)"))
                    isLoading = false
                    if users.count >= 100 { hasMoreData = false }
                }
            },
            isLoading: $isLoading,
            isError: $isError,
            scrollToIndexPath: $scrollTo,
            mjRefreshConfig: MJRefreshConfig(
                header: MJRefreshNormalHeader(),
                footer: MJRefreshAutoNormalFooter(),
                autoEndRefreshing: true,
                hasMoreData: hasMoreData
            )
        )
    }
}

#Preview {
    DemoTableView()
}

final class MyDelegate: NSObject, UITableViewDelegate {
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        print("即将显示 cell: \(indexPath)")
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
}
