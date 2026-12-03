Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258717;
	b=pujrdop7/f5cPV/kNR6QKko02tAHvS74BELJNwg3LPN/J5PI0tnBVX92oiQiUU7Tg7ri
	 jGpPXF/kAlNhPvac3qLUw60oCYWZBTS9ElTNut/PjCLcUQOpLqkpNm7F1Vrx/JM/NQWMn
	 eXN6QhCsaYxqhDudOuUWvFxJSA7R4CGSor56s+f6HTDEWlyuIOA66X2ZTO8zahbgQgwIO
	 up0ZveNJ+MuOaYtTzu2p7vJBZvMaBJJMSpZW69knYdqckXpAl1fVRGiQAQ1rKiUvj20Iv
	 tDhlwneOMXpRc7s4IuX7zWuYMo+qI+0uJEM8OdcFpvnrv4UZba7jRuh3WCq6UW+EnTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=in0JeUcFFl/exisfhhIDXSkaR490yc9HkW0S1pX6RlU=;
	b=wmZ8Zuz0z6tQSkWc+EpCRNy541qj69IB1bN3kbQqjjuCgpRaS7Wy0Hi+mdQKuovxnlz4
	 jGJtKfdeSvSArQXHDT2xg6eQhRvD4EeC2bByPZ2C2LwPahBTXlrXVWs8pAv+1hkRWEVR9
	 EozsmdPGCvpeMWJ1V8TR9T25MBL4yd/mzouvmY9IaJBbWe1aOxjqhsH1vvRXvzHHOeOX0
	 7SZcAX/ucbnjJES/PeuhLY6C1saBgd7Xgq6bCTPFxQMoYUdn3xHN272o0+DrytHihZOP6
	 St6EsvWGARseH1n3qzufvfEGkx34hWsGtC1S6J4fyECy00yiXLeyMA8wROr6d/lWujQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLmMj073;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E35606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 00:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E35606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLmMj073
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so9374187c88.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 16:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796258716; x=1796863516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=in0JeUcFFl/exisfhhIDXSkaR490yc9HkW0S1pX6RlU=;
        b=HLmMj073BjKJS7oiweXH95r6nmX9G3SA9Bwxbmz9E4aVPn8GG6F6Mim8z574FJjdbo
         LKyzWohu4NGgz+z5dsRSjZxfFWVHmLWw//wPo6s/g+7yoQ2MA49qFfBHeuH4kspHdxzo
         BUC4fMsfFYkcAoqBUy3HqrD3uj7HQolANDQRYNQ0u0qeoSATSXJSuY1p+9qClqjqu+ES
         U0rykqf12d36GkmrJ9nSI0MovMKAJNr844YPPf7bCLbRS+gcvqMTE3ZYeisPj+dAVFxt
         1fdF6WGKyfs4PAXdeueVjFcYyQadbH3YBIYvw7QZ1FE2B0kAdDK4qUIj0vhxkcA5wxuN
         xcZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258716; x=1796863516;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=in0JeUcFFl/exisfhhIDXSkaR490yc9HkW0S1pX6RlU=;
        b=QWnRLm32vsdVNJzcJhECCRRWof+GnD133rsSEYg2RCBZUwWOGK55qpQyjIYiYHEQmB
         ePyU4BOatXuQe8Hg/uK+PULOeTG8g1nqbvVYxJB0KgrwEVNWSx15YElsubGlE+ekdDUI
         zc1QsmoQVabm4rEepcSzEWJIaCMeExypMJw21WN2oNUMRK8DYe4F8oq+7r7+81zJ1WBi
         uZmMrFDeWy4EAjDhQqh3K0yJocLyUX71BVn1jibN2RdK5jYwuCvlxBjtkW4v94bcy6Rr
         mCt9hwMXEhAR8+9CpDtY9WsnTfmJz7spSSpXQW9yGvqg1zGi0rA/VYXadrveTc90Jjqg
         Em5w==
X-Forwarded-Encrypted: i=1; AL+hErG92wwvwA9n8d7w/30xU4GLFai0eU7OutblM4i3iWtmtKzMEyLsisOjhteBEo1efkLQm978g3Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fyGCSO9rc1lxiR8hRZySK0MPTSWQG7ZQ4x+WguiNjQBsuZytz
	/bjMU0gl8TG2qL8qRXb4aKhHmkmVr46SC4oUq7gs/eRMIPwzR3me7O2w
X-Gm-Gg: AZFdTZfkZTW1aVJaGDkSCmr649UY40UWILVAxbyIGNZCBPNHRN8ljofXbDaotx1+67H
	RdFwIzFpTOyzJVSxEkhJSjYDSaIBFSjN9INel8Gu4uLvaxw2wgKdw7Ki250hNpOuxB9u3Qi8TNI
	40Kwf3NyBE9dDofXf3/lP16ogf44OoDdgzbR4yceiTFlDe++fzNenOMMo5d4hLvMGzjVTFTFkjb
	gsgaTORYKMTFhZl30j5pFYxOMQmYNsuPP0tAC7ZOkllj2pFOLbcZmPwXtTzU2P4USPzazAmPO8b
	ZObwPkqFoQuMTiWL4DS8KqDQsf/7pO57/OCrSoB0mnABFs6pQ35ycNyYXGp224f6DGIe4PY/5u/
	0fykyx7ZLTKZUADlBYh1QndeERxf6AP1y8K9Kz9XdWHdA9qlaqlS5qnQGkENOPLRjTLRLuNL+ra
	or3uwreh7p9nZD3r/SCZXLGkcxH6SbjtCYF1jIl2Z4U/tPD/I4L0FW3LhhFqU7v8Y4nMR0F4iaR
	RsHU0l6bPLwCsKtoMCq/a/orcblCFRMFpn9DCXhjeFLUX8NafkF464Af49qKegILpD12s56EhYt
	Tj5jwYWG+SobRvVnzCqvROG0uG17rWvgehIWnJNtQVVp4oPO7yjYMEl2E85DRu+ew1IwjHiJRBV
	vlcwocDGFto7NUUA+ldF8GYldLA74tqoGh17l8rYmudSf0l/gsFjd7znntGO47rAggxzP4zfNTE
	VJ1+iOF1cm7unhUadJYneXiKM=
X-Received: by 2002:a05:7022:5f18:b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1b55687ea53mr34533602c88.10.1796258715635;
        Wed, 02 Dec 2026 16:45:15 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm110860772eec.20.2026.12.02.16.45.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:45:15 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Srinivas Kandagatla <srini@kernel.org>,
	egc112@msn.com,
	Rosen Penev <rosenp@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Subject: [PATCH v3] nvmem: brcm_nvram: don't cut NVRAM data shorter than its header length
Date: Wed,  2 Dec 2026 16:45:13 -0800
Message-ID: <20261203004513.109717-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

brcm_nvram_copy_data() sizes the data by stripping trailing bytes that
equal the last byte of the region. NVRAM content itself ends with NUL
bytes, so when the region is padded with 0x00 instead of erased 0xff,
the loop also strips the end of the content. Since
commit a67e2c323a47 ("nvmem: brcm_nvram: fix out-of-bounds access on malformed flash data")
the header length is checked against that size, and such NVRAM is now
rejected. On an ASUS RT-N16, whose CFE pads NVRAM with zeros:

  brcm_nvram 1dff8000.nvram: NVRAM length (2600) exceeds data size (2596)

Extend the data to the length in the header when that fits in the
mapped region. The buffer still covers every byte the parser reads,
so the out-of-bounds protection is kept.

Fixes: a67e2c323a47 ("nvmem: brcm_nvram: fix out-of-bounds access on malformed flash data")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 v3: add Cc: stable@vger.kernel.org
 v2: remove Assisted-By tag
 drivers/nvmem/brcm_nvram.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/nvmem/brcm_nvram.c b/drivers/nvmem/brcm_nvram.c
index 1935fe64e7ae..e0ed18890f83 100644
--- a/drivers/nvmem/brcm_nvram.c
+++ b/drivers/nvmem/brcm_nvram.c
@@ -66,8 +66,10 @@ static int brcm_nvram_read(void *context, unsigned int offset, void *val,
 
 static int brcm_nvram_copy_data(struct brcm_nvram *priv, struct platform_device *pdev)
 {
+	struct brcm_nvram_header header;
 	struct resource *res;
 	void __iomem *base;
+	size_t len;
 
 	base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
 	if (IS_ERR(base))
@@ -89,6 +91,16 @@ static int brcm_nvram_copy_data(struct brcm_nvram *priv, struct platform_device
 		return -EINVAL;
 	}
 
+	/*
+	 * NVRAM content ends with NUL bytes, so when the padding is 0x00 (as
+	 * written by CFE) the loop above also strips the end of the content.
+	 * Don't cut the data shorter than the length in its header.
+	 */
+	memcpy_fromio(&header, base, sizeof(header));
+	len = le32_to_cpu(header.len);
+	if (len > priv->data_len && len <= priv->nvmem_size)
+		priv->data_len = len;
+
 	priv->data = devm_kzalloc(priv->dev, priv->data_len, GFP_KERNEL);
 	if (!priv->data)
 		return -ENOMEM;
-- 
2.56.1

