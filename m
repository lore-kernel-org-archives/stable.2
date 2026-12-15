Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343986;
	b=QdgZ/RCRbwDFD3TS8B9vVcx27wcfk2Z+w8TJtL/KnL1BeJ9JyGkwKL/4O2uJWGHzoBpU
	 zcjRVUFiu5K14/wfXO9m8VH/BPGRiDVpCy4X3EBQYUgApkQiJnAeeA67NceYrv4vLMB8e
	 WSGrstehd0wWWZVdXHeEECVqMIujAYQ3R+cGVka2DmafVi6P+IU6XZpQJ0OzkbWQR5/68
	 oG9J3NPdlC73Vv7DeGpUuKD3f+KTQ//7dEJeMJ7onHtd9YLz49msv0TqhPMHB2z1is0SE
	 RoDvSUuj+nlq+9HIOMVBY223JHe9uP+m1ym5S+/XZq4dKKiBTsl8JV92Oz6k9jOSjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
	b=2DBXnknO5l5k6oq5rwYR1LLtijVkF0zqh/IrT4qx4HaICHOKxD4zQw7YmO0DF+QEiQAb
	 fUz5yeFohKMwz9CijgsfMHTzzNsA9fo94SUTuG5dhJD8CUHpDxuDL6wxIU9CRiKxNhloY
	 0Xdn5o04QnISrnHd/c5xv6utfRT2k5qTmVHtlirTMM/fVpyjKTzFfUQvKC89Xlsi/C1Ba
	 DcFgSx2TtWusMDftjm9FNz45297LGOK0uvJ4xcRhbjZ9GBv6dWUn4Klt77/PPjEMeEcGx
	 K9k4kGgPUOZE2D9Khfp5cYjuyJsxVCINL822zITrf+Dd/rbl2JuyXJ1OmucKvv0L7qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3XvW+1+;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27F1606A33E
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C27F1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3XvW+1+
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso697306b3a.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343985; x=1797948785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
        b=a3XvW+1+Vzv1QVRPrTZD9mM1xdsU5b9YOAqT4BO4smsellAFYWqOogcctgZbGQKDP3
         pIYDv69YGn3WlndWEfcTpiobg4mp0cA0pFw6hqGkU5A6748iXPXiZUGDQy0ByO03MRDS
         N15jpH4BDu+23SJsTZU8UR/ElAo5vDoilLGniBWSsrAgo0oBiUQxk21++ZspzPk9Xz/B
         AANQ5guC+TFbBOIx3ZMKrmFFx98++0Ipg706NLQDvT76eQAyaWagXyoqy2aQF1/NLPJg
         ZzDV4E7N4ZUkkfeu8IWlcbOOHg/hrpXvNt8mrMxE+OytIQZ11YVmOPY836S2fqDeM2ZC
         4rJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343985; x=1797948785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
        b=tiY9u5mRhFiJODft6UqXGvY3ubil6BWNzIYxQgJWmxupTtTWQVZFdr1osW1cEADma8
         znSOrtPBD0c0DJ7s+3n1/vghMMJkmTW5WLtax7DYMXXqmMWUHnNWV2gQriPQ5QM08Ij7
         Y6jk7qkW1O4kiO3FmKBeQT6kBQ3wNE913o6m5OGPT7FrMcx0ZbPUAaAmtDiB9/c/LejP
         +i5uL5Dc2y0z0ANx8EChb+mFPMEIIbgCYfQxUDYD/JfXDpH0uh9/ruUonFYa8I6W+sHf
         mGgNXIwyxRKucEyksLcrSOn4Z9C3d+t4SKF4d29QFemDOY3JRq+UiWXsLQ5kEtvL2DRA
         SLvg==
X-Forwarded-Encrypted: i=1; AL+hErEsM/PbxTOCtc0oModD0wi6MrPaPpgCB9Qdup8kx9Bs2Pd386VFUsxLU5SJT4jn6pr5hswXQvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ+Mekeoam3vzhiQgLyJxbVgexKi6Zqh5taaeQgPpMUxG3giAe
	BqrIhAzc96YZIFmqjsN1fwvhkDIrYmBc3d3zC701Am0/NpopZBY/Gh6Y
X-Gm-Gg: AZFdTZcvB2p+yYhac1MmzQ+JVAvBVMMNyVIohAJHtYrlek44dDzFD0h53P6z2pa8POC
	p5hWRrlVyHlet9Hyvfkovzp7LKh6EgYsg0f5tON5xqR2mO4A3PzMkFG6NfzTBt4xDyOJG02Aykc
	xNo6zepFaXOGrgY9k7WoQ1kHHGgjiJBSJR9hYmTlfX7sVrpr/FNGXvzdbDSo1/mwOkCOR6kA+Lm
	tXrNf+FyfF6UI+DelWs3dQZyAs7367FYS8wtJK20HLeXghtbRv8DEN7RCNy3yC3Jo4T1v93mHdE
	CMRn0mWEkkTMpWNim5fOZLiNW3jWIOsID3WZS2RQhhWtyo65ZdPpd6pzNrFOOfVAf/wse3o+Qoc
	Z3xmqscNnY3Ud+6OMnp5BgF+ozNu5xuGKXaMZwv5B7nPcvFFHoKZLYyLZua8uieHcGkcnQClQL4
	jFmyZtgx85DMDrYqPChC2Y8GIdKbne1aOPWQosHwx9wMnrp0Wa+FdWWgoBTL/heeg4mSpOcxy9x
	dxCv9F2ECDUZsKkCJthzRJQF4R4Bu6bSUQ40KdtGl5EIzsxd4W930gb0HrOoM+yhxw4
X-Received: by 2002:a17:90b:570b:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b931cfdff5mr1367490a91.26.1797343985226;
        Tue, 15 Dec 2026 06:13:05 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:13:04 -0800 (PST)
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
Subject: [PATCH v3 7/8] power: supply: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 22:12:08 +0800
Message-ID: <20261215141210.617139-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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
Tested-by: Weihong Guan <weihong.guan@gmail.com>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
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
 
