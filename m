Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914855;
	b=yKbGo0lVkcqbHnRlShOHvQlZ3Rw0VfCcgZ1Rq4dgbVF9wQmZx+xJ0E9DbzYWXkMheu7X
	 T0WufS1SrfFvjjpus3pbsCuylZTO3SAZhtbam5HJjaJXoIZJ818XKMU0YuPEnp8HWCNOV
	 lTlHcSE1OjPL8mqNIE8qGpiMfOz4DhlQwy7DyQM4Pj1lrSJUzaUd7gXddLRXDEbLHCfoc
	 FoNbXiODd7FfAkB8a9UbQn4bzcMJGN50pavdrn8orehb1XWMZW+LmolvZCGZB2tSKIwUO
	 btSK9GvH1gMkLpAf5a1esgSM0eSfs+wIJcZLTZMszU28eJXO+fRN9U0NpIRtF1EZb9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
	b=JLcH3u2+LfNCuxYbLZtsgqjfbeL6iM58W87a8Fm6mZiS+5KcCUKlucT/AqlX4I0LAFcW
	 lQvpZ0Pdim9ob+UHWuLuLn79MJDB/MAfrrg3bY3llKnsqAIqnEdgXqCnHncdXvFpyh+gR
	 aKHkxjX3HFlGIq+0QR+0s4VN94csxaFp57pAaRGIjEbfurqrvHXSV/hGTIYuCI9bXS2NC
	 xsXvgge+ol+R1KzVILc9BEFp0cPCCL7uLK6kY8prIRB1wXy8RP792nLD34B/0xz/p+/Cy
	 xqf2qAETKA4W4Gil0C6KayIvrTkJebvgZpiMTmxDJzDVWw80NRXCvIlxd889ZpSUy2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHIE8kSe;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FCD606A6B4
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13FCD606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHIE8kSe
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso870396a12.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914854; x=1797519654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
        b=mHIE8kSe7y45lIp0hauFSxaPz2joqp4yJ+rsHWV9Nm3dKQDD/1k7p+Vd6Jelcc6dMo
         N18l5hDN4eHtyjLeR0fWcmO4hiTT6IpKFeb0Ur202B1GPPSeuIYbcF+KLgDpcybomJ9z
         SHCAZmFxffkDqy27o0UhRWpZnH04NZ/83zhDoRl6VAicP09ID1o7rBhIsHmOtJ6+eSpT
         1ohCv2QO/WA1JthAYghTEfGXsCD9bG7muaA65BYH3W2ZaA9SnUUoa3afCSLrB7ClH5OP
         1N73J0b4XgmBuNK+OF1e0lrdnLlLJeOEDLhDmNd+jdpY1RmKpyQ7vsBLjJ5H/kuU4y3K
         JJnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914854; x=1797519654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
        b=MOcOh95CcIn3kUOuhQs7IHpokNp0l0+YpPvLlB2bXPkk07iFA3B+cWBL4a1+Ntk32n
         2atkgKAUzLutEjPVsloyh1ba0z3YhgF2eIoA3Qm4Q7EdV1slPajsf2V+vuRDuy8nEGj2
         Ar3vbI0FrhFssLtb4B4U2s6r+y6IsBzJLC+OM256Zy5stCBru7F1ldce8REZlkEKyxTG
         GXshwJ//IGw4c9V89ZMb8Mk0wW6btUia4rftotb6MJsqLC9LO4XlyKFhL/EjYCWIsX1G
         U2D0q//te4XBEGK1J9DFCZnsdS9Cj5v9OSFdtahvlF6Wqk6IPGQ9DHiS4ca4zX15H+L0
         p8hg==
X-Forwarded-Encrypted: i=1; AL+hErG71sEyzhOtUX17D4qST2MgWRvqS6RwdgMKyKRbM0ykOJ5lbrrZFBfXrbFipMDGyu1TWAkOsZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH+P49RpCsftgkXiPlUXJ0X0F9KKrGEJ0Y4MNAWij438BtGHHp
	LzeM4P5PYrP+kwUyhBypnprb60B+mollMXLHeiibNJiKgbd5FwnAtJ69
X-Gm-Gg: AZFdTZd+g7oovE+YVKUxYGKnxYGRceFUbUBMeBLfPE1ze5JSK/J6i9kYTfs2pEjGK9P
	Qogo+5eDPdbercNx8oIgnci+klF1na41doe/wA7UWWQhOzpdzUFSpLbTENpmBKTVOa97tpDLiyF
	dDcz+md1xeqgYXtRL5XRtzklnACk+uWIcTsGEwm+47paUaKm5vZnFK11SihiqHrHq5rumBr1F6O
	VcT1XiOiTOyCsE3yWuTR2o3KaivLeoQ9tQeh42kKutRCjwiXl9VwuVK7AGpawbyq+MYvj4z2v2U
	2pr5oBnVjzdUjgdeTBEPKFShHeJWd/zML4jrjaTOY+OZjCj0PtZxvLBfLBTpNvtfshiwYYAuNnd
	63tRKia/7NrtIyCfl7MZw2VToeITnEbiUsNUSii50QD8rr924FFr7IgLPhr5IKDriI/S5E6f2z4
	L6s1nPNTZ4J4xZw4eYj8E8SK3NA1QS9KBqZtBgJleTLSiWu0rBZftawgd2skNrY1BQV9fW4ZVls
	pj6b/jaHtFspoopimXA8P4xHG7kTcuivN2v8sWtwM4UR8whih7NqJCev0eChsZxAfuGT08nQRZY
	n0kpuRDv9iYEmAYk9KY2Dy+LsWR8nUTZ4AamBws6YJlcM3VqJbn2AqXsyBEWOC3odkfzrv27+MI
	u7WEOg8SEQZxTg2bTHVnlSntxhBFDyjKynj3Go5P4
X-Received: by 2002:a17:90b:2b4b:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b86f7331d9mr6587815a91.50.1796914854118;
        Thu, 10 Dec 2026 07:00:54 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:53 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 7/8] power: supply: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 23:00:02 +0800
Message-ID: <20261210150003.853955-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 373e1c8dccb1..81448b565a1b 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1351,12 +1351,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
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
 
