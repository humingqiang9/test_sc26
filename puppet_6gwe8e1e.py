class Puppet:
    """
    Класс Puppet для настройки сети.
    Предоставляет методы для конфигурирования сетевых параметров.
    """

    def __init__(self, hostname="localhost", ip_address="127.0.0.1", subnet_mask="255.255.255.0", gateway="127.0.0.1"):
        """
        Инициализация экземпляра класса Puppet.

        :param hostname: Имя хоста
        :param ip_address: IP-адрес
        :param subnet_mask: Маска подсети
        :param gateway: Шлюз по умолчанию
        """
        self.hostname = hostname
        self.ip_address = ip_address
        self.subnet_mask = subnet_mask
        self.gateway = gateway
        self.dns_servers = []
        self.network_config = {}

    def set_ip_address(self, ip_address):
        """
        Установить IP-адрес.

        :param ip_address: Новый IP-адрес
        :return: Экземпляр класса для цепочки вызовов
        """
        self.ip_address = ip_address
        return self

    def set_subnet_mask(self, subnet_mask):
        """
        Установить маску подсети.

        :param subnet_mask: Новая маска подсети
        :return: Экземпляр класса для цепочки вызовов
        """
        self.subnet_mask = subnet_mask
        return self

    def set_gateway(self, gateway):
        """
        Установить шлюз по умолчанию.

        :param gateway: Новый шлюз
        :return: Экземпляр класса для цепочки вызовов
        """
        self.gateway = gateway
        return self

    def set_hostname(self, hostname):
        """
        Установить имя хоста.

        :param hostname: Новое имя хоста
        :return: Экземпляр класса для цепочки вызовов
        """
        self.hostname = hostname
        return self

    def add_dns_server(self, dns_server):
        """
        Добавить DNS-сервер.

        :param dns_server: Адрес DNS-сервера
        :return: Экземпляр класса для цепочки вызовов
        """
        self.dns_servers.append(dns_server)
        return self

    def configure_network(self):
        """
        Применить сетевую конфигурацию.

        :return: Словарь с текущей конфигурацией
        """
        self.network_config = {
            "hostname": self.hostname,
            "ip_address": self.ip_address,
            "subnet_mask": self.subnet_mask,
            "gateway": self.gateway,
            "dns_servers": self.dns_servers
        }
        return self.network_config

    def get_config(self):
        """
        Получить текущую конфигурацию сети.

        :return: Словарь с текущей конфигурацией
        """
        return {
            "hostname": self.hostname,
            "ip_address": self.ip_address,
            "subnet_mask": self.subnet_mask,
            "gateway": self.gateway,
            "dns_servers": self.dns_servers
        }

    def reset(self):
        """
        Сбросить конфигурацию к значениям по умолчанию.

        :return: Экземпляр класса для цепочки вызовов
        """
        self.hostname = "localhost"
        self.ip_address = "127.0.0.1"
        self.subnet_mask = "255.255.255.0"
        self.gateway = "127.0.0.1"
        self.dns_servers = []
        self.network_config = {}
        return self

    def __str__(self):
        """
        Строковое представление конфигурации.

        :return: Строка с информацией о конфигурации
        """
        return (f"Puppet Network Config:\n"
                f"  Hostname: {self.hostname}\n"
                f"  IP Address: {self.ip_address}\n"
                f"  Subnet Mask: {self.subnet_mask}\n"
                f"  Gateway: {self.gateway}\n"
                f"  DNS Servers: {', '.join(self.dns_servers) if self.dns_servers else 'None'}")
