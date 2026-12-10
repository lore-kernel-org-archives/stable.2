Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910486;
	b=lbfWwk5nh5U+OjCkO/C89oC7rt6O6Q/+fl4y20zonvZGEGbDBXwjr/HRrKhp7gepOrZz
	 edHkxv8br6xaGgVbloDfh4yg3cxbhuAr5rT35V44nPoEusiJo1SzUG0mrzWAdvIfIosck
	 Q1ubFKy7nZfg9Tg7+/XGz7Sk1Lg9dJehMJ6il2Xd28x/3FSnY4XMzHovJTB1nZQJpBWHC
	 AO1lYnWSo1qZ4qBKJhv1Sfd1/sKCDLspvmirMz4bdPjVqCuJvaA+FvvVlY+5H9bEEvSa1
	 QJp7ahnm4r6h7YLyfdzzaYfbSBc9gpKJFqDp9n4bde/jn7IFuH2hvaidZ116/u30ijw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910486;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QIOHRSRtBznJsV9X4Ryu18u2+EwaNqubKERkg3TDBzQ=;
	b=4U4+ts1GwHHv0OetO0vmY7e3blTTlFNBFt3SYRwnRsHaJnffi1yAZ140+o7Jh+WwAvbz
	 HVZpbdwhUKf5maCjVwLEaJKhfIsxkJa/uUiEZvwXrU9esG87lgfhxI/BsAUh/7d4HpXIB
	 TySGn7h28D3RaKGrOo1ES3q7b2CQYWKt7/i5jEyukmMYlWaqRyfFKar77lTTQUd7ulb29
	 XM006F+TpAsWWcP0QqXEiQtxEA7TJ1M1MqxL17mnNVsfrmXunnvd/5dNzJA6idIoEk3I1
	 EK8eHo0XJeXKDWHhBHOwq+jJshqCLnJ2otHuZdS+DQDUzo2Wddac7As6cW+BKZdnaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JI9OSB7C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B793E606A331;
	Thu, 10 Dec 2026 13:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JI9OSB7C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ACC71F00936;
	Thu, 10 Dec 2026 13:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910486;
	bh=QIOHRSRtBznJsV9X4Ryu18u2+EwaNqubKERkg3TDBzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JI9OSB7C2glwBNI3+SO07eEa/zuqn10XYsonbgzP0Ba3o7seVJVvhzwVrV55CHSRc
	 iBdNSsBNAVh16JLfdcb+29DAPTdOitxAlUI57wViJ5ID1jUFXuZECIfOmusKhwHGxN
	 Nhsq/Fg0Z9bePPS2ktmv8vsqkW0k+r802gr3OPbxDCxNm0t3dHeyfqRgdF7IkoZPRP
	 GP/z2u2UN+3nP2gqC9DQBlZRSQid8YyFScSW6yS48F2AVx+3vVWuuNTHkC0NPdqqkT
	 wN4jNww82sb/lCBTazPx3LBfZtvupFJzPBtV4L/KvxBa7ypg2Vv7EEsymYPeZrde6f
	 IdgWhNBQm75pA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Anatolij Gustschin <agust@denx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 6/9] nvmem: eeprom_93xx46: Hold device lock across erase/write enable sequences
Date: Thu, 10 Dec 2026 13:46:26 +0000
Message-ID: <20261210134717.2443039-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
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

eeprom_93xx46_ew() and eeprom_93xx46_eral() each acquire and release
edev->lock internally, leaving edev->lock unheld between enabling
erase/write mode, issuing the write or erase commands, and disabling
erase/write mode again.  A concurrent writer or eraser can therefore
send EWDS before the first caller writes, causing the EEPROM to ignore
writes silently while returning 0.  In addition, erase_store() returned
early on an erase error without sending EWDS.

Move locking to the callers (eeprom_93xx46_write() and erase_store())
so edev->lock is held across the entire EWEN, write/erase, and EWDS
sequence, assert the lock in eeprom_93xx46_ew() and
eeprom_93xx46_eral(), and always send EWDS after eeprom_93xx46_eral()
in erase_store().

Fixes: 06b4501e88ad ("misc/eeprom: add driver for microwire 93xx46 EEPROMs")
Closes: https://sashiko.dev/#/bug/linux-f81c5c58-cfcf-4b32-95d1-2f722f5dd347
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvmem/eeprom_93xx46.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/nvmem/eeprom_93xx46.c b/drivers/nvmem/eeprom_93xx46.c
index 976e25e4669a..01c3c43095c8 100644
--- a/drivers/nvmem/eeprom_93xx46.c
+++ b/drivers/nvmem/eeprom_93xx46.c
@@ -7,10 +7,12 @@
 
 #include <linux/array_size.h>
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/gpio/consumer.h>
 #include <linux/kstrtox.h>
+#include <linux/lockdep.h>
 #include <linux/log2.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -207,7 +209,7 @@ static int eeprom_93xx46_ew(struct eeprom_93xx46_dev *edev, int is_on)
 
 	spi_message_init_with_transfers(&m, &t, 1);
 
-	mutex_lock(&edev->lock);
+	lockdep_assert_held(&edev->lock);
 
 	gpiod_set_value_cansleep(edev->pdata->select, 1);
 
@@ -220,7 +222,6 @@ static int eeprom_93xx46_ew(struct eeprom_93xx46_dev *edev, int is_on)
 
 	gpiod_set_value_cansleep(edev->pdata->select, 0);
 
-	mutex_unlock(&edev->lock);
 	return ret;
 }
 
@@ -289,13 +290,13 @@ static int eeprom_93xx46_write(void *priv, unsigned int off,
 		step = 2;
 	}
 
+	guard(mutex)(&edev->lock);
+
 	/* erase/write enable */
 	ret = eeprom_93xx46_ew(edev, 1);
 	if (ret)
 		return ret;
 
-	mutex_lock(&edev->lock);
-
 	gpiod_set_value_cansleep(edev->pdata->select, 1);
 
 	for (i = 0; i < count; i += step) {
@@ -308,8 +309,6 @@ static int eeprom_93xx46_write(void *priv, unsigned int off,
 
 	gpiod_set_value_cansleep(edev->pdata->select, 0);
 
-	mutex_unlock(&edev->lock);
-
 	/* erase/write disable */
 	eeprom_93xx46_ew(edev, 0);
 	return ret;
@@ -341,7 +340,7 @@ static int eeprom_93xx46_eral(struct eeprom_93xx46_dev *edev)
 
 	spi_message_init_with_transfers(&m, &t, 1);
 
-	mutex_lock(&edev->lock);
+	lockdep_assert_held(&edev->lock);
 
 	gpiod_set_value_cansleep(edev->pdata->select, 1);
 
@@ -353,7 +352,6 @@ static int eeprom_93xx46_eral(struct eeprom_93xx46_dev *edev)
 
 	gpiod_set_value_cansleep(edev->pdata->select, 0);
 
-	mutex_unlock(&edev->lock);
 	return ret;
 }
 
@@ -369,15 +367,19 @@ static ssize_t erase_store(struct device *dev, struct device_attribute *attr,
 		return ret;
 
 	if (erase) {
+		int ewds_ret;
+
+		guard(mutex)(&edev->lock);
+
 		ret = eeprom_93xx46_ew(edev, 1);
 		if (ret)
 			return ret;
 		ret = eeprom_93xx46_eral(edev);
+		ewds_ret = eeprom_93xx46_ew(edev, 0);
 		if (ret)
 			return ret;
-		ret = eeprom_93xx46_ew(edev, 0);
-		if (ret)
-			return ret;
+		if (ewds_ret)
+			return ewds_ret;
 	}
 	return count;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

