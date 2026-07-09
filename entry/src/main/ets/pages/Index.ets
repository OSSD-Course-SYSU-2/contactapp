// Index.ets
import router from '@ohos.router';
import { Contact } from '../model/Contact';

@Entry
@Component
struct Index {
  @State searchQuery: string = '';

  // 模拟初始数据
  @State contacts: Contact[] = [
    new Contact(1, '张三', ['13800138000'], '老同学', '北京'),
    new Contact(2, '李四', ['13912345678'], '公司同事', '上海'),
    new Contact(3, '王五', ['15066668888'], '快递小哥', '')
  ];

  // 过滤逻辑
  private get filteredContacts(): Contact[] {
    if (this.searchQuery === '') {
      return this.contacts;
    }
    return this.contacts.filter(item =>
    item.name.includes(this.searchQuery) ||
    item.phones.some(p => p.includes(this.searchQuery))
    );
  }

  build() {
    Column() {
      // 顶部搜索栏
      Row() {
        TextInput({ placeholder: '搜索姓名或电话...' })
          .onChange((value: string) => {
            this.searchQuery = value;
          })
          .layoutWeight(1)
          .margin({ right: 10 })

        // 新增按钮 - 修复了这里的 circle 报错
        Button('+')
          .width(50)
          .height(50)
          .borderRadius(25) // 这样写才是画圆
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .onClick(() => {
            try {
              router.pushUrl({ url: 'pages/EditPage' });
            } catch (e) {
              console.error('跳转失败: ' + JSON.stringify(e));
            }
          })
      }
      .width('100%')
      .padding(15)

      // 列表区域 - 修复了尺寸警告
      List() {
        ForEach(this.filteredContacts, (item: Contact) => {
          ListItem() {
            Row() {
              // 头像占位
              Text(item.name.charAt(0))
                .width(40)
                .height(40)
                .backgroundColor('#007DFF')
                .fontColor(Color.White)
                .textAlign(TextAlign.Center)
                .fontSize(20)
                .borderRadius(20)
                .margin({ right: 15 })

              Column({ space: 5 }) {
                Text(item.name)
                  .fontSize(18)
                  .fontWeight(FontWeight.Bold)

                Text(item.phones.join(', '))
                  .fontSize(14)
                  .fontColor(Color.Gray)
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              // 简单的编辑按钮
              Button('编辑')
                .fontSize(12)
                .height(30)
                .onClick(() => {
                  try {
                    router.pushUrl({
                      url: 'pages/EditPage',
                      params: { id: item.id }
                    });
                  } catch (e) {
                    console.error('跳转编辑页失败: ' + JSON.stringify(e));
                  }
                })
            }
            .width('100%')
            .padding(15)
          }
        })
      }
      .width('100%')
      .height('100%') // 修复了 List 高度未初始化的警告
      .padding({ bottom: 10 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F1F3F5')
  }
}