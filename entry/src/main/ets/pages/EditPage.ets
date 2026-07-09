// EditPage.ets
import router from '@ohos.router';
import promptAction from '@ohos.promptAction'; // 引入弹窗模块
import { Contact } from '../model/Contact';

@Entry
@Component
struct EditPage {
  @State name: string = '';
  @State phoneInput: string = '';
  @State phones: string[] = [];
  @State remark: string = '';
  @State address: string = '';

  // 标记当前是新增还是编辑模式
  private isEditMode: boolean = false;
  private editId: number = -1;

  aboutToAppear() {
    // 获取路由参数
    try {
      const params = router.getParams() as Record<string, Object>;
      if (params && params['contact']) {
        this.isEditMode = true;
        const contact = params['contact'] as Contact;
        this.editId = contact.id;
        this.name = contact.name;
        this.phones = contact.phones ? [...contact.phones] : [];
        this.remark = contact.remark || '';
        this.address = contact.address || '';
        if (this.phones.length > 0) {
          this.phoneInput = this.phones[0];
        }
      }
    } catch (e) {
      console.info('No params received, creating new contact.');
    }
  }

  build() {
    Column({ space: 20 }) {
      Text(this.isEditMode ? '编辑联系人' : '新建联系人')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 20, bottom: 10 })

      // 姓名输入
      Column({ space: 5 }) {
        TextInput({ placeholder: '姓名', text: this.name })
          .onChange((value: string) => { this.name = value })
          .backgroundColor('#F1F3F5')
          .borderRadius(8)

        // 电话输入与添加
        Row({ space: 10 }) {
          TextInput({ placeholder: '电话号码', text: this.phoneInput })
            .onChange((value: string) => { this.phoneInput = value })
            .layoutWeight(1)
            .backgroundColor('#F1F3F5')
            .borderRadius(8)

          Button('添加')
            .fontSize(14)
            .height(40)
            .onClick(() => {
              if (this.phoneInput.length > 0) {
                this.phones.push(this.phoneInput);
                this.phoneInput = ''; // 清空输入框
              }
            })
        }

        // 显示已添加的电话
        if (this.phones.length > 0) {
          List({ space: 5 }) {
            ForEach(this.phones, (phone: string, index: number) => {
              ListItem() {
                Row() {
                  Text(phone).fontSize(14).fontColor(Color.Blue)
                  Blank()
                  Text('删除').fontSize(12).fontColor(Color.Red)
                    .onClick(() => {
                      this.phones.splice(index, 1);
                    })
                }
                .width('100%')
                .padding(10)
                .backgroundColor('#F9F9F9')
                .borderRadius(6)
              }
            })
          }
          .width('100%')
          .height(this.phones.length * 50 + 20) // 动态高度避免报错
        }
      }
      .width('90%')

      // 备注和地址
      Column({ space: 5 }) {
        TextInput({ placeholder: '备注', text: this.remark })
          .onChange((value: string) => { this.remark = value })
          .backgroundColor('#F1F3F5')
          .borderRadius(8)

        TextInput({ placeholder: '地址', text: this.address })
          .onChange((value: string) => { this.address = value })
          .backgroundColor('#F1F3F5')
          .borderRadius(8)
      }
      .width('90%')

      Blank()

      // 保存按钮
      Button('保存联系人')
        .width('90%')
        .height(50)
        .fontSize(18)
        .backgroundColor('#007DFF')
        .onClick(() => {
          if (this.name === '') {
            // 使用 showToast 替代 alert
            promptAction.showToast({ message: '姓名不能为空', duration: 2000 });
            return;
          }

          const newContact = new Contact(
            this.isEditMode ? this.editId : Date.now(),
            this.name,
            this.phones,
            this.remark,
            this.address
          );

          // 将结果返回给上一页
          router.back({
            url: 'pages/Index',
            params: {
              refresh: true,
              contact: newContact
            }
          });
        })
        .margin({ bottom: 30 })
    }
    .width('100%')
    .height('100%')
    .padding(15)
    .backgroundColor(Color.White)
  }
}