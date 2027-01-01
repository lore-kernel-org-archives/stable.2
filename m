Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806212;
	b=BIxTz0sGssKEAMs7UZ64LJOrBI3Rl7aQXxWQ60sFPTVfWzWqFmkqQF6qBkLsDuvEJvlJ
	 KmJfSxwe6MA+Px5m4woQwtC7DEV3P0AEnt9va5XKXiUErwbltNpkMTyBbYNHHlVgzH6Uv
	 lQ/21BohsKxl7ld/whUUR8VxOv+2QwAMfy9hWSdBTNiLBkljlbdxKer6o/P6+BZFX6GF6
	 6Bm2N/iF4xkKCn9CXFFd7Ed2R7hg+6xG6NMLwtBz1aPVF+1Aj/ogRLdM3wVntbSBps4Gs
	 rz8g6xUPlLBjdfGywJbDh/FghQvfjtDNl4pBqd2Ck7agtNrJdW0meI0p3dwnSFjFI7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L+2s5UWxYLacF8zTx+YbWv7YKMI8Op1PdUS6Vk8mV7c=;
	b=sIYaTr1VBCA7pyNMOq6G+KA3HGNA9xAiK/j4Abm+/Ck4SexBW3IDAf4h9lpkE3uNB8rR
	 k3Kv5XOzvy3EZl3TzYWXZOLoXBP9peXwiqYz3x7MTyHKvkMMQukOFcakr8rlMkXWXTuou
	 DFdZUyQ264eTGqQg4xO113FY9wnJ/pAu/l967nlsAw4OQs4nBaZDa1I9yLf5w4s5om9ct
	 BX9vdpf8nSBOMlbcd4yURPpErLNX1qn/S8bR+2NOtHRNc39NPB5EcCLMe+jl91V+foHHd
	 pR03VIFllHkgkjG6DcaLB/d8GpZ8g0CaVFM6rY2Nwi6pKM9y1xYii/Axak5VEqQT06w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7GIeVnZ;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E29606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 12:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E29606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7GIeVnZ
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f242854902so6041839b3a.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 04:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806212; x=1799411012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+2s5UWxYLacF8zTx+YbWv7YKMI8Op1PdUS6Vk8mV7c=;
        b=H7GIeVnZbrWkROCmT4kKMamZf0GCx1qzWuccWXt72YM62eJ08a1nF0MARG0p/ylB0O
         NZTY7/VSaRGqBauO7fj0z0Iz5blq5LP42F/rDRo05Onr6xpjn4BT8XqSvIMuP0RuJ4zv
         WAAn0yi/JWr8KCyr1OErr8a7c3bOiJ1QUmxxwnMzNAluPltAmErnAmqzxHimdps5VOt3
         QHR8Khk/JriqzpJtPn9swSBfWj1sYAM0onY6xwnmpgSdYVKdHza1lFQftXs4qK/atZFy
         i2o6SpUfhfmmUwRCMOn4Nqmz1j8uJZRuC+N34rXpoO3fI4eQ25+uAp3NR12XtZGDBnKw
         oB8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806212; x=1799411012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L+2s5UWxYLacF8zTx+YbWv7YKMI8Op1PdUS6Vk8mV7c=;
        b=My/5yRaD1tmjVaWWXhzLMQF7wkKhz2ua16UXPyIIC/9mBr5f+Rwzq3s2VMcZgo7uYY
         IXZsNcRH77t1X69gNIfWHoMd2irQAGX0AoO1Ll63NEMWgTMzHQV6clJ6Mb9BHHMjXn7l
         QuxQxCS1FiQk/B4bynRi4OJnnxPjVPQajTkp4iVDyCIpe+3ogLJb0UNvFzpL4C9q6fxI
         8xJQLmftNAOKwwKgK2mRL4Rk4gozbs8E+OlbPKljXZTAGo1LkDUu7K/Nyo7wb+iE5+g7
         iCLxekYgt7k0QYUC31TvoXdYY3dfHIbJBryarHCwkG0ouiNSKOKaXBDphsbqCvNgGelH
         JQlw==
X-Forwarded-Encrypted: i=1; AL+hErE4gYfPFXD6rYefNUrdq0rTVPyqZ5LR9175zZLnl+FffJWIquQYeEPZZJqVYymh6BOnrG8eynI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRzqH8EXFAk3pmMTnWeFkgp7NORUnc2CROpvpJAuTHIAzD9nR3
	1RGzipNUaIRCUHGjF5MRzyMvi2ypVsZBnz+iqJHXAuwOTrJ2OafQgjo=
X-Gm-Gg: AZFdTZeEuEVFisRbm2ddSKvMBG5K6WxId33Q3DmwTmTgo4xTEBJ4UhOUhQE9sg0vwKx
	WZVDYW5UuFpDS3yeVuvaPv5u3DveYfWRwGTGUgTqkiN+KuV9WwB6utJJSmqx3247VYasinV7U7r
	zryH4nCImSjWkGGOOlJoHua3IV2xM2nKL3bitAHq5NQSrur7WnzMp+4PQV1DajDNUjadCrea6pb
	WFUQkSArEZB9zd+qd9FC0jyOYc81/KjiUEgDldTo7Yk6y6e8an1TiL0MpT8tlcscpxM4Jv8c1lN
	Fq5JpgLGW+f3log0Er+UcIFJjIR0a0TxNANdHq0HHS+Vb6eZ+6n1gbmA7yF97WGVj1NdI898MaB
	YKyUIEfK4XwZ8aLVmmSafqO6rgCZJYJF95ZIIiGKj4ZngEQzR7dMSDiSqPE3Ho7eFBSv1lb9GzU
	Zg+j/EXKnEuA0Te6Gg0zTFZUOP7Id838O+17B0swxOJtj+6q24O/jIQLckSC9dkgk2JYmhpRDnF
	H4/dce9bajgL096nUrM6o0RAV/QIbKBJt5BNbVHuJjXYQfXqAJFCkOpIOPFfkYZtJCUcGza6Dkq
	UBz09byw2w/E7HVP02oTFyHRc/g4ATFo9aVlQFyp3ZNorRpT/rbJ4Eha39SXCQ==
X-Received: by 2002:a05:6a00:4f89:b0:8e3:1dbe:2bc0 with SMTP id d2e1a72fcca58-8f274c6bd15mr26283980b3a.19.1798806211988;
        Fri, 01 Jan 2027 04:23:31 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm29075211b3a.21.2027.01.01.04.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:23:31 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] accel: ethosu: Use a soft reset on job timeout
Date: Fri,  1 Jan 2027 19:23:22 +0700
Message-ID: <20270101122322.637080-3-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
References: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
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
index 9d9542021456..8886e15bdc3c 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -313,9 +313,13 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 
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
 	enable_irq(dev->irq);
 
 	/* Restart the scheduler */
-- 
2.34.1

