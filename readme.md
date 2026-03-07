## Конфигурация для nginx

Разворачивание виртуальной машины в YandexCloud с nginx-сервером

### Подготовка terraform для работы с YandexCloud

Создайте авторизованный ключ для сервисного аккаунта и запишите его файл:

```bash
yc iam key create \
  --service-account-id aje3bqt31manv862ui5o \
  --folder-name simdyanov-ru \
  --output key.json
```

Переключитесь на нужный профиль утилиты yc:

```bash
yc config profile activate igorsimdyanov
yc config profile list
```

Задайте конфигурацию профиля:

```bash
yc config set service-account-key key.json
yc config set cloud-id b1gokphfai5ig5294kvu
yc config set folder-id b1gdtl2rf29n03bd49nn
```

### Дополнительные переменые окружения

Добавьте аутентификационные данные в переменные окружения:

```bash
export YC_TOKEN=$(yc iam create-token)
export YC_CLOUD_ID=$(yc config get cloud-id)
export YC_FOLDER_ID=$(yc config get folder-id)
```

### Локальная сборка образа

Добавляем домены softtime.info, simdyanov.ru, simdyanov.com, redmine.simdyanov.ru. redmine.simdyanov.ru пока отключен, так как им не пользуюсь.

```bash
packer build nginx.pkr.hcl
```

Домены vpn.simdyanov.ru и gitlab.simdyanov.ru вынесены из под Network Load Balancer, так как они имеют специфический набор портов.


### Команды для локальной выкатки

```bash
terraform init -backend-config=dev.conf
terraform validate
terraform plan
terraform apply
```

dev.conf

```bash
bucket="some-bucket"
region="some-aws-region"
```

## Граф зависимостей

Получить граф зависимости можно при помощи команды

```bash
terraform graph
```

Посмотреть сам граф можно при помощи [online-версии Graphiz](http://dreampuf.github.io/GraphvizOnline/).
