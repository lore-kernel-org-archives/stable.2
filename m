Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268630;
	b=t4WQka3N7tdcB/5S/FeiqVDoLXWDXPn/sFJozUW6soZVqIRWrFT0hPoUQmOKtZaZJtqC
	 BbCcXuW+ifndjJZppBX6Ux/KUXmnxfIH5ivLAKKnlW1WKVAp+Tt64+fcXL3ufPIpt2Mo/
	 NvmD9Sg+ylWZznmxDrlqse89NfMS8hFrimMNdXgG65Xy2evk6sJhffhqeXysIZvwn+5tj
	 sEFnYpmqBrdUaMt2GrKBvVdbduZmt3BfQTzr3hCRf/hjeoOBrZEqDUeM3234vxIqjLRCK
	 huo/BbFkXwYnVQqpD65FlOxS8i5WfLUeqkY3rB6imVqAjqG4bNwPHQmUMRxghY4RKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268630;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7nC97t0EHcyGfNz+iChyv03WymEXHB+wkYl7I7cEmHw=;
	b=H4XdvtRaCOWfz4he3ZtxKsHh6OsdZvnFLwyr8/wJCrKJv+mCKPz31N1356sJVrbWczKG
	 ovAoE7+HycUjSpLBfzqVCKO+o4MWZXpgjF3cmjtxRNbDmyVsKBQk9jKtRIARpOMrJl9DF
	 0al/rtekTJQue6Q203/H+pkVc7K8ker/Ct8gIg/qRoCA6qcrZy7GhiJPTN83YgXtCFrsw
	 2BRy2o4bUNekwrl+dLIK6yqQXvz9QitxyWgbDDYqRnkuojmFqWFXnDbpm8HA1E9n8OHRH
	 bIPlmAyWg6/54oNxQlENaYaLQOx8XPBxAsBlEdlL/9z4sIPQaZhFVSs6aCmUSs9+vkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YPRxdksS;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C858606A32C;
	Thu,  3 Dec 2026 03:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C858606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YPRxdksS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=7nC97t0EHcyGfNz+iChyv03WymEXHB+wkYl7I7cEmHw=;
	b=YPRxdksSm+yNdIwHh8jriMh6Ijex8MUD1Xj+noEsa9qbsvMD7vEBRUadRwP4EM
	8gDEUKcMBlar50o8Z6ts/Q3J1vLlGo16DexytVqAVC1YgJsJ3PJ5V9Y5FNp12yJX
	V+gtqMgYgoOEozs+Vkky39dYDv34Ws6I+tqlqhjiYmNZA=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD38SlG4hBrm3LRJg--.50215S2;
	Thu, 03 Dec 2026 11:30:14 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: heikki.krogerus@linux.intel.com
Cc: Pengpeng Hou <hppiscas@163.com>,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: typec: hd3ss3220: select REGMAP_I2C
Date: Thu,  3 Dec 2026 11:30:12 +0800
Message-ID: <20261203033012.56278-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgD38SlG4hBrm3LRJg--.50215S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw48ZF18WFykur47Kr1rJFb_yoW8GrWrpF
	ZrKa17ury3Ja1fAa1UKr1S9a4rGws7Wry7WFy2qw10qF12vFy7C398t3yFgr9Fyr48CrWU
	tFW2qFyrGr4xArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRgBMJUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QeocWsQ4kdQ7AAA3R

HD3SS3220 initializes an I2C regmap in probe. Select REGMAP_I2C so that
enabling the driver also builds the transport that provides that
initialization.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 1c48c759ef4b ("usb: typec: driver for TI HD3SS3220 USB Type-C DRP port controller")
Cc: stable@vger.kernel.org
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Mark the fix for stable, as Heikki requested.
Previous version: https://lore.kernel.org/r/20261130125841.77570-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/usb/typec/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/typec/Kconfig b/drivers/usb/typec/Kconfig
index 2f80c2792dbdaf8bc7e161924326eb9230569a76..98c7aa25545b69157f86e21f5aea14f6ae2b1a6d 100644
--- a/drivers/usb/typec/Kconfig
+++ b/drivers/usb/typec/Kconfig
@@ -81,6 +81,7 @@ config TYPEC_HD3SS3220
 	tristate "TI HD3SS3220 Type-C DRP Port controller driver"
 	depends on I2C
 	depends on USB_ROLE_SWITCH
+	select REGMAP_I2C
 	help
 	  Say Y or M here if your system has TI HD3SS3220 Type-C DRP Port
 	  controller driver.

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

