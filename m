Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286390;
	b=ZqNyOIBjkOuYUST9MXIDhQktnZBAh20Q97RGMaqw5TFsuMNvyAj4KXtzazJPUInM/vmd
	 p+XMrz7FZP90TgODrt8zroalalfpvAdBFgaP5/dXTgobf8tPUs0YBJCN264dIP/V8oHI4
	 AdXacU/aeMxWngZ3TcnW7vah8rg/tu2IttlO8u6DVv3grFW0zI+8LB6vUohh7yO8JshvB
	 jig3udalj0gLx0CrAPjTLSjP62L2DBJrp5JBgv3o41XsoECvL72LKT/a0gHKA19A1o1wp
	 KfqmovfT+VGAuRstkKhaQ42V5u+AKFg5WQ5HAO1H+snyiZ9g0BYnFX+jtjR7gWok2og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vybGpgsEB/Kkk6UPIYkykfZg91ZTdUnWp363mc2R15k=;
	b=T451f2VF9IttvRkL3UlyntNZ4kTYBvA62dS3OVEsKF0gDb7893BVl61S0vHR1bJnFY/4
	 3XcHCsBrfFvyzvhS2r8/5q/RucN6DOSpZkjne4SVKqbhzHxfcvKyV6gQzF8Xk2leF1BUt
	 MnuOoph1v57QQe2eBwdyLDR92CENIkN94V90Orh/QARhpBJF76pIdMHQZ76lb//7wsvLI
	 4GB/at/y2+zP+y6a9/z2Uv97Fyt9HbwZ5skoKHUtdlggd5O/2EzAbsYABu6Xq04FbNosH
	 348RwsvUXvi+yKd5DTlrFv1LZc6wY8s0kG7ewOiwKfoudgP1RxbvwUO4ujg9KbLqqvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iu+jbHqg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D9C606A6B5;
	Thu,  3 Dec 2026 08:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iu+jbHqg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BD151F0092F;
	Thu,  3 Dec 2026 08:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286390;
	bh=vybGpgsEB/Kkk6UPIYkykfZg91ZTdUnWp363mc2R15k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iu+jbHqgxipLOtKUClzBdhEyqD5bZ6S6ANPrC/gkUwtMdwexF2mfgWT+E836P5ELZ
	 NPJtB3jSPyV704FZuXXBEZiiz1dBXhEEG96IjNQNicL98JsP4n9nAFsOMy4Iz+cY+S
	 LUAFs4chSQnFIoCsFDv90NiBkFS6hAKSyih20zUOxcQqoqlfyBVbE1m/SvMlF27KFj
	 4rQ8y3w5NljJTiz4KD1PIIwZV/lA1GS3eUrg4htD4f7+2/+X5iluiZ+F2ugkj3Sayz
	 j8qg7iHtZdPr8CjTj6GOaFjwHrTj9OrlEkK7LQKyhdYE8aeOzMNrvrfHO1mTvOgNqn
	 9CKEXhQnKOU3A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Anatolij Gustschin <agust@denx.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 07/10] nvmem: eeprom_93xx46: Hold device lock across erase/write enable sequences
Date: Thu,  3 Dec 2026 08:26:08 +0000
Message-ID: <d4a7ec0e790b64ea6e2d3f40850cca30a0488457.1796286324.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286324.git.lee@kernel.org>
References: <cover.1796286324.git.lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Cc: Anatolij Gustschin <agust@denx.de>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Srinivas Kandagatla <srini@kernel.org>

 drivers/nvmem/eeprom_93xx46.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/nvmem/eeprom_93xx46.c b/drivers/nvmem/eeprom_93xx46.c
index 6b159d5fa08e..35966552ddbd 100644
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
2.56.1.911.g883d8bcb20-goog

