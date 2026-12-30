Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653499;
	b=t2cBuUn918LoRygx/bmaCKUDje3/kxCWJUX5FCyxFcRQQ4rc9Qpk6C15TxfrII3QnUV6
	 hWVX4CI9ZKDyUF8fLvDf/l8w/Kt1DqiZbQAClcXaJWBxXuClU17aD+KHha/Kkq/16EwOf
	 /uP1zfYzz62SCZ+Vi5QplzmjIYtvTp5NZMtO+UC3YZ3wGCc6QAo8sYLArt6jkdWvogF3I
	 ywc8Pw3hLB2LWbVZye+XQ1sNYg6tJoZ2MYyQg5h/uC7kR5EmKEHH4p4RLbTzNDohs8uN+
	 YyQpgi9tzvl4Dz6aya6yk6+b6kgZcGVSOCVXgRs4Hnb+1oQrbpj+0mY4FXWtIZGBnSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p2+u8tlgcKVtOOOI3QfGNTSzezBCHWfKuhHFtZoZDQE=;
	b=naCDG4pB/xMp5ePSN5sSdvukZ8N489jA7i8gG0+yHuYM1X9ggY6ozMheuHrnwA7kUs8W
	 QEAxlZwkOFGaWgjVEeL9VsO05DRrEV0TkgbBlDwnbmiov8S3IQb3PEVUIldb9pZZMgPKf
	 PM1rWrMUxFXI9dsYxwXvI5sWdM2ESqrXPZr2+pJvYPmByZ9w6a5Fku6mDZWuKYEsc2g1s
	 xsw+saa+dFzPQAvpOGQ1zg67Xe/01RkKx1erQQH7n3R5/o3GhuBgfAh+FE21Gym+mwvzt
	 jGVZtUvPzBKjB8ySXzDAMfmzDuiF9kqKie9r2Nc2FBKOkBQtJmtt/tmv2/46fxWQisg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkpC+mq5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F28C606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F28C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkpC+mq5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso52713975e9.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653497; x=1799258297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2+u8tlgcKVtOOOI3QfGNTSzezBCHWfKuhHFtZoZDQE=;
        b=hkpC+mq5NqrAvZ30Mj8WyZlCTHHnOVp0lRHS6P/F8dVH5Dy+QQSm27WXiu6NVStkXI
         DNSFixOx35MMQ3DK8B3kqtTCu3mINLxtoRjGHBvfBo9/eQnrOn7TZ6IUotvqipeV+KQk
         AbTAL1QbJ8Hy2tms27TU0UrzyThGq8Yyy1GVHsfVe5T664BiTxJq4hjn6nvKgjXRYVrV
         be1+PCJJvDVvmN2bZrD/S1nIY93Hp6vkNj3F2JE0YiHOquBGf0hHDhv/5hifeAAhPNGA
         zRrHWMp0TZ3soY7ZmLlBQR3owaB2kICh4W4JTMWy44Z6nIPRq0xZLtxaJ5TylASa1xlN
         2eGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653497; x=1799258297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2+u8tlgcKVtOOOI3QfGNTSzezBCHWfKuhHFtZoZDQE=;
        b=VFX2XSQ1s74GSDxBHNXqkDmSlDmT71Coazi/i2WjZJHJe+bTy7JkoyLr6EPtb5xKr7
         yuVva2ZOTdVi5v52BiBw5kJIwbckDAF7Y2ozepcx3p6q9iinnX/ju6f71237eJLtDOJu
         LYVeEecPMsJtuqGSPJ74SdTcA5ulgIM730F9E0cXRfVPfH/AN30hjHVHUlR4KIgvK0hQ
         S9D0xblWU7sFZjKzn5E+ZdevgP0MaDxVKcp0yTN2OVO+yBo+v0I65JeqwRG9F2Dr000E
         LUPHNti6fIyrRu9njt41ZqTAVMJpM3XlFBMIfptiM7Gw/IKt3jqx3PnhuMtEZw93x9Qt
         3AEQ==
X-Forwarded-Encrypted: i=1; AL+hErHEp6CqLCkkjQq2HXF0h0XiOSyfi2VrpN986LRGUiZLH2AMVWWDL6H4JV3iiPQQo/sDwN7dVww=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfIL0cSe3Km2emaPOa59panza5e76IiYfiVFEKi2VXFm3XkNF6
	PvEAkUBnUJC6/WPMAhC62eRKjdiOTA5xAOn4bNkmMShtJUpTjWgux6ME
X-Gm-Gg: AZFdTZe/XnwmKOSraYM0b3p/5O4rTJWAzi8ISV1bdjgtkSnHG27tvq+35yN/1+Ta7NE
	hm8vJTLHzukskPF/0jlp/+BUFfkEThhRhZ6Z++FLsJqo1tnL8SlaCDG21Xh8LBr8BzbyMLXYaeu
	ecQavO60hZC6DkgtofZovBz4yjNai4Gi8QT1HPGJ9xxDZvNK33jk9WoKQxkHBLxyyRkGltRL8OA
	kSvPSyYVcqU1eZKX9efGuwiIxkFjrolcKjNiCMnlKvWb253+JoRXpHa1tlPKYMyf5tUVgfZ681P
	lgMGCD+RS/4xo0UfW+Hz9cvReLfiDtGKCOzWS7ENqgzlitZdE5cuNZsHA3Tn0xE6wd4zydY8qzp
	IuIaH0/vINbwjDcRkMEqGvnloZ8kKHHjr54XMbR2eTo+zOfF/H9IzejR7SNtU+iMdUNA+YZzhF7
	LA8vl39q4FFE/DT1JgiJBgPllqil9aYUwBdYJjGd3xnX6b2wEnQirCfC4gQjQenVyhHCnO49O9x
	4m9X74f6L4j/CS7iUFuJiO1B8NX6TTM0fwzB5jVVJKDxa7VWZbWresJcb+7qUJpppeWpo4yi33N
	qKge69JhVDhh/RGhTkJHwi60LEaLauTjhJyD26M3aUNEPj7FNy/FP2G70vlIxd+05uQyI3FOs40
	5X0p2eWdvGx8IuQvQ0P9QJzRpFqjXPoZTNg==
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr450313005e9.27.1798653496846;
        Wed, 30 Dec 2026 09:58:16 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu. [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm500428795e9.0.2026.12.30.09.58.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:58:16 -0800 (PST)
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
Subject: [PATCH v3 3/3] drm/amdgpu: invalidate stale userptr mappings when a CS fails
Date: Wed, 30 Dec 2026 18:57:38 +0100
Message-ID: <20261230175738.261074-4-gyula.sbk@gmail.com>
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

When a userptr is invalidated while a CS updates its PTEs,
amdgpu_vm_bo_update() still clears the moved flag at the end. The CS then
fails with -EAGAIN, but the PTEs keep pointing to the old pages. The next
CS that doesn't have the BO in its list runs with those PTEs.

Invalidate these BOs again before we drop the locks.

Fixes: b6444d1bcbc3 ("drm/amdgpu: fix calling VM invalidation in amdgpu_hmm_invalidate_gfx")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    v3: new patch. Sashiko mentioned the stale PTEs in the v2 review.
    
    Tested on top of v2. The next job read stale pages in 212 of 212 measured
    rounds without this patch and in none of 20 with it. I only tested the
    -EAGAIN from amdgpu_cs_submit().

 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index fd59c326c5b3..84638916f250 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -1467,6 +1467,23 @@ static void amdgpu_cs_parser_fini(struct amdgpu_cs_parser *parser)
 	amdgpu_bo_unref(&parser->uf_bo);
 }
 
+/* Mark userptr BOs invalidated during the CS again, their PTEs can be stale */
+static void amdgpu_cs_invalidate_userptrs(struct amdgpu_cs_parser *p)
+{
+	struct amdgpu_bo_list_entry *e;
+	unsigned int i = 0;
+
+	if (!p->num_ranges)
+		return;
+
+	mutex_lock(&p->adev->notifier_lock);
+	amdgpu_bo_list_for_each_userptr_entry(e, p->bo_list) {
+		if (!amdgpu_hmm_range_valid(p->ranges[i++]))
+			amdgpu_vm_bo_invalidate(e->bo, false);
+	}
+	mutex_unlock(&p->adev->notifier_lock);
+}
+
 int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 {
 	struct amdgpu_device *adev = drm_to_adev(dev);
@@ -1514,21 +1531,23 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 
 	r = amdgpu_cs_vm_handling(&parser);
 	if (r)
-		goto error_fini;
+		goto error_invalidate;
 
 	r = amdgpu_cs_sync_rings(&parser);
 	if (r)
-		goto error_fini;
+		goto error_invalidate;
 
 	trace_amdgpu_cs_ibs(&parser);
 
 	r = amdgpu_cs_submit(&parser, data);
 	if (r)
-		goto error_fini;
+		goto error_invalidate;
 
 	amdgpu_cs_parser_fini(&parser);
 	return 0;
 
+error_invalidate:
+	amdgpu_cs_invalidate_userptrs(&parser);
 error_fini:
 	amdgpu_cs_parser_fini(&parser);
 	return r;
-- 
2.56.1

