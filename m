Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607287;
	b=Ip/+X9PTEvLUWhVQ9PgUv11pzh07qfMxn1HbpQn2S2vuCpuJa/oKd/oh5HKinDGj1OD+
	 iLKkBahvDCQsniT12izYtE2hFsyJ67vw1Tnnrxxe7LQu1Roun9L5OO7MS+Pl1tZ1iHO1+
	 umDhZMbeKbeSyGB5g92OWQAfbzOCKPkSSWsMJV289vPYgUplH0FYwTAayg5OkJWykMY0N
	 vPKJ/6Al9MLCb1MLpZnTKrgXpB6jxmr7qOAzOvbX7qZ3AJuMxGjwHaY7kGySBB3feh3om
	 c4v/vxg9qVmIxOGzr5y6rOsKGAZ9fOdtLJ6uCrwJmXMa9uYMUnXNySPWmNqvnVSduLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
	b=rezOyVZDthYqJ4ltCKMsFPDFnaNbKJG4dlnFYpu1LKCexuQMOUBwijigO87GQMucWUYs
	 I2hk/2rFH/F63MVPVZ4BNdFWoECXMwi3jMrQbJvDvFA7l9+9Cvx388IKE3c5wLGiFdShD
	 x66KLCT1YAhu7DtRv7c0P+4LUrjV0dTXGHSHNps1hMaBx87YaUpHRLF3+96gMwaTtred9
	 tywX1qBZhIYWhKKj1emwI37y1sbZf7UalEKZRbr0hN8DVcCm47cjU2QKw6rK6c9brJbqg
	 s7IA9/PtujT+Nrj8xWzwx3q4Eab79DYqH4TB42GTCzMXhz21ed5rwD+xH4GXzgMFclA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnoBFlND;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55A6606A332
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55A6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnoBFlND
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f4f5bf835dso15653135ad.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607274; x=1798212074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
        b=WnoBFlNDOm4/sJv6FC7j9HL6KY5qo8znf7hRddrvAtaIhvmcGXSNDxR10r8NqDeHrM
         6lmZNCSMcAFfgxK5sGQAZ2avgvC/coCCvXiGIWG8CoqfQwKW0AjKNcdvu7vC6XumkAt3
         o2CANKLpTqhZDxpZCaQ4kixFl0UbFmRj823m4IvqL5TGhTtZMjG4i92X2veViRdE51m6
         6l8rF6fbhEp19Dlx1JOLsLx8AA3q8ZOoH95wmq/JnltydiNLmjeFbARo3apArnH3wtn0
         LLQXKMhmvDQsD0vs8AuHi5JN+3IwTVWDpUG+4cKwr0lWqav9BPuv00sNXJAZ5A573DB2
         rymA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607274; x=1798212074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
        b=WTXlhvsAxjiOlXyyS+BUw1sowjqJBWV3e5cD5U0aFXZYNqZiKsjSTTnPdcnw/b+S3G
         gApf0S4DWjEAGy+Bm3tJD8jbTceQdAyPtyQBK2UKXJciGNA+/6CUI7dYH9iWXjiQQWDu
         JPqeL5y3OMDfMTA4A4x4hIMxRHOB3ReBYcLYuBmI+H8Z/xMPGDa8mvp15zKRVpRvlQeA
         vUzdXL++KlmT/Rern6eP4akY/34fh8W14VRbfzXXTe2mbD/pbZhVdg1pzi4YlypU1DQ1
         JeLKUBqJBmlLakc5w8+NhdsT7hdpGWHI96ZyCBe6J2cJRSi1ebG2PzkoNvHA+pdcuUBF
         4Nrw==
X-Forwarded-Encrypted: i=1; AL+hErEtFe+Q8HXzqhy8yE5bGtFHE7h2Ho3X3Ixcj5xCcNFc/8rKy1PzinKHqXK9DMpNeKaDtTmp2KE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF77BZPNRZUWaaYV5cn+7O8M/BFG+Kv6ZTCMSuKX8Pksls9gpDg
	fGOU23u4zz4QQ8q7zcgHxPuVQoPBBsLGYjDnYWCtaixKdg8TKoiuKiqq
X-Gm-Gg: AZFdTZfSQRrxsCIzu4MDtvY3DS0SleK8KcDCpouIsnySw47oVlyLT4rPv9PCwWIB7fU
	awM+md/fJBdijo0EnEtCmrmLcgCLZLW/zIGxCtYNPGymmv2MjBmxFUbs+xF9seqCLSdNj6+AKQg
	out5i7iTLC/bhjTfNzPm1huDUfglZdI05s3rq4OPiJdmNfrxaN7QlXZEtq009jrrOMVL1ZqmvCb
	N+bqvicltTn00tMnnoGDH1cNyQhQVDxao2XXXqRCMwJlX241yKJjpHSSKLH+H78nFv7eW2BtCbt
	E5uc2y9Hedj32zYJJ6YXIPPynAVSzHxda7gs2mSqgIOX7ylUObDdQoGex7vPRwTBWnrCo25rrSE
	twQXQhgG6Fp7aZUfiXnyrROwbENiLI3O0swjXjdja+T7hYMMj7SE52c9/ab8VsdGWubEfyaQSlF
	kTMsFvgZbaerAgGRqfWs+F6DyXUlceKWdVJGNm1c2HMkq07oA3DqpjSz/aE/IPKKIPo9WWhsRpo
	Mv5/ht6Lep9LnWe0G6jnXuAI4ULrCv01jcF4S87pBL21GvNC+WZthmPk0asBd93qv9VsYNo4saG
	3mLJoZIOIKYBpy1Z97JM0wKrZucrDuZBS1p/3MKJ3i715vZto/k1aTRCDMQBSEX9L0CeAEc2tkD
	KhrqfxMcmR7bfP3eOj5BEHZqYsIkKkYxjZn/yxw3zdlMT6nfxovutURGZweqaEjoTqHj0FEQLHO
	M=
X-Received: by 2002:a17:903:1a0c:b0:2f5:6772:bd8b with SMTP id d9443c01a7336-2f56b683e07mr23473225ad.43.1797607274165;
        Fri, 18 Dec 2026 07:21:14 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:13 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 7/8] power: supply: bq257xx: Add platform device ID table
Date: Fri, 18 Dec 2026 23:20:21 +0800
Message-ID: <20261218152022.13561-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the charger sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 1cc017b7f9c7 ("power: supply: bq257xx: Add support for BQ257XX charger")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 0876886a0b10..1fc44802b488 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1352,12 +1352,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
 	pdata->chip->bq257xx_hw_shutdown(pdata);
 }
 
+static const struct platform_device_id bq257xx_chg_id[] = {
+	{ .name = "bq257xx-charger" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_chg_id);
+
 static struct platform_driver bq257xx_chg_driver = {
 	.driver = {
 		.name = "bq257xx-charger",
 	},
 	.probe = bq257xx_charger_probe,
 	.shutdown = bq257xx_charger_shutdown,
+	.id_table = bq257xx_chg_id,
 };
 module_platform_driver(bq257xx_chg_driver);
 
