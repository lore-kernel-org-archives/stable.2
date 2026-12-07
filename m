Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664229;
	b=2/NhuPs6x3DLAatwz/G0XXZ/22LZrZtjs6Jcli44YwUBw0ixFlbse4dVHycMyC2egugs
	 R30XnGOkwADgAYpvDOGfKEPODzI4u+Me8dWwK8Ri7/NgmW6YcSGu28kDK7F3vnFdGGV7S
	 ETpPlbDIMCqLf17Png7i8+HEDlE/tY6DpxTph2uG+OP1BqsWl+q1lqFQBadlhVhvR2GfT
	 3tef/ByHTD1WYGJLqbcn3f/T2v6j8CzJwxDnxG9EJ2YMsI1IzWICt+Mp9lrLZcSfFrPXa
	 VIy5DO4bYkbl6ihYWjcZ8uXIfFUyNRmdn2aHrwYiaPmTtkyFJZix4tZug6cqqoi7YzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
	b=C7Z4Ed08VXtGc5TccqIg9KcKOYvnz817YwSDKoqzMLr7Ul9P7YWe2ZJoypi3xF0yXnjU
	 4GhUHGB59YGUG50a8jUeBVXi21EGYix9qNBZERbOqLykeZJArRZlTb8yle6nblL3Rw+YF
	 THh2ftm7B+VaAl1tA8vzhk8zYWEuhVkg751DasGcjRpdWXcWNT86+uUy3iAncyF8dPQx7
	 VJFvqmfvHX9ADp0tE1PFpFVHwIzg36mIWdjMtsBJEzfeI664gu5hk/rAXcHLghHvTLcVc
	 6Q21fbBH/3h+RWBmEPdHmM1hws4OX3k+gX8xlHTsXJIrvnU9kR25hlR6XuMmDKBedsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuerE6OP;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0625606A332
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 17:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0625606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuerE6OP
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so22243645e9.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 09:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664227; x=1797269027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
        b=SuerE6OPh3m/Wx7C4ZxcWBFCp/4O0D12L51kCpuZL3qGrXTAK2YoySQZwPO2U7ctjO
         ZRBh4xox0DsU9uJ7nCwIh0TBzOm3zLFbsyqvS/AnFJSG1xyBR79Hv8fZsZHbSUxIYu0f
         s80zhR0kB/2BXb5ht7IHOtyb+npXazrtrKOVoZfQk+CxYyF6h6bJFInyJlJl756esZZZ
         OkpVIurBTJFL2fqN/zRbwBpCkpq1iuJ3y5cIqI7Bb4ErRuE29jmu3CpBZkeeTZnfufjQ
         VP1s4rn1eK96RsljFibFJAFwZCyDuQvDL3yFS9wHuY4gWOLoCEsuzUXQPacAOSNhvMwu
         QITg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664227; x=1797269027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
        b=HgVsQ2JMUuL2pM3aAV4PD3UKkIrdaO/GFEg25ZbMUsKkvJjTozhDcCzj/saLIQ6TK/
         i/m185NKcGcFmdW6M/xg70+CkL7fnIaMXEqRikBkosOyqy4sBM+nNzhIQQVjrmr8Sbup
         2H7hhTTqQoxKp3Lmnl8a1dtxt2kTVGNTbju5YReUEwwn+sQG26n3hG1W7iWBS8e1NXwY
         ZC/yPFs7mPIkWj9MaoJh6anTJgVkZ0dKSjImubOh4Q48V9WWawk4/xl0HCqQVPV8H7zV
         ZT3RM0QEs8kBM58nALYzNuMCj2eeUAC0qFQFxSevp8uPaUP2bizTGM4xFO+57cJyE7wW
         4t4w==
X-Forwarded-Encrypted: i=1; AL+hErGAi6LJtT5EFkqIVhuAGLoaq8YZuNHDQcOYOMiCWMVIylT8h0J1eZdkT7WwADAIZg9M2IbcvF8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pFeA1MnmWmZaup8EGrkvil5RPYQsaUW98rejZhmupXaqZAnkT
	Ge6Y1F2+HPX6JY/+N5o8r6hNCcJ6qdc+Qx7j8HwZNEbOR0wlvk/xkxZs
X-Gm-Gg: AZFdTZdlMqqtgdj+rU7YsLrdcfvl1OBN6DBh/QIeXujsSeb6iQo2E+E6S8mLwncJDgY
	AsLW+8kdFdhY7QFvLH5DOZ99eipsdF2kSNg9A7szUte0ge+M50VJxnah+HYgx71Wo8a/EYIuqI5
	vGcyjUJyDajAJYZJOALOifrtlJHkKwVbqz3vrXMysNN2c+4TJL98zF/IG4EVFuUhQVlS8dqoWVI
	sSrjHEv3ht8lEiIY1gibHInroRFBkI/4DDyud8QjKe8W1ttbUH+4m5uN7xTONq69RYhPfxV4mm3
	JPUaf54luDy8EChe124EIxbWb6/b5DKcE2phHUqdREy/i94DiLp49XR5HTnFvpAllJk6LrosOK+
	Xw7TwUKUwZT23NgUdWI8C75OYmGGW7DoGjCOOLMfxH02CSttC36LFijgHp7zsnayrWe1I49OJ1t
	PVetFVHdHCrgWkP3wAnGVQ3hJmZmQVGv8BN87O3ibv99t6RKrt3ZV23z974ShePXPQa395o0I1r
	YVxYpUwDCtwfqpu1k8ym1I5l2UeBk25XHa+wCwsD+H/Slu1MyCA7DnBN57s0nU1FO+3gWm1x2s4
	mBPR+a0Zk62AxptmAkxGRNf3C6Wstw9t4tU=
X-Received: by 2002:a05:600c:8b70:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bbeb6fcb33mr219084985e9.2.1796664227245;
        Mon, 07 Dec 2026 09:23:47 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:46 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 1/4] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Mon,  7 Dec 2026 18:23:41 +0100
Message-ID: <20261207172344.3616028-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

In DMA mode the interrupt handler stores I2SR in i2c_imx->i2csr and only
i2c_imx_trx_complete() clears it. A DMA transfer that fails returns
without doing so, for example a DMA write whose address is not
acknowledged.

The stale status stays until the next DMA read. There
i2c_imx_prepare_read() calls i2c_imx_trx_complete(), which finds IIF set
and returns before the address byte has been sent, so the read returns
0xff for every byte without an error:

  i2ctransfer -a -y 0 w20@0x03 0x00-     # unused address, -ETIMEDOUT
  i2ctransfer -y 0 w1@0x54 0x00 r32      # 32 times 0xff
  i2ctransfer -y 0 w1@0x54 0x00 r32      # correct data

Clear the status when a transfer starts.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc4..f20727ffb5ce 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -1657,6 +1657,8 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
 	if (result)
 		return result;
 
+	i2c_imx->i2csr = 0;
+
 	/* Start I2C transfer */
 	result = i2c_imx_start(i2c_imx, atomic);
 	if (result) {
-- 
2.56.0

