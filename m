Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344120;
	b=4QddfFHGhy+927ZPK7Gp+Uz7JsyjP7KTJu6pio2HVt1k4vDEZ5zuO7ijSEg7C3OchkCh
	 y7Ay+R4Dm2hcv0ZVxV0avaEvTYbQxf4Mk1bhnRuQuV+5pwb8/74tM8QYigYMD0NQs2Yvq
	 nXP/sjakOGx0zGDl5tJ9LSFVLgBvGAgluO51gtiumhqSF5txyY7qAPKrSR4NdF7LRVt8B
	 0f2mIGyVvSfnziu2tIardM0EUNUBSyirNEucCHTzDHVwPeXI2uMbQzETW//ai0gxxJNtI
	 CzLNXjYvz1UumQOeW7FE/jWGCwMruiN3CVc1Q2lCN28RzNosjYfBTBsyKeaRsSbINCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rgk/Dhsi0mUZe1qiJqTxxEiCpt11YXR8x0csxhKEs2o=;
	b=V95lKiBJFM8nVHax84gfJPS1u9qFJ9YCa4xFl9+lMYfYNqsA0pH5gpMX5gjoorjIuZUL
	 cGm1eRkGMHvexFnFm+VbFHXRK7Hn2FEgZuUtSgH8UhwtLgqnFbMpITdXvGF2r27aznEWL
	 Libj6mbahZN6KdA1oh1xhQ9WmOGxSrFnPOOspzEaY/L1kIA5rdE1z7tr+m9Ls5rKNHUgB
	 niDZJBJ6aR6XaX8Q1c4EFXPb+5EMbkPHQbZye6qREgtJ52W7jueHUqep/tr0D3N8+vpQU
	 XwR7sKDBlgZPAldGIOI+wT4CJ+LpRQsNdJYHYCZazXhEWBhqAcJmHC8CCbGeryz3ZeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAFtJQFK;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6887A606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6887A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAFtJQFK
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so549863c88.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 16:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344118; x=1796948918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rgk/Dhsi0mUZe1qiJqTxxEiCpt11YXR8x0csxhKEs2o=;
        b=wAFtJQFKlsDop3BMu8k6QShL4wnTnhP9f6LkG2tXTHQdiZ/E6dahzhMtT1osGNNr5C
         m4OOTh8hTu8wmwmxjsNWJom7F52yVSHWxbyAdW7JTtBP+Hb1F5XZz4faYRDe3K/SVMza
         Z1QL/hsPGUQEYGE3C7A7TvWtszvggs/xQ+Z7LaRyIWOJv1QUp1JLnO1Rqk5eOZBaZQeA
         whpelw8oi81z8flWGtq96r0SzDr/PYb2XBBVo/csK3JSk7bzs1jFNBHk+CIZ1WPvYzFH
         7eiHbER0hUYL65r8ew5MPcyI+z94923eSTgokARAy6cQ1JuSxQVP0J6kqJ4I4qQOU2sQ
         fiJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344118; x=1796948918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rgk/Dhsi0mUZe1qiJqTxxEiCpt11YXR8x0csxhKEs2o=;
        b=YIH3u85DEIstQB2/HCXvgtI74h0mSpntN0moFkw8dR54iRswDToX2iZrFslGpPFnvv
         pzHs2TTFv6kwbkuQ6kXK3O8Mc1LTjZx+ZCbw9CFI1oD+R1fg+GYXqj0+LIcaG9Dn2shw
         OyX5uicowExIQHMnAhxgXzTpkOfXTVcDUug0Uaot7dABihWBIB8P1j4zfx/e/g1BNT2r
         nlUK0vrSLXbaqRd1LLPD1hjY55Qa3ch/Ob9bg2gl6yo+cZBkBq6OtCNImpd+eb8RydCC
         1H38dT3l1gCFQ6n1RIAl8d1Q3V9fUHFiRhmKujjzQGIpvsJS1VQvnbW5xz7O1oE++SW5
         xNNw==
X-Forwarded-Encrypted: i=1; AL+hErGcoWvx/jsEeODmqzFxg2VH3QYEU2lI4PKgD+HGIBdDEYj8vHO90q0CE5EDMtCTziMj0w9HupA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/dmrHnsBwpGa0F6TvsWQcx78sMKfRlHn+O+Cz7+A4zYjJM8LG
	lxA2HrIKtTCdE0RKEig6ryhA5bcy4UzEXU3uWAooyCq6XiIZPAu1Np77
X-Gm-Gg: AZFdTZcS3UxqqRV57aKm9KyHTb5SvW1DRrKA/+CSpjj4BTDDa7AI5/ZBiTpqShnATR/
	UzOK+F9RpyV9nxylu9uLY0ycb3+r0JxrgGQfvlGzqVUlQrnpKYgDVhDkzXWBcR8MxxzHC0D3IBV
	e8buhb/UHzPEd5TRYpD4yGvnXMzMjHrspi01BN6UoT6aVtFznLxD9S/H/jlUAR75davm2B9jf8B
	CkggxlgizaBj+8uattn9MT2n3HYrVcpPhWCjP2qHTZjNMg6iPLjsPfqg9UK3inJFSrQc4eT+SPc
	ax+TitBiNgcap/tjndTJtXJM8u4FKPaNKjoOOpTvOWL2z2WJ4kWx7w/WhZmLi601hmN7rOPG/C6
	deyqD244559uoscKUsZo3RM7cq/IJ5ehRj5Z+0Hkhh02IqxTPBF+StaKspWwB6Q9GoTkPr6ml5Z
	KKo2fVtxlDqeZlxoYukPt42K3XldkkdBHyMhISv47kCE03xdH51Rn7wikLtu353jNY+2GiPCNau
	9sijHmMhbaolIJ46TZcCmiBqXfokLt1x/V5eYIgx1Ovm9FHx0G0HDPNCqbfkvdYkKvPZwKBlTh9
	aL2tOfKO7aKsf9IFCNH/SaTECot22Xjh/GgXuNhTn88fUMgDx0/7nLucTLivD7df
X-Received: by 2002:a05:701a:844e:20b0:149:1b5b:1f25 with SMTP id a92af1059eb24-1b5d711253amr443034c88.15.1796344118442;
        Thu, 03 Dec 2026 16:28:38 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm1887134c88.4.2026.12.03.16.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:28:38 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: p.zabel@pengutronix.de,
	mchehab@kernel.org
Cc: m.tretter@pengutronix.de,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prasanth R <ragaprasanth@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] media: coda: link to the VDOA to fix use-after-free on unbind
Date: Fri,  4 Dec 2026 09:28:22 +0900
Message-Id: <20261204002822.4067915-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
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

coda keeps a pointer to the VDOA driver data from probe, but nothing
keeps the VDOA bound. After the VDOA is unbound, its devres data is
freed, and the next open of a coda video node uses it. On the i.MX6Q
SABRE-SD:

  echo 21e4000.vdoa > /sys/bus/platform/drivers/imx-vdoa/unbind
  : < /dev/video10

  BUG: KASAN: slab-use-after-free in vdoa_context_create+0x34/0xbc
  Read of size 4 at addr c9bd9448

Add a device link from coda to the VDOA, so unbinding the VDOA unbinds
coda first.

Fixes: e7f3c5481035 ("[media] coda: use VDOA for un-tiling custom macroblock format")
Cc: stable@vger.kernel.org
Signed-off-by: Prasanth R <ragaprasanth@gmail.com>
---
v2:
- Signed-off-by now matches the author
- Cc stable

Tested on the i.MX6Q SABRE-SD with KASAN: no crash after the fix,
and coda binds again after the VDOA is bound again.
Suspend to RAM and resume still work.

I used an AI assistant (Claude) to find this and write the change.

 drivers/media/platform/chips-media/coda/coda-common.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/chips-media/coda/coda-common.c b/drivers/media/platform/chips-media/coda/coda-common.c
index be37ea568..48c18533e 100644
--- a/drivers/media/platform/chips-media/coda/coda-common.c
+++ b/drivers/media/platform/chips-media/coda/coda-common.c
@@ -396,7 +396,7 @@ const char *coda_product_name(int product)
 	}
 }
 
-static struct vdoa_data *coda_get_vdoa_data(void)
+static struct vdoa_data *coda_get_vdoa_data(struct device *dev)
 {
 	struct device_node *vdoa_node;
 	struct platform_device *vdoa_pdev;
@@ -411,8 +411,13 @@ static struct vdoa_data *coda_get_vdoa_data(void)
 		goto out;
 
 	vdoa_data = platform_get_drvdata(vdoa_pdev);
-	if (!vdoa_data)
+	if (!vdoa_data) {
 		vdoa_data = ERR_PTR(-EPROBE_DEFER);
+	} else if (!device_link_add(dev, &vdoa_pdev->dev,
+				    DL_FLAG_AUTOREMOVE_CONSUMER)) {
+		dev_warn(dev, "failed to link to VDOA, not using it\n");
+		vdoa_data = NULL;
+	}
 
 	put_device(&vdoa_pdev->dev);
 out:
@@ -3220,7 +3225,7 @@ static int coda_probe(struct platform_device *pdev)
 	dev->iram_pool = pool;
 
 	/* Get vdoa_data if supported by the platform */
-	dev->vdoa = coda_get_vdoa_data();
+	dev->vdoa = coda_get_vdoa_data(&pdev->dev);
 	if (PTR_ERR(dev->vdoa) == -EPROBE_DEFER)
 		return -EPROBE_DEFER;
 
-- 
2.34.1

