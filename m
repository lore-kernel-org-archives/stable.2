Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817067;
	b=xLzTISREYEZxlcYTMVbuLnDhXgLb1NlPSG9r6XWd2KAxsSUJ/cHq9Ka5iQ68rI2Gip4g
	 dnRRoE4aXEv9SGfLparBUES+ap6hNVVGG0qvjDdZqLtbj4G9I5I9DVoNdIaJGzUDFhpoJ
	 C9TmyHyWlr5H6SZbbfcbNvyJbJivY2gSubhnLr4mncwh1YTHR9n7h41mk9ELAZHbbtGBp
	 G48gxV86NW9NUrzbmrp09dEQawmxb446wNdZEhCv5IuBwkxhZ4dE+UehHislMzvrKLcBJ
	 fRW7BpMgM9NOQJ3NwB+Huv2b11dN1RuocP3RsPjZCdZpuN91EbL+XiONymuK/Lv9KaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TphpzgXxJ0HPiIuhErFoskV7tHY8TY/ke8jX5ub+F+I=;
	b=xPKXVpIBMB/pqawbU58UjHOIu2eHtXzb+7H4XrQtPR7tJplIbXAHaNO9dj0TaNW7r39T
	 cSScbdg8QaSBKo8777MlC7bC+SHcg5887mhob6LiHR7Vc09bAdlMEO2nnHqeE7UfnKyL6
	 OZIz1Mmm3qv0CLSwJXPfkRqquT/Qd+xrC0r0nsY0bgzdzYquGlM3jzbOmL9Z8ZNe6iVwV
	 DQvG1fJt/mEbjN0ni2TmtIE/8ja8AY9rjtFg5AZbBXHCL+a2DEl6GAS2c3hsmZs5063vT
	 fw7NUL8ahRF2+GXjfPfKvp/TYaK96QEyveE2xvLY8GxUsI0qAcnC5u2NS75V8aFOfuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy+Wv2IV;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C2D606A688
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 15:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C2D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy+Wv2IV
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f156ce1844so4954528b3a.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 07:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817066; x=1799421866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TphpzgXxJ0HPiIuhErFoskV7tHY8TY/ke8jX5ub+F+I=;
        b=Oy+Wv2IVs0QRSwtNK58CSFbN069giN8d45GRGBfgoYH1nncQlybgO1sRsmVkCxq5dI
         jps66R1GFxoOZRWsmcikJ/kgkXHQQDUzvnnH3b+2h3Vcke59vzeOz2r+09rOr/9yyoKh
         K1VRGhGAKYSME6i+CNc4xkS7lv/b7PspGOhaeS9pvu/wACrzjhzriU3Ot2OvcCYIHOjU
         L4INHZDDNnwMg49H08m1Qp/U2wmZ01c40azrEQv8K87RuzRdb+r+GOh3f6oMV5CmdHju
         hYaN/FFZ95mdcWTxTrLo8XTMEVL5y6djFWHAOnkn+jJK/Sd01rzSYI5ZEIsgb1tdjcNE
         HBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817066; x=1799421866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TphpzgXxJ0HPiIuhErFoskV7tHY8TY/ke8jX5ub+F+I=;
        b=jCZ2+XtRUm6wuAYDgzHOzp+4mn8l8++Bs3R9d87xyqTMEoRm4lTRPtBEXbge95ptyy
         KBCfDw7UApELQ3uq51QTJpkuiupTgiXc90XiCdGALMzr+rQ3AZZi2ESoR+p6gh9umxmU
         o/JcBud+0Q5WkogjCY+NzPSLSllovPct4OtuTe/BC9V5lNLFJS8p2qP0w5SNnT4ygU4t
         bMbLmLGtE42U/MPVOqYd+O5NBnoooROqcHsOM8G5FIlm5rPu9dj1wXooQ4ccyCIlG/RO
         hVezVSEIbG8lGql/mkrQtfP1Nz2IdPNpofHYH6fzKlhBwhR5AI7+SHrHA6hQHzaBs0C5
         96Ag==
X-Forwarded-Encrypted: i=1; AL+hErF87u8iXmqHGIMSkSgfloIX6MD27T8REe6fEm/BG3pMOmNxkE3OPgk4o+fxN1n/kRxHgXAGKWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzjAPeoqXTbdPus8CcLaIGE9j3RMvMlJqBqGhEaO1sxK1XxBna
	s5c1kSd7ng/YgzbmpUldIzF5ANcT17/UG7il5itY01SYS5ccMkHDhXA=
X-Gm-Gg: AZFdTZdXok92M7BQXtDSF9FcHTDqJkE2pi4UkSObMAOBzTLcIDBr6k+G5HDryd5Na1j
	cQa+SVIDKyI6j2HJPGkowFlHsHTxLdRh+VrWHbIzsDy/nAhV3FjSrGFgmTmY2ew8300dxKin151
	uzxMh7mqI6VQPw7JCdrEvc7to3Rbf8nutOM5LfGxev2D6JW7u7deSG1ZcmjHKjgPOo512n/Q6lv
	R2nl9DtRTEliiXcZ9kDd6H+b8Ie/2baMVK7XoD7xA3xxbJQmAEvv9kkVJPjiEoAlrZErPH96FZP
	eLCKwhxgLUpZmTJERjydXCyS3txqcCe/adGwZMEIeOhwNt/qrHTtT+jR0otW0Uo/JQ8Ni/oGtXX
	bbIxv9GPW//dVk5r454WUmq6VTMHZ4I2qmESkhOPtPWhk0Px8ntvfrkLJn0PL9BSLzCOt5cOYJV
	Vyj2Hyutv39Gh7YieqQO6b0J0fWXXoRAHBQuK0VzgLEjtUx032Mj244nQu61Q3pU4dr2rugiJ05
	HmmMHIJ1ZwHzuttNrB2NEU0Pk32qni+QOZP54CTR/ootMrdUXKf8va1MVjXOJfKgBnxwr9nodsU
	TZFFB2hEJqTmwb5q1lfZWbyxHjAWy/n3tyDEY8bPWVZUMiF3htOLkSuTjrYeMA==
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr236720785ad.37.1798817065964;
        Fri, 01 Jan 2027 07:24:25 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ee188cafsm138273355ad.23.2027.01.01.07.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:24:25 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] accel: ethosu: Fix race between job timeout and completion
Date: Fri,  1 Jan 2027 22:24:13 +0700
Message-ID: <20270101152414.685388-2-congthanh.ml.2509@gmail.com>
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

If a job completes while ethosu_job_timedout() runs, the next job starts
and gets cancelled instead, even if it belongs to another process.

Pause the scheduler, wait for the IRQ handler, and return early if the
job has already completed.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
 drivers/accel/ethosu/ethosu_job.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index 820d9761f3ca..003a1329e5d0 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -298,6 +298,14 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 			return DRM_GPU_SCHED_STAT_NO_HANG;
 	}
 
+	/* The job may have completed by now. Do not let the next one start. */
+	drm_sched_wqueue_stop(&dev->sched);
+	synchronize_irq(dev->irq);
+	if (dma_fence_is_signaled(&bad->s_fence->finished)) {
+		drm_sched_wqueue_start(&dev->sched);
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+	}
+
 	dev_err(dev->base.dev, "NPU sched timed out: NPU %s, cmdstream offset 0x%x: 0x%x\n",
 		running ? "running" : "stopped",
 		cmdaddr, bocmds[cmdaddr / 4]);
@@ -310,6 +318,9 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 	pm_runtime_force_suspend(dev->base.dev);
 	pm_runtime_force_resume(dev->base.dev);
 
+	/* A late IRQ must not complete the next job. */
+	synchronize_irq(dev->irq);
+
 	/* Restart the scheduler */
 	drm_sched_start(&dev->sched, 0);
 
-- 
2.34.1

