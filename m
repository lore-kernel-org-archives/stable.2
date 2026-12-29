Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526975;
	b=AT8BabPK2n/tOxQDvzBePzsQRIxYUc1SFMU+iMxHmcTcdWQrbpE26xjaHBycx09MQviu
	 20cEf77ka/y5XUg9yCMVWPHldtNhvkSm78OzY8b850OURcXlodXsRAn05v/Dz025jaACr
	 G6XdO2igufRLVSZAOlh0ZO1A6epuXWEujo9kevfgdIE07BaGwgJGVEt2A4OErtz7RQsAo
	 FY1at5GzhrLDVgMw+Ec+UW82IKS8+1ZaBzMMkrtJ//4lxCT+g06FvTNTSo4VoUdRtrm8+
	 b911BYO+PeuGCsRzorKN4uB1pQsquomDcoLJbC1js6qspgMoW11zZIkJ2rGRdQPYwow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GN5hLnBPp/ZkEBP3KBQepmiPF9J7vdrkVbEaxjNi+WQ=;
	b=pvgGWxVbFbjNMezMRxZXLS1anuwOQ1QKJ0zCt8/JVqhX7AfTZG32/selWAV+DaUb7DLL
	 hmNzdsE+2tzq92VblDOq39EYuHG86jTyQiAK2dBYYL94O6vaYMTiDrndt3vdjHonfeXeg
	 ySA1ni4DzIPquc+DKNmS6pCg688GfG6CD+qmg1fS5kL9DoJHEjZtzIbJgjFsIdLlhGM93
	 zoPZAC8gKrHuw7CeGx9QmpkU5nnLxJhzMbLbU+p+o7smdqdfywLNmc0vMSUMSq3PtX8Pg
	 3+rm/w/TLlcPMekcr/6V0sL3/G0TX0yzB6mlxIjg/GXFoOPC5r+OB2afH4LYSdkEhxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwkOYUBV;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A91606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A91606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwkOYUBV
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8ef7387257fso239319b3a.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526974; x=1799131774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GN5hLnBPp/ZkEBP3KBQepmiPF9J7vdrkVbEaxjNi+WQ=;
        b=rwkOYUBVCmU62Fd2f8xHQ1efcw7WkUyqoJoNM+gAfp0KSmMXomOK1RU5goSRV+eDd8
         hIZw9fSwqgzr0WI+fg3Vx/LfcDEFZoULV6Wbshmu4/k1tmRaO9pSKt51eOrSisSzQy6L
         Rp/mUk1m4Zo4UZ/IMaqaYlUmVlnk7P7HOpCCbljqTTdfuC2klgIqSeVJwjWNBeU1a24F
         eaJr7LnHdkzGODNkGWdkJnG7f1psv4VA4rdtsurH49julTIdRW3gajUSeuRL5UCx8Wck
         fLmnu9sv34xT0bTSXIWuoUWbHTny1/nQZBur7+SeKaSaBTsxSS7yDY0MPBM5XhwVxyu1
         CzAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526974; x=1799131774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GN5hLnBPp/ZkEBP3KBQepmiPF9J7vdrkVbEaxjNi+WQ=;
        b=EDcqVXAJ7gNy/9R/3d9wH99M4kVXeDcMbObpYHO1O+dyFYBTHy3/N8xbf6LdNWVj7s
         8yZfJ5mdVdMXtgC5zDV1JdfAEO1bs+q9At6JUPgsws0vIUAwpgkz/iZCG060HGCV/sin
         2Xa55Oe/OZf+cyG3eqGMuE60hTYEo5rIteokG6oTodQVOFzFw2VpidTIX27YI6xBVsRw
         1+cmzoZSDAMB8WJ3IarTnmiV1Zf0oGxN5bIiQN/fQPFsd7Q7d0JFT5PWlcDSwcNLSdW5
         eeGaWlXR36NqKG0OG1aSy4Eia1TDofGTT0gloygEu5UE0vtaD9PfRtlQubG9Y0ar6XSs
         2aWA==
X-Forwarded-Encrypted: i=1; AL+hErEq23RQ+6uaTMponJdtQM2LGWajQLzkSL4jVoQRd68SQRKA+masstAF/duC5PZm8CQ8PMkihbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj6iZkk0/FOSQcmzZcSNSrnyiL3hKJpU217zSfPdNo7GzZpq55
	FYSsBNjTAcWlndkix7ym5Kbb/OeJPefH1BAHU+ewPy8HabnQoLC7HAoH
X-Gm-Gg: AZFdTZcx9G7J4+J8yBmCK/quZDKzgxdb0ybhei1ND6UF9dzgfDimEHYN7Y7XhKIkQtC
	8JPbrKKoBXwwVzx2tTGdT/TsPSAWsctHDQYaIG3lQlnJb3fOT/4sFAo4q08+BtVJq17QwMq0n0I
	h9tyWtd7LxNWQdf5dFFB/rEVrCjTmizsne2hvcYODuUyeCCVob3zQYzMCHsruqIX4CfLGGctsfq
	Jr0HDvUtFibQ/sOrvWB9J2XMpOrl0Ewm/41Z2sCGyeAIWEsrLOIsit31J+r6CU8oWC/E5Sl6Lkg
	o8Alhd+d1wys3pHhDNDyMmUCqp+alCSEkTkCxo+Ym6ZeJ7Vq/kRxSk8ZNSviLAi60XYNYHC4uDT
	fL8PQYn6NQzFs/CeAj0SYYpl+k7LC4k7h5WPuOY+aRqAnQSFdgM5MI/mT45g2CuXwpMXuJhyB9M
	rRytXAP6YMoIuvm3rY+1TiW6b19toMryLIjYr2igVRjr9wRh/EfX93JYds8fslU/D8eZBXLZf59
	MSOYn0eA84W5/PfI0sdoyNNy0+x0k8XaUrLlMt8Vf/B0dWBtN8to/zrq2fG3uusqvMIYGKrlKNz
	Bih8FMniqMS2ee6K+sfbbrW07EgPZBkgkGb+a8SYt2EqhAWpZTflOlP7+dhJ/JPpZ6EJ59qN1oU
	uoRQP6yn7CRwj6glcWuo4KKWW+hzSGyJF1XVJ5QM74q9MdyHLDPIQxOg1hFVs0bIzHASydH2Pmo
	vbQoBQYLW+LG1CapH0ZIwVN84=
X-Received: by 2002:a17:903:98d:b0:2f5:9ff9:5c40 with SMTP id d9443c01a7336-2f7720c8cabmr296688845ad.1.1798526974394;
        Mon, 28 Dec 2026 22:49:34 -0800 (PST)
Received: from gs-framework-13-pro.tail9e6fba.ts.net ([2001:569:be8c:8a00:986f:efe:24c6:a420])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm127120275ad.32.2026.12.28.22.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:49:33 -0800 (PST)
From: George Sleen <gsleen@gmail.com>
To: Natalie Vock <nat@pixelcluster.dev>,
	Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Dave Airlie <airlied@redhat.com>,
	Simona Vetter <simona@ffwll.ch>,
	"Eduardo P . Gomez" <eduardoprocopiogomez@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	George Sleen <gsleen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/ttm/pool: update allocated_pages before freeing pages
Date: Mon, 28 Dec 2026 23:48:39 -0700
Message-ID: <20261229064839.30896-1-gsleen@gmail.com>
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

Unloading a large local LLM from a program like llama-server can freeze the
display for over a minute and cause intense CPU usage in the ttm workqueue.

ttm_pool_shrink() takes all pages off the list at once, but allocated_pages
is only lowered one entry at a time, as ttm_pool_dispose_list() frees them.
Until that's done, other workers keep looping in ttm_pool_free(), calling
ttm_pool_shrink() on lists that are already empty.

Subtract pages from allocated_pages as soon as they leave the list, before
they are freed. Update ttm_pool_type_fini() too, as it previously relied on
ttm_pool_dispose_list() to update the counter.

In ttm_pool_type_give(), count the pages before adding them to the list.
Otherwise, another worker could take and subtract them first, and the
counter would no longer be accurate.

Tested on Linux 7.4 with an Intel Arc B390 (xe) on the Intel Core Ultra
X7 358H SoC, by unloading Gemma 4 26B (Q4_0, 262144 tokens of context,
about 20 GiB of GPU memory) from llama-server with the Vulkan backend.
ttm.page_pool_size was 131072, and memory was being swapped to zram.
Here were the worst results of 8 unloads each:

                             before         after
  time                       92 s           < 8 s
  ttm_pool_shrink() calls    278 million    115 thousand

With the default page_pool_size, I saw no freeze in 4 unloads without this
patch. However on more aggressive page_pool_sizes (I had previously set mine
to 512 MiB) the system can become totally unresponsive.

Fixes: 0180d6ff34e6 ("ttm/pool: make pool shrinker NUMA aware (v2)")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5.6
Signed-off-by: George Sleen <gsleen@gmail.com>
---
Eduardo's RFC [1] makes the same change to ttm_pool_type_give(), but from
my understanding, the loop in ttm_pool_free() is still there. The two patches
change some of the same lines.

Without this patch and with the default page_pool_size, one unload made 378
thousand calls to ttm_pool_shrink(). Only 32 of them found pages to free.

I wrote the code change however I did use an LLM to help with:
 - finding the cause
 - testing my patch
 - reasoning about the code

[1] https://lore.kernel.org/all/20261125024630.257843-1-eduardoprocopiogomez@gmail.com/

 drivers/gpu/drm/ttm/ttm_pool.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 2f6c666868d5..b95213448f2c 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -336,11 +336,11 @@ static void ttm_pool_type_give(struct ttm_pool_type *pt, struct page *p)
 	}
 
 	INIT_LIST_HEAD(&p->lru);
+	atomic_long_add(num_pages, &allocated_pages[nid]);
 	rcu_read_lock();
 	list_lru_add(&pt->pages, &p->lru, nid, NULL);
 	rcu_read_unlock();
 
-	atomic_long_add(num_pages, &allocated_pages[nid]);
 	mod_lruvec_page_state(p, NR_GPU_ACTIVE, -num_pages);
 	mod_lruvec_page_state(p, NR_GPU_RECLAIM, num_pages);
 }
@@ -405,7 +405,6 @@ static void ttm_pool_dispose_list(struct ttm_pool_type *pt,
 		struct page *p;
 		p = list_first_entry(dispose, struct page, lru);
 		list_del_init(&p->lru);
-		atomic_long_sub(1 << pt->order, &allocated_pages[page_to_nid(p)]);
 		ttm_pool_free_page(pt->pool, pt->caching, pt->order, p, true);
 	}
 }
@@ -414,12 +413,24 @@ static void ttm_pool_dispose_list(struct ttm_pool_type *pt,
 static void ttm_pool_type_fini(struct ttm_pool_type *pt)
 {
 	LIST_HEAD(dispose);
+	unsigned long num_to_free, num_pages;
+	int nid;
 
 	spin_lock(&shrinker_lock);
 	list_del(&pt->shrinker_list);
 	spin_unlock(&shrinker_lock);
 
-	list_lru_walk(&pt->pages, pool_move_to_dispose_list, &dispose, LONG_MAX);
+	for_each_node(nid) {
+		num_to_free = LONG_MAX;
+		num_pages = list_lru_walk_node(&pt->pages,
+					       nid,
+					       pool_move_to_dispose_list,
+					       &dispose,
+					       &num_to_free);
+		num_pages *= 1 << pt->order;
+		atomic_long_sub(num_pages, &allocated_pages[nid]);
+	}
+
 	ttm_pool_dispose_list(pt, &dispose);
 }
 
@@ -466,6 +477,7 @@ static unsigned int ttm_pool_shrink(int nid, unsigned long num_to_free)
 
 	num_pages = list_lru_walk_node(&pt->pages, nid, pool_move_to_dispose_list, &dispose, &num_to_free);
 	num_pages *= 1 << pt->order;
+	atomic_long_sub(num_pages, &allocated_pages[nid]);
 
 	ttm_pool_dispose_list(pt, &dispose);
 	up_read(&pool_shrink_rwsem);

base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
-- 
2.56.1

