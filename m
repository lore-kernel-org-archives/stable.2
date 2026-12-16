Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379415;
	b=JmWo10uiLoS3ErBwsZc7yFpWbh9naKPhl4a0rYpvNCfoLzbgVrhBMau6dKxlQRVN4uD/
	 bsxffahE3x5ql8UHFh1mg6xFZO303hYzMarw8/MAxqFXXSmcj1H69w+QsxNSt4X9XIf1X
	 TLaMgm/TwItYAJC4fokuNSYw/3Ldg1HF8jMhG8B+jsMWftWUNTVGE3Q5y9zDQrTP872Ny
	 e7TYPTFkTIw4xb7IQ9Xvf5qw+CpoLqgh+I9o3urbU3I0xr1bk8eQDEWIa2eCKsfGOAj5V
	 fx4RwtSOZOypXs08pVXtMvrDyUgbvYM9ENsXmCGyepiMzGkwvzQzIzMcD1sRp5AyqOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
	b=RAI5StbNeshasjroCBexTFVeGMAEAwAngl3OU7MvmBoHntGXrKAGzjBUo3bMoXOhVFH6
	 GmZ+xj/ze0a5TfoZZIY0VXNAfMZwYIICjMklC7n35yRAwc7rJgswR6smNBKTp/c2aCLwT
	 vrysscK+VBnpEGa9ecC85JyQuLQ2oAs7ECZQVL8XUoMoKMf5W0C1KY7hRd4TKjLfJ34Kz
	 qHtsAsS0tY1v2H5EDE3gpG5aEwc6MfmX+GY5TejGrmZtGaagxgjwCxrtDXs02krdRk7p6
	 x1WQHOrHaMCPxkagRJNl1xJ6mDWQIDySVAARv/BeahWl9UhWN9YgOZjCBY+KNxWG90g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMClgPiE;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE801606A683
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE801606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMClgPiE
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86288992de5so843486a34.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379414; x=1797984214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
        b=DMClgPiEWd91+PaQ1eVFQwbv+T79z3zvcrWUxs9cohDbTTfx9uaUUKFeJCeIc4SyvP
         PWKoE3uUFcstthr5VaZz78JGg2CSvKs1z379zSLyO3qr1y2RyoD+IGR9uB/45w17aW0z
         XkN00G4aczEhmZuNaM6QjLzyvOetjmOsFbenS5iuBR3LhK+b6x1vWLf4/WyZZB9Rl80z
         3pLWC5PvmLwfLOcpNsG74HUWF3el69djemC3DiOPPDatVmf7R9n/vvCxJ/oIgN8nZqX9
         H18NV9Q6xZc25Dca5WS/jig/+xrtqJkW3835NWUE0YWMFSCGy1UYw4tDM5kIN3iZ9SPk
         G1NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379414; x=1797984214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
        b=HgOgwWkllytLqpckYhN7QWo8oaZNx2iCxrnWnxuOnAQjuVM4RnZSXYIy//gya3b6kT
         xW7mtmi/Vvc1VSNjScRIY4UlOzuhe3Aqya1GkuOEO3systEW9hmeiP1/qjHG87zJXYsv
         5lSQwbfsm4kTlllmnF903Av+dCu7a2AwQEUhI+yazBqhh7XMpMNd0bF87F7aI7ICFChD
         +2+W7mpAg57rB9XBEQINlkCLNMtSFhS5ZY4GZwi41Za1hzk/yaA/d/IbuuBgzyB/vdQI
         lKPUhMiJbRhesoCda29GccgL67uFRlJZytpWKpsEU4voNCjZvokhvskysbdt1Mzy9YDB
         p5zw==
X-Forwarded-Encrypted: i=1; AL+hErHwZkYMcw5XES1sOTqgEU/ibodedmNr9tYnbTTTebQ7Cfe/RP0HyKLiT3f7/q8hUZ1VeLUfUpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4OLabZC4Q6TYJBYtHyy8N2n5f+tc3LxEv+SwXBR8p3sF6hNOR
	pFQWmZU9ydyKENxUvjYGDxm8b0tl/ytMdU9FfhGyhWjvN28KuBzyACOo
X-Gm-Gg: AZFdTZfB9huntEtr/CN8WyB4PQII90WQdquosn7Sr1nOTQ4vGey/qWI/MGagKEI1VJc
	shaBM3Sw2QsQF7nulL/JDAFOd2ZNhJOBoYzRZ/C7iIrVdgD2IFxOnfLqLqMaQAkVedbHaj6Yb3d
	SYz4V1bMMAAJnL5Ps+YZfkSR/ANBSWgDu65Thm5VoO9maelPFtvaTXUEOZK4k7f7aJ3zCJQAjgs
	j84uQsDFzcA4hh3sgdYtMBtrgSMbGAfMnX+vVjp3II7WhzDcqZn6yQPsmvGolj//n/sYe/7Jrh0
	MMHyRmYiKMspK0psYyvDemLU6DRFC1X3yMnO0z5roCc2bOaKrVygsQCZcGTyhmzFmlHlHCU+26M
	2/RUHDUww9+9MjQkS+zvfjcDG7fDTiZ1T9VABvQ1BGMhTF6qHa55dMlxy+I6H8NOKgH9P5ZPmhR
	VhBFprIDyPaSdn0FZ/6Lg8YJoaoraD3nyBsIy6bDeSFirb4ASJpeglfDGilCVoSIgrru67LAT5x
	V+4/MLtF+SflbbPadrjM2crZEQBgqoivFKelRoz3lGj9C7JYEFjVO5+X8pAtQHHRC8/GGMTChsu
	uMjHR6505GDu1KSmpJrxKVBbjgze8hhMzRnbUB15zrgdE+bDVtcbclj3HJelCZE/SavMLvqg87f
	UYEFKxlFFFe78HhqiDauDVQ3/Vv1WbfDr05jHMHL8yFfIdjY7myk4TqOd2rlWvS2EyfsOIazptA
	59fqs6JNiOX0RrwUCdiLBn34eu/GE0opclA+f0m/M85w3pZSiNdzsqvoEIyE87/xtH2a6DKjGeu
	QONBRwwhjyrLh6SOg/SNfN5
X-Received: by 2002:a05:6830:1e6e:b0:866:1c56:2e3b with SMTP id 46e09a7af769-8661cdf729bmr182377a34.17.1797379413559;
        Tue, 15 Dec 2026 16:03:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:02 -0700
Subject: [PATCH v5 03/16] dmaengine: sun6i: fix physical channel index in
 interrupt handler
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-3-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

From: Hongling Zeng <zenghongling@kylinos.cn>

The interrupt handler iterates over register banks in the outer loop,
but the physical channel lookup uses only the inner loop index. It
therefore handles every bank as if it belonged to the first channels.

For controllers with eight channels per bank, interrupts from channels
8 and above are routed to channels 0-7. On A733, each bank covers one
channel, so every interrupt is routed to channel 0. This can falsely
complete descriptors for unrelated channels and corrupt their data.

Use the absolute channel index, calculated from the bank number and the
controller's configured number of channels per bank.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
[james: use the configured bank size and describe the A733 case]
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index a57f530c6f70..885cb237b2b9 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -605,7 +605,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		sun6i_write_irq_stat(sdev, i, status);
 
 		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + j;
+			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0

