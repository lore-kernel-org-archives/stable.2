Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169291;
	b=0lhnOSc2zllKQ22vWsRUcFU7/9m62jtkk+eJYUm7joHScEt5WBgCaurDERd0fTzr6Oko
	 /jG7+E/tAB7CWCIw5Na2fliepqy10rWvFUaL1+dupByGjw3mYMuT3igMQ4+9wD560ENR2
	 i2qjfmtsiIkwtZfA6jKZfcNBhsutRg5cEmt7xaoCQjzWe6a1Rne/dllnbVubZhncbmIvO
	 Vu4KUbPTwr8BmMwZ6DeHS9uOEbaIAKhvGVMrDerFLliOWm5ys3BR/onRObCmamg8ekqhX
	 qXjIUVB0Rg8bi7mRkF1WkO7yrzrHvPFkNOCjcZ/w+QGDM4zK5KVfnfzAulfHBnG4IpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mq4H4FGrbG850CgOFUockdYUK1uRSIMBkHMv4XGLMPI=;
	b=WVIbLv6pa3ho9w3n9LJ/mgFGNBIh5eOU28/dGLB83n3def6FTgYPNKgCYSWNc/TNl3I1
	 rZk4Ny3VVYIxect2ISS3Gje+qdC7qkeUONO/X7eKnwEOC7VEZH+hOQxU/xkZemfL9NzcK
	 xyLGpYKDH5eRVQL2yt8vAg36JnXxB0+vWwRCHEe15Qh8r/v9IpLZXxEl9YAZVcmBYXyK/
	 mAyMmzl5o3ej8fAVkUK2yrsHdrZ0+J6aUWdgl7qZN224k4mqqZn2s6vL+N5C22nYGieTN
	 QG6Qez/OlylgaZaXGLL52CwoaNk2ehYho7XeiI0KVCCHG1RcQfTafn148vdt1OEzP4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y5g77x0/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AF5606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 03:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48AF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5g77x0/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso30451585e9.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 19:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798169289; x=1798774089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mq4H4FGrbG850CgOFUockdYUK1uRSIMBkHMv4XGLMPI=;
        b=y5g77x0/rChpSkin9kSqEg0rKdP8ktcyWO2p/CpOx8H11JRNxptjLW+mWxYS2RvmtD
         2aJoNVlK6fG/CfpqLFQrE1ZCLcxoG7DRPBLD0PRINK/mva2Fxs2FQ3VDw18IIKt025rc
         T0d8XOiaM7p/GLBoxDgOj1i1Tq8y1EkfMIPGUuDP9FXRP0str6958X6e6sgIqRbWnYX3
         B29ov3+XgaBn2f8h4clB4LGo5l58vswCXUTE6NwKjS/Ek2xSeg0Jg65XBhaEcgWeUeJC
         fnIrgWEpveOtSQzfrUoXsgTTEaNm7gbTQkxRY7A1JoPrl5em9zhTAzH9b9EfZN0a+Ue/
         I3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798169289; x=1798774089;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mq4H4FGrbG850CgOFUockdYUK1uRSIMBkHMv4XGLMPI=;
        b=i/4PzhMQV1DMqlL8m90K5cQn3x0f6BmNAAgsh7xZyJxCHzcUgwL+r0AJ316rxERKVx
         rSGHPC35a9Ir1Ps8shW2Vor0QHs7ScdiE3iEh4wYhx8dOYmPs6q+6l4MJmHZeKbTahUh
         r36ZF1IMw/NY0KPYz9jF/pUYUf8qPjK1V5gTvRsDcpxBN7otV713dM1YUo09RuGgKlH1
         4rrGhUaktNH6NLyFVYAFnR+OMaVWKyuzJKP5Z9pq/ICrxtq2pIqz1Ia4VfG8dGEcgeJ4
         BG1kVXErjoV4bcG6y9niXC5Y7KplJoQDzC12TBJhPYGrSbf/lhj5D3OQbKrAzlKxdlaG
         z8QQ==
X-Forwarded-Encrypted: i=1; AL+hErFMh3Y48Xoe0NhOPJoe1JSxAvVlkfChsnky8u5bS24C+CZqGe4uefMjhh+L7wmO1+3SWJt1HW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG2p1iwR8Gp9OIhMbemprn/G6JCSVUU6W4Fuh0ZwRlthNO4EWa
	qyIGUnAD+ItR8+qzB7llU7HNx0TCBfjQyCDpM07BJFD3lRq1xhQ7j/dY
X-Gm-Gg: AZFdTZenD2tz607MfqIWp9XwE6Xuuto8W4FgXmWMrQX8UKeatJMFvd1aWyHiaGdvfz+
	r5eiw/AocUNaIC+uv/YpqSMdlqIo55bYW/2ztQTrzDIA5FHhmZdIZnYPeacvWR+YEgyYsz4gpjp
	ae5TIoaFPkfM0oGgu2VteMuhZLeLyxSj+2E/NgocChTKmbMfSvuK0OF6hfPj43rWX02ohwRlVrZ
	ksOP9fKP8ejNz426Mgulfvoy2Pu9VXJlXSxED/zUJyg0ukNTUKBt3y6U7Fl5b2yHGsAo7QqgDAz
	WmsSDkoj9OJqAVNMubDyoBUKfy53VHmWhQ82D0x8qftDDgz5VUy5OCrO7kquGiUHM2M84hoA/Lq
	ec+BoQdl7ZkvHIiC5jgkZDL0heLjDrLPw964qC83OasZ/Z0/4uKZoVxMVEIf7+UCCxJI2aftIn+
	zu+aIwIzS65tCwd6HNRwuneYPjoTA8+oGX8hyrPn1ILkLAsLCtyo8FeGLCSV2h7manWZR8AsPph
	XSgy5cwtHA9V6fX0Q2m+S8xCrREn1+DY3jJFB628JSIQE4auGWob3aiuX32eMhJGkhQ7O7/faQP
	d+q9hrROfeNOM/dCBy0kbsbTokubFo6jfhpCv4iNiVQIOsOH5BniB7FgA0HBisiL4UmHSrDB8ht
	IHRlIcLxbk0FXeyTs1wcVbwHOT/MhCr3afQ==
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr168900325e9.24.1798169289366;
        Thu, 24 Dec 2026 19:28:09 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu. [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm22567515f8f.33.2026.12.24.19.28.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:28:09 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	Gyula Sebok <gyula.sbk@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: bring back the bo list mutex
Date: Fri, 25 Dec 2026 04:27:00 +0100
Message-ID: <20261225032700.373286-1-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The bo list entries still hold the hmm range of each userptr BO. When two
threads submit with the same list they overwrite and free each other's
range, and we end up with a use-after-free or a NULL pointer dereference.

Fixes: a300c90f0090 ("drm/amdgpu: Remove the bo list mutex")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    Tested on an RX 6900 XT in a VM, with KASAN and lockdep. My reproducer
    crashed the unpatched kernel in all five runs, with the patch five runs
    were clean. I can send the reproducer off-list.
    
    I also forced errors in amdgpu_cs_parser_bos() and amdgpu_cs_submit(), and
    the list was still usable after each of them.
    
    Not a clean revert, amdgpu_cs_ioctl() frees the ranges on errors now and
    the unlock has to come after that.
    
    I can move the fields into the parser instead if you prefer that.

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c | 2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h | 3 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 5 +++++
 3 files changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
index ce1d08f112a8..15b0a703fdc0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
@@ -47,6 +47,7 @@ static void amdgpu_bo_list_free(struct kref *ref)
 	amdgpu_bo_list_for_each_entry(e, list)
 		amdgpu_bo_unref(&e->bo);
 
+	mutex_destroy(&list->bo_list_mutex);
 	kvfree(list);
 }
 
@@ -127,6 +128,7 @@ amdgpu_bo_list_create(struct amdgpu_device *adev, struct drm_file *filp,
 
 	trace_amdgpu_cs_bo_status(list->num_entries, total_size);
 
+	mutex_init(&list->bo_list_mutex);
 	return list;
 
 error_free:
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
index bde912150824..53ffe3d6af6e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
@@ -50,6 +50,9 @@ struct amdgpu_bo_list {
 	unsigned first_userptr;
 	unsigned num_entries;
 
+	/* protects range, user_invalidated and bo_va in the entries */
+	struct mutex bo_list_mutex;
+
 	struct amdgpu_bo_list_entry entries[] __counted_by(num_entries);
 };
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index 71e2b83faa12..044b63a3e9c4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -911,6 +911,8 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 	else
 		list = p->bo_list;
 
+	mutex_lock(&list->bo_list_mutex);
+
 	/* Get userptr backing pages. If pages are updated after registered
 	 * in amdgpu_gem_userptr_ioctl(), amdgpu_cs_list_validate() will do
 	 * amdgpu_ttm_backend_bind() to flush and invalidate new pages
@@ -1026,6 +1028,7 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 		amdgpu_hmm_range_free(e->range);
 		e->range = NULL;
 	}
+	mutex_unlock(&list->bo_list_mutex);
 	return r;
 }
 
@@ -1405,6 +1408,7 @@ static int amdgpu_cs_submit(struct amdgpu_cs_parser *p,
 	amdgpu_vm_move_to_lru_tail(p->adev, &fpriv->vm);
 
 	mutex_unlock(&p->adev->notifier_lock);
+	mutex_unlock(&p->bo_list->bo_list_mutex);
 	return 0;
 }
 
@@ -1523,6 +1527,7 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 		amdgpu_hmm_range_free(e->range);
 		e->range = NULL;
 	}
+	mutex_unlock(&parser.bo_list->bo_list_mutex);
 error_fini:
 	amdgpu_cs_parser_fini(&parser);
 	return r;
-- 
2.56.1

