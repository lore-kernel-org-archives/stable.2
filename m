Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653497;
	b=f60/objXv1PGeR9ZwguOv1gvb4fo7lz36SYgcmrEXkLWJTnEvEn3Omi4P91ddRwG1QGv
	 amDRHSFXQdnI4GpmQV9wx9EoO6AuaD419FPNGxVLRrrv19vvlBIvEUI1EYp9oGcw1WVPi
	 /kJyHfaDOTEftgKvFT3EW6G5gjPZXpUwaKa2fDJ8uMOycpZSX5mZRzwiR3eTPdd0lQE+b
	 lo2z7dmhTZ8yRj38bIzpMjVy9lK5zpvi4RMcUXV5aj5PCowLt3rOpmQzRU49GHGeR+Yqn
	 j7/N3BfBG4DDS8/FHsifSsdfTfAllXPY+hJ3mdPV2DvOf1RJSrGwYBYz9PeyIOaOmzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2zAVSVOlbR8wuUS8mA8/mYW1ts/1U9QMo1+71bDvoXw=;
	b=4M4d2AsLrlZQGSV4pNwOOVwcFt2z2hOOxJ6zSeMQixYiPMzWLYrZf+yF8yFmWw/gmudX
	 /rZlBMdu+yLOEGTf4k4KcXLvUEMym94Bx0zvsdxQEcM976qU94xcScTSfclZT6IeG4WKV
	 /9LL4s61rcFTsWRwV5EJqnnEElJvp0e7NLr35EP/Qji72vTAVf7RzO9JPKDbhnT3B/qba
	 eFtpT0uq9Y287zG8E20Nw/4i7KJJywYjTknKyN+7lMSZmSS5mrgUzFjrFL/WQjt2KgsmM
	 NSxbO433+9st+98hsNYD+jS5jsJ1F7x9/bkZnJuvZbCUJLOekp/l5i7D6QvlNwxE5zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g9/pS23S";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6B4606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9/pS23S
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso4817681f8f.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653495; x=1799258295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zAVSVOlbR8wuUS8mA8/mYW1ts/1U9QMo1+71bDvoXw=;
        b=g9/pS23SHk9ZCwNA0vxzWy4/vV2m0gwW6S7e6BxLLlWxEpASTsqm0qCiCvc4bQGuZ+
         KXRy6nkz3WBavnOtAMtRxr3d4yP2ZpNVTn+L8oa1DswFJ8WMqPPoptBfgA3hxIDz/OyO
         /NOg3sQ5Of2iAp9T2vL+II83tnOpkD6kmZ9xnQhCYmmAzyyv9cb/Q2GJpMDzq/3r/ohb
         irZwjCtZcsiNEeSjf2lohMw/5FfHGjC/hdksgy+e6Oo8LPA9b5EcyQZn7vHlwPc7LhAP
         I+CL4RgQNgtx7VXPV7KXemBvXQ14NsL1jh9N47f49S3JqygqtfosxwXjtamn8Lv10Ilf
         H+Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653495; x=1799258295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2zAVSVOlbR8wuUS8mA8/mYW1ts/1U9QMo1+71bDvoXw=;
        b=FBfDK4NoA1z+cgMH6+zY3qN21BpNQMZC+5CoojefnyFPWrUnxBcxuqytGhEPdbvx/r
         c4kxx6EzTwK00otgaKuCqxP94KPwkZzcwkpXwq7OgNYNfm2V9m9nt1N6GjFHP7zIHUkm
         XRyTPUvlYmHhtp1k1gMYb3GLsyNqNnTs3WFDqUM71NGHs8yfxRq9uCWH9lgsS8WqcKlj
         DaKOKwEercPrhOaafYuyNeiQES5UBtL0h5W219LLkyBwDKadIi5rQotWE/dQ4tBQ/Pho
         LUSI8xYhtEPunmlsx6tRJChhOvDPvLvhb7eF6xazPunaIELhs1EZoSlm1a+Uv8zf9Ass
         gkMA==
X-Forwarded-Encrypted: i=1; AL+hErG6c9sQuNgHig7DjFQFqUV9A5xPCjb8Ifa6uCUc0u0j9+hkJIHOtu5gM8mGIjH525h0ufCfiy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpq+XEcdgXAZmbthOxbMImSJyq+rlsi+uC4VCUHnDR1FqdmXGD
	4QW0zb/wydpk02VoLqDDnd3fCzC2wTex9Cd2XTivvirJDwC5EitDvCYb
X-Gm-Gg: AZFdTZeynP9m1aqGGbgc8/lsHfSF3R0KeISTGC2RyBWkbbSiwYhnIFqXPS6viT0emhj
	82dQTaECBNBypipOfdiQSYnby/B2Mpah/SCA8+/iLapHWKVdXuarwU060yZ7vbR0810Fvwq6hxw
	VOk+0udngCyjddoU7JiY9o5VY4YT0cqHJbMOaFdFHswe2o8HYPV4YOJH8NuoAytN/4DZBgGBcoE
	189ZTAZUc2yt952JyBvonxY+yqPZ24XKh2YEhG4n0IyWtp83+H5LUDQdqVigJj4h5f9l40kmhIF
	xJLQVfa/Sf1eIzl+OgbWXLKP8u7ijvl6vUsIJlcOiznuob9V2DxNCJOoO4R58N9mmd8t1ROHGjB
	dEWkFk8MKXD8TzpyFupyL9HelnAgXxHdajJYEm3nYL+/yCNaCu+6YEygE569dUBv5p/IENE1x4Q
	5RAXF/M+wU9XDl4t8KdD7mPKdXC8EHsTcwrSL95C2f4Nrk+8ECYcEZOsXOyBfEMTuVSiuVp/lxi
	QPBhinaZ285v29w3+81IfoE3IzcvkJ5uGxTtdgloOVt9qsYN+ee1cpL4Jyrk2v5zg7AQUWjjRIS
	cRkKvLzJtMdN4Dxy93466qWT5swoWt104yxB98ABI+OxfcHiWX78sQFdQeMsF+CaYrUkX6R+E8K
	ErZvBj+FJ+A7qGrfcjr+yImblLr9kGEqj8w==
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id 5b1f17b1804b1-4bdd20f7be9mr392720635e9.3.1798653495078;
        Wed, 30 Dec 2026 09:58:15 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu. [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm500428795e9.0.2026.12.30.09.58.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:58:14 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	Vitaly Prosyak <vitaly.prosyak@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] drm/amdgpu: compare the userptr pages with the BO locked
Date: Wed, 30 Dec 2026 18:57:37 +0100
Message-ID: <20261230175738.261074-3-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230175738.261074-1-gyula.sbk@gmail.com>
References: <20261230175738.261074-1-gyula.sbk@gmail.com>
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

We compare the userptr pages with ttm->pages before the BO is locked, so
another submission can still change ttm->pages after the comparison. We
then don't update ttm->pages and the job runs with stale pages.

Compare the pages after the BO is locked. Our hmm range can be outdated by
then, so check the ranges first or we would put the old pages back into
ttm->pages.

Suggested-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: 899fbde14646 ("drm/amdgpu: replace get_user_pages with HMM mirror helpers")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    v3: check the ranges before comparing the pages, v2 could put old pages
    back into ttm->pages. Sashiko found this and the wrong Fixes tag, the
    comparison without the lock came in with 899fbde14646.
    v2: new patch, Tvrtko pointed out this race in the v1 thread.
    
    The test results are in the cover letter.

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h |  1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 37 +++++++++++++++------
 2 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
index dcb2510742a0..4390a9d600db 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
@@ -38,7 +38,6 @@ struct amdgpu_bo_list_entry {
 	struct amdgpu_bo		*bo;
 	struct amdgpu_bo_va		*bo_va;
 	uint32_t			priority;
-	bool				user_invalidated;
 };
 
 struct amdgpu_bo_list {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index cc32f32b31e9..fd59c326c5b3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -921,7 +921,6 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 	 * amdgpu_ttm_backend_bind() to flush and invalidate new pages
 	 */
 	amdgpu_bo_list_for_each_userptr_entry(e, list) {
-		bool userpage_invalidated = false;
 		struct amdgpu_hmm_range *range;
 		struct amdgpu_bo *bo = e->bo;
 
@@ -933,15 +932,6 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 		r = amdgpu_ttm_tt_get_user_pages(bo, range);
 		if (r)
 			return r;
-
-		for (i = 0; i < bo->tbo.ttm->num_pages; i++) {
-			if (bo->tbo.ttm->pages[i] !=
-			    hmm_pfn_to_page(range->hmm_range.hmm_pfns[i])) {
-				userpage_invalidated = true;
-				break;
-			}
-		}
-		e->user_invalidated = userpage_invalidated;
 	}
 
 	drm_exec_until_all_locked(&p->exec) {
@@ -969,17 +959,42 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 		}
 	}
 
+	/* Another submission could have updated ttm->pages before we locked the
+	 * BO. Check all the ranges before changing anything, otherwise we could
+	 * replace the new pages with stale ones.
+	 */
+	if (p->num_ranges) {
+		r = 0;
+		mutex_lock(&p->adev->notifier_lock);
+		for (i = 0; i < p->num_ranges; ++i)
+			r |= !amdgpu_hmm_range_valid(p->ranges[i]);
+		mutex_unlock(&p->adev->notifier_lock);
+		if (r)
+			return -EAGAIN;
+	}
+
 	j = 0;
 	amdgpu_bo_list_for_each_userptr_entry(e, list) {
 		struct amdgpu_hmm_range *range = p->ranges[j++];
+		bool userpage_invalidated = false;
+		struct amdgpu_bo *bo = e->bo;
 		struct mm_struct *usermm;
 
 		usermm = amdgpu_ttm_tt_get_usermm(e->bo->tbo.ttm);
 		if (usermm && usermm != current->mm)
 			return -EPERM;
 
+		/* ttm->pages is only stable while the BO is locked */
+		for (i = 0; i < bo->tbo.ttm->num_pages; i++) {
+			if (bo->tbo.ttm->pages[i] !=
+			    hmm_pfn_to_page(range->hmm_range.hmm_pfns[i])) {
+				userpage_invalidated = true;
+				break;
+			}
+		}
+
 		if (amdgpu_ttm_tt_is_userptr(e->bo->tbo.ttm) &&
-		    e->user_invalidated) {
+		    userpage_invalidated) {
 			amdgpu_bo_placement_from_domain(e->bo,
 							AMDGPU_GEM_DOMAIN_CPU);
 			r = ttm_bo_validate(&e->bo->tbo, &e->bo->placement,
-- 
2.56.1

