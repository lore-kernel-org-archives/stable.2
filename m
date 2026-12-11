Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009821;
	b=UhFbDzbKtb4wmerjQb+AJlJ+119aWbM1Vp7bWOTE+XRQ3PfOPFKymODNfVXg7IlPPTb6
	 V2n7Gf2S2kkzkHqIrSFNYACddF/JHC4+Fd80zY9yZ2EXKg6gIg4CqHaif+kODrmvzcz4y
	 Kfg2VLebRLTFf/efG8ZldcqCEBfaykbN+ImM3csM3pIbnJ7lecoFJ8lX4S0Wv06KtUMic
	 uUerG7Bmq0qiZ9jYOtJw2QNby4HVOL3/rd2XLgEID8K3wNl+51qgXkwq0vyEWuFFL28ud
	 NVGNEvMq0FBagDQYuAtoqh57p/GdbV23elkqezsXfVo40ButTWC8ODICJg3uEuopOwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ujBPB5Um/2WB+b5QklyEkKlqBEq+0LsRFVJTX9xm2gU=;
	b=rrknVD0YlCO0QeH/QPxFQZ/1KJPDNXqhmmy7jldHJ7O9ND1OMHK0swV3vy35SG46gASX
	 LGok8Q9KubIQdlxuDj4vpAfpTYgZfqWMEhUbsiKGx/ISBRzXtvECYzkDM20IO+sXVe9Ht
	 PUEkbpyHFeLWDk5NDOi9T0gPe77aQe6kHZJ9sWuAOwvmNNEjbahGLyMbiWzOIAmbWzwWJ
	 8XsN8waKrjHKFU/i7kKNiqytu5JsuprbILO3/bEjacZDVUcywCIM4scM5ZJa0Vof8Cuoc
	 QEwjAvwLx7QCgMJEtKPSqgxQIeSqrIEEk/nn2pvOwhefwivBbE6Xb+LNNSonttCKOjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZev6LVV;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD2C606A33E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 17:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD2C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZev6LVV
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17b9759d2so17193685ad.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009820; x=1797614620; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ujBPB5Um/2WB+b5QklyEkKlqBEq+0LsRFVJTX9xm2gU=;
        b=EZev6LVVszUFilCX8UEg2ro1gcFyYCgmQxXwGGvKwh8Jee1f9HlQqtwsTp1hDaOXKD
         KO0p1Tin6tlSck5wGt216L0t4lFM232WmAlOEcCW4vC2MG3ELq2UajEyUE3AoTrjPLhs
         AH95c5SXd5bkg2L0W4c/3o3meS98umPLvryY3z2MMUcEI6lJ1voNz0EIU+ONL0us+eFH
         UGBN73keuKFy+dmk9jjYFFbIrRWKkHLd8MuXVOYU2vWT84jcsgEay+4u520ykyIBwg0G
         cQg7u4PKh3OQMQgoN35BH7MLIXjWSqPo9nxKqbwKhlpKKoRItcNHZO7+wCsO69gne6+P
         9niA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009820; x=1797614620;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ujBPB5Um/2WB+b5QklyEkKlqBEq+0LsRFVJTX9xm2gU=;
        b=uAacpisRIYk1awSwm+SA2jJ0F+sB7eHOFAMVYtXU0IJx1dyk2a1JM/mlf9LsT5pt9N
         I/wkrx8DNE51MlVbPeBYNyaFDFIV8KMKAxTLcC66MYPusVfKIb24AwxlhLIdtWt1CLfN
         jUAGKLilbJ7zMtl0puibqWYG+o86gOtVhykoAnNig5e8KY//WTmbxQfDWr0JLWl1TMg3
         JFV4BpwyLGh/Q29HCFOqZGO9Wtn5IexN/K5LvszKQKrQnIUxxs/7J9/VOSeOMZ1PfpqN
         LgonI3JtIXCx7gapFBIV0M8NEf51oweK6Rv1gXa+iRGKmF8sjMAKwyOivAFQU7YDkVki
         VVFg==
X-Forwarded-Encrypted: i=1; AL+hErENJFflk9uT7ZDt7wMt7PbedXOb7xDFM1jVq7yvMIpnlaPDi9xJSqscUqTj7emDWBv9FOUU7Bw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIIYIDX1t1Ad7So2CflKFEqBhbIxuIQyajfSgBSLhMr5hKDxSI
	95dgYmB0TatNxUEp/M3lAatGQJuDbPeYKE0pIy7Re+lETwPX5CayWcVzG+yeZWCifBpCp5zhmpi
	5wnC8mSVnYwQYeIAttMY2cQ==
X-Received: from plpw23.prod.google.com ([2002:a17:902:9a97:b0:2f4:6168:20d6])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e54e:b0:2f2:93e:716e with SMTP id d9443c01a7336-2f47b59781bmr37590885ad.6.1797009819935;
 Fri, 11 Dec 2026 09:23:39 -0800 (PST)
Date: Fri, 11 Dec 2026 17:23:33 +0000
In-Reply-To: <20261211172333.888319-1-ericchancf@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211172333.888319-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211172333.888319-4-ericchancf@google.com>
Subject: [PATCH v3 3/3] coresight: etm4x: Add missing dev_pm_ops to AMBA driver
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	James Clark <james.clark@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When atclk support was added to the ETM4x driver, atclk was enabled in
etm4_probe() and managed in etm4_runtime_suspend()/etm4_runtime_resume().
While etm4_platform_driver hooks up etm4_dev_pm_ops, the AMBA
etm4x_amba_driver does not set .pm.

Although the AMBA bus already manages apb_pclk during runtime PM
transitions, atclk is not managed by the AMBA bus and is therefore left
enabled when ETM4x devices are probed via the AMBA bus.

Move etm4x_amba_driver below etm4_platform_driver and set
.pm = &etm4_dev_pm_ops.

Fixes: 40c0cdc9cbbe ("coresight: etm4x: Support atclk")
Cc: stable@vger.kernel.org
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Eric Chan <ericchancf@google.com>
---
 .../coresight/coresight-etm4x-core.c          | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-etm4x-core.c b/drivers/hwtracing/coresight/coresight-etm4x-core.c
index 726b0ec9cc2d..41efe0b99072 100644
--- a/drivers/hwtracing/coresight/coresight-etm4x-core.c
+++ b/drivers/hwtracing/coresight/coresight-etm4x-core.c
@@ -2502,16 +2502,6 @@ static const struct amba_id etm4_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, etm4_ids);
 
-static struct amba_driver etm4x_amba_driver = {
-	.drv = {
-		.name   = "coresight-etm4x",
-		.suppress_bind_attrs = true,
-	},
-	.probe		= etm4_probe_amba,
-	.remove         = etm4_remove_amba,
-	.id_table	= etm4_ids,
-};
-
 #ifdef CONFIG_PM
 static int etm4_runtime_suspend(struct device *dev)
 {
@@ -2570,6 +2560,17 @@ static struct platform_driver etm4_platform_driver = {
 	},
 };
 
+static struct amba_driver etm4x_amba_driver = {
+	.drv = {
+		.name   = "coresight-etm4x",
+		.pm	= &etm4_dev_pm_ops,
+		.suppress_bind_attrs = true,
+	},
+	.probe		= etm4_probe_amba,
+	.remove         = etm4_remove_amba,
+	.id_table	= etm4_ids,
+};
+
 static int __init etm4x_init(void)
 {
 	int ret;
-- 
2.56.1.987.g2ec0ab4260-goog

