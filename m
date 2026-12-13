Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165131;
	b=t9kJ6x3EMUQHZlIu+lkeoDJ4Kx9pr0CdZ/2O4YnZQTTF0ZIRdHUGvyo+ZRaRmXaIVwUT
	 JrUvSvqLWGvq5oPU8Y1QLDqI+3i6fqn7rCdzsOA0E/BBIhHYEbjVdGhLN0PxCjNAQ4aU0
	 KnOTJ1G4E8gt/ZnO8nWy8sD/G2pBo/Jig8X1rLf1jV2zh1VwhghRKSV0F0PmsLWEqWu/q
	 E6u5aC98NIZ1jw+Uqxqz4vnUzxMIp+jtgMVRvywR8eKAaqWpnqPZt6C44uGgBkJJe6uiY
	 slw2kawuxk32Gy9RgKztp31fpxdqV+mNKr1vx1TtD9vfTjoY5q6Eyv8IT0PFORKlw4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2jFJ9tDNhbtBf2FIoPV4OQdpWTps/eyKHbi1su31Q5Q=;
	b=aygzsSpP/Mi/Ge1PzjDIc4zWAhIJ4ooVVCoK3az2JXTdqvZnznMTWJ7r6t06HoQY9xKu
	 ZPN10KacN6Z1lRvM3mUbQafRgyuaSAXwEQ4SVB/sdhA4X771AkXOTWVDHjQD+XBkZybbY
	 TGH9GF1/dmEwhE8VBwNsXuTKk5YDp8BSVRx9T74sNXLDqWbrMUua/ZSSs/VIEEMiHgB25
	 udneAN2zC1VEAylS94stbEo3M40w6tNcHh25nBnASo9cNZ7e3efonNnNQsGfesdjTrwsA
	 cDhKMVUwmv9wf/uw8MOSPei2JdqcRH1Drb1dQ5Ozxbeburfe75/GwPhwIi3rmMI0uMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=om9+VL7B;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A35606A32D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A35606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=om9+VL7B
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e3ae0b8572so55333b3a.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165130; x=1797769930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2jFJ9tDNhbtBf2FIoPV4OQdpWTps/eyKHbi1su31Q5Q=;
        b=om9+VL7BqjKNxy6xTWkYwskaQqN7eLBNMeRl8v+RxPf6B1M8lYcAVYKamBETxpNBu1
         i2EnMx9hpgqJgkmYmHVbBx8e5vhzGs/98iVANtao3dwE4oBZj2yoNP8JbRUIEAnyto4P
         VMNM1S1FQ3j9O6nz0Mi5yCCUy/Erf9AeCJHMbc3jqheSjWURljD75qWwE6NZumdA9Mw3
         4naj8RgJHnEqPvI+W4ZhDIiAb2emf086SFgJkVGcG3C7IunG+1NaX8rbBJykYVN7hvOO
         YNCfZRFVpV63qBBwFnZFZhhHk+B+Xh1y3kgtIQgj0hAGhtwGpWvfhpczpGJEJQYBvVLL
         rMrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165130; x=1797769930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2jFJ9tDNhbtBf2FIoPV4OQdpWTps/eyKHbi1su31Q5Q=;
        b=lb7xNu06hXWCXTe7Z8McZUUMeaK9k0d8tWyUlj/SJikXaDwTw4oSRdeDENESiOQjtp
         b9tJegmTePgelyRK4sp0Ho+rOMDRwgrx3MAfa/bZCP+Mdo9pv7W6vBi0gPFPsdrlys70
         cXtqLxm0fHgziqNwpcbJWH0xX9+XTJrgSyQTXqZcinOI79N/jvzFMHikb20A/qoekwas
         ciYXskSHBGqgzleA+xwlhCG5wgnB702Zi1QboxxlMJnwBKWD7kAAQjf8fI5nUZUTbNji
         fBd1iDBuf/oZ/319lbpDhPiSUzCY1BBNK7L/J5xD1xmj1IdliYidRBbV+7BHY6KYPHIo
         HZNA==
X-Forwarded-Encrypted: i=1; AL+hErHVBrLU2I5HoY/twsuFxFLWZlfwwrGnLXUVbEctoLxWA1lKudNhB8s4VnJtysN3oVIpA4vNJkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe7OzO5WBwc1mPMl3ZmFBFLXo5MYuTiLeF6O8IySAlaGB12yfe
	7mszozLjPdZi3izXh2NwgAhOtlsfh+N19bepTxup0v1DJNZhD1jN8SO5
X-Gm-Gg: AZFdTZej9ABEux2s9kWtfT/+iq6EUL4UEdgHdm8rx8UDf9IXN0uddxBpOUc8S3bHeim
	6tUyd4g0LGGCLprXH1ypR2mPCwNTs1EjjuXHcbM/E/3Kae5IaapQrDDHdhb1VNDMwwWwyFLhp/i
	+I0I0G+pelK/KOwE6qSn0yIByvLXmB+q9B3KMuMwF30Yn1X8yObrYkwVbrQ7hJZ3ALUakWZo7zH
	6A5fKCO4IKD0AzM6MIpVLQcFoin6qBzCkkmFEpQcZ+YbIEHkt/Lc9SNE1pSqp5lwvPqSOV0KmQ5
	1IvaJWbRy8zwkItDUbXB1nvNVIkkkC6YrtjUTzQTWtjaV/ROEaFF7R9srSGyy1fp9sxq0tAPJc4
	RzdBB5YiPt2ERhBf1drkzgIZrkYr8wyn8a47TEBQfRIT54htxpFp/MA3aOVhGeJfhEiNDJt/7VD
	BuaRNhM6vvRKpuBzTQEYsNguANYTJi5sL+fM+rcdqMp4sLerb72K+00X6122zK8MOuUIKPBT19J
	OtTykLoV7STMRf+laqabYSbHBbNZwmsBt+IhPwzIYF1GTAdGuhVrn0Ke/t9fJA7Q+XRvDAkCGeE
	PxzYoDpWg6S3HfZT/J7qA6Vd9CMcPcCTuQI9cz1N95MVDwbri3Rwl60q3DCe8W1WKmBSBdsWNeq
	hogY=
X-Received: by 2002:a05:6a00:b00f:b0:8e0:75d3:12b5 with SMTP id d2e1a72fcca58-8e93bb02047mr3861345b3a.1.1797165130289;
        Sun, 13 Dec 2026 04:32:10 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:32:09 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v9 7/7] drm/msm: Hold the VM_BIND queue until the end of the ioctl
Date: Sun, 13 Dec 2026 21:31:30 +0900
Message-ID: <20261213123131.1149-8-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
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

msm_ioctl_vm_bind() takes a reference to the submitqueue, and hands it
over to the VM_BIND job that it creates. Once the job is pushed, the
scheduler can run and free it, which drops that reference, but the
ioctl unlocks queue->lock only afterwards. If userspace closes the
queue with DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE in the meantime, the put by
the job can be the final one, and the ioctl then unlocks the mutex of a
freed queue.

Have the job take a reference of its own, and the ioctl always drop its
own reference at the end, once it no longer uses the queue. The submit
ioctl does not have this problem, as it holds a reference to the submit,
and with it to the queue, until then.

This was found with an AI coding assistant, which also drafted this
patch and its changelog. It has not been reproduced, and the change
has only been compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v9. msm_ioctl_vm_bind() has unlocked queue->lock after the push
since 2e6a8a1fe2b2. The update of vm->last_fence from a2c546e13376, and
the creation of the fence fd that patch 4 moves after the push, made the
window longer.

When the put in the ioctl is the final one, msm_submitqueue_destroy()
runs in the ioctl. A job that has not been freed yet holds a reference
of its own, so the entity has no jobs left then, and destroying it does
not wait.

 drivers/gpu/drm/msm/msm_gem_vma.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 6a8386a0d41a..f3136e531415 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1137,6 +1137,7 @@ vm_bind_job_create(struct drm_device *dev, struct drm_file *file, struct drm_gpu
 
 	job->vm = vm;
 	job->queue = queue;
+	kref_get(&queue->ref);
 	INIT_LIST_HEAD(&job->vm_ops);
 
 	return job;
@@ -1842,14 +1843,15 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 		 */
 		if (ret && !pushed)
 			vm_bind_job_free(job);
-	} else {
-		/*
-		 * If the submit hasn't yet taken ownership of the queue
-		 * then we need to drop the reference ourself:
-		 */
-		msm_submitqueue_put(queue);
 	}
 
+	/*
+	 * The job holds a reference of its own, and once pushed, it may have
+	 * been freed already, so drop ours only now that the queue is no
+	 * longer used.
+	 */
+	msm_submitqueue_put(queue);
+
 	if (!IS_ERR_OR_NULL(post_deps)) {
 		for (i = 0; i < args->nr_out_syncobjs; ++i) {
 			kfree(post_deps[i].chain);
-- 
2.43.0

