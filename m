Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762741;
	b=EJcM7lBMTEzpW3mtGjpQk0j1JMh5pTjRLCRr/8yOcjFNr7SOv3MCh/auaDeW0K/GGJd+
	 weClNTfwhDc5OU1dVOP0hbnjnPmwtBF1pQ2qgAcQbloM4Yfj9J/C+BLFRF5W/LxhXbviP
	 1BIDPDIj0QFW9v54IAz9xva+qQ0SEmgoCpG/A4ohGmmSV+n1aOOlJpmrGHPGIvp3lkiNL
	 ddrGpL4ycP60exLPXimPrN9Ns9U40917+rkBUsWrNCWRfPFrIw2FjjQ1GquS1k3/ouUIB
	 0z+FTfM/xzIlhTRI6e31G7UIbhjvON0iQYT+WFwtoyZG8viYw+lXyhw189qgD86Mn6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=61JTjAZQY+TAlRPmWFvU/rHl5+e2YdqFnK2GUQVWQhA=;
	b=MCmCgp3MIZgma2Xe4NZmqSH7oYoChGGAgnuSF14kU9hjXes8gTN7W5NFx8Lk+4yL02Jc
	 wbS4WKUg17jBmOcqvON8yL8b6lzaQwkqEYvii/Z9iaz0uP9umg8fREqOMSeq4cLumR8Pl
	 zA6smK1V6wN6YObBdhF/9mQSh0sN74g5lb+a7mWhlRS/sSnHspvtlPQLQ2E4OLG9YLmHL
	 EfbqR5bAsu8u3aOFzeXGioMA8N17dpH1THp1yv7QlfiefzAy1cHFjqoQ3f1Vqzy1fZw0Z
	 SvmpGBfqlBfO75z2ARdrTO3Njg16jBBEx+gsIlRh6EJJA8DD8WyxU4iwojOHS7QSMnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig2hWWAo;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE31606A687
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE31606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig2hWWAo
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so72991745e9.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762739; x=1799367539; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61JTjAZQY+TAlRPmWFvU/rHl5+e2YdqFnK2GUQVWQhA=;
        b=ig2hWWAonGq6x2W3YWYfD87Fdv6fkovWVspVcuCifIVkR0QgXXFbu7GBOoGhOHOdfO
         cAsvi7iiXAZoHvlFh6RWaAMMAMNAEfvCksWMMjth/sGjHCDKrarVC3HfvH1QzyUzEyXF
         XvDNnLx9l5GpAkz9xPOAz1a1UPHEjt9OT7WLfyQDb4ItAQ6Q6eu4ibzRM4JOs/GkgEBa
         QAwmEUyjXDffR2ZJTO+/6so6bw4S7J+1v0BlVu0hcJx5hGTrxTdPoCqgs297/UFnUqH4
         g25sea1+Zu+LSAyvfc9bw+av1APwRqyGmw+RJWCFsEoiMoX0l4KU+rmfQDkSv1VPGCuv
         osxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762739; x=1799367539;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61JTjAZQY+TAlRPmWFvU/rHl5+e2YdqFnK2GUQVWQhA=;
        b=ejZ3kRTf4vTM9Dibg5JiUV/zUcX79R0sJe8+cgqk2PmS6zzs43vJGdxJicCvRTVtpk
         DvQb45r9V3m5ppdN6hWElItNRCITsUaj06p/RfGdNdvFY8KHs3c8s74/wwLLXCaKt6eg
         kxyc14Xakg95kwb6wFFARroqEY3xWAo2Uq8IdjUfqjStcdrdCvcz0X9y+VkUDxYo/NF2
         KKe9l8IFLnwBGvBmjLXHt7p7GllwEpCrzfdazsuJBYkdw9fDHRBaPCvvwiFWTLWNnXdh
         GsdL1Ly/RPyaENuVbh7BL1pYSgKmEk1ZRFdQpUb8rHvWFKiwu6AK77/FmrHpg6+eUDt0
         k0Cw==
X-Forwarded-Encrypted: i=1; AL+hErFTdc3UwiybP7xvYNGZL0tL2vOEO6EnKEWVje8zDYTxWmHQxhr20v043k33dcIaz/nfwi1mT5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQqHcaBP1w+PC59ouzILDKQzk+H/3QcYLR5rHPnX6tOzgl1q16
	BqKGAQUnCZWkju67TYiylU8TTytlxmzFGaoz5so9az790mM28tih2YSW
X-Gm-Gg: AZFdTZf4sjXRwcfaELLNcK2NxkNHCalxX3/LOpRjgQR8rRniwhCmnEoJ4tXb2jzWc5g
	BNHm2bGfl1eXnd+ovbFHUOBTTw4OZJ04T/V/tH2e04z3H4ysNbdqp89HdWPqvghda8KGKy6iSy4
	MMBEewiiNonZ82CDu9blawwcdKhlHDVv9SFdipOTV4e+FjI2HGfk7Mj9KrSF2P0MbqcoVzgM6Wj
	v6eSjBVbPQUF2rEOz+5OK34TBtBx37800O7h0OD8WDUfjekIRFCqTwsOwOo3Dxh8WzzCE3XNZbS
	fifPoCLHxzR0OQKEgsgfxGPe6umrDLaMV7XSbu6EsMC7oGpFt1c05pKogb4DUjFq9OyZSek5xrt
	cvFky5fOmR7ekROjWriXxvS8G71lKfdCUD5NhYW3GfAXMA/OAB8HJPlosC50WG1KjxKzqQ1+Nct
	9mdMplhMJBw+XiiH3SWsQzzlnr1PLaJCtn8EVOte1bjYqCDTFsfjyIQDAB21PdaUP97mPGgFHgH
	35Lu/R8uXj9hi5gHF53Li7lhLHFX9zShFTzkL/MYac9OnL2a2bt0rGKJR2NJwixjb649/kXT5IX
	ofM+rJiRsIiBy8qLo4D0WTy/xGoSIzLAs6VnnJN0mZ7LAWMnTC67ecnugw==
X-Received: by 2002:a05:600c:8b41:b0:4bf:379e:e89b with SMTP id 5b1f17b1804b1-4bf379eeb06mr220496175e9.12.1798762739095;
        Thu, 31 Dec 2026 16:18:59 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm975646145e9.5.2026.12.31.16.18.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:18:58 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:18:51 +0300
Subject: [PATCH 1/2] drm/v3d: Reject imported BOs in CPU jobs
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-v3d-cpu-job-vmap-v1-1-e7332258d572@gmail.com>
References: <20270101-v3d-cpu-job-vmap-v1-0-e7332258d572@gmail.com>
In-Reply-To: <20270101-v3d-cpu-job-vmap-v1-0-e7332258d572@gmail.com>
To: Melissa Wen <mwen@igalia.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762736; l=2575;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=yV5HpCxzsGPuwCXX91cVxKL5eIk0YA9YBZkRSl0zk64=;
 b=vUpZhOmb3g421TGjCLfJsKglkti+qBE0qtji5mQMS3U+1W+Mkts5NTLbqHexAwoufVNDBm9Tg
 lDpVFMoICr0AJuOd/DPkVvbGzq+ib8KvWJrfP6WmGTHJQacennvfB5I
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The CPU job executors in v3d_sched.c map their BOs through
v3d_get_bo_vaddr(), which calls vmap() on bo->base.pages. A BO imported
from another device through PRIME is created by
drm_gem_shmem_prime_import_sg_table(). It only has the exporter's
sg_table, and its pages array stays NULL. drm_gem_shmem_get_pages_sgt()
in v3d_bo_create_finish() returns that sg_table early and never fills
the pages.

The CPU job ioctl accepts any GEM handle. A render node client can import
a dma-buf from another device and pass it as a timestamp, copy or
indirect CSD buffer. When the job runs, vmap() walks the NULL pages array
and the kernel oopses in the scheduler work item.

Check the job's BOs, including the indirect CSD BO, at submit time and
reject imported ones with -EINVAL. These jobs crash today, so no working
userspace depends on them.

Fixes: 18b8413b25b7 ("drm/v3d: Create a CPU job extension for a indirect CSD job")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/v3d/v3d_submit.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_submit.c
index e45f781a6c..7c37b226fa 100644
--- a/drivers/gpu/drm/v3d/v3d_submit.c
+++ b/drivers/gpu/drm/v3d/v3d_submit.c
@@ -1494,6 +1494,32 @@ v3d_cpu_job_bounds_check(struct v3d_cpu_job *job)
 	return -EINVAL;
 }
 
+/*
+ * The CPU job executors map their BOs with vmap() on the shmem pages. A BO
+ * imported from another device has no shmem pages, only the exporter's
+ * sg_table, so reject it here instead of crashing in vmap() later.
+ */
+static int
+v3d_cpu_job_check_imported(struct v3d_cpu_job *job)
+{
+	u32 i;
+
+	for (i = 0; i < job->base.bo_count; i++) {
+		if (drm_gem_is_imported(job->base.bo[i]))
+			goto err_imported;
+	}
+
+	if (job->indirect_csd.indirect &&
+	    drm_gem_is_imported(job->indirect_csd.indirect))
+		goto err_imported;
+
+	return 0;
+
+err_imported:
+	drm_dbg(&job->base.v3d->drm, "CPU job BOs can't be imported dma-bufs.\n");
+	return -EINVAL;
+}
+
 /**
  * v3d_submit_cpu_ioctl() - Submits a CPU job to the V3D.
  * @dev: DRM device
@@ -1561,6 +1587,10 @@ v3d_submit_cpu_ioctl(struct drm_device *dev, void *data,
 		ret = v3d_cpu_job_bounds_check(cpu_job);
 		if (ret)
 			goto fail;
+
+		ret = v3d_cpu_job_check_imported(cpu_job);
+		if (ret)
+			goto fail;
 	}
 
 	if (cpu_job->job_type == V3D_CPU_JOB_TYPE_INDIRECT_CSD) {

-- 
2.98.0

