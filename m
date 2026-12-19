Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658027;
	b=v2/3CZkHqODH9JNXVNExQb1dQMBNJllJfq5FFVKjerXSojsbHX2CDxQZ1hHhgOT5eSDo
	 ZiDzi57Lifm3dahDanOKvam4E+dqkBrDwpCTQh8SxPoHoulaQ5DTJj/CV/80BBh15gWNv
	 kHHOStvRbT6fdO6h9A3tTp7uvb3gB3KVYnqPkd0vJYCCrt8MrtFDmxseYAaPXrM4VnRCd
	 bHfS1XSUsrjejcH9DQmzfrJ0AwXZkwTYDazKpp7ACYWyC3FvSNZ2QafeqsKIBRjciJwv9
	 /+cEncQMRl9dvhWi5cMApnmKuo7gQmV5yGiBraYpKQ7QSVm1NNKRHNqnrFAnBhoHl3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tePvkPJ2zb+CccFl4abZwqhmqc/448TCY7QgH1nyPuI=;
	b=puSwy9ilCLrr9+V9ZDmy9ojQLIWDAf2Rl0e3Ug/DvV3+kHsGFIGUynx67Hjtt6v0sCg3
	 at7WwnYLhKNff+cdmBHmIVi104lU+NakH04Ch2/fHIBx3pQ5+8ZcbCJ1SJc+BRG7LNVKR
	 WattZMK8rYMnRcAajqXOLmB7JpDXIokoD09CDjXblSEJE1sUFcA9Q2Xa+os67z3MDfAHY
	 Pmg4W8/MOe8vddYweIp5EWrAZVs4Wf5CeWNIoWMoXcttCpKNI8T0lCUOFjbadNbX4VuQh
	 +jGVclMOKXbHqnbdfTAby57I2SJigkd8LXz1hGlFGWSj5VK4CUo7OwV0iq5EDeOiXVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RO4qhvjy;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E31606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E31606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RO4qhvjy
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8643e3f135bso551880a34.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658025; x=1798262825; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tePvkPJ2zb+CccFl4abZwqhmqc/448TCY7QgH1nyPuI=;
        b=RO4qhvjyMXMAHN7/nnB4iQUgy/hpJst6mzU9OwA7qh8leCXa6/FR8BImrJaOwhqqsL
         YP0NOqG1vdomfuUhN/WCjsQYglui0wgk7/V9fuGDEI+aJToDUDisrXlOAej1lFwxyxEC
         rEyw37zZ3mwETJ5dy+LXBjF+aJvtZVaDloTjVn8Ov7JROi6Ae9iJF7Ui7ptQFg1QLFqt
         coHyLIk9+F30Bb8pCoqaNhD0GsRzwmKcxemfsnCyD2/Vxk1aADhoDtwcKSCu8Rq/LG/D
         XJtZUS6UiNFA6N9q6akiZCTSySIJXKGKT+83YVeRCw1fQ/QpaxwynBs/A5xbdAQDHZFz
         hTAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658025; x=1798262825;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tePvkPJ2zb+CccFl4abZwqhmqc/448TCY7QgH1nyPuI=;
        b=yOpfyFRBVA6U4exmEExWXMfW1rdO2qGM5FviqeSy87C64AYh7IQCZtBGgQ8jkB62KM
         aqRT42ai3H1qetedTN9eA4Hza4qrxmWtNHJn9ejQk37fUhX/lBMbHFiO7Apffj+2lW5v
         zWQN/2yoBVHqGyKEZ81FgTbruXiAJb31PD94v37vx7g906WwqcDhLHdFFbvFk+sK7DSm
         tyQWTXB0qbkNRvvkXFP0OxoungfA8GAvcbRyboTbdP7AhMBNhLmbGA2E2j+7SCxDeKXj
         4QyOwDiGundEeFm+paxxesRPHSDAXcestd272vj4DYUfz2dbIYccQ1DsPF118gw6stqV
         AruA==
X-Forwarded-Encrypted: i=1; AL+hErGsGILIGMKJn3+4QScNMlrlwUCq1j4V8PF7QQNdox47qySMClbUtFZYVcFPtUeVTZgkwIbVbRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGotez/6RjM5X7cM6Duy5sCMAqSMKcElzFBy+oH3u/4UE+JvFkx
	pz/WccweavMBMsZvZd94zbdWUuBIESKbq5ogBydeK9o0zMZojzGid2dR
X-Gm-Gg: AZFdTZdzv2HnY/cma31lIz/pdXruihFoUz9tRsP5mlr+KLC+AXHIKl7EMMbbIdol4Zs
	cCdsSO1udz0xBMM2R8cgxjYnrfV7BDBiX2CqIp9ElR081zMBCATsIX41nhGC6UjQwT+QViJhKWY
	TntxqLDQJLv1FT/aAExjFA2BmnPhAGXqapAHWmI0WJyo3FinYPZY+7hqC6Q9/qrNCpuKDeeLQeT
	IPIAoxpcsyDiISl+yLuOy/xloe+pnoI9NdyJMXlMW6P3U4owuPUmzoqGdeep7xluSR/Xgq2KzVQ
	FrU0q12ObFqIwnpJlEQewuvTEVhP+9l5z/iDiyqwc6hwdka+EB04V/HWaaLERUcM4jpDVQSd9Na
	CicdzW/3yS5F5bN/SNzpR87nxVBcZZB/FWoCNTOsFZiI2kUjled/XIBLh6jomZAMGlfjhQwfKqw
	KEXI+70bOd6fQZJJPcyHfqETldubNgzUyMe3UbIBCYamSgASye6W7PomAUOSit8O6J2/0jEKYfN
	bBPE1+revrwoV+RO+BtDCxkqWQvUgiQTII/G0v/FWz6VrNvCaPVfa+709KhBaowPFntHBf5qMiS
	EZQjkOdkel3zNqG8U+ADk3mDM5tdNBaFNuSkZ/F1uDR2RQ==
X-Received: by 2002:a05:6830:410d:b0:814:8259:781e with SMTP id 46e09a7af769-8664e44015dmr274062a34.1.1797658025176;
        Fri, 18 Dec 2026 21:27:05 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d203532sm761027a34.23.2026.12.18.21.27.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:27:04 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:26:59 -0600
Subject: [PATCH] drm/imagination: Let running jobs finish before unmapping
 on file close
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-sheldon-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBtYCivaq4x9VJtpwLUlmTIQ7
 y74LvAOMFZhg+gOUN7FpBaIjjoH05LKzCgZogP/8IGIPOqoG6MtvOZacGv2U05fKTO2XXFaqzF
 mTVKw7wdKRGHw4Qmdg6b8kf99vd7neQF28SPkewAAAA==
X-Change-ID: 20261112-rbrue-sheldon-upstreaming-pvr-close-drain-8891a1169265
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Frank Binns <frank.binns@imgtec.com>, Matt Coster <opensource@mtcoster.net>, 
 Brendan King <brendan.king@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658022; l=3980;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=A/wXAQryzTaub8n1/G6EdtfPMB2l6jBowmcndv0PxA8=;
 b=iMXD8QCWCzQ67uyAfEU4WSqo+McthjOit4IcA0buHVkrR0E1FlqAyl9TuXbkKf4CQfAZamzmB
 AF4jjQtMPQZAh9oBqm/84IF8x4EXNQpA4PxTu7oewiljpbTL+RHU2Xb
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

When a process exits with jobs still running,
pvr_destroy_contexts_for_file() unmaps the memory they use. They fault,
and the GPU reset that follows also kills other clients' jobs. Give them
up to 500 ms to finish first.

Fixes: b04ce1e718bd ("drm/imagination: Break an object reference loop")
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
When an application exits while the GPU is still working for it, the
driver unmaps the memory of its running jobs. They fault, and the GPU
reset that follows disturbs every other client too. This lets the jobs
finish first, for at most 500 ms per closed file.

Tested with clients that exit or are killed while rendering. On an Amazon
Fire TV Stick (3rd generation, MT8695, GE8300) this caused 12 context
resets in 15 runs before and none in 20 runs after. On an Amazon Fire HD
10 (2017, MT8173, GX6250) it was 356 resets before and none after, in 15
runs each.

This patch was developed with the help of an LLM.
---
 drivers/gpu/drm/imagination/pvr_context.c | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_context.c b/drivers/gpu/drm/imagination/pvr_context.c
index 406e0758e860..bcea56104a2b 100644
--- a/drivers/gpu/drm/imagination/pvr_context.c
+++ b/drivers/gpu/drm/imagination/pvr_context.c
@@ -19,7 +19,9 @@
 #include <drm/drm_managed.h>
 
 #include <linux/bug.h>
+#include <linux/delay.h>
 #include <linux/errno.h>
+#include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
 #include <linux/sched.h>
@@ -433,6 +435,44 @@ pvr_context_destroy(struct pvr_file *pvr_file, u32 handle)
 	return 0;
 }
 
+#define PVR_CONTEXT_CLOSE_TIMEOUT_MS 500
+
+static bool pvr_context_has_running_jobs(struct pvr_context *ctx)
+{
+	/* A hard reset has stopped its jobs. */
+	if (atomic_read(&ctx->faulty))
+		return false;
+
+	switch (ctx->type) {
+	case DRM_PVR_CTX_TYPE_RENDER:
+		return atomic_read(&ctx->queues.geometry->in_flight_job_count) ||
+		       atomic_read(&ctx->queues.fragment->in_flight_job_count);
+	case DRM_PVR_CTX_TYPE_COMPUTE:
+		return atomic_read(&ctx->queues.compute->in_flight_job_count);
+	case DRM_PVR_CTX_TYPE_TRANSFER_FRAG:
+		return atomic_read(&ctx->queues.transfer->in_flight_job_count);
+	}
+
+	return false;
+}
+
+static bool pvr_file_has_running_jobs(struct pvr_file *pvr_file)
+{
+	struct pvr_device *pvr_dev = pvr_file->pvr_dev;
+	struct pvr_context *ctx;
+	bool running = false;
+
+	spin_lock(&pvr_dev->ctx_list_lock);
+	list_for_each_entry(ctx, &pvr_file->contexts, file_link) {
+		running = pvr_context_has_running_jobs(ctx);
+		if (running)
+			break;
+	}
+	spin_unlock(&pvr_dev->ctx_list_lock);
+
+	return running;
+}
+
 /**
  * pvr_destroy_contexts_for_file: Destroy any contexts associated with the given file
  * @pvr_file: Pointer to pvr_file structure.
@@ -442,6 +482,7 @@ pvr_context_destroy(struct pvr_file *pvr_file, u32 handle)
  */
 void pvr_destroy_contexts_for_file(struct pvr_file *pvr_file)
 {
+	unsigned long timeout;
 	struct pvr_device *pvr_dev = pvr_file->pvr_dev;
 	struct pvr_context *ctx;
 	unsigned long handle;
@@ -449,6 +490,11 @@ void pvr_destroy_contexts_for_file(struct pvr_file *pvr_file)
 	xa_for_each(&pvr_file->ctx_handles, handle, ctx)
 		pvr_context_destroy(pvr_file, handle);
 
+	/* Contexts can share a VM, so wait for all of them before unmapping. */
+	timeout = jiffies + msecs_to_jiffies(PVR_CONTEXT_CLOSE_TIMEOUT_MS);
+	while (pvr_file_has_running_jobs(pvr_file) && time_before(jiffies, timeout))
+		fsleep(USEC_PER_MSEC);
+
 	spin_lock(&pvr_dev->ctx_list_lock);
 	ctx = list_first_entry(&pvr_file->contexts, struct pvr_context, file_link);
 

---
base-commit: 91c6675cf1b62b61fcdf3f9c245857e1dbb7a135
change-id: 20261112-rbrue-sheldon-upstreaming-pvr-close-drain-8891a1169265

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

