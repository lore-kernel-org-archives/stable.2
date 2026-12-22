Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970847;
	b=SFBJuoOSKyObRg+ORJYK+KpUNF4NNvEMgtY5ZqZ/1Qt1vtJyTmQv+R4rdvhn3REJ4dva
	 ++prWxbH+fzgnUzxs6ZbuexjIzt1Wl73BaMLNR69NfG9NjY7WfyiyI78BlFabDKoor3pZ
	 QcQD8zapIuASHyoivYRtPJO+Xj5HXcKE1q5ZEHwBCN0I7WewW67NLkE8DuVa/NbyWbv+z
	 9iizM9YGiB4HlEOmcjiQcSmR6At1D3rQpiGDbZTODNU82EQdg1bCNpVwHVyALspv/z7Td
	 92yE8swJu2lV8QYrr0vuTW0imXjfzwbSgFsi6YASBR1KNgfwVY1A5CTWUDAPUKksl2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Lotd7Qst4o0+3cA8mSG/cJjTK2OjIaIIdYgVtWHmvuo=;
	b=gjkiNoKIkNEYLfScVWm8Bvu5pzNu7SCM8X5ScfGi3aeDDjrpt7F0JJgeCBLsUEinu2qI
	 51ckVAFCUH/PZFV4FxkzdTuMN46OPXWCUzWRXnP3GPry0wAgoH8y+TfIG2A/qankwNc/H
	 f9exikSJr1KeenOqtcMcSrHCq41iKlOFIkXmLgL1TAMbdVdev2wEVSJiDo5trABPOz0h8
	 YbNwpi1hPBZ8bb3GKFiqHfj9HWDMcBSUmi5PvtabkWEQLkhVXS0PEevMuuAT8A3EjClvY
	 mx5Yabhvdr2JIkEpVJr2n1OSeOeDQqwVFwOxrR2Ygjp0GIUC6DLhu+qoGt3zbzooBaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lokykesx;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC98606A688
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC98606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lokykesx
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b8f37c79b2so12557877b3.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970846; x=1798575646; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lotd7Qst4o0+3cA8mSG/cJjTK2OjIaIIdYgVtWHmvuo=;
        b=lokykesxXFFFaUaay4RTFmwmTdUg4p87auioLqUeLRqzX+GChpsCzpAXHu5ky2Mvyf
         B2QlFG9ohE9MDLBP17GP0j+O25fBzN43Dj/ebHfs94JJKImg8iOcktN3AnFfPxz+pNzC
         5T2zWKeaxKr0qeMJr58FQ+9/SJZFXFDbR/+UFMj0ufEKkrcRG54zh2q3fnc9ItYC+jCh
         Ny/d/DEyG/4inAaeuBTepmHLtgfUtU2albL8gIG3rw3YFTTbbJaUrmdMqnCrfEo0texL
         lF/9fPjkk9oB07Jz3WwiYVdJwm3+2Q8TqiOe3AYkAwGSJvKToNgFLyiUf2WRns94xHbp
         aFhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970846; x=1798575646;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lotd7Qst4o0+3cA8mSG/cJjTK2OjIaIIdYgVtWHmvuo=;
        b=QpmwThmkaHXsjIQu8b24ITM04il9BmX+13BfJ1V41kTIy6Hv1K7gbUAOPpKwyGJMYH
         LGWD0hliPF380MTAedsLoFTExqWET8hctxv6nNtwscOvn9HJgUKirUlLpGiWBvB9o3aj
         2TN7X7r2yAG4huOImDWv7nFZryE3dNca+JyRyoBCOKgmAQWAjofhDop3V5eZktNhn6mz
         o8a8I1c9wRI70MpNtdh0vv8fbtaCfXQHDgclHmdmvqZHVIoGhJ2ICFsYaaLQwAdNk7Xw
         AxUloP1YRvCpV/qMvMfTJPXQRCLzr3EyC4r4K7O6y3406DsP7G+XzzWEdjo+NpWUlG3Z
         vkrg==
X-Forwarded-Encrypted: i=1; AL+hErGTYrH4S1XY4rz3OdbzMUYta0mnpjQ8hlqAR8BZx6lhZIuMjuGrnlmseXS3VLNpQd+OaLMwhqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1IhtqHYHCe8p09F+r+jxfPa49Oh+1oCVtjVu8pI1RQzf9sLB1
	7Ofw0HmZQpI6zyWssjdm3rIUPWY/pZZWkQZx+gOsX0a0XpU2X3k6XP4u
X-Gm-Gg: AZFdTZf7YfzKT0l3CkXjuXbtK62hGcaHNHSgHdcJtBqka3RNjvxXreY1KtfLlUZjsIw
	QW2DKhzBlNdX+pQsxeWxLcAXXBLfj4NRO8zoTqSI0/geZFNhD4UMcv7KL2V52dB1OJHrX/clnFq
	iTyRH3HKohlM5vN06bTzwrBE4LaVlBMjHSTgFD8/+NIWlD5QbzJgkFUZ/qY56stA0tgF4DlwI5Y
	NjgkcBCKRnNEt1cPJFeooQrR50rNTEG1ibtfCZOeb0tiYMAoWVu8pNZ426hCK7jJ/9BShnAPUOG
	DVVubnPRokM33c0aQBJxLt4PoYydErwPwJamX/djZHp9Xf8L6dbkXINUI27KSUJRdOXvvGmBmpR
	DZHTNLLNzDO0BHBBEWPMi2epGwDRJP6rY9v+XRCoqP0sjTRNk+4fLG4KXYHQLE4cZ9Xv7zzO0m9
	r5OhgvsGzu16TbXTnTcfhHbBA9n0vfwcfZFb0ZibLGCmxf/bPuZkbBUblq/mMr/3MAUAinpUvqV
	xzdN910kncUmGDgdRARD8yD4eiXDtaifPVoNhjw7x7ibxr4vya9L6l+ER+RPF3dEXpRjNwTnMHE
	UOgU+cBVdiaXRw24sqorijwQ2qhDbeAwuQOHe99Fg8pxLiQzJxJ22vZ2YiFFLOzM/8hrqTBoyfe
	jvsVdrLUUx9v6PIoYvtqqk5IyEYroibzz44wM8jcxwngXxA85xvLaWvuhO81H6Xg=
X-Received: by 2002:a05:690c:450e:b0:8b3:b779:fb2c with SMTP id 00721157ae682-8b911a78552mr16215467b3.29.1797970846389;
        Tue, 22 Dec 2026 12:20:46 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm3798632d50.14.2026.12.22.12.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:45 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:45 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:42 -0500
Subject: [PATCH 1/6] drm/suballoc: add drm_suballoc_insert_timeout()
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
Message-Id: <20261222-b4-radeon-reset-v1-1-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
In-Reply-To: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5672; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=q7jcWpiKTuRjonvfThlJQXSDfPONKOmTY0tRsQZ9Lf0=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs/aWT6hT1vobfTMf9XBIWICrxpn+Rk+n1tu7W6y5
 1vzx9etHRNZGMS4GCzFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMWLg4hSAqeYIZfjvs55VusMz/sUkQzEjRw3mE7mTDjxJqGqNKMv6EiH0q+MyI8Pl1TeUBKN
 LXnN6zl+QUfPQY6ILs2Ks/N8Qp2szHsi+0GIBAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

drm_suballoc_insert() waits for the fences of earlier suballocations
with MAX_SCHEDULE_TIMEOUT. A driver whose fences stop signaling when
the GPU hangs, and which only resets the GPU after a waiter has
returned, then blocks forever in the suballocator.

Add drm_suballoc_insert_timeout(), which bounds the total time spent
waiting for fences and returns -ETIMEDOUT when it runs out, so such a
driver can wait in steps and check for a hang in between.
drm_suballoc_insert() calls it with MAX_SCHEDULE_TIMEOUT.

Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/drm_suballoc.c | 57 +++++++++++++++++++++++++++++++++---------
 include/drm/drm_suballoc.h     |  4 +++
 2 files changed, 49 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/drm_suballoc.c b/drivers/gpu/drm/drm_suballoc.c
index b74277bbc14b..0e222f4c013d 100644
--- a/drivers/gpu/drm/drm_suballoc.c
+++ b/drivers/gpu/drm/drm_suballoc.c
@@ -320,7 +320,7 @@ struct drm_suballoc *drm_suballoc_alloc(gfp_t gfp)
 EXPORT_SYMBOL(drm_suballoc_alloc);
 
 /**
- * drm_suballoc_insert() - Initialize a suballocation and insert a hole.
+ * drm_suballoc_insert_timeout() - Insert a suballocation, bounding fence waits
  * @sa_manager: pointer to the sa_manager
  * @sa: The struct drm_suballoc.
  * @size: number of bytes we want to suballocate.
@@ -329,16 +329,19 @@ EXPORT_SYMBOL(drm_suballoc_alloc);
  *        non-interruptible context from above layers.
  * @align: Alignment. Must not exceed the default manager alignment.
  *         If @align is zero, then the manager alignment is used.
+ * @timeout: The total time in jiffies to spend waiting for the fences of
+ *           earlier suballocations, or MAX_SCHEDULE_TIMEOUT.
  *
- * Try to make a suballocation on a pre-allocated suballoc object of size @size,
- * which will be rounded up to the alignment specified in specified in
- * drm_suballoc_manager_init().
+ * Like drm_suballoc_insert(), but give up once @timeout has been spent
+ * waiting for fences. If there is no fence to wait for, waiting for another
+ * suballocation to be freed is not bounded by @timeout.
  *
- * Return: zero on success, errno on failure.
+ * Return: zero on success, -ETIMEDOUT if @timeout expired, or another errno
+ * on failure.
  */
-int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
-			struct drm_suballoc *sa, size_t size,
-			bool intr, size_t align)
+int drm_suballoc_insert_timeout(struct drm_suballoc_manager *sa_manager,
+				struct drm_suballoc *sa, size_t size,
+				bool intr, size_t align, long timeout)
 {
 	struct dma_fence *fences[DRM_SUBALLOC_MAX_QUEUES];
 	unsigned int tries[DRM_SUBALLOC_MAX_QUEUES];
@@ -384,12 +387,16 @@ int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
 
 			spin_unlock(&sa_manager->wq.lock);
 			t = dma_fence_wait_any_timeout(fences, count, intr,
-						       MAX_SCHEDULE_TIMEOUT,
-						       NULL);
+						       timeout, NULL);
 			for (i = 0; i < count; ++i)
 				dma_fence_put(fences[i]);
 
-			r = (t > 0) ? 0 : t;
+			if (t > 0) {
+				timeout = t;
+				r = 0;
+			} else {
+				r = t ?: -ETIMEDOUT;
+			}
 			spin_lock(&sa_manager->wq.lock);
 		} else if (intr) {
 			/* if we have nothing to wait for block */
@@ -409,6 +416,32 @@ int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
 	sa->manager = NULL;
 	return r;
 }
+EXPORT_SYMBOL(drm_suballoc_insert_timeout);
+
+/**
+ * drm_suballoc_insert() - Initialize a suballocation and insert a hole.
+ * @sa_manager: pointer to the sa_manager
+ * @sa: The struct drm_suballoc.
+ * @size: number of bytes we want to suballocate.
+ * @intr: Whether to perform waits interruptible. This should typically
+ *        always be true, unless the caller needs to propagate a
+ *        non-interruptible context from above layers.
+ * @align: Alignment. Must not exceed the default manager alignment.
+ *         If @align is zero, then the manager alignment is used.
+ *
+ * Try to make a suballocation on a pre-allocated suballoc object of size @size,
+ * which will be rounded up to the alignment specified in
+ * drm_suballoc_manager_init().
+ *
+ * Return: zero on success, errno on failure.
+ */
+int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
+			struct drm_suballoc *sa, size_t size,
+			bool intr, size_t align)
+{
+	return drm_suballoc_insert_timeout(sa_manager, sa, size, intr, align,
+					   MAX_SCHEDULE_TIMEOUT);
+}
 EXPORT_SYMBOL(drm_suballoc_insert);
 
 /**
@@ -426,7 +459,7 @@ EXPORT_SYMBOL(drm_suballoc_insert);
  *         If @align is zero, then the manager alignment is used.
  *
  * Try to make a suballocation of size @size, which will be rounded
- * up to the alignment specified in specified in drm_suballoc_manager_init().
+ * up to the alignment specified in drm_suballoc_manager_init().
  *
  * Return: a new suballocated bo, or an ERR_PTR.
  */
diff --git a/include/drm/drm_suballoc.h b/include/drm/drm_suballoc.h
index 29befdda35d2..f6d873798947 100644
--- a/include/drm/drm_suballoc.h
+++ b/include/drm/drm_suballoc.h
@@ -59,6 +59,10 @@ int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
 			struct drm_suballoc *sa, size_t size, bool intr,
 			size_t align);
 
+int drm_suballoc_insert_timeout(struct drm_suballoc_manager *sa_manager,
+				struct drm_suballoc *sa, size_t size,
+				bool intr, size_t align, long timeout);
+
 struct drm_suballoc *
 drm_suballoc_new(struct drm_suballoc_manager *sa_manager, size_t size,
 		 gfp_t gfp, bool intr, size_t align);

-- 
2.56.1

