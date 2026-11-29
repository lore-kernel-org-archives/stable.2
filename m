Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910990;
	b=kGCj5ULPPXqrVDP86V3wOwNFJeZyqGi6JvCTGpziI6SjGC7eWAm0qXULLa0Yad2584ha
	 rUZwUovMPU0s1Ic8VwCeRd9qlNQuygECBh/m+VZrwr/qKHWtXMyLTzJ2jYJTaltu2y8xh
	 xwNnwRvDhzDkhVFEHFkcMo616JzmtSIDdAkhLw7HZ8l0PISP9GFl/4H3NUugfGUENlZPZ
	 sXw/koWv9YXLjygLQfrm7VK6pLFTjFuEJr/vsBAuNPWEq9bgRVtBB8JMWu9A9g77YBcBN
	 tzw/9gDvDRsX/ZqqrIj8a/S4aXQCUCfgvJjEobtNpRETz1nmoTiHqbLeggMBKtbOz9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tXCJsGC4FpiLfqbzqDmexK+aSRO3JPPo7mJfxZf5234=;
	b=dV8KX/KLbT5+SLoXa6Z81nENsgG9iRN/Ym7KD6U8Q/DKkFq1J73tJ/+87CnNFOcOYcP6
	 kqGm8zfitx9zngWMqQJj7t+BCy6h+T/bSV2rK4g1oz6EEdcYsn1a7OqZNOq7QbsrA7LzM
	 cVDL/7tGWZAMKo0G/D1cgcjpq4DDQynscG6vBRIZrlT/Wf1SfmZovqFLxiN2iqrgROtW4
	 WdEeYyCgKm2NLvrTwCxNS7rK8cjVU1e3T3lGMm1dhZZw13bkkvrjYB4ukiHg9LFPsVH0e
	 ou525QCWbXk7r73bGngtEictsfbQ3FpiaxTqUnzgs4BQ+0HcYqore3SQEibk8/N0sdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhpdHpIJ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2112B606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 00:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2112B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhpdHpIJ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa5103so5438315f8f.2
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 16:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795910988; x=1796515788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tXCJsGC4FpiLfqbzqDmexK+aSRO3JPPo7mJfxZf5234=;
        b=lhpdHpIJkQ7UDlv439C8s48fQHZXYQBT0PeG9FIjYaXb1mzJuLRgo0KWfn7EgsILKB
         wi1tkQNKjFBqCTz3RdCozzk/WOTSGQ73jlsGDxxsj2WfURbEZopBsUzYsjiATqkKf1E2
         RGjdWarh2sKcZ3iuQ1TDkq6NoL25YE/KeCo9ViQHxkAdPU33eGvuRuuE6A/gkMPHqv7S
         aL8IdIpSG2ICyJCcpIRG2EBs/l6sU/LsaxYT8xjsrgdTgPxjx5bZmixDj6nYBHIsU9Lj
         /W9gyB2pbunLqL0iv1Tt2Dguq+pwmFQJIJlAipILLJQAVHOm9qlR/3NBVzkUVghH6bqZ
         Y+zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795910988; x=1796515788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tXCJsGC4FpiLfqbzqDmexK+aSRO3JPPo7mJfxZf5234=;
        b=teyHVn9KQYiY1GxFEOYfcCT0HGtE2lNeUM8YaiFT4l+MPnko0iWyvqU+7tBHCGJ2GY
         1ppEdQ4EWVBWdCbiogZjCCj+2O2PCubSBJBWPuv5Kdo0zDTnaQDOin53Z0mkm+7n6bmR
         s2upgWtVzvP8BKi64f/35TMCEk4H71SsMJTa+PEjsLo1UXQexPuDbGlIp+kiwS5k2nyi
         UBSizuzYSD29IqlUXqrDcMeX4Nk7sB/P8KhMlHj93A7o/S9bmgBAwp/2JlrYrZzspNbk
         9yrg94jKchD/2+Jp/ZS00g8vOlplc06G1rhX6UtdrmiYiCPZhboi+fKVw+Xf3K2DIUc1
         TCPA==
X-Forwarded-Encrypted: i=1; AL+hErHOtU+eXDfAMAhCYktN0nsD54Aaw8OGaQoxTUMT16NBOVidxwTgw1+dTiAsjZkOBdnVWv6P038=@vger.kernel.org
X-Gm-Message-State: APuU4Z97QVO3YAOjNMVgJuVvg3m5kJfrB6ux2MAdGBiwAS6AXN3ASWu0
	IZxyPwgMumi7Nf3gsNQvwJ+U9WbAM16gID6TBCEwo8WHsUlX77UaM6Tt
X-Gm-Gg: AZFdTZcuEXIWoHJQcEYi65qPTyzc0dMg6lNooeVQJobB2O+rrvSEkauDGsqKN5J8QvM
	Zoxb/spGv9/YU20sSrJWTgtdje2AW3RtZKbLkax4DXzXG0dcHGi7dvsjfhozMEvd09hDnR5UufD
	Olb4kcfxgPEBohhEFvtd4Y7stJi4BmKk1GL0ynqip9RtILMcvFrc10uSWREHi5W5SRKAzw7fQ5W
	wYSavxfMHTGda9xftYkpp9wqZ17KFxE0v0gwBzsJKOwJQCKAsMvAqXaQQpMV/P7DdgT91itqONH
	YMM9Zh+H7lcOrZohzgUK+eIlUM/AxeqlO2FTwBpY9jzmF8bxw6MNmfwzorF3b5VF/Kjc/M2PWBQ
	uMEW+VWtk+ZxVsjDSqS4rJmrvSCAEShyh4daPmz9A/UUuY3/iV8ObPFodMo0C79bSM1Pl3+HEAE
	YjdLGE9EKNYyabMy2NSbLN2PyBoNCRVd7sm8B7mMyyQEQHqh0IXd8Vns5bj9LIaBdJt/sSJhYwk
	LqCrbv+U75UOmdNAvkdmEVGiDrCqzZ70cHSDIHpEFRCIG2jKb4049NPNNmOa2/fTJAJUp/55Zzd
	aoaa+noI9h78MEoaKQz6y0a58s0Q6I4RYSlKZ/mEEMazWN9iJGdrmAYUNPG7XhlfhbMXfG4ty5A
	=
X-Received: by 2002:a5d:5c05:0:b0:4b7:760c:71ac with SMTP id ffacd0b85a97d-4b7760c729emr33823961f8f.24.1795910988389;
        Sat, 28 Nov 2026 16:09:48 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm40677127f8f.19.2026.11.28.16.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:09:47 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sun, 29 Nov 2026 03:09:44 +0300
Message-ID: <20261129000944.986285-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

After the conversion to drm_gpuvm, msm_gem_close() tears down the
object's VMAs in ctx->vm whenever a userspace GEM handle is closed.

On GPUs without per-process pagetables (a2xx..a5xx, or when private VM
creation falls back to the global GPU VM), every context shares
priv->gpu->vm. When a buffer is shared between processes (e.g. an
application and a compositor via dma-buf), closing the handle in one
process unmaps the buffer from the shared GPU VM while the other process
is still using it, causing continuous GPU IOMMU faults and display
corruption.

Skip tearing down ctx->vm in msm_gem_close() when ctx->vm ==
priv->gpu->vm, and instead tear down the global GPU VM mapping in
msm_gem_vma_put() once vma_ref drops to zero (the same mechanism already
used for the shared kms->vm). Otherwise the drm_gpuvm_bo keeps a
reference on the GEM object and every GPU-mapped buffer leaks.

Check has_vma() under the object's reservation lock first so GPUs with
per-process pagetables (where user objects are not mapped in
priv->gpu->vm) avoid waiting on fences or taking the global GPU VM lock.

Tested on MSM8916 / Adreno 306 (Samsung Galaxy A3, SM-A300F): eliminates
GPU IOMMU faults without leaking GEM objects.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/msm_gem.c | 45 ++++++++++++++++++++++++++++++++++-
 1 file changed, 44 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..88a46ec3c 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -56,6 +56,7 @@ static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
 	struct msm_context *ctx = file->driver_priv;
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct drm_exec exec;
 
 	update_ctx_mem(file, -obj->size);
@@ -77,6 +78,17 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (msm_context_is_vmbind(ctx))
 		return;
 
+	/*
+	 * GPUs without per-process pagetables (a2xx..a5xx, or when private VM
+	 * creation falls back to the global GPU VM) hand every context
+	 * priv->gpu->vm.  Tearing down VMAs there on handle close unmaps
+	 * buffers that other processes still use (e.g. a dma-buf shared with
+	 * the compositor), which then fault on their stale iova.
+	 * msm_gem_vma_put() above tears them down after the last user.
+	 */
+	if (priv->gpu && ctx->vm == priv->gpu->vm)
+		return;
+
 	/*
 	 * TODO we might need to kick this to a queue to avoid blocking
 	 * in CLOSE ioctl
@@ -89,8 +101,22 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	drm_exec_fini(&exec);     /* drop locks */
 }
 
+static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
+{
+	struct drm_gpuvm_bo *vm_bo;
+
+	guard(gem_lock)(obj);
+
+	drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
+		if (vm_bo->vm == vm)
+			return true;
+	}
+
+	return false;
+}
+
 /*
- * Get/put for kms->vm VMA
+ * Get/put for shared (kms->vm and global gpu->vm) VMAs
  */
 
 void msm_gem_vma_get(struct drm_gem_object *obj)
@@ -105,6 +131,23 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
 		return;
 
+	/*
+	 * Without per-process pagetables, every context maps the object in
+	 * the shared global GPU VM, see msm_gem_close().  Drop that mapping,
+	 * and the reference it holds on the object, once the last user is
+	 * gone.  Check has_vma() first so GPUs with per-process pagetables
+	 * don't wait on fences or lock the global GPU VM.
+	 */
+	if (priv->gpu && priv->gpu->vm && has_vma(obj, priv->gpu->vm)) {
+		struct drm_exec exec;
+
+		dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
+				      MAX_SCHEDULE_TIMEOUT);
+		msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm);
+		put_iova_spaces(obj, priv->gpu->vm, true, "vma_put");
+		drm_exec_fini(&exec);     /* drop locks */
+	}
+
 	if (!priv->kms)
 		return;
 

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

