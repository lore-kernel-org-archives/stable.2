Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910493;
	b=5Q2OH4VzBmF9QbMXqJCCZyav7Vju6tznPRoqy8/BOO2bRqs2nCZR8l/p6GdJZAcNx2FN
	 7uEkYl66KRQKpsA4xqd0d3qTxuZuln4e0mjVgwiz00LQ/BaOddsohhKEf9xb604YARKRP
	 wzAZI2efCctdCwjhjpXcus104OP8hddlgrob89BWkXFeLVxJtGU1i0wDo7wdoWfU2Ld/C
	 WQfFw4Yc3tbvT21mt8Xp8YbPXQYb1AAMastJjCoHTOo0ey4tzyxBxi66Xfn8VZEAsUHl+
	 hTTc5a9Lr2aBYSN5ohtTYnhg80ycMvOkgyc8sjqfR18Bn/V7V4Wzlrfe0Rf6w4K5FLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Gp7NEjD0awfQctBJ9dS+i3ieN66WawU5v6/TTHWCtt0=;
	b=ETGvD6dNIlmwD90UAaiTwwE82ZRP3TotAViQx7KLckmEt78rIgiFPd6T0Xlaql2trFYn
	 Cg6iU42hpc4+bL1wvhLyWKlAbhid5ag8Z7mMB3rwAueWKCdKNv1tj2WBOLaaAg0cf8A5/
	 a3ChUba6fT3CHeA6JDRMZ/y7haCCr9IB8FdzKM965P12SyQwu8NA5USISA0P9xYqb5VDy
	 LMNnngR0myp2aEghhkvWICC+woGfUXQgTZw4pKg2VxXE/RPDthtsFqtpWjL6WPn+ctoBb
	 BpzXk7DWInfwiZSlpUWZWVOx1kMtdPh6aVkPauBW8oFdxLv4RHmfIKTUCglD/dGstlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvZLRmZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E473606A325;
	Thu, 10 Dec 2026 13:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvZLRmZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30EE91F0092B;
	Thu, 10 Dec 2026 13:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910493;
	bh=Gp7NEjD0awfQctBJ9dS+i3ieN66WawU5v6/TTHWCtt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QvZLRmZDcIgw7SgTyR11ElyTk3eSlmBaBqtx1CoS/sxi0G9Z7AIjlOYAF6eG37ui4
	 Xr0c1ibd4MoSE3O2+oHHU9Tdbfq/1AWiYhvd3Y2bno6+AStOWteRKdTGsuK1u1IHnA
	 zSSuL2pN64jYqtU+xZXeXX26hujux92QZ/q0G7OqNwjuWv28C9LCbVImnTQwWQTbdS
	 Se9nwYIBZxNI3lCT6Y/bqT+GtX+8o46k0rT2WT1zk7tr/CSd/7sncCEvnIndc+c95t
	 nPbcr4I2xc7PudzzzPYgchiKs5qYesTSLsl3pwIunyPoQWFsJS2QalSbGpoD7NxTBH
	 BieDZdlw4Icuw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Anatolij Gustschin <agust@denx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 7/9] nvmem: eeprom_93xx46: Use DMA-safe command buffer for SPI transfers
Date: Thu, 10 Dec 2026 13:46:27 +0000
Message-ID: <20261210134717.2443039-8-lee@kernel.org>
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

eeprom_93xx46_read(), eeprom_93xx46_ew(), eeprom_93xx46_write_word(),
and eeprom_93xx46_eral() all pass a stack-allocated u16 cmd_addr as
tx_buf to spi_sync().  Stack memory is not DMA-safe under
CONFIG_VMAP_STACK or DMA-capable SPI controllers.

Move cmd_addr into the heap-allocated struct eeprom_93xx46_dev with
cacheline alignment, serialised under edev->lock across all four SPI
operations.

Fixes: 06b4501e88ad ("misc/eeprom: add driver for microwire 93xx46 EEPROMs")
Closes: https://sashiko.dev/#/bug/linux-d67d0811-56d4-4dbc-a558-75418ab48ad0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvmem/eeprom_93xx46.c | 58 ++++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 28 deletions(-)

diff --git a/drivers/nvmem/eeprom_93xx46.c b/drivers/nvmem/eeprom_93xx46.c
index 01c3c43095c8..8d67f92a2f8a 100644
--- a/drivers/nvmem/eeprom_93xx46.c
+++ b/drivers/nvmem/eeprom_93xx46.c
@@ -7,6 +7,7 @@
 
 #include <linux/array_size.h>
 #include <linux/bits.h>
+#include <linux/cache.h>
 #include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/device.h>
@@ -87,6 +88,7 @@ struct eeprom_93xx46_dev {
 	struct nvmem_device *nvmem;
 	int addrlen;
 	int size;
+	u16 cmd_addr ____cacheline_aligned;
 };
 
 static inline bool has_quirk_single_word_read(struct eeprom_93xx46_dev *edev)
@@ -129,28 +131,29 @@ static int eeprom_93xx46_read(void *priv, unsigned int off,
 	while (count) {
 		struct spi_message m;
 		struct spi_transfer t[2] = {};
-		u16 cmd_addr = OP_READ << edev->addrlen;
 		size_t nbytes = count;
 
+		edev->cmd_addr = OP_READ << edev->addrlen;
+
 		if (edev->pdata->flags & EE_ADDR8) {
-			cmd_addr |= off;
+			edev->cmd_addr |= off;
 			if (has_quirk_single_word_read(edev))
 				nbytes = 1;
 		} else {
-			cmd_addr |= (off >> 1);
+			edev->cmd_addr |= (off >> 1);
 			if (has_quirk_single_word_read(edev))
 				nbytes = 2;
 		}
 
 		dev_dbg(&edev->spi->dev, "read cmd 0x%x, %d Hz\n",
-			cmd_addr, edev->spi->max_speed_hz);
+			edev->cmd_addr, edev->spi->max_speed_hz);
 
 		if (has_quirk_extra_read_cycle(edev)) {
-			cmd_addr <<= 1;
+			edev->cmd_addr <<= 1;
 			bits += 1;
 		}
 
-		t[0].tx_buf = (char *)&cmd_addr;
+		t[0].tx_buf = &edev->cmd_addr;
 		t[0].len = 2;
 		t[0].bits_per_word = bits;
 
@@ -187,30 +190,29 @@ static int eeprom_93xx46_ew(struct eeprom_93xx46_dev *edev, int is_on)
 	struct spi_message m;
 	struct spi_transfer t = {};
 	int bits, ret;
-	u16 cmd_addr;
+
+	lockdep_assert_held(&edev->lock);
 
 	/* The opcode in front of the address is three bits. */
 	bits = edev->addrlen + 3;
 
-	cmd_addr = OP_START << edev->addrlen;
-	cmd_addr |= (is_on ? ADDR_EWEN : ADDR_EWDS) << (edev->addrlen - 6);
+	edev->cmd_addr = OP_START << edev->addrlen;
+	edev->cmd_addr |= (is_on ? ADDR_EWEN : ADDR_EWDS) << (edev->addrlen - 6);
 
 	if (has_quirk_instruction_length(edev)) {
-		cmd_addr <<= 2;
+		edev->cmd_addr <<= 2;
 		bits += 2;
 	}
 
 	dev_dbg(&edev->spi->dev, "ew %s cmd 0x%04x, %d bits\n",
-		str_enable_disable(is_on), cmd_addr, bits);
+		str_enable_disable(is_on), edev->cmd_addr, bits);
 
-	t.tx_buf = &cmd_addr;
+	t.tx_buf = &edev->cmd_addr;
 	t.len = 2;
 	t.bits_per_word = bits;
 
 	spi_message_init_with_transfers(&m, &t, 1);
 
-	lockdep_assert_held(&edev->lock);
-
 	gpiod_set_value_cansleep(edev->pdata->select, 1);
 
 	ret = spi_sync(edev->spi, &m);
@@ -232,7 +234,8 @@ eeprom_93xx46_write_word(struct eeprom_93xx46_dev *edev,
 	struct spi_message m;
 	struct spi_transfer t[2] = {};
 	int bits, data_len, ret;
-	u16 cmd_addr;
+
+	lockdep_assert_held(&edev->lock);
 
 	if (unlikely(off >= edev->size))
 		return -EINVAL;
@@ -240,19 +243,19 @@ eeprom_93xx46_write_word(struct eeprom_93xx46_dev *edev,
 	/* The opcode in front of the address is three bits. */
 	bits = edev->addrlen + 3;
 
-	cmd_addr = OP_WRITE << edev->addrlen;
+	edev->cmd_addr = OP_WRITE << edev->addrlen;
 
 	if (edev->pdata->flags & EE_ADDR8) {
-		cmd_addr |= off;
+		edev->cmd_addr |= off;
 		data_len = 1;
 	} else {
-		cmd_addr |= (off >> 1);
+		edev->cmd_addr |= (off >> 1);
 		data_len = 2;
 	}
 
-	dev_dbg(&edev->spi->dev, "write cmd 0x%x\n", cmd_addr);
+	dev_dbg(&edev->spi->dev, "write cmd 0x%x\n", edev->cmd_addr);
 
-	t[0].tx_buf = (char *)&cmd_addr;
+	t[0].tx_buf = &edev->cmd_addr;
 	t[0].len = 2;
 	t[0].bits_per_word = bits;
 
@@ -319,29 +322,28 @@ static int eeprom_93xx46_eral(struct eeprom_93xx46_dev *edev)
 	struct spi_message m;
 	struct spi_transfer t = {};
 	int bits, ret;
-	u16 cmd_addr;
+
+	lockdep_assert_held(&edev->lock);
 
 	/* The opcode in front of the address is three bits. */
 	bits = edev->addrlen + 3;
 
-	cmd_addr = OP_START << edev->addrlen;
-	cmd_addr |= ADDR_ERAL << (edev->addrlen - 6);
+	edev->cmd_addr = OP_START << edev->addrlen;
+	edev->cmd_addr |= ADDR_ERAL << (edev->addrlen - 6);
 
 	if (has_quirk_instruction_length(edev)) {
-		cmd_addr <<= 2;
+		edev->cmd_addr <<= 2;
 		bits += 2;
 	}
 
-	dev_dbg(&edev->spi->dev, "eral cmd 0x%04x, %d bits\n", cmd_addr, bits);
+	dev_dbg(&edev->spi->dev, "eral cmd 0x%04x, %d bits\n", edev->cmd_addr, bits);
 
-	t.tx_buf = &cmd_addr;
+	t.tx_buf = &edev->cmd_addr;
 	t.len = 2;
 	t.bits_per_word = bits;
 
 	spi_message_init_with_transfers(&m, &t, 1);
 
-	lockdep_assert_held(&edev->lock);
-
 	gpiod_set_value_cansleep(edev->pdata->select, 1);
 
 	ret = spi_sync(edev->spi, &m);
-- 
2.56.1.987.g2ec0ab4260-goog

