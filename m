Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302156;
	b=Zg4GkZJ00Q01e4zgWFUg5aJ6DYrX8SiVEfWEPgZ9qNDfn0UcNEC+yrAxUtiCP+hTvNwv
	 AYhChF0EHj+halxcmph2p3CJ+UXe+PL2VhUOuCj19xRXUIkfi43wsa1tvAOY6CKeoB0+p
	 C/yyW6ZMI0I88F4KdcvcNU7JfMmn7OYE9vychtfdfulgAE5YlkYF0gDcXgdSolHig1pBF
	 3gSCXm4tNjBLKX3a8oyLxzc/rDxZawk5sGzqJuPNoEj08lF2RmxBJNDQ6bIwxBFo0Htbf
	 03tB7RO1ItL1wYBD95igIgT9hC83O4FR5HL+670xWTtg20gLM/xq4v2na33SDpuLcxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
	b=ePOVSE8PEmiwMmkefxZiJnkL1MQLA173OmqDgN2yPd0AOcLNJrTwiQWmoY6MpPuTzipC
	 TO7yo0obIeTRs0tIhtNTJ5U7/AM2Mzi04nMlhlbmVxzpRiT49QNpVf7z7WYD9JKzub56j
	 wZ6V3QL+R4rGbsme8WfJ999s2tmYQNm/kAhL5qhFNvDvOEghQ44HSM95iLTPvy7oCx7w+
	 apw2ELGTGETz49C1GvRItbUBm6+7OabD839kqunNbLGois2Q5mwr2KQ5MjlpDLBZ2PMM9
	 4SanoxMCEJpNgqIkqbsl0i5K07m9N5MkNV/NN7WAEVPgwDq8pGIp3mlCq0rxChFmzIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZd5ZNnj;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A891606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 16:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A891606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZd5ZNnj
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso40770385e9.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 08:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302154; x=1798906954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
        b=MZd5ZNnjSnghZkIHIQsgqwoqsXWK/bFjd9pznDuJnAeHOug7pGshyA6MFealYBzNZI
         RaxOpbf8Sr9EJKkdPEFiUfIb8PBEM1KgrCB+hkdmRhbEb4FbF7J1IMVateHvT35MTSOT
         gHF4CcDSzWNd4QqY6n+cbs4JBHsZYhmrGfBiJo3cxIB1rIRtSt8kPwlMKXkxhVW4TSTV
         C53/nP0PpwDe4bcHotkg7uJYqEhKqn+GFe6+NulsdauHiAPkgf7QxV2fkbCI6KbymUip
         A2ZPp/OcPBKp4IigsyZSL2Pgk6DqL35flJ3kwMP5ei5ue0yIpLSqLZVl8afEaEPS2Xpg
         XSlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302154; x=1798906954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
        b=OoIwqWxSCkvvcd2OagdwVnN1VFY3uUasNlCLUixjIs2Qv2bsDnPv4Yfjo8X6RzhNPC
         ADEwXwM528LKEEVbHZhj28Rq/RKlz4nRtUhkH5UzvNGD0YutdAM+cuNPAvhWb1ZsY8aj
         kZeCxgieaPJSoD/preYmWJfpiQtttOdb0083zHDtRMia45sRMxoINRoqggahHFjMIVoU
         MwS0D3uKQe9j8NYtiF57oQHCpC0AEm+vXZn+DzpF0g2BotX810piBDNtl22wHZ1293iy
         fWnQdfWpInUbriZjb/2OL+HFj0D6F3cUECZAY0TlCIdPJ5izQSoYGLqk0Kugk7D50y2T
         67TA==
X-Forwarded-Encrypted: i=1; AL+hErHVIx5zTRvYQWXU41TUaimZpkjd0jTHydwF0XBlYTH5gwR6ON2wvNou2oCSVjMyVhaZ4zWOrgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7wR2c41DH7gUZqZqjLhOxPjCVjWxoGoKXEioKeES5a0OiEbMM
	cdSFCEPhdJGC8laNLFXelXkUT/vNcequkm+wQtrRZSEILr6BrOVjPPiy
X-Gm-Gg: AZFdTZcq9T8uBkH17DVHJVbsEIBpOoQnRwxc5d3OcX1oTWBXYXpm6jq8VhnhzSUlGjw
	nNxbPC5d6v6HbqcixU+brMUhTRAaGyyk4F3OyrsZ9SohhCT5IwppXx5yvIPbNDK1vMwtMn1ZmzG
	pvjLn4EYvYi+40iz+KX39kqnGN/DS1OCG0UHgYmtI199Km/hII/ESu8IQR1aGdhG1i6cj4/pto4
	22f7IWvuBuCEGCXSjok/yOnKIIwEh/hgEmzCH1tXpfaecmrUbePxpLJPr9JNqRg5TrEf3pQh1YM
	OyxBrF+8bpr8NYe0vGDQOF3yqfjvZZ6NHE7d1xvgfjT/R1j+5XizP0DNarfcPCnGx8d5N+eazfG
	Zzsf20n06gf35tPp8/uoLfh0NvyYYRAo9UW5jW76YScOKTxn+XU832Vo9sed4xCjST4itnBH1h4
	A34DUtRZu3+9/NLQgsJaFBowOwXqstdiF8NhUUdkNjQnWYwCbG5Un+5oTVIN+kH2lGJ+5MTf0wZ
	1eAKJ78Zx5ezK12lr1GCbTQOsMcDd2lle392L4qc7omV5OJF4cotAHgC77Bgp2geHQxfP8d7i0A
	HdZgiApvPgBr+R0kJWuWYskvq1BED3Wd3s2/KY5X2PMs68NykY5n1LFA
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr180913675e9.7.1798302154281;
        Sat, 26 Dec 2026 08:22:34 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:32 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v8 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sat, 26 Dec 2026 17:22:29 +0100
Message-ID: <20261226162231.1483233-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v8:
- 1/2: disable the interrupt in i2c_imx_end_xfer(), Fixes tag (Sashiko)

Changes in v7:
- 1/2: start leaves the state idle and clears I2SR_IIF (Sashiko)
- 2/2: keep the NACK in the state instead of i2csr (Sashiko)

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v7: https://lore.kernel.org/linux-i2c/20261225104133.1249134-1-mehmet.fide@gmail.com/
v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 80 +++++++++++++++++++++++++++---------
 1 file changed, 60 insertions(+), 20 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

