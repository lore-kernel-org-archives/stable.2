Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607289;
	b=07XyNCfScZcrpfgTBneU6ZGr/ey4rCqieXHz97lVwmNN+b0gyTHdBhxYcxGl+QDV3jpn
	 Rp+UqOqpvTNPlWGHur+NkBcqHn950psC8UA3bK00r3EeF7bTh9DHnYgRJUTIaLfUh5Hs3
	 9mqeyUdF08iK6CjkcvRimSEHFwXGq0uo+nlTodutUZBNNyr/xjugrGeoTm2I/LVjqS/Bd
	 N/y6Euf4uTO+G1Km4A9pgTVBXeTl6vn/azqWpC+39LqfAd6iv791VVVFjAXVWfUrsbBjz
	 iFOHujI88UhqJCC/FlvVhVhxY6FkniKve8q/ck3KjVmf3AD9cpfx9q43XIDDGXccP5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
	b=aDn1Z7S3YC4IxC+uEgIxfxjXkAJuVLL2Ni6lJJMFFtkBQo60Nw5Cq7x0Q2u5ZmgQMrvB
	 5vr+B+omnIqo3C5s9owx9XlslhNVosMbOP9C8sQzemxQQbIt2RxrnBEZmA+OMfo+pHkO3
	 OW65WaB6ZQLHyn9qSEenaal4pZLktf3z35DWfhV0+5Yb7nCe0e21MAANqXkellY5JDXFK
	 5xUxKZDSUY0ANikrwfyLERrW9XUHp4F4nCChQsf34rkjM1DN9ywtYT+vObcHh5zQ2tQOP
	 k1d3oWd2779t+1lG5LaUsWrzvuepgnJoSZgw2ClSZb68necejadg1bONpLFeQ9HpFoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ATP1lGl;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3282606A693
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3282606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ATP1lGl
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f53bb01f69so12013305ad.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607279; x=1798212079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
        b=0ATP1lGllnekEis2Vk+DUSneZbi5t854wZQxhjLmg25ipsKkZcvFcz0viCOUun4KPV
         uRF7kBXB0Y5hyOZHwaSTnfVUwvSnzeKl2vOQkGbyBC8RaMlm+QmO+k8tg3eiJZ+e2LOw
         A9AQpCD7eOeFx6iJHF1Ygiv00Ve5AWTZrBIWVwfDJhGzA2MowLJppHlWCNYyjRbyDshN
         xFAjzd3Ix8nv9vkAScNW/k5GUuYbcrH90arOIdT5i+OqYLZ5mgopuA85rwki5pyVHrpP
         1ms3kMUTwVSKf/plRC7KcPh6CFdGpMXptvPvbX6J3QeRPlwj3Ex7qlO94Y12/nDijNHz
         i2sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607279; x=1798212079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
        b=Z2ybGJjFPV3jP1K0EiFY9lLPtNgIYEx7SOVS7teSMskQQbokrQlmx/pkEpSfUnAs/P
         RaPf9eUKGgX/ebsRBbIn1OEJeXqH5C710zHZQQB4nWm6CwTUKkLfoXpK5FFMwj4nlo3T
         BXJyFMRi2PRljn+9D8BvHxcu7BCo4NuA+MxvKatZxWWVro9hKdoxWyIhPcIvFy6/qbXp
         fXVzrmcJkoGlbhrYludPdL63WpG+uI/gegmPnd+3Ndz6QyGXlAXrMft8RAIz/Z3EnDjP
         hRzHn6qtsZw3qhnTM2+6vo/qMdAKRh+s4sk7dU6N4EUY15PQtoCtgv04Y04InMMIrazh
         56ig==
X-Forwarded-Encrypted: i=1; AL+hErE0q3ULFcAML7s3Pifc5Xr4SNxbEGRvNI4/r27sKRqL0sbqWZErRopvwyoybNuy6wyP9cJIF4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9jdg0+gyFod+U1NWYoC9qoMsFpuzCR1AzNIUhGuZy9/Pa6Ka/
	Vkg9ga6PhDjRcvoNrPfAXQY+N3Hm8wHDvG7Z9KSfNiv0LWjQG5NxCJt5
X-Gm-Gg: AZFdTZfp7eYq3+SMJLpNGJ/23j1dIZkxPe8VzbKBfpHzQqNBkDnQyfB3X77b495BQbW
	U+RZwgeYCLg3WWFcCICEFJ0mTitG6FDLM16Ln4lUAiwUwdaIJmfSqwyyCfgQiupHBIT6goSCyJW
	IOSkV+LuVBQy07BMy+5xgETtYJR2kcdAT+MkKx4WjaYwmhQommXCeYJttzjvrzitBTelh2sQ5Io
	JNk2iVRadiV/sRZYbEGXFFAR5jePUbm7v6OoEBYPXa+fzNnIzkYL4NBtqgCywZhimhy0eMxkYJS
	qz7EuU0Tr1XiuSzAbm37B6h0aH08P4VS7O25InhaRwuXC0XkrL8sW326qFwFkdVnoXBeNuvQClh
	rrRjAxHyMJkH6RcfbQE4rgx8qkt5jv97CWCI6Fe5rwKKwWIX9LA1/01kn44ecZUN741yHdeDr/V
	GOh3mjA6Sk9P3FMMA19jXoASsNGByKkI9tQmo3eamxXbMscYY2V90K9tVMEe1upQqsDAXQHenpc
	8B3M0Hc7XxdfMoElVpYCbe4mciGDJzfUi49xAu4ZI0q/PGrx9HLH4mLmt+8pEIEf5DoeHfg6nmb
	RiXxXlVsWbrFVaNrlDB7zAt7EwAWXaPnp0rQs+RKOhmCADArV/BkGXxMEpcut3r1z5APz8ehIJb
	WSWt1P9qPwkLOt2GF6r/Teh3ITBrf70+t86k4l8wHmv0bzcYJyGC+BLFf7O4shSZfyMlnn4gMuy
	CGYXNHhmhagSXh2UgS1bSA
X-Received: by 2002:a17:903:2301:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f548881cf3mr58494755ad.5.1797607279239;
        Fri, 18 Dec 2026 07:21:19 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:18 -0800 (PST)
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
Subject: [PATCH v4 8/8] regulator: bq257xx: Add platform device ID table
Date: Fri, 18 Dec 2026 23:20:22 +0800
Message-ID: <20261218152022.13561-9-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index a1876a355aa6..0e07e7ed106a 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -383,11 +383,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
