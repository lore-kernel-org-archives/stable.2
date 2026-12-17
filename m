Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526047;
	b=POhD64Mi/7fMkr2SJ1Dks10ig8pJhju+Ar/aWuqiL+O8ow7BwN+xdO0Y+XkD4TfMVEGH
	 tJjFTeqJ5hw602rUWbaPZzHwSYla9EMUwwcMYdBKphSuyc3vBCNFafGWwsC1HvU5LvXi9
	 Si7KA8uX3PM/VtmNADyFFtTqLwQH4sKpX0gSGTuZZwUgufPSUNw+sodwYY/K+Iluz4tE9
	 rMm1diPmXwEL1Y+srJzTACnRS8RPsr4UAlJl0ZE+jMDPfuNxTiUZsNH2Ho1955sRyMZuB
	 LTQwNwznZHoaDdG/TpiZS3Ltidb5+yiAcfTcRpD7u8RkiIxJg0imTf4JtC0NNcTlf8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p9UC+yU9K3/XvW8Bzq42q6wNcyAywnbkIbUtjREshfo=;
	b=ce5dlH8/W0IAAKWDUU98UPx0+Hvs7Oya/moU9tJ4ZXSWSJ8237mHBaUL9FALPPo0XhB2
	 9aKPKjANAQlQujDFH9lXTMSYF/iEQQ1R6FtJeEDZSQI8qzVMPH+PvdsZY7/FdQbDJ4HQ5
	 b7OV7f6yWp2uqF0axzWEO/69467Y75xyDkrdkYMXx11nIPGSUN1gqFp6u7vrUNRjMrd7O
	 THHNbsz+pe/qg5RF40im8NcJZXYzskwpX73p1mTbxn+Pz6zTTPLr1yhPThkUHIGuFkpX3
	 4HJ0/Z/9Z3JMg0S6VxOCs1UNmQADp/LxMtk7NF4Z/8j+aaz20p3QVZaKB64Cb7BxTpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrjnnPRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F291C606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrjnnPRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589F81F000DD;
	Thu, 17 Dec 2026 16:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526046;
	bh=p9UC+yU9K3/XvW8Bzq42q6wNcyAywnbkIbUtjREshfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UrjnnPRkNMZNUC/bJX4j6moB0oIxmn+Z9Y3fYLC4UtAqQ2KcCByERkkhYWME8dB7p
	 KMb7GevcXCfwlwf/zYpC/2KgzoUTtyuL+GNr9YDyPuhVxiQNfaRIX7pF6Hv04OTJO/
	 ryxo05vc+5hck7XZeBe1qti4g5Gf3jMHwY2S+HSE2rgDOVzmO3ewxPqq8FA127+lt1
	 WU2QtC+Y44cbALcF5mQnfMTQiRJgosfT8h4nERKlz+3vLvnAO62OYrXCjl+mA9V8vH
	 sn95ZDzTJ7QpHJ2PdxCdQ/zudW/PkNZHrTXwhic8ZmOonDByZ8wPXFhKcp7BWWd/iH
	 15qGNsbqQNgEA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: James Buck <jbuck2005+linux@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] watchdog: sbsa_gwdt: restore WOR on resume
Date: Thu, 17 Dec 2026 11:47:24 -0500
Message-ID: <20261217164644.3337952-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217164644.3337952-1-sashal@kernel.org>
References: <2026121620-enzyme-length-a023@gregkh>
 <20261217164644.3337952-1-sashal@kernel.org>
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

From: James Buck <jbuck2005+linux@gmail.com>

[ Upstream commit 2c79eb9cc6b64bf7085c59290037adbc90336f94 ]

The driver programs the watchdog offset register (WOR) at probe and
when the timeout changes, and only toggles WCS.EN across system sleep.
It assumes that WOR keeps its value while the system is suspended.

The SBSA does not require firmware to preserve WOR across a system
suspend, and the firmware on the Orange Pi 6 (CIX Sky1, ACPI) does not:
after resuming from deep suspend (S3), both WCS and WOR read back as 0.
The watchdog is disabled at that point, so nothing happens until it is
next enabled. When systemd then opens /dev/watchdog to arm it for the
reboot, sbsa_gwdt_start() sets WCS.EN with WOR = 0, the watchdog
expires immediately and resets the system before the kernel has shut
down its devices. On this board that happens about 0.2 s after
reboot.target is reached, and the NVMe drive records an unsafe
shutdown for every reboot that follows a suspend.

Program WOR from the current timeout at resume, before the watchdog
can be enabled again. Writing WOR also refreshes the watchdog, so this
is safe whether or not it is running.

Tested on an Orange Pi 6 with firmware dated 2026-11-18: three cycles
of two deep suspends followed by a warm reboot. Before this change the
board was reset 0.2 s after reboot.target; with it, every reboot shuts
the NVMe drive down and restarts normally, and the drive's unsafe
shutdown count stays the same.

Fixes: 57d2caaabfc7 ("Watchdog: introduce ARM SBSA watchdog driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
Link: https://patch.msgid.link/20261208-sbsa-wor2-v1-1-d286d54fadd6@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/sbsa_gwdt.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
index e35dc45a37db6..48fee7c388c35 100644
--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -413,11 +413,18 @@ static int __maybe_unused sbsa_gwdt_suspend(struct device *dev)
 	return 0;
 }
 
-/* Enable watchdog if necessary */
+/* Restore the timeout and enable watchdog if necessary */
 static int __maybe_unused sbsa_gwdt_resume(struct device *dev)
 {
 	struct sbsa_gwdt *gwdt = dev_get_drvdata(dev);
 
+	/*
+	 * Firmware is not required to preserve WOR across system sleep, and
+	 * some clear it. Enabling the watchdog with WOR = 0 makes it expire
+	 * at once, so program it again before it can be enabled.
+	 */
+	sbsa_gwdt_set_timeout(&gwdt->wdd, gwdt->wdd.timeout);
+
 	if (watchdog_hw_running(&gwdt->wdd))
 		sbsa_gwdt_start(&gwdt->wdd);
 
-- 
2.53.0

