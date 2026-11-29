Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942818;
	b=wImLq6JFCNGuYMN3SDthEXlGb0aJe/YWAaG+xWY+Yfw7nO2e4AQ+4ow3t3mPePba+E7d
	 /0PNuVkpJdFpd5s4L2tgN9loNPKeaBisOO4oObJHeqoRsmkJUhNkM9UQt4XuiPPjUSfkA
	 3P7A6hwwVBIX7UmFairGDKhqzyr204xlAJNKTw/F0LDRCs2yMNnH5pxf2Fl0RHM8uLfsw
	 N/Qi6l7OGZBsBLdLq/Lq4byHbafQQkOahr4jw4m0TThKvJ9Ai+WB2JRuPDPAy4QUHqHDu
	 p1D3lae8mW7+ORysahfQ9HhjMLetCLWWc0yRnHQf4tIAq7noj0+8hFyVmGTSVZ3s29A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BjRdAvV7vfpefgvPjOIwn3YOZ/jl6nYphxqQ3ULCIJ8=;
	b=yBorf6Eg8oIh9N2UVID6ASJUvClBm7DACV53vz6gEAkqO5iwuvY9I4FQNoCrJ9Q6Dpp3
	 TBWVs6kzEljfFzCCBq6IT8DvFtv2dCNCynh1EAr/xK2vx2PPtSA3vLuN/7gIVQ2F9EMpL
	 F6w+nHahXRzDaZokCxiFb489s5b8ooojTDzLb5Lp82YmCdKF3rWWSqskV5a8yFHkhpkb1
	 y9LZEAwbsPQ/zpWy8yIeOQhEh2mrM3x1+Qkz9c4tBiGTQVb+4tUzWGdKP1+YcdeWeZ1Kd
	 +mn+HP0hdCOg829dSsUdvtdS9z18oqUCMI1E9STPyzVjkNhQqMb2ZEAdgLm3zo5PmFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5D+WwHO;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010CD606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 09:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 010CD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5D+WwHO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so99423505e9.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 01:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942816; x=1796547616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BjRdAvV7vfpefgvPjOIwn3YOZ/jl6nYphxqQ3ULCIJ8=;
        b=q5D+WwHOWxJfUfAsl5IKVWgsb5Jy+pehtlDp9YKXYG97A7jXjlRizm+4sc8TL2rkpS
         Qs/iLF4/ZblO25MmrpCaS/iY45sYDj9iofHVhFh4Z992Rp4ubIdLVoqRgFZFK4DiErCk
         Yssk5JrnImh+lv8bis9ItdwXPlzEsMFE0XnIwMjWEsyar+HcDXPGgqT9l+UbVXp6cpu0
         jkzvMvZCwVMstraFZLuM+Oi4WJjES+bt0dqDKpU5po/RtzenUXBFqnTBm/+8zgLFOQcT
         bKnYQpeww/B5Oeoq30DUUKtXpGx+VxpEOGE0ALSW0LFDdmy+z37vlzh3x0D77kS/eOrG
         ygJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942816; x=1796547616;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BjRdAvV7vfpefgvPjOIwn3YOZ/jl6nYphxqQ3ULCIJ8=;
        b=dWIbXaJUhYIj8qhxoBLXuuVWjRWvScnHSB4HVMcHU+Q95OG/UIDdFEt265wy2jqyJb
         dRhOvsMh1kALmQNzbD1p161vcPIEiwVyIU/4UaOIuJN34ongLgBQMMtxkQ1YjoYoPCvk
         TQ8E5ez+WGQEzcwiMRf4c9w8z6sm+BUGOMd0JhZmNujF6rIH03J0eR5nG/3o2UGLTN7R
         7gwrYbRk6Kmr1jPw+05Wtjr0I6AdWVFAhH9tUULhwqm+g2iuE7jUSvSw0sp4+JIEs+3C
         WUTIsmUwXVzsMAkq+5BZg+x84mR1vo9mk3ZblyW8XPbDz/yDHzLywDQ2InXkStqqare+
         MLcg==
X-Forwarded-Encrypted: i=1; AL+hErHApjOppihHvbnSmD86wexdC0ZskY/1y01X3uuU3g+99l+YDP3DHMNmN18UpJZTHE8/J1jSkqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mxBNN9fhgT0Qd4jYgdbDDGdR8RWv/8YWsiVM9lPBudjuMYNaA
	Z8QfJ3A8cwI/idQ0nBaypF2jYTNGCJkpmM4K+fF67ucwZqz3AqCmjR+r
X-Gm-Gg: AZFdTZfp/WT4AofE46e9d1r5IQYStRrd7c9xgnIn1ejeyRB6iMgQ8yQYA/XP/tJWHM2
	M/01LjJ6/GUC7qEbASiWPYxUKT5gu3iwG0goqyAeKG8QieOXN/0i4e5XxKvkSzNQcgpqtKgH57E
	LmvMXWiFZSAAHJnKNdN1TWdtw/RKqQ4iLV010eNE7GS19xaTivBRQf8L9wwwt75eT9RZbZdd0RY
	50u5zu3zKe40oAY7xRfKGRE7qdA4f9cMUJIU73qPvSv+gofOgMNlY+hKCB2wE2I4pveWjT52ALs
	JbZK3/bGA0RUvEIfyNmG10tD6bgT5JhOkKERppXwdRtAYrQ5wOc447Nop8Nphi6xj9wkLh9Or4V
	/SpqcPi3eNpbK8ywZkt71KZep9Y4SBxf4WwXaLPkEETWXG1JMr4E6O6g9fAQuOvQ5VFL/F/blvq
	08NVJ5YftRTHM6A7bpcjuEsQcK6C81WGj1YRZwLor9j4eOueG5YN9joxGx6s7GVEUSDBC+OjPs2
	vNvq/keo1pTCkHqdgExIPt+JL5QzupMjVDYQ3a5pfxOwzNYb5DKcM/AmgMOXDME/6cU2T+pTUny
	QQM2c47YEegl/3D4obwnc1KF1J4PLONMVQq/z4NMUyKetM8wCzykz6P75VNsp3ZthlbnCaDxjRo
	n5WIhIFxk0VvSDOKHpRjI
X-Received: by 2002:a05:600c:800e:b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bb8881b9d7mr618645645e9.19.1795942815326;
        Sun, 29 Nov 2026 01:00:15 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b2c5sm818074695e9.5.2026.11.29.01.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:00:14 -0800 (PST)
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
Subject: [PATCH v3] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sun, 29 Nov 2026 12:00:12 +0300
Message-ID: <20261129090012.183245-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129011759.1025516-1-vlwwwwww@gmail.com>
References: <20261129011759.1025516-1-vlwwwwww@gmail.com>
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

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v3:
- Use msm_gem_lock()/msm_gem_unlock() directly in has_vma() instead of
  guard(gem_lock) so the patch builds on v7.4/drm-misc-next/stable trees
  as well as msm-next (reported by kernel test robot and Sashiko AI).
- Fix the commit subject in the Fixes: trailer.

Changes in v2:
- Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
  under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and priv->kms->vm
  to close the TOCTOU race with concurrent msm_gem_vma_get() (reported by
  Sashiko AI review).
- Re-check dma_resv_test_signaled() under the lock and loop if a new fence
  was added during an ABA vma_get/submit/vma_put cycle.

 drivers/gpu/drm/msm/msm_gem.c | 63 ++++++++++++++++++++++++++++++++++-
 1 file changed, 62 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..d224082cd 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,26 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
+static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
+{
+	struct drm_gpuvm_bo *vm_bo;
+	bool found = false;
+
+	msm_gem_lock(obj);
+	drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
+		if (vm_bo->vm == vm) {
+			found = true;
+			break;
+		}
+	}
+	msm_gem_unlock(obj);
+
+	return found;
+}
+
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -69,6 +87,15 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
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
@@ -105,6 +132,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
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
 
@@ -112,7 +172,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	struct drm_exec exec;
 
 	msm_gem_lock_vm_and_obj(&exec, obj, priv->kms->vm);
-	put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
+	if (!atomic_read(&to_msm_bo(obj)->vma_ref))
+		put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
 	drm_exec_fini(&exec);     /* drop locks */
 #endif
 }

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

