Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817069;
	b=HTGqSUTeoqJKLog24cjf7Ng5/4J2yEC447Xry+tZdkwfSFIDAlhgPGfvBpAqULbFi3zR
	 kakl3+bgU9LsssQVQhIw+6gZgFd2w1mc/LHmFoNSbZrgzFLQmUz1ObOssghQJB/nt9ajg
	 +7XBRje0H7r/e+hdSIh59Lz6hLU12+c06uFLavsWyB6dLFVTs+YXhUhm52U5GSX42OazJ
	 eGD4Q2cUVmfOckdn7aALC1g2FyruOZG7eB4eqidnBr3XMxuceukGchNuMHteC/scjUAZG
	 sgKeXNyvRavxJg8WDkjuknLSDYzKFiMnChUl6cBh9wFyw7WCZ6WLEh3/0m479XVRgtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrelIRkP4gZoJHNAbw5xI/V/Z74oIFVZb2CZ0MGXUnM=;
	b=2sjFjR8ju7fw5B+ac1/PmZRDpVAV9JMD+Y38tdCGDqb5zWLSiWutF61FvmjortqGxzCx
	 WgF/Jpq3iF18ha1wBOrD1iUfdJrCXjzt4ufAUbBKea1SlqVvTfdzq1ciBuRtNZ2ssY+Bf
	 +uIA0x1GU/r8UNpBMpgEQG6H/nowcUi7f0BjUK4skkRt0OLPWmiskoT+es3C8MuZ+Yj+X
	 L0WUWA1stYwkujaMZsDHUZW5bQGvmK9TTB3TOgCzlZi+kvcgvQZy7f3WeP70rMD0utIsp
	 xuMtwskmiZg1cfnn2QTRkpYDsC6P91YDA+TWH4eDKq/UFS+yg97c/twb4TgrQ04uvsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJSDltnh;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E62D606A687
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 15:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E62D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJSDltnh
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f8a016f68cso8285775ad.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 07:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817069; x=1799421869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrelIRkP4gZoJHNAbw5xI/V/Z74oIFVZb2CZ0MGXUnM=;
        b=MJSDltnhiVe8rWjC//r/utdmZ5GsUoCIOR6XZKoQCPYzJnXahs42QEKCNkpobPwOmf
         UQjt48FUf6YGOB7GAqQf4MoJP6l2oa4J72F371tkP6Cpc/Nd1+GdhckpxxVSAIrEHoaC
         doPjoLM04cZP3+cj8bkubmPQlXI2FO88XWzN+1Guekv9MgLKv51hr2C35hb0lwnMxnMp
         n9CyuwJkGnJVFFCOCBCz5NYZrZy3gwlLG6hZH7Ok+/MXHzREvnWU5Pbh0G+H2AHgoHjk
         dMJLIKXu73joLcbOxPVo6Jw1/1Izj9VyOTbQsEKHTmrqzNXE0L7hokF8KJT7qt2CtmNy
         B9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817069; x=1799421869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrelIRkP4gZoJHNAbw5xI/V/Z74oIFVZb2CZ0MGXUnM=;
        b=IDJsLJIm/3HRywvSzm3jwlS4YmZ4UeD72kaEMwNMygE1D7A9Tbdm1wXw3rVkUTja71
         WGYxcG8cJN3jgbYNOf4llkPFgZX8RlZHkqpA2e2/dRNJ6KwaCn81kE5KPu7ZCEm2SazU
         thZIK49c3YNTMFPKYyf9GBeCvE7FNtcjs2kfCLWMXX9fh4+RonGahDLcvfJ7+y0Grvlk
         T/t8vIynfGuwCHyQnjM4/Uwlaxpy54O9gaztEN/M2ANVCIOxNWkcv2uUqbIfNXemZZ9Z
         QEQCUyo39p/F6rDWzaXoJ3xy0ISEMOAWwXonf6gmqsi9knpaJ9P1+w8kjNbKnnXdefAa
         gbFg==
X-Forwarded-Encrypted: i=1; AL+hErFeJxxCHtR//IwsXXof3K8+W+P7bjxq8N9RpuEDcVN7LXlu+NvLgzDgCOqfFpZTbYOa+UCnXWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHmyFrC9eFA1qDbObshiWGcOBHJ3oLmR4Hyq8z/D/o7aD0KpRO
	iAZtJ3j+wBzWaoBM4Iw6kQGKMmkhMs3AkUQDUqFt+rk4gYpdHgDCNRM=
X-Gm-Gg: AZFdTZdieHDALbw1FMrAgVU/KFhOIidm5KgjOinx/EBgNuPWFrBNJDifkQWHD+d36th
	0DWqYscqWv5/PpKw1hvriD24a7coLKfDIZ++O1L3qKhFAgwoaO+fzvAm3DHvB9GgzuhviAkpE6n
	BBBwHNATDBeFkj5em+udGsJUmTpdK+vEDIutwEPbLIUlpuw8Q65UzENyMUEi8HYawZgfMc2gh10
	IMKUJS5EHsp2zG8OpZdFjeBt9K+oOMJ7t0JaqYzPB7iAbqetRO4YP5XIAXTnZh9hWNePaPHEA1i
	bgRUyd1PMNv1ghGtW2S8OXVaF2CG4/Q+BZ72Bce+UnQun0oKXxOZnybhHatnb6Tv45MnHID7OTp
	BFMYploBBzOtWTIpGhLWoXlXpJMZqwm0UebLbJrx5BF1aMeY8Yoj1n2qKB9oR9brc5hCixARPhh
	CS/gdzFkbokJODAfL2c2gKLtWalCyfY+IGt4/MhIgJK7lUKR6UDhAwVLgyydORypJpWFC7SX43g
	8lFwK3s+UKiTBnQ11FMz+mvsA6PR12dHA7L2OdLEuk2J1F8K1PgXIsbTDu+yZJ43uN0dh9dEcPD
	/bjxV8h4N6c50i9wdAyL8/YwmTSiTyowVMaj9d/pqmuxgcpFXFQZ2i5HEt1vng==
X-Received: by 2002:a17:902:e747:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f77210ddeamr311530545ad.4.1798817068606;
        Fri, 01 Jan 2027 07:24:28 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ee188cafsm138273355ad.23.2027.01.01.07.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:24:28 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] accel: ethosu: Use a soft reset on job timeout
Date: Fri,  1 Jan 2027 22:24:14 +0700
Message-ID: <20270101152414.685388-3-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
References: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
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

The timeout handler power cycles the NPU while it may still be running.
On i.MX93, this can hang the whole SoC. Without CONFIG_PM_SLEEP,
pm_runtime_force_resume() is a stub, so the NPU also stays off and later
submits can fail with -EACCES.

Use ethosu_reset() instead. According to the Ethos-U65 TRM, a soft reset
waits for all AXI transactions to complete. Only power cycle the NPU if
the soft reset fails.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
 drivers/accel/ethosu/ethosu_drv.c |  2 +-
 drivers/accel/ethosu/ethosu_drv.h |  3 +++
 drivers/accel/ethosu/ethosu_job.c | 10 +++++++---
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
index 6ae941ebb956..3e6c787368ad 100644
--- a/drivers/accel/ethosu/ethosu_drv.c
+++ b/drivers/accel/ethosu/ethosu_drv.c
@@ -216,7 +216,7 @@ static const struct drm_driver ethosu_drm_driver = {
 #define U85_MEM_ATTR0_CFG	0x00000000
 #define U85_MEM_ATTR2_CFG	0x000000b7
 
-static int ethosu_reset(struct ethosu_device *ethosudev)
+int ethosu_reset(struct ethosu_device *ethosudev)
 {
 	int ret;
 	u32 reg;
diff --git a/drivers/accel/ethosu/ethosu_drv.h b/drivers/accel/ethosu/ethosu_drv.h
index 2193bc51d425..6d2e2afddfd2 100644
--- a/drivers/accel/ethosu/ethosu_drv.h
+++ b/drivers/accel/ethosu/ethosu_drv.h
@@ -49,6 +49,9 @@ struct ethosu_perfmon {
 	u64 values[] __counted_by(ncounters);
 };
 
+/* ethosu_drv.c */
+int ethosu_reset(struct ethosu_device *ethosudev);
+
 /* ethosu_perfmon.c */
 void ethosu_perfmon_get(struct ethosu_perfmon *perfmon);
 void ethosu_perfmon_put(struct ethosu_perfmon *perfmon);
diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index 003a1329e5d0..b5b22f522c2c 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -314,9 +314,13 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 
 	WRITE_ONCE(dev->in_flight_job, NULL);
 
-	/* Proceed with reset now. */
-	pm_runtime_force_suspend(dev->base.dev);
-	pm_runtime_force_resume(dev->base.dev);
+	/* Stop the NPU before the buffers of the job can be freed. */
+	if (ethosu_reset(dev)) {
+		/* Power cycle the NPU as a last resort. */
+		dev_err(dev->base.dev, "NPU reset failed\n");
+		pm_runtime_force_suspend(dev->base.dev);
+		pm_runtime_force_resume(dev->base.dev);
+	}
 
 	/* A late IRQ must not complete the next job. */
 	synchronize_irq(dev->irq);
-- 
2.34.1

