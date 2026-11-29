Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915084;
	b=feYaBhqrBgfmOsk42S8qRRbrFfqZSAJtJ/PdkmS5nR7TtGJB09TXCzaChEUBMPtNSmGk
	 5nBH0SZmHOwJLEIa3tLBeytUX4bfwvtdmY90pEzddehPOOpnjBDb0j+NcoPmoC6o/EVky
	 M6wt6IN/2sAkofXRqbqJnDXZohMCwLnssI40feen7xdCQWOTdKD2PeiFb0TpaekqrxQiU
	 ujeVb6bfQAvQilV/J8QYYwjGpBFeTmU0T4nK3FJGPoIkyTHb0TOanxzM1qsgIaV15Wre4
	 ZrbzPBizVRt9B3WDOzzNGljEmUsLK+BF16391mPRMC+CBXnmc9+qpK63I9CLjOIv+Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tl4kIay33mipDRaM61u+EywfGNCnygE2i6xUjT3lGA0=;
	b=hDI4wF7GezRchGZwWN3DkyX5pi9YdRfFesLMA6byfjhkuze325exK9CnqYF47zPKuzry
	 yGwWaUuYAFRQIFoyT5801DT8WS7HQgpbQX2FyVrMdLs8xfqygAhLqQBvr/3DhOP95EQyc
	 G6nEhFt/Amil5Iua6ECbDemSiqMR3KPiFLBYkhz2o+eEj3B5VtBXvWbVtpetnEDYg5KUG
	 N9XNXd3zcO+Ncrn7yhk07ShUMApMQIlFJ72TzW6scZkwGzDpVOHRpSKf6oqkUFP44S9NG
	 bp3b2iuPhicrNdsJkOT5sL+9YEWtntit/i/Z7uFJpWmxVPbUCacwOP67cheGsqoIIwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhWbmxw5;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42E2606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 01:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B42E2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhWbmxw5
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so36335725e9.2
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 17:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915082; x=1796519882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tl4kIay33mipDRaM61u+EywfGNCnygE2i6xUjT3lGA0=;
        b=NhWbmxw5iyHTJAQ9BwePbHyBLWawr3hneYR97PJCL1gEZnhSlwFZpLHs27HWCHtbvc
         xeoLkqG7m/ZxZEsXDgWvdyXe8QnQhM/XnY+aes5stsj9Kxl7tQFEdg3siqQlZsKiII8s
         c9zyjNnkr7t4bQZUjMTxWIdzHAfMBeo1n072hsXqHErVQrNjM9wl/vMbXkLE3CV3Ep2f
         ztZDLqLitXt/kBhHkq8E4rynjSkLML87QeuHBGbvA3e1+SgW67D9dzUbjI/ceiO2u8IH
         vRflaL/MZnTZcsO2TzaeugxB+kRgM0XzrZfuDlvwsnsW72U5qqnz6nB/GRnxk4wO8QZE
         vkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915082; x=1796519882;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tl4kIay33mipDRaM61u+EywfGNCnygE2i6xUjT3lGA0=;
        b=JRRQ7JX+BRI4ijGTaAYaFQWmyMKdQZxKs0OQ6aQoThIX/+3fs0LglnLV1QjTaoIeHU
         FQo8btMRqk+MazMbnNEitnCa9QDNIw5wnBGlqlWqL2BbQOJBKK8GjYTwljwrpfnL1+/9
         ye1Hk2m94idT0adCXptcVT4H8QUS7/dAnXahS6fb5yK6hQ0QgAhVT3rIyruYFQW3i7mz
         GM4MeJ+OSh7TT0Dgw6mAdCeSz2GpkzI9K5ol9TAvjLG4RiWtSt28jjNWQOho3LdtStby
         Mpcyg6bo1pqAB5QNibG7BCTAPtfY6C4fbWDVddeKSyER+yOdw41yDstomgU/EGejtd34
         SSTg==
X-Forwarded-Encrypted: i=1; AL+hErEUHjoUpNoOO5RDbENz0f9XCQpgmDaN6+ocjpJhDW6kI7kyRweD6QvUP1L0/EN+vElyio4h1WA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eKiHoRcBn/ad0RZ0pFEfAyvQ98gbq+GmQitmy3r4ge5BpcAx5
	UkpAcqA0g18qGpIBM+ZkZI6bKsGDBPb80ekGzPrsstwhi0u6/DkC3AYE
X-Gm-Gg: AZFdTZfeMYLgklRJyNZhLVhxWRywhNVolZms/RsyHGb0YnMHzSzpEfspRVm7J5VuLPM
	N43gzCvZeVVOkDIpEmlkEB4jRch8ZC1VhvLXDoAZO0XIWp0HgNkvEkH9JL29IB/vQLcx9SU4Tc8
	k5FaGNlKIG5W47lk6E650sAGgmyeCJRzOsmawCNqKYY1QFSZ3WOQloyUWhXfqEpCvoGIl7l9rDt
	FdX04c1XHm3uOp7924w04fztwq70+OqVOakBI+jt3/VQmyb3wLvUF1xNNJJiMXipbn3l7lWR2+1
	ATeWuZXlXJYi6k0/YLiteUGjQAczi0FMkLaLbPvRteiqk1MAHvGC6w4Sfd84IvN4U+Z0pj44j4d
	D/7Lt05UI9OxuzhRBCMB7WWvRjBENWjAJodhhTievm7922c2L7wADiqpSnWkOSDuOiWUFIki+pg
	Aprgc0rKVg6YAj2cEY/D4SVd2bYKiah8GYMmo7BJMdH282PkaYWbChoWBdBrNmzUrVWQntGCcgI
	tX4uI98JS2PwsU0Vh3Ezle7FOVhvg14Lq3F02QJHeNFJcLk3CBqYDw/dexXml1GAigr+4IkcGeT
	7+xvF34Kv6a2hXpktu3a5vTEJWADG2hIGACXQOEuiBQnaSMyILmE9oET5BWCFhROVXWeCj0widd
	5
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bb88944bf5mr572834705e9.35.1795915081911;
        Sat, 28 Nov 2026 17:18:01 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1125159865e9.11.2026.11.28.17.17.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:18:00 -0800 (PST)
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
Subject: [PATCH v2] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sun, 29 Nov 2026 04:17:58 +0300
Message-ID: <20261129011759.1025516-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129000944.986285-1-vlwwwwww@gmail.com>
References: <20261129000944.986285-1-vlwwwwww@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On GPUs without per-process pagetables (a2xx-a5xx), every context shares
priv->gpu->vm.  When a buffer is shared between two processes (for example,
an app and a compositor via dma-buf), closing the handle in one process
calls msm_gem_close() -> put_iova_spaces(obj, ctx->vm, ...), which tears
down the single shared GPU VMA while the other process is still rendering
with it.  On Adreno 306 (MSM8916), this triggers continuous GPU IOMMU
faults and display corruption.

Skip the per-handle teardown in msm_gem_close() when ctx->vm is the shared
priv->gpu->vm, and instead tear down that mapping in msm_gem_vma_put() once
vma_ref drops to zero — matching how the shared priv->kms->vm is already
handled.  Check has_vma() before waiting on fences or locking priv->gpu->vm
so GPUs with per-process pagetables pay no extra cost.

After waiting unlocked for fences, re-check both vma_ref and fence
signaling under msm_gem_lock_vm_and_obj() before calling put_iova_spaces()
so a concurrent msm_gem_vma_get() (or a get/submit/put cycle) cannot race
with teardown.  Also re-check vma_ref under the lock for priv->kms->vm.

Fixes: 111fdd2198e6 ("drm/msm: Add drm_gpuvm support")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v2:
- Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
  under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and priv->kms->vm
  to close the TOCTOU race with concurrent msm_gem_vma_get() (reported by
  Sashiko AI review).
- Re-check dma_resv_test_signaled() under the lock and loop if a new fence
  was added during an ABA vma_get/submit/vma_put cycle.

 drivers/gpu/drm/msm/msm_gem.c | 60 ++++++++++++++++++++++++++++++++++-
 1 file changed, 59 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..191089304 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,23 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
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
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -69,6 +84,15 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (!ctx->vm)
 		return;
 
+	/*
+	 * Without per-process pagetables, all contexts share priv->gpu->vm,
+	 * so tearing down the VMA on handle close would break other users of
+	 * an imported/shared buffer.  Leave it to msm_gem_vma_put() once the
+	 * last user is gone.
+	 */
+	if (priv->gpu && ctx->vm == priv->gpu->vm)
+		return;
+
 	/*
 	 * VM_BIND does not depend on implicit teardown of VMAs on handle
 	 * close, but instead on implicit teardown of the VM when the device
@@ -105,6 +129,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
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
+		for (;;) {
+			dma_resv_wait_timeout(obj->resv,
+					      DMA_RESV_USAGE_BOOKKEEP, false,
+					      MAX_SCHEDULE_TIMEOUT);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref))
+				return;
+
+			msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref)) {
+				drm_exec_fini(&exec);
+				return;
+			}
+			if (dma_resv_test_signaled(obj->resv,
+						   DMA_RESV_USAGE_BOOKKEEP)) {
+				put_iova_spaces(obj, priv->gpu->vm, true,
+						"vma_put");
+				drm_exec_fini(&exec);
+				break;
+			}
+			drm_exec_fini(&exec);
+		}
+	}
+
 	if (!priv->kms)
 		return;
 
@@ -112,7 +169,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	struct drm_exec exec;
 
 	msm_gem_lock_vm_and_obj(&exec, obj, priv->kms->vm);
-	put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
+	if (!atomic_read(&to_msm_bo(obj)->vma_ref))
+		put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
 	drm_exec_fini(&exec);     /* drop locks */
 #endif
 }
-- 
2.43.0

