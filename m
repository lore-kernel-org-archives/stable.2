Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740971;
	b=GY5WplL4RPmZEquYD9unY7AyyGiSKJEUuSmaiFpmHfyV2+csyndUiCxoQ3fnFz83qywr
	 zSdboi0mf721QRJYS3oJNUzEdMMiSD1cITlvqCczvqHaybWa+9CBSY9xWRewJ1jbFk4pA
	 L4ox1eBVxBlAolV0mnrpHFdO56/GTtpK3cKbMpB2BklmKEA9Bsl1y2WptDSWJ3h9pV1iO
	 46eqZC7EYkFweTmP25rb2x36eCM9jtcfs/P6Q4Ft2V7Aj/svAIYUMg/69O4Chozkfq/6G
	 JlqCcq8U/EtmBaqj0075ZjVjEJQASKz/t6nMUBUN1vQA73DZwo6PYH+nSZmzbFuQwAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ml+1EcJ6sCTBa6GoExMsEZRq8pL86lVvMLAbpcOFlRo=;
	b=NctbVvR6Izl0u8EpcpJfttu6x5JXUWDrNHPU/0cM2CI+m5hdH77owAoznDutW+zizehe
	 Fr24g+X9CEmGl+3wA0dnAxID1K2684TeFD9yP3e3W2p3pKJhq99RdJjQSAuZA2f2DrnYU
	 mDIuwzybt3bZIYu5s5rI57SeN2M7huW1QNubBy8efj1bwmAkAb+UtV48HRJon35DEW6LS
	 nqkBhV4T8D7k9rzQVD+9siNZvQWbMnLNxFJyQW8Bdi6xf/xGB4EJRLVl+vm/pl6bEaeAe
	 aCzgsmGH4Pzns3QhgI9LBqFbs0/BTGs0BcnIzPkCvPBRjcJtztB51sdNZxXwut7opDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0hRv1+U/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABA2606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 14:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ABA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hRv1+U/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so30446255e9.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 06:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740970; x=1797345770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ml+1EcJ6sCTBa6GoExMsEZRq8pL86lVvMLAbpcOFlRo=;
        b=0hRv1+U/uE6wP4WqznbthYC4W2cmJpNm2fOyTn9lOrN9KJVGDY2SAjdfUjI61TbRCo
         QiYCEZlKJ20F4MTl29pFwT07QMK2QjJjS9C5PahaF54kfXHqcVqz7PPGRQnnUeh0I04Z
         kgho5RzaQtqrC50+IMs+WF44br4uzjS+bphmjsFCcP+E/KdswLbTIU/xwf6fVQ1PAZr0
         3LiOkURQSmN2J21GOp8ixyl49g8wxk3saiNVLEkj1y6kvhVhnoa2rMzHnvD2XCV6jqoM
         +gmePAsXyrYrxL0Qe1HTBENxGgI9TN+2sH7LZRF6JV+2E4OenCpiLzgNtV3pwCaTpNx/
         Zy9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740970; x=1797345770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ml+1EcJ6sCTBa6GoExMsEZRq8pL86lVvMLAbpcOFlRo=;
        b=r8alHM6WA/J/ud/jtkYApnE1YXpyrCIFCUgkz6jx1N25qcel0BI2wbv54C3SJvY8R1
         LgsxkASz7rWj5NdZs7hIyNazWNmd9wKGAkzrXKUMBQfwd3HeSOO2l+HYWPxrVNRIyn0V
         UccKwhPCXiIZDbgs27mMmJUFdjBPlO5usmHRwXgZwPAn6RfAtsj1YKavNA1pgv4j+/aR
         G4kxVV1kIIQ0wTnvGiYOaILmWqJQWFNNu/EMjxsYyWUlHCtw/q2COHdIr62jEkCqAv4d
         RoUBakwEf7VYleiXtYBOn75OXy7ql+jxtSMNpaCzEmyEGx/G7Ry83rFPO+/cWWwE9SOv
         D47w==
X-Forwarded-Encrypted: i=1; AL+hErFnaz3hnpUWK107hSHcRSVkeLGT3iOgL5ADaPaA3NR1edzLHENX7pNSkrali2FyjzLkrO6Bc4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dc6ZnmItIZs+dyPDZTXbwo79YGtl4V8sFrnaIZMaH6H9bPq/I
	dLv/fFvr4bbTpzBvx6fDbhXb9W1x45R8JxUGxZqXlFdFhrFgmUYFEzYJ
X-Gm-Gg: AZFdTZfc36JxSdkVEZ6A1AZn0QrDbUileRgxGJWyYdldD5GGGeIVwujjm0JibFaToTW
	+GVE1Qfb80rAg7SYlR7wMqrfIf/QDH0MSt3nbKIXmOj3ffcC//9FytCQCOg0tU3UOgzyp8CSiDx
	t9Gs2HsaS+DkxdSfvWdFhpoNgKCYS4HhxF+S8SznqTot4v15OrUZxTn1seorO61nmDH1MWtfi8t
	OHOh15OBMe67DzliZHsu87EyOLaCfIOK6Ued45nIfCS8usk6CdremP7DmrSuCrOncKUIDh0+AbZ
	Bir6uHycdaVD5WZnrA3VIQdDmFUIRvvRvxSsMLpVpoV/R7aG+04CQlNqt0mk3WVUQN6d7HFTTtZ
	5kzQuJkl6uAn9D1CUPW4QY6C4qjPy5+/2d7G0vrdebLq6MIwcOPT4gfs5IlEjsokjEQeShI/pQ0
	6O9Cb8sxia/p5Es301BNBQkURAlGuhXZQfv70oNmCVltuBbUgiJSmMBBw3XZQYX3ryv9C+f52bb
	U+PmBPkrAilfKSUvWYZy5zaJRLjStzMvOL/OSHPzrI+ECEeBOzffUj604oEmUv/6L381jOZYEhZ
	n1WTiIfmIIOebiQc32yArfRyJfEHof4A51eXjhAXZJWUaNTM0i8=
X-Received: by 2002:a05:600c:4f81:b0:4bc:d9d:530b with SMTP id 5b1f17b1804b1-4bc0d9d5409mr18757105e9.23.1796740969876;
        Tue, 08 Dec 2026 06:42:49 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c51f77sm134635775e9.12.2026.12.08.06.42.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:42:49 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	linux-spi@vger.kernel.org
Cc: Ryan Wanner <ryan.wanner@microchip.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Radu Pirea <radu.pirea@microchip.com>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] spi: atmel: keep DMA chunks to whole 16 bit words
Date: Tue,  8 Dec 2026 15:42:44 +0100
Message-ID: <20261208144246.2309050-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208144246.2309050-1-angelo.compagnucci@gmail.com>
References: <20261208144246.2309050-1-angelo.compagnucci@gmail.com>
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

The PDC path cuts a long transfer into chunks of max_dma_len bytes, that
is SPI_MAX_DMA_XFER: 65535, an odd size. With more than 8 bits per word,
a chunk takes 65535 bytes off the remaining length, but programs the PDC
counters with 65535 / 2 = 32767 words, that is 65534 bytes. One byte is
lost at each chunk, and the next chunk starts in the middle of a word.

The SPI core also cuts the DMA scatterlists into segments of max_dma_len
bytes, so a segment can end in the middle of a word too.

The chunks were PAGE_SIZE, an even size, before SPI_MAX_DMA_XFER. Make
it 65534: it is even, and still within the limits of the PDC and of the
DMA controller.

Fixes: 7910d9af000a ("spi: atmel: Use core SPI_MASTER_MUST_[RT]X handling")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
  - No change

Changes v1 -> v2:
  - New patch: make SPI_MAX_DMA_XFER even, so that the transfers and
    DMA chunks cut at that size keep whole 16 bit words [Mark Brown]

 drivers/spi/spi-atmel.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-atmel.c b/drivers/spi/spi-atmel.c
index 8bb9c9616e326..6343686d1a5b4 100644
--- a/drivers/spi/spi-atmel.c
+++ b/drivers/spi/spi-atmel.c
@@ -291,7 +291,7 @@ struct atmel_spi_device {
 	u32			csr;
 };
 
-#define SPI_MAX_DMA_XFER	65535 /* true for both PDC and DMA */
+#define SPI_MAX_DMA_XFER	65534 /* even, within the PDC and DMA limits */
 #define INVALID_DMA_ADDRESS	0xffffffff
 
 /*
-- 
2.53.0

