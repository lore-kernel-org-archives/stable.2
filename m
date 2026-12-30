Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622943;
	b=Dm4ZeUx+zxEdokLd3KXKH4QapZvrW6O5pjTb/4ReTUuvdMAxt/25GLkx0I6y6dVZJewJ
	 GOEpRGFcq4IRfM/69sQ3YnxhO+WLvW94axyhZEAYk4NBg5NwpUNVBk9Bq93ijB2dmq4VQ
	 JUZwcekRiiThxahaT14J/SGy1IuZHWnjr63rUAot2gT8FfuYb+TBTVwqojBmcycw1B4XY
	 szY0A7Q7eCxnwnncezN02G93QKu1+GBju08X3sj84lDBPbUr+82xmu20jsvKcfHZ2POXF
	 QzCDcWPVjxc2GR1nK1UhtNd5DgapasxeoSPxxrXYdOpBalgzuF9yI79h2NxdlEJx9Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iu5rESvvnhKVaJm9Ovu1SpyXkvW/LgE+QAEfVM3D4yM=;
	b=gmiN6u8D98pmmwR6P0+bWUq2tJgeo1p6Xu7cRQZU77kj8SbZMXY3+R7rU+4foYrVGt3a
	 iBFsmWWSBOiXNZqpkta6PcjS6A1gIV8U/35QrwGclrjbsfgNdnUDPTubYPpyHyCh0Tanx
	 pFsgGVAW/XXMgtLPFwsI2O2nyVu1MJb1ntd9hub+jtYwk6mZv3Rzsu4H/qsYom4Axcca7
	 Z9KSfThAA6doch2VUI7b3jO7tTL1up+gj50SWES4dkDpYZL32swjaEg95/Fco//xqAghX
	 kSPLPzFGc13/riFIZSwsgpz3e6uS4pQZ8xRZm77BQAIu97MW2J9dcRn6nLK/RSXdobg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBqlRWbT;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBEA606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FBEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBqlRWbT
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bca87acdd7so1317040a91.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622942; x=1799227742; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iu5rESvvnhKVaJm9Ovu1SpyXkvW/LgE+QAEfVM3D4yM=;
        b=bBqlRWbTG7oJsdxoall9tNTePvIanIPCtwK81l5pPNaYrfONhYtLAZtOWK0jc6oFGQ
         fYMUdxsoe/yUgjKseveM2rF4zi+cGimlFdt2XFIUkAN8bEFJPLYA5/We9ASKJX/klgqy
         9Kh50AlJr8PPmiYPoxMy33Eb+q+APbU6vwJ9shJe/eJ1ghACGsxptdi9NCdKACi+zawz
         1aJt3VizdGYmDOpeKKz8AX19zRBeu81E6fBf5bVc6D0zv8lFipk+Qx5klZWt0DMw2tGs
         YvssBov2cH+Mr7cp1l0IH4mzWTIPkF5ErfwkzGH2OUOtUZkQ8YDAPZmhmCBAZV+giraX
         D3gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622942; x=1799227742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iu5rESvvnhKVaJm9Ovu1SpyXkvW/LgE+QAEfVM3D4yM=;
        b=tvgq0pFDG2gaHgUcI3hvhmuiSSUBCF6n8tnemcBvoCmUA4lrRunHYE3J7rFzEqwQg5
         wDCBjk58PnXZNNj/Yzm0HjLAq0AQgjvYDf6SK26OFSXvdGWjKmeXojfZbNTcys7WT1ef
         C+YM8Tqf4MxxMY50wTzFiyZcOc0yQR+6QBHMXufWUiKd/73EU2LVaPhVzApfG2DDDGaV
         021hUYyzbrRBzy6IxQSgfbseGFqnp4FP/KMvA36s0DLZZ5LrJceAFbbo9xcn49BznZxW
         TvzfU+jclfa+Fv9qVXRfJ8GJcogbQfHn1gRur5vwx9zEb9bcrtv1bCIvjXAzsEOM+GSr
         LRPw==
X-Forwarded-Encrypted: i=1; AL+hErHXfUv3oleOXa9xdDx0l5UGL+3qfdYQhmO8dZd59NvXsWiRBGlsNulVIDLdBhbfzEdt5BdFJiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6XlMzgXT6WT+StljsYzs7Kz8gSdVqfvYfZpe+u+K/kW77ksCs
	Bt2qqSckIZFu9ewcp4bxUH13N4MdD3tQU2/+x6vsc3ja91u5TwDE1oIVb3td3Q==
X-Gm-Gg: AZFdTZfCnjEGfyv+wOyWnFPV0Kcl0hBFfyX98ROU/Sfq+9YKQ7iSJbuJSKyuDBUA8lK
	sbjZW7eACBwld4/DGGg25vnHaqnX2u4dJWCZB98B9xja8seWVollRNHEPmXdgTko0Eb76QzicgH
	Q5YeJzC1R5G7vC0KrxdtOa79rw0cJ7r3loJRc3AasFuj9lcl1vD1qMUaAQo8hnC30w9NgC1uz3r
	3hk/6IOafhIDPoedxYHsO0OGkOjmpuy/zG5tnqsTyRsc9iHNhdNUDfP+H1+e0Rdj16+mav+ZAJq
	tt35ECAncuPKyIVQKdoI1kUMbW6+QtmtG3TLbNvJBinsyGoxVVvCW3tw4AUVeG+AABBYqCVHfNv
	Q3J34s4lW2QrDO0FJ+/M7OKa6UNkOWkDlxwL6e8omVAy6suiVSATCiKg7tmLWgW8xbtNdwvST06
	tJqNG3sXXF5tQNGZ2YOzvM67HC+cOjc8Ffa/+jV7InVzSitdENxxvo7FqDJR2b0SkOI8iOy98cP
	WSW1LEu4kXp/Fzz3hesR3uGYnBgOvlvJ1MqFg/v3ZvyDVs962Ol1uN1mYm1oh3MCv7m+ZzfhLah
	EDQTM/27bIHv4450fdPLi57J2IB2PahFo1o=
X-Received: by 2002:a17:90b:4a89:b0:3bb:89c0:9ebc with SMTP id 98e67ed59e1d1-3bbbb7cc8f8mr14381844a91.34.1798622942514;
        Wed, 30 Dec 2026 01:29:02 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm10163171a91.1.2026.12.30.01.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:02 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3 1/3] wan: wanxl: widen card->irq to unsigned int
Date: Wed, 30 Dec 2026 17:28:50 +0800
Message-ID: <20261230092852.1505970-2-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230092852.1505970-1-0xbeac@gmail.com>
References: <20261230092852.1505970-1-0xbeac@gmail.com>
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

struct card stores the registered IRQ number in a u8 field, while
wanxl_pci_init_one() requests the full unsigned int pdev->irq and
truncates it when saving card->irq.

If the platform assigns an IRQ number >= 256, card->irq either wraps to
0 (causing wanxl_pci_remove_one() to skip free_irq() completely) or
truncates to an unrelated IRQ line. In both cases wanxl_intr() stays
registered after the card and its net_device structures are freed.

Widen struct card::irq to unsigned int so free_irq() always releases the
IRQ that was requested.

Found by the Sashiko review of v1 and confirmed by manual code
inspection. Compile-tested with W=1 on x86_64 (0 warnings); the
IRQ >= 256 truncation path was verified by code inspection only. Not
tested on physical wanXL hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wan/wanxl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
index c9873f0..a1c6d2b 100644
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -66,7 +66,7 @@ struct card_status {
 
 struct card {
 	int n_ports;		/* 1, 2 or 4 ports */
-	u8 irq;
+	unsigned int irq;
 
 	u8 __iomem *plx;	/* PLX PCI9060 virtual base address */
 	struct pci_dev *pdev;	/* for pci_name(pdev) */
-- 
2.53.0

