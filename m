Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740973;
	b=4bra8cmuNyRK7MVRkjn1REzMa1mIl5KeDdIF+JInHB+zteAv1C7VGevw4ndyhvQQxS7f
	 g4YXDaS+qFLV2JBMtVXBG/c2qAdwAoXV+F4r/2DSxm6JdX33GaKwG8Z2EnJiCJdOmXUwC
	 Fo+gE9zRZXz97t0QQ/AVrDFH3rBsYopQ3xZt0wCVpDE52Fx7z+X7aE3JznH5G5F782IFA
	 kAUPCfpQIboJsAaQavCKOtkgfzPdX/VJL2oaIkAxaXyvvWFLNIFB9R2WuGN56M5fEXZ7v
	 TbAZd++Wq+kqiIiqBdB3a/hwebMe7QJ3k56kf4PodnLKrb/Ro1a4OjXNAzdfrNEIhDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B0bQeQBS4w5BIgYhIsPBAEho0I6vgT6AJgA/SXblSoQ=;
	b=TnLYLq6rZqh/B2sW/fkeHqzVB/LkM8XjIyElWMKzvmbcT04bTdbQetRxtyUjHhPUe7Yz
	 pEPvhz4QdSp45rcVM/41MzqZ36CjICFGX0xHvKBjJB4IMTF7ddDKYAKrbPnqowBh8rpcn
	 9fgH9PD4C6vl63RJiKqCOTb9SJUTBp9SV5eR/4vq63e8oJP7kUuMmqFFR9p7lid/zaEvr
	 +YkQKBTrZ+KFh3kaxpkvKc/Xnmw5YhwwxYgp8Ru0W9zvB8sxigibxR36neluC5zXoVh8/
	 u1C8t8x28HzHtTNLC8xqKkWQ6liQ5XYGBveomymE/4ScflL/75/HLzWG20JsfNhLd7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z60ZN56P;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51E3606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 14:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B51E3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z60ZN56P
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so2596463f8f.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 06:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740971; x=1797345771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B0bQeQBS4w5BIgYhIsPBAEho0I6vgT6AJgA/SXblSoQ=;
        b=z60ZN56PL9kfC0fltBCASmUY8ldUy3gI9/I/ZtDrFh4w/bWAN62PKGlq2inTStSfLq
         MkkIn/kOE2GD3LmIAPC9Cpz/OGLORlHF0lSJUvUT3OPvBRSVTC24nDP6g9dOA2yKlCRQ
         4DHXITiUJFF7B0jqDk1x+mxrY0n6RFzvp5mYyfgselBLfMgYXvBE4SxptXcS1uKNT4uZ
         yuFRhIOVSinZCphtQJ96vgSF+TW5WwI2mb6aBSwLWhkh8nZrSfzU5Bub0SXmuZcLRlAm
         jmxB1c9Lqrh2id4I+E7N7MUZR/80/b3Y8pCHN4jLpPQZkTeIoMvcI2KrPQ3T5YwXUCNr
         n7RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740971; x=1797345771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B0bQeQBS4w5BIgYhIsPBAEho0I6vgT6AJgA/SXblSoQ=;
        b=Cato9NqUumwDxHTehn1aog0BDqOt0D/oV9fwMxb49mVIGZvR5c0bh2GAx5qJdEcvP+
         TLtsb4lI3YO4ZzwcHZiIfPfez5idj0iRO5j0xl4ZmIwlTbse8186zgTDQ1Q7WkMENRV2
         +Fj1jRKSGhOiACK+kBN06STwokLKdN3UF5Qowc5zbQB+LpWZVC9IG62RXNBTw8x/433K
         Nlqmj2IkI8fwY7wzEkK2Qb95K67P6RhdYyQHlJdu3NtA+aVhbpJkPxP3RDyNiXkSqi2S
         yS8RIIMl8XanPW8T+K2NYsJ1+u9QoL/ZGoOst1J/WgAyFxftpvSHbvUbwei6vPAYT8az
         pTfA==
X-Forwarded-Encrypted: i=1; AL+hErGFvWGpOgaHPZbYT8MwykwsPk3Wr4/M+pe7LkIqurYn36BmgwvjwULUQLFtBngsXS3FBvrD8a0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2ZEoXdAOn5elOMAoxowFYr4wAsAmRSTmRlqNll5uFO8WYN3Wy
	nvfgEHuYoKz7DsEf+BrF/O5hkRf7GMZ9O70fxhZIecUGIuFOLxPxabND
X-Gm-Gg: AZFdTZdIdYzFHsEseT8uC+By0S6sNAl0uyyh3USjK7BTzVJpzTm/LyB/e2FQMJIp3OR
	dcb3QqxLkd6qsd4I9qy1mpVxwzWQkiuPMivND6ArJsxfqpq53u1Y5EGCF44wCmf5DIxDumzzkk2
	bWlyP9J+uakaapA+32szsgggj/vXJOG9dCSs8JiQ/CcvB/4EP2HcfFmXD3IQce7EuEqSNGnk4LI
	Gk5wOnc036ezUsUfr/uDpuN/IVQMGK0G1b+QJT2Z8VLkKUtr0CQwcfTEwQaRXv6iotR4HjGtkin
	zSGRESZw12a64GLCdhtIxeOqmHP97H4sT1ejgvU+DeK8tPUGYGnhUULQwcjR2EmFxoaPp/ijSjl
	pZnlexTPq0qrJHknL75Cd0bWm+hnT2YbeOX8IM/GZu5XbXYT+rZW3q32I74YFafQivVIVrjPcXw
	xoE9jJNthEeBjA66BJiL52cktr0I4DDVxXdoGkQzludv7fZi0nhDnTsAxyl6QH+ctwW9C94hoJ8
	aD4lPJuvYU/AQovoz3Axpg+6yINMU1WD+buWAhJ8kmt4vOmIpNUi3nCDkLoZLgfkmul9yhBTbNj
	MMFBfSP4Hvb+9ktC+mUc+Jvq/R/grg6dDyEBUMgDkNjXPbUJBec=
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bbeb8eb672mr311622805e9.26.1796740971147;
        Tue, 08 Dec 2026 06:42:51 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c51f77sm134635775e9.12.2026.12.08.06.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:42:50 -0800 (PST)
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
Subject: [PATCH v3 2/3] spi: atmel: limit transfers to the bounce buffer size
Date: Tue,  8 Dec 2026 15:42:45 +0100
Message-ID: <20261208144246.2309050-3-angelo.compagnucci@gmail.com>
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

On SAM9 SoCs (CONFIG_SOC_SAM_V4_V5) a DMA transfer from or to a vmalloc
buffer goes through bounce buffers of SPI_MAX_DMA_XFER bytes. The whole
transfer is copied in them though, whatever its length, and nothing
limits the length of a transfer: a longer one is copied past the end of
the buffer.

The MIPI DBI panel drivers send a whole frame from the framebuffer, a
vmalloc buffer, in one transfer: 153600 bytes for a 320x240 ILI9341
panel. On an Arietta G25 (SAM9G25), once the driver accepts their 16 bit
transfers, the first frame oopses:

  Unable to handle kernel paging request at virtual address c8915000 when write
  PC is at mmiocpy+0x34/0x2a0
   mmiocpy from atmel_spi_one_transfer+0x4f0/0x77c

When the bounce buffers are in use, report SPI_MAX_DMA_XFER as the
maximum transfer size, so that longer transfers are split.
SPI_MAX_DMA_XFER is even, so the split transfers keep whole 16 bit
words.

Fixes: a9889ed62d06 ("spi: atmel: Implements transfers with bounce buffer")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
  - No change

Changes v1 -> v2:
  - SPI_MAX_DMA_XFER is now even, see the previous patch [Mark Brown]
  - Rebased on spi/for-next

 drivers/spi/spi-atmel.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/spi/spi-atmel.c b/drivers/spi/spi-atmel.c
index 6343686d1a5b4..93d5971ac57bd 100644
--- a/drivers/spi/spi-atmel.c
+++ b/drivers/spi/spi-atmel.c
@@ -594,6 +594,12 @@ static void atmel_spi_release_dma(void *data)
 	}
 }
 
+/* Transfers from vmalloc buffers are copied in the bounce buffers */
+static size_t atmel_spi_max_transfer_size(struct spi_device *spi)
+{
+	return SPI_MAX_DMA_XFER;
+}
+
 static int atmel_spi_configure_dma(struct spi_controller *host,
 				   struct atmel_spi *as)
 {
@@ -640,6 +646,8 @@ static int atmel_spi_configure_dma(struct spi_controller *host,
 			err = -ENOMEM;
 			goto err_release_dma;
 		}
+
+		host->max_transfer_size = atmel_spi_max_transfer_size;
 	}
 
 	err = devm_add_action_or_reset(dev, atmel_spi_release_dma, host);
-- 
2.53.0

