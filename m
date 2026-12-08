Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755396;
	b=yKdHvoon0wR5aKQWt5JhulJg+TzuNbjuTwrqZ14V7fF82voNUq9ZA7RwIE10D2PKjSTn
	 kHiEtn68zqlDSnpwiZm8i5b5ADsrJlmixrNEmgRO8ArglpbXYQdXAYHrfqCipHTl+NSMk
	 BakZwqEaGlh+xP0yfssJ2rN36FOPF+lRSDkH7lthFiNsOfDxfrYf3Xgd46/9wlKDeTgic
	 X67cKEluEVG9O2UUsrmwnWicQhLziZkGTgsoVG7IABo+gyoc2zn7jo27yPwQ+HyScR4RB
	 ppkzBOfGOHWW8pzatCFGz+Ni9Mj9HsPcT4Hus7xyO0RYgzlZRNFRgop7aN2c5wh78bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
	b=S/ZUSexj0Omv99K2ybgriZd4CEFH5chbL/KkO1BZeH/oWqlYcVICdtrRC1s1RF22lNKj
	 3tL5m65GKZOrJbQvijyCICX2Ax+FG/1U37dA9vTd8kH8RMEdYJe8RBzXgD5fGqr3l/Kq7
	 2UWenCUtkpeQlrdjCiZyvvR/TlJVBVN92hKcTJ0Hv/jRfPE7mBy9hjFbR9c94RC8Li0sb
	 TBev8MRymcSyHPZc+qbwPGqnufoV74kKhOtTBnzG9qw8vmM3Q1jEzO/+weTL6QD0/U108
	 XXSTtZkL2hwzR2eW4oXEMSuVFWJ7XwyqKw4haV55pox7stgRCFWNrr+i0u6jvHcp0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9NXOXDW;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F987606A6A8
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F987606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9NXOXDW
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492690dd5daso123474f8f.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755395; x=1797360195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
        b=S9NXOXDWjBUR5mwSvpAS5IYWmsk4gWzwRQI7DJjw3oUFSRL5HWpDfPQaRGM+FHDK0x
         9e4bFhzqZeaZv8Er2WAGUEN0rlHekiQnP9Z8XJLnSHo+HKO6kf8lpV7TG4wqfM825n6K
         SzZeZrUS8DeXalC5LsCC4FYkEDtFw3irDlKl2Lxq8clEUiwz1Ny1/BznIpUGLTKlsQh5
         MgVf6+gPZq9xsH9BH8qgjW/fhXFisLliuoTDItV29Ul7HYFMbDBB8ZwnDOooAIv/jTK1
         LC85g368pK8MtJj3Ak0uNhgD1e54kqKkWQRzpXFXx5a7srrHYItukT8xW2XwuKa84nX3
         Y+lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755395; x=1797360195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
        b=G74AdHPOzcvOal2QLCGIR6pdD8RwqEMau988oZgeu1IdUY48gY+TyysDdxIVlQO1B/
         /1i1CFgQyr1X0yRLUTYzjDwb8KvqN9vVqTIhdi8iz8DWhX+vKtjkFBt3bVihesLZlr2W
         epXIyVTlhzV8fumPhSTW3AcTuh6gmMHJHwHvn363ByFudemLD8bQnEEif4nszp5+ou0j
         YYaDACY+/cVrJsP728CfAUS4xlQjRM+p5tbR0lkWVZXkxAzYifDrRkD8CtVvFZA7kkra
         uhbvL23yFwRSY7LLxbnLL4H69a8FzSbJ5vw2NZk17DmfughE/Z9yPMWdYE21LilqLB3w
         uhJw==
X-Forwarded-Encrypted: i=1; AL+hErF68D031mkw3in1LoojepalSrpvlPALcCtTZIet+rxjtbCIh9njXZlyHl1tKbCC8y2R7NLN2ZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhJA8ZRifTsA7WEJfqAHmeMvAZr0XJS1SkW1G5EhU8/YWWu+9P
	zKHuV5UQ6Zfis9q5ah4NUGqcIRezwnwA1dCgaBktHQqPna7BTZg9xLrE
X-Gm-Gg: AZFdTZeIJ7Q+KFmFsxLLM4dbbLE+/74GrNeesE862jh/W3t1QQTcZQnpgesmpMo0a1V
	TGg9FV+ty51O4TjSRID7XrTeOQ7K6kPNmcaXZhePbTzT25xKY31crXc/2vG5PXKlLs4OLCiAP9Y
	JsXCfuRfpF5f7xFQ8pDawp6CiufqJ0zDveINjL6zOYF6PCYe3aq9W06oC4NRj2MzML7jcTJiZBo
	d9MWt/J51Kdy02JGUGFM8RxHZ8Db9kmmqoMt6vNy9scLDZzZFLscC8zgPEOeHZwI4aMDPbK+JOV
	9fbaZfl3NIqw9PtCUUPWrY2Oz520lE/ROYFtQurzFpAROyATWB0Cu4MQEGymLxAsjcmZTixHdaW
	DqozzONeLaGRjO8nXdpqx/Pk6JG3p2NoNrGDW1JeqT8G6S5ISiO1OKAj04teeKa6/sD3ko+vBLI
	bNvtdKUBS8AThppW2QJN+qC5i731XRcIisPHCdTxxjwHE4EB1OcgyowPv0oMS1goUiHkqCB0ACq
	WBj5OOOKHDD+ryNCVoUt+g7ZDVkuWseOD9szZlGLpV8QTVLWjWmiVrLK+EFeNnhD80WRUL4g4Ns
	PHar+2sAAt5MAJAdrh2uhtVkN76p2qxwCWOCKoBhEaIDNe7saQPnF5+BLgQ9+HyosLBYcZr/95r
	D94aKaOa69AvBJIYLxbflvwQ68bRaQg3IfGYJOk5h2SU=
X-Received: by 2002:a05:6000:1a86:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4e04940bbd1mr406369f8f.31.1796755394655;
        Tue, 08 Dec 2026 10:43:14 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:14 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/7] media: iris: do not wait for the interrupt thread with core->lock held
Date: Tue,  8 Dec 2026 18:42:49 +0000
Message-ID: <20261208184253.3579777-4-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

iris_core_deinit() takes core->lock and calls iris_vpu_power_off(), which
ends in disable_irq(). The threaded handler, iris_hfi_isr_handler(), takes
core->lock as well, so if an interrupt is being handled at that moment
disable_irq() waits for the thread and the thread waits for the lock.

Seen on a Surface Pro 11 (X1E80100) unloading the module after a session
had been left in the error state, with the firmware still raising session
errors:

  rmmod:        __synchronize_irq <- disable_irq <- iris_vpu_power_off <-
                iris_core_deinit <- iris_remove
  irq/236-iris: iris_hfi_isr_handler (mutex_lock)

rmmod never returns and, as core->lock stays held, every later open of the
video devices blocks in an uninterruptible sleep.

Wait for the handler before taking the lock.

With this change the same sequence (session left in error, then rmmod)
unloads the module three times out of three.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475986ff..f026ad4e71c1 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -17,6 +17,13 @@ void iris_core_deinit(struct iris_core *core)
 
 	ret = pm_runtime_resume_and_get(core->dev);
 
+	/*
+	 * The threaded interrupt handler takes core->lock. Let it finish before
+	 * the lock is taken: iris_vpu_power_off() waits for it in disable_irq()
+	 * and would wait forever with the lock held.
+	 */
+	disable_irq(core->irq);
+
 	mutex_lock(&core->lock);
 	if (core->state != IRIS_CORE_DEINIT) {
 		iris_fw_unload(core);
@@ -29,6 +36,8 @@ void iris_core_deinit(struct iris_core *core)
 	}
 	mutex_unlock(&core->lock);
 
+	enable_irq(core->irq);
+
 	if (!ret)
 		pm_runtime_put_sync(core->dev);
 }
-- 
2.43.0

