Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644503;
	b=T/NcD2RZaHxpwKJyj3glsRUzQLy3oe/JvMgIIpZv/qRoYAtG7ltYZc6MZKaCkFBlAs6F
	 Rk3vrXPlVfc8OHBLsz/kexD6l8HZXBZYfTcw0kDCYN4MPMmEBv12qyPbyoTIXf2lwzsdO
	 S/LcDOLeui1P07thtKh4EYr/MUwLf74XDClt0UNXPwFA3BOqXgYzVGv2stv6bhgibcst7
	 oi5GgbDkhviC2HRIf/b+QmEwHptezNMXxqYLfL+/ltHv6lH2INrXNj3c8qZiz/xEdZVDs
	 V0VpLJXjyF5cEDHbhSZwvUvSjK2UPid06Rwpdw/3c0Qm5X+JxltxCNl8io9NjiOwKuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rRoOBQjy2EwkYdFIBFQnFjEg+Lp/9lNPEl+MsVHeof0=;
	b=xQljsjVo9I66qG8z6uOHBtv6wmljdkdbCjZ0BmJhzLVtX9rCk/PK6j8HqgRKPjXYHtj7
	 oLaNJMi1AHtdFlKj2ZN5QbHEzlkcp6dRtYD/VhwPjNwOEPegD0DGvnpwy0js5zzNJ5n1q
	 ZQz+7plXZMVyaVIcCkMdrKWo1tmEPaxHzsWelRQVH12y15OikDJzElhhW9w8YlM66ejsn
	 M3hRL8m5TP+RL8VQLHTE414ZuH0D1bOVcLZpAwD4KiuWZXoMW6tTXqeWiAypMW8AOd1ru
	 OtQSQUKcHpOkUAzWiLOdD1XvR4BWI+Ws+YH5eozBQfA002JFlT3qzqsedxzAzWGv7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2XCLUac;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27C0606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2XCLUac
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce28383aso4423552f8f.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644501; x=1799249301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rRoOBQjy2EwkYdFIBFQnFjEg+Lp/9lNPEl+MsVHeof0=;
        b=G2XCLUacedEd3akoiFUDVlDtlz/jxp3Kc0gr5OIyA6dJxOmMbYhRgLkko+fRjEjXKy
         amlzzcfULOANc2uFCklRlcOwp7bL4s/HHKHpG/EQrXZdmULCIjgP4vZDiTzTwExzAivJ
         Vrz8LVtiPTPxQ2ayi7kfSwMbpDaEazCWHEUsi21yQqqp/2Gj38bV4R2UBSu95fkjMPxQ
         mOAPF6kCSsB+T9AdjhT0XIo9EUWTkdit6Moz4MADvfPWshkaqyUb3UwHW+qt0uyTjnM2
         Ft8RAlNQTEkV9yxrkh8WBKeMz8+Bg3Tzzy0LxQOm+yKj/OjhnnPE8CgMLl2OIuUBp0p6
         ue6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644501; x=1799249301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rRoOBQjy2EwkYdFIBFQnFjEg+Lp/9lNPEl+MsVHeof0=;
        b=jO3sLk06FeW7NqKAzgqWR5sBn95kPWrlSw1coC9avcFnqeTsv7zju86AmXEoj0XWWW
         vLOLQmHZXPUri5rnf0XEKHEV6eO1AdYA8syuRf77xVS4Fy4B6ewZYtRQXTFIH0IDy+NE
         1Omet4+/hweLTLUf9unPpXkZunQF7RfAwG2bSYfPhwlz4kCEEMbpN5HZjP/T73WbsPw3
         0JPCBJjmeqUmTgfba1qSOJRIh9vrIMYQD8rhUMGwnKmjyRVsmxSXmgVxMy1bjGV+viST
         6g1wtznyaDMPFioXTdx3W4CjxKuPVTA5DEv15AnzqtSzZpYJ5t3D745uz6kQIRKvtZHH
         KuOg==
X-Forwarded-Encrypted: i=1; AL+hErGPy9KKEvVIc2cvTQMqxeTc2f8iRacaigMx4KwAQBmV9x97rbGgIRBhygD2vqCz/bLycieGJXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb75jKpeCMns55HtJJAXIMN4rKYeIyAPee+S/8ieui9FIPRkxJ
	SuEWzJwH8IAJEPNznFKa+MeE3qNrPtHapAMm1V4c3kVYHc0+n+MJ8+DR
X-Gm-Gg: AZFdTZcIAvzFd5BnGfouzO7EuEO4rsvUOBsPEUBUGtVUivhj1XrafHHaNCLYh+Q4ql8
	r3FnebQXPtZWAAXySiblQP42Fn5fvRAs7Ygb4GEnERt7m/5JWoZTOxd48LFSkPDF6OcC1fMW3PL
	DCiPpbxcsH96Y2ejQs801Gyd62fSh1zs2uwPGphrnmzaFbKkgX1VNMgslIYNOI6S8mvJlVHst/W
	EtmPjUahrLDSovxdMYBp+T8bkWhttzCiu73IRZsh3m9iuzIH0AwmWId8yBESwjuybSlqIpjsPLa
	CrGvPWaoqRGm2RNLjA+ttHpbriWYP5oJEgQ3AWjSNsTCFT/GGikI0NQ/1DuL/XHmaXQN4/7uBsD
	gF9Y0I89dk/7AOx3abyJDyFMGUUnRnH4P27rt4h/09tkgze55wYNrCCQEdEe/xsob1n1E+so3hg
	1UN71FUg1JZr+1NAwGxgqLzjJYERInTrkVdwmYaJymkDquaqdru0q5Qr3n33GNiRwb1RPbLzcZ/
	vjzl9xhIiKjoIV8+rDCu+Wzoo5PkF6yH0bBthnPm0DTF+L8lxfLwSNBCekdmFh+7XUxkGDpjSU3
	K8eKDwv6jlhSmd/KDFhpZP6A2PXxXXjzeQu/mhn1YYiX3Mz8icIzsucOt6QOkbBLbQ0uD0JcZ4O
	zK3LBoDlN9yGSrHH7j8oLnQPy10IWKw6Efg==
X-Received: by 2002:a05:6000:4387:b0:4ef:f1e5:f376 with SMTP id ffacd0b85a97d-4f00dc0457fmr40215727f8f.39.1798644501181;
        Wed, 30 Dec 2026 07:28:21 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu. [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm31192220f8f.4.2026.12.30.07.28.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:28:21 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] drm/amdgpu: compare the userptr pages with the BO locked
Date: Wed, 30 Dec 2026 16:27:54 +0100
Message-ID: <20261230152754.8294-3-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230152754.8294-1-gyula.sbk@gmail.com>
References: <20261230152754.8294-1-gyula.sbk@gmail.com>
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

Suggested-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: fec8fdb54e8f ("drm/amdgpu: fix userptr HMM range handling v2")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    v2: new patch, Tvrtko pointed out this race in the v1 thread.
    
    I could reproduce the race without the patches, on an RX 6900 XT in a VM.
    With both patches applied it didn't happen in 1000 rounds.
    
    Trees without the bo list mutex need 1/2 first. Trees which still have
    the mutex should only need this one, backported by hand.

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h |  1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 23 +++++++++++----------
 2 files changed, 12 insertions(+), 12 deletions(-)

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
index cc32f32b31e9..3d14414d729f 100644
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
@@ -972,14 +962,25 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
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

