Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969819;
	b=3SjKdo1TJV3f2V6e8f0zdtdpenIn7wRjiNFjJWSWFaGoUJeXJghrcXmjJzSLd9/efIsz
	 9he/8hB/59ZfngqubG5iCiqSB4DaAY1MVMRFIUojgRuQN/EVaklAFzLdJuznotfER9w8l
	 nVfpRo+AaQfdzNazBG7DLlp6sbqQqS/qISbZtPXR6w4Lh8fqPVC3nkD83bJziRszSPHSI
	 Ui1rrvz8ndimQc+0YTu0A0uLSD4fkwvuYnY3rHxH4b++faFIeffSlEn43RxqrjlStpJ45
	 yq5nQvFdpjnNPKk6VRLVth0YOVA2dPERpb3FATMP/sheRqBHtu3TUtZmF7Uv2M63J0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0q9vDkxEHY8CONR1pDZQCcNk7DrV4Umr5le0hH6/xKI=;
	b=moNcvDDvuKacX97japKRwlwQCPOw8DeQZDGE0swH3GKKtSvKiX0lxWyXBxxPgQTixkjl
	 U3+L368GoHuDuM56322s4SLyB/EkFSwd1ikhFl70VefyYd8ogq5qrlExjMDaBDirNHzik
	 c5sQJQgbvL8QZW1mkc4chnjjATp9r7Vf9p0veiIwOz/PKxmMk+UziiXQge6+9eQcMcePB
	 dnsMszhgjafz76iUber1q7h1zjnrFkkFw0xGOtMsaH/xqgx46+/Chx8tmTfaf9pLRZpg0
	 wH4XRIr552719nTzeq6Nol5JE0UR9OblLr/Xf6+4Tz14pwR9ZaoBHyFyDHrTwOhLYHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK02QIW9;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A9F606A329
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 16:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A9F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK02QIW9
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso4255428a91.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 08:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795969818; x=1796574618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0q9vDkxEHY8CONR1pDZQCcNk7DrV4Umr5le0hH6/xKI=;
        b=gK02QIW9uRq1vMcmcU/5M3R3M7JcSTiMAYtPvxfhLAtyRC5ZY+GaAkaLyVEry6P91J
         NeQ5dbM5ZvRM1clFb2GSf+bdT29E1TPFKt+dqvGFd0aecekedy91uL9uy9ilMlIMG5zf
         eiLuyvPP3TXnhbK+vnLJ7wwQTi4X+wc7LWdjR4EVBQgxpmQxN/J56zne+ZVNRYdZld0J
         xMEPcST92vKpXeT1QzchRY3wTek0xYYzD8MOZkHhfwXeRMaMInELGGscSBYJ5d7oALIz
         nxemE2nuuZmUX/eMU1ZZKwG975ISe4s8SRrw3x3KGUVAnGaEaY3lqWUD+2jyLC8jWZms
         7KRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969818; x=1796574618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0q9vDkxEHY8CONR1pDZQCcNk7DrV4Umr5le0hH6/xKI=;
        b=TRikGLVW6tSd+TH9Yo4tsKaFWdy5oH6gsGbFiME/g8nElz24TfxRczuRsKcgHQmcLE
         tbzenZ3s2hl2EaeS56//rsp9uo7GoOXCLxlNUDeT44aCQQfQ619pWy/8z2gzuY80isEH
         fuAK/FaVFld3kHAWJFsSjRjq5znQVyaR1OAu/EiYCXi/UYBnCWuflhXRnAeGp0h4tyQV
         B6KM30Wac4d1M1jeco5owdLHNhFnkKnBKbnXwE+XQmfNNiNFb1mcrz08G2+kt1MwM7H9
         teLfc2dNzz1gHco/tY/9OytPAVClrWwyjvsKxc70g/lSEOLBw+2rcLSZjFhJgChAwLoS
         V2wA==
X-Forwarded-Encrypted: i=1; AL+hErELQwaHw30GLmmhUXI00v3p0zNMFFSbSqyAIcJ58HyzdEFLiIrmH6kUdaQggWrhn1ReuNIRjEw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/751aeo6vbLmJQyVUbvUavSuxTb1/mB96CzFUloScGbl7Fh1gp
	I1ncdehbslfdSoby/8SJrJB3g5WbxlA8EN+vry486PBj/oxcJIsvufM=
X-Gm-Gg: AZFdTZeq6Ig4DlVU1TAKOX5J8SuzA1ceHyL35Rl7+0yb6TPcqgeo3xjAaWT+UfWjSag
	EnVA6bQAq3pA/6xIB9rDooh9O0aBH/g5ECEuRCH7Nfw69O/3aIGF1BkyNKI4VMLK7MpbDxfDQ0C
	c6S0oxrUIs0AN4AANvofMjK8lvv4AuGQ48PvGdYkV5xfWJBUlJinIXFYpwd2KRvtW4wOnT1AKf/
	yrSwcJ0LS6xxltSY+O8itno94/LwDeQ1NYSAgfK4MA7zFWj27A17EMnC32ue3mOkW42/h5lOXxF
	8EBY7mNZXRH00gLk/4xlltAIhFm3FGk/W+SL2XovoJDStoOjAd2yIyc+Slry//JxjSS5Hiwh9Ex
	iXAztYwGUoMjddxbvcIgpUBD/71VQKcwD0oARq+tQs20ntG/THvYU9+eRpwKCzkIXHwppRUW8c4
	GO/8biR+wxpGXv4NNhtGw+mAjEcLZ5Au0bghcVMNvCaKL5eT/XRB+LPi202gM7rZbPDDAk9GGoa
	+nG23A67U+URHmCOBOM3NK4/N52VK7h7oEaJfzxk6dFFmji+m+WMaKlqEIEiPjReCvjuStxq1th
	9BDhl2PHswA0fTGr7vz9qydzcESjniB196m8ktHFZ0PHaYSOct4GPSjMy+PK1zDV/pdA
X-Received: by 2002:a17:90a:d885:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b4609433d7mr25094281a91.46.1795969818160;
        Sun, 29 Nov 2026 08:30:18 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:4156:3a44:25f4:90fb])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm50140378a91.13.2026.11.29.08.30.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 08:30:17 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Walle <michael@walle.cc>,
	stable@vger.kernel.org
Subject: [PATCH] tty: serial: fsl_lpuart: avoid releasing DMA channels twice
Date: Mon, 30 Nov 2026 00:30:09 +0800
Message-ID: <20261127011317.4d10af6e584b.fsl-lpuart@gmail.com>
X-Mailer: git-send-email 2.50.1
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

lpuart_dma_shutdown() releases the TX and RX DMA channels but leaves
their pointers set. If the device is removed after port shutdown,
lpuart_remove() passes the same channels to dma_release_channel()
again. This can trigger a DMAengine channel reference count warning.

Clear each channel pointer after releasing it so that lpuart_remove()
only releases channels the driver still owns.

A tool-assisted lifetime review found the extra release. Codex helped
draft the fix and this commit message.

Fixes: 159381df1442 ("tty: serial: fsl_lpuart: fix DMA operation when using IOMMU")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested on arm64 defconfig with GCC 14.2 and W=1.

 drivers/tty/serial/fsl_lpuart.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/fsl_lpuart.c b/drivers/tty/serial/fsl_lpuart.c
index e54b4c44db42..17a67805b208 100644
--- a/drivers/tty/serial/fsl_lpuart.c
+++ b/drivers/tty/serial/fsl_lpuart.c
@@ -1934,10 +1934,15 @@ static void lpuart_dma_shutdown(struct lpuart_port *sport)
 		sport->lpuart_dma_tx_use = false;
 	}
 
-	if (sport->dma_tx_chan)
+	if (sport->dma_tx_chan) {
 		dma_release_channel(sport->dma_tx_chan);
-	if (sport->dma_rx_chan)
+		sport->dma_tx_chan = NULL;
+	}
+
+	if (sport->dma_rx_chan) {
 		dma_release_channel(sport->dma_rx_chan);
+		sport->dma_rx_chan = NULL;
+	}
 }
 
 static void lpuart_shutdown(struct uart_port *port)

base-commit: eedf2cf3505c1562a2fb24f8b997056f023d242b
