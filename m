Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953788;
	b=odcIgiEr4d9rpql7roDfiAmYQ/QwjTnp7FuORakmR8fJ61+HNYJZ/4GviMtmwvmnYAR2
	 2bXq1P2x/w5Zkohs0Lc3pnS1tyqCSFlS67PcNYeaFaJp6z51gq5of6v1aT7AfWP767WOP
	 E4eOfCM/NkPy4qSWDN7DT05TMEmzX5RYtOdcv/fp1ZHRXHEcZyITO/F1GUicI5ShcwZOq
	 qqpJtS4N27FKwsBZroAp+I1YKdm6munTKv7zMf+9/IwcMl4MqIiO3totl71SiaMn/JNOV
	 s97KrNmag5iiArYoCjX6GJgSGy2+CvclB1wl37IeTqB/kOp4GGA2IiS7tO1Bd8Fy2eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yki2k61oLwNcJz4lBKmS8CRDbSDtliD+xqjiXJ7ujQU=;
	b=eFQpDBKF4FgSzxVWHKvHJNkgix9hHnEu2P6aIGd3vMZOJVIVOq5oWH3hfeBcrzFq9RTz
	 2dMkalflSzKLasNLS5006dFktum2tUidce1N9Cgrl9Y8dIsl46PB6yR+NaA06JEn0ovt6
	 QzCfaaXlJgI10yrJ4QHp9Y01arHSjcsl7fDd6JfRUc0hMu/5yy8Y6adpmJ+vg+w7iOonz
	 mroI+tUNGy4NL0+PVvdYcWOwYUWiQUpX5qEZrXlKOdOpLKDABfL1XI9oGbBXDHkXQSaTs
	 noPxHtKO92jf2iqK/c9DJ3Pvab533exVYcCrYUkyZP/rm+14K7Mu93uVkEDOh4GdKEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wkXtH/gN";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FC2606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15FC2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkXtH/gN
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so210074c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953787; x=1797558587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yki2k61oLwNcJz4lBKmS8CRDbSDtliD+xqjiXJ7ujQU=;
        b=wkXtH/gNr3YEbowWIL3NyBX1jCe+PdpdYRgkVTe/NFng1ypYDv/hSQYbPRdBRrJkuV
         7FtXwFOk4zq0DSNQDsZPTiaK+81CLD/HoXHbgZjv5EfxUICpmxUFFLup1l9JQOQcmMuw
         IbnG78eSGvjvkfLS+TXUsxq51yb8SsnzEtyTRer35cn2MZkQ1jAuWgsFkWhrX/EmRke4
         yuqvPPSKw/sSXBzf11hOHTDP9+mcLow94/xPFfpjFrpwINtI4Vmy7+BAneuHdNOSxXKN
         1RdQl5k5ay7XLMBhGvcWnsnk+H8FnJ4ObR/q+uI14bUkAb7OyJkYF2MBMQEnGi1IaZXF
         3Mkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953787; x=1797558587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yki2k61oLwNcJz4lBKmS8CRDbSDtliD+xqjiXJ7ujQU=;
        b=PW8b3NmsPziPPissE9q/gfnFk329HjxAtdgMjn77ibWMKBgrrnxWv6MsfOQarqxGYY
         n+uyRjyNjWwBaoYph7OE/4qOp9iTUphrjRtKU3XFwl+uRb5EdSprGdhC3ShLwWyiDGF5
         di0xd8VrcrpNKLKQzvMVjq+sW2s3raG9xGsjCUBcVUOSj92La4b1T4s1Jj7lehx7oZK+
         4EN3NjanufaNHKnTEZI8uPOlDhnLWEMXPuCJFyNVB6/yPkuE701lHW83Oi7ur8qjpTir
         JkbTa4ekp1S4ZNpret5EMjL5ZLzw6T3P09am30YV/pDEOvpwHZGECuuOI5HBn7CKIRT/
         9APg==
X-Forwarded-Encrypted: i=1; AL+hErHjgVmoa/Hl6S9t+3B6Ki+YNUTBMPjfpH8WuWdcyz8BozfBK3QMPBl1zM6+f5waPqCvXYwJJJI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GaoYMQ8wU4wVaX41ME5OiP60iyzJDM0WRokSVeHyPFydMY03c
	+lvWsKhqzaIZJgJOEGT81UiQuMbGvaPTpY4FNXcKLTAkNfFw2c/kUR/J
X-Gm-Gg: AZFdTZeQU5LGBJG0o/ElykMGnGunckYk9PbQIZn616YzQjwz0nu9ESDA64xnnT8pOwi
	KLFkAQGzlhSQisgpL+O9u2uZGZ24Bvr9Z9ayNN6q6GrKpPmqhi4+CLrDtuIWySme7R371EzONss
	NyHpHST+y17uuMTRG4EXu1bV/MgjiF2ftmFc4MoGNcFMGwVhMItrcSGXDzQrVnDenFMSlo80FSd
	tJtc/igGFIxCCL/q+dj3N8w9XEqIASS7WhU7Cna0Oj73eaa5oo6OmZ8c53HX7apJA7ZQeEgHehY
	JD9/IfsJjrNbWAU9MWiTL1onn9W1Gox7gt843x5NXiSaeRoifd+SO+y915xLmo3hDsZ7GTDPy8r
	vjEUVBRuj9uYyypRLqajdFlCrhiOc3WWhzPuE6PfAmdY0NQOln27HyfdCdDeIKYILO/O3srtgpz
	t2xL2OKmUSQe0ZjyfRXuO9fUzI7B27YIEapnX8+qKTtZw2FOuxy+k7PXhVYFvHJXKzSw7VyIdXj
	xXdEojSo759Z7p0es/iEEVnlgwIq2R0B4/z8QqcidphH5IOjVke2S8CGi9QWHfv07pXkS3AE/i5
	SVtBPieyaSwBhxs+5cbj6wMuRQGuaWVoR4WD
X-Received: by 2002:a05:701b:418b:20b0:1b5:d171:ef99 with SMTP id a92af1059eb24-1b614e50421mr1161611c88.27.1796953787159;
        Thu, 10 Dec 2026 17:49:47 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm428363c88.5.2026.12.10.17.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:46 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless 2/2] wifi: mt76: mt7996: bound TXFREE MSDU processing by header count
Date: Thu, 10 Dec 2026 17:49:37 -0800
Message-ID: <20261211014937.2958293-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014937.2958293-1-yyh94306@gmail.com>
References: <20261211014937.2958293-1-yyh94306@gmail.com>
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

mt7996_mac_tx_free() unpacks up to two 15-bit MSDU IDs per 32-bit word
but only checks count < total in the outer loop. When a complete final
word contains an odd remaining count and a non-sentinel upper halfword,
the inner loop can process and release one extra live TX token beyond
the header's total count.

Check count < total in the inner loop as well.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 2e855a90..f99f74de 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -1521,7 +1521,7 @@ next:
 			continue;
 		}
 
-		for (i = 0; i < 2; i++) {
+		for (i = 0; i < 2 && count < total; i++) {
 			msdu = (info >> (15 * i)) & MT_TXFREE_INFO_MSDU_ID;
 			if (msdu == MT_TXFREE_INFO_MSDU_ID)
 				continue;
-- 
2.43.0

