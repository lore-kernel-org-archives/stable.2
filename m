Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753442;
	b=NDLMMM4tjfyRD29LbUiNFYfZ8E0tr/jOLQK9/A3y57G6xyoXupf7iMO64gbjtLmmwdFL
	 oAMGP/jVZubie6Lqtrw0N9V0P7SWrWG+9ezcxkAOgBhUE0h+x1o83YSygLcKvT+HLcyni
	 jFBTPsD2wa/mEqXjqxw05Rw6vCm1Gp5a0SpeLr1aYN2u1t58DyqLPGVntcMxocELXNCol
	 OK0rM8qesrwjwHQiRupJlRtWxtqfTcsoXDvXlp2kCbDOqgBYgjIyhdzxhi40PNJHemwD1
	 xnlKsHMo2S9jpXmC91ie4YXWOIN+NbgweQ/NcsT4CjHkhLc3DdqFG8smcbRwkPVadVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
	b=D3jk7jSypqKpA5k+wxaCVPwXAeWJvhGGg02F2aELKcSUWFJBib65rHD04Ew/vOfwjLrx
	 5JbFGBj8Oleq/m5vBAr4gUhE0xZ4L7EjvL/TwbMYM+9MjVC5tkvkTI3B6WZU42oCQt9mh
	 jVnqUpyXMYycQhs8Ir6sv36PSHlDq4CeULMsqiEPu0bngb6aN1zFhL77sDL3ZywfMpxa+
	 EtIdXFGbcFbxjhJQkectRK55bcX5gdlG2tmguUQafcw+PBEkRm8AHKiSEIxJGpEiZUYQg
	 scUd4K75m1hu009SBfGZ2Ip/Ns3J8EPvWIbkosWG2c/ZiELW7jP6ps1GdgBIiF+l6RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ1h8dr7;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6412E606A33E
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6412E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ1h8dr7
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so190815e9.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753441; x=1797358241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
        b=mQ1h8dr7uenLy1gWtdlqwzWUAjQOJGVRNa4G3EEkzOtWENNNk14D7+PdPnCDREvM66
         tAyDkydVfKkaIMMowLTW5C5G07ky7LfjvAl+JSitsl5gDN5L3NyjBXn3xbHbPF8Bx882
         QGBf4uwNyldZzBRz3dGbCv+bfc/hz2O6jS00mXbUC+EvHQioJpDx7KmSCh9VUJaHXl7V
         GxpMu3DOSBo0GJ32rAO805BpAXmgGZzR0xZBy9UhBbtSAGPJPxKGplqPExZRYIFVST7P
         RlNiZWPXrYic+0WcoZoLGI8yEaENdRxDLRGpzVNx6a37OlVvTk08/ZV9fnb2+IsqvcPW
         pBHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753441; x=1797358241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
        b=pvrpT02F+hkf4vbSroYVtyyfzTp/1rhwpptK86vpNOAya+1Nl4J7r4JXwoKB1XivvT
         PWr/6WzGcxQYofsPG2M0A5BWPOiwQAsT/NoXEAFtMDSweK6aOY4Gsa8in/iLlIXDVmc0
         dhIdjvNrcNnhz9EkxhNztpNPjnnKNX+nq74/+EUsz0NU8f1SXDD3tqM5jx8KTppUbcWq
         bA16rM1qW6xRzrSu4FqM88iNegO+US8s9GvTmIiUyKFLzRzKfyxR9ln/DaH/zDuIqVys
         lAmPbt6bl//T2CZHy37xGH9s392rsWNfZbarxCFveGT/3a9prIWIR+pCDAiH+wwNp4h5
         MZnw==
X-Forwarded-Encrypted: i=1; AL+hErHStcXk58ixnSRuWPBwMRYyUhoxqm32oZmBScMeoc9dE+Juf8PAgZWGlzjRMok7aTP0mwNrNks=@vger.kernel.org
X-Gm-Message-State: APuU4Z/manna/ITGTW/+wc1zILfsSey+kHjhw/n+/AX5Jypny7kVKgJU
	1MKGxDHGT6QytJG/P8uVkH3jAKFJL9g2xVyAALbr1nvoL11CmItMAYMY
X-Gm-Gg: AZFdTZcMISCbCOU2z2tCvr83ZRbLCNgc9I/sEeCIIZvbDOuY65hmia00FLRd+qG+bK/
	bfmhZLqpiq0+v341mMsJFi0bWdQg8bWy1rTM5e2nkIEGBTVzvE51+F2oS1g+boCTq9ioBkNNpMi
	CCibK49G56K7KFFY12ocYq3FMBzC2DAGwUa1IuGO809m5CcHqqv1TZY0iBE8sg4FmUrWLu8lnFY
	9eiAbAeesabIS/ZnsyNSHw2lh/pQeFHHMv//8zZNVqDjJ0vGMOo39p814jrcgJKlafxONm+f56W
	nIzdFXq7u/UWili+QQ41LdH54Wc6MZcCtUuC1y1cujkXXBa4/0cP+ZsD5mhMweH4ZZ0OLrBfvfv
	aj81WTbGKM+OVe3QKLzJJ3bQJP0/fz2HWshdNUthIGdIhUVlfFuFjihCaQsCPyqir+QyI1IB/9N
	o5HbGULMlalDysCIPj1Ebqkd0Sh6pWNQVyRQvPmblxWED/O7plMUBmS5NYLYK36EAcKBNI7DKMe
	tB4NIOoQJk1X0ekTugvg/RM6wnZ3UsGiiJK9FzC4ee9BVr1Vp+n3WxDDMb1lvlcKVgvFvdYgKQp
	mS2FSlD5A0WOdK/zO1WqDwBIUWFCyCTE38c=
X-Received: by 2002:a05:600c:620f:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc0ed34186mr3024115e9.30.1796753440675;
        Tue, 08 Dec 2026 10:10:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:40 -0800 (PST)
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
Subject: [PATCH v4 1/4] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Tue,  8 Dec 2026 19:10:33 +0100
Message-ID: <20261208181036.1795541-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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

A failed DMA transfer, such as a DMA write whose address is not
acknowledged, leaves its status in i2c_imx->i2csr. The next DMA read
then finds IIF set, returns before the address byte is sent and reads
0xff for every byte without an error. Clear the status when a transfer
starts.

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

