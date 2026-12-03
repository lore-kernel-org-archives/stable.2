Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286392;
	b=Y5StB1QPQiM0cLeKSrxlJUtza144zbNxVTXdBBmz37wV3eHLN8AkhskEX5r3Xheb94W9
	 qRsoZOYwtm7q64d3XlUgqo+qMyHH6uLeKWjMq8mhOsx0jKQKyYdCpKogywU2O5FHMvtyT
	 mIFK6P6drv23k+gJnu3FfOpLx7DNYvfmnW439ym7Rb1Zx0kPimrQlfHXs/q6LeB62sNWY
	 Yda8tgjNyZIWOoHTZ/wUfqXPwuDz/wjlVwLTvEZyeYuZYSOOpc9iwP4rpvb8CxdCIfxyl
	 DBo2AHWeGpzIPlu7NASdWuZbCYW1hEKKyaxediIQJYxenLVpO9VL2WJj58jTl0u37IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AsDlGZqsfLVrZ9ujnth+ELKK2I4YjPhD1ht8sMT8ve4=;
	b=bUy5kwPoQpOLVALwOToAS6Pfu01mPbez4CfUYWV4qAFjuhkxa3rY/kymOusv5+uG4rDz
	 WGnSlT3G0NA08CIGhKvxUQ1txfiYwRRGm1FIbe//hdwlc88YU5H21n8teFdoBQONqyL+U
	 VQeVwRLe5X7m9THI7ifZLMpnqCV+7p/8USOGdPFt6zh1/HQb/aZI6pnRBpwV+jfzly/dh
	 phoCJSOdGl6w6VhroJSB/vGSjw1MzfPHVSpZtlMfDT4Gxwb6cmYRo7uh/IoQjIhQEi0Mb
	 b6IkKTFMJdLZ6EI9X7Pj5ANVLlHjcp206kEM8dZvonQGa920TsBN1SwqeKzDVWfQpeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kk2MGXQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C33606A332;
	Thu,  3 Dec 2026 08:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kk2MGXQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E23871F00893;
	Thu,  3 Dec 2026 08:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286392;
	bh=AsDlGZqsfLVrZ9ujnth+ELKK2I4YjPhD1ht8sMT8ve4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kk2MGXQZq9gE2I1g9uZKy5btTW94bsNJVnXDMhwS6yw7d0/nPWrw2xZi6kVn98N9U
	 ri9GNN8V7SVooar1MeSGYQqOa5ZXATKGlEUmhyXVpbQUgiFn2+q6k6fFDmEbehgue3
	 YHZ8813qgAsNkMV2rrn9ED08UqUIw5f3FO/RFLI7c3NjPMbvwQ1fZacUWFt+9BPHo/
	 FBwaKUy/1ABFpnJzByPtEY+4l8fH+NrMg0Jtu9kfIP+6Z1lhjjHwNP2LEn+X4tZypV
	 pQ/gFIMwRy3WhIncNtH8XG9mrFV0+QjB5ihjwFQrHX1Utef2A94rLTT4wgG+IoVcG9
	 p1WslxeyONXrQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Anatolij Gustschin <agust@denx.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 08/10] nvmem: eeprom_93xx46: Use DMA-safe command buffer for SPI transfers
Date: Thu,  3 Dec 2026 08:26:09 +0000
Message-ID: <c518a5e2eb986d93f64c5f5161142043ba029155.1796286324.git.lee@kernel.org>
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

Cc: Anatolij Gustschin <agust@denx.de>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Srinivas Kandagatla <srini@kernel.org>

 drivers/nvmem/eeprom_93xx46.c | 58 ++++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 28 deletions(-)

diff --git a/drivers/nvmem/eeprom_93xx46.c b/drivers/nvmem/eeprom_93xx46.c
index 35966552ddbd..e191ac2e3745 100644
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
2.56.1.911.g883d8bcb20-goog

