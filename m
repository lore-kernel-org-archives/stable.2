Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308574;
	b=t5q9eqhmgoAKfZzdjHPR13RDWGJ22sRWkA38rUTLGngI10IiucQ8RrU9K/9FGv5HgY/5
	 skG/0cECgNXiKO6Ipw89ffzz7lkT2SYG87Oc37PZvskoUdRaKBeNpGZByA62yzzxLezaO
	 4u+2RawCmQtYfLD8fpZe3CsB0WPILxHi6Z98TjBCsBKl1Sr3f7Ek7cqOL312zyxHD97n5
	 +gR0JucIeOiBLCbrYp74FrQPSbygFHb1DShiXIRO5x31ULsIGvjD3t1IjiMTD2gT+YX/z
	 uo1SEWLGd/4dqWRlMCDKsDSrlLf3hUTk47ebjpOoISyh9cb2GcRinMQfAjCRSAKaajg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308574;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bEwbixSx1kJz/HVAhsnFjNXMuTsxzqOZmX+KQ4o1pbY=;
	b=4JX/zc1rf9K02T+wOmzPbSeKCs5ZsI/ihwisjcr4OtiaoqEpZOYvaCTwKA0HDJqPd0LW
	 qZL8wzTaKb6rBU2SIgOsIG2ojBPxZcwDG9tyluxESci94vlAQqEmwRhn7f9CrIBKj3/Pd
	 JqV+u70UaqLNec/dTyCDRMbhsS7L4Aar0kMniovMCmhJD4vMzUmQmUzRlCYrIFX1IzWqz
	 lb12e5eLtMQfdxwdQxsujLEksmxhTglASZUI8k3WkywSwrtq7nAqi8f6KkfhekZiVNC4V
	 Lk43wgG8PhUJzcwBxRR+TQFhc0R/JooOf77ZnBYGWUJpLcURCMKSePMew8emleGNylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=okTb4sLh;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30637606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30637606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=okTb4sLh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=bEwbixSx1kJz/HVAhsnFjNXMuTsxzqOZmX+KQ4o1pbY=;
	t=1796308574; x=2111668574; b=okTb4sLhM5JHz8wNW8aSTsyEEVVAayUTOVYkfz9t+A41z5S
	SajfpH8cABe8H/s/cGiJ13A8RjZrVY8ndTHaPIs2dvgiOQZBkT5lQSJEMUxJk+5Ln4j+ecb4oCpub
	5Y/YqSgaetgCK6fenwRoO/e3sUGfqbfuSQJ5jPO8qSkq9lNNqP1ROTlEwaK61KgC9igOQgutAz5bu
	blJnOwKjqpBUq40tndRTG8Hwj3MAR0bzsshYBSkii4NGrtKOSlW4hIOzP9xWs5ChxF8e0J4SOjKC1
	96SEbG7oG434ZMuT5WeIvPR8tQYawn40p1kmJ5PRh0J7CZzcWi/dnkpdC9D/p1JQ==;
Received: from [81.79.79.1] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xZ7ut-00000001gUY-0BCu;
	Thu, 03 Dec 2026 15:36:11 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] drm/etnaviv: Check drm_sched_entity_init() return value
Date: Thu,  3 Dec 2026 14:36:07 +0000
Message-ID: <20261203143607.7351-2-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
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

Check drm_sched_entity_init() return value since ever since commit
fd177135f0e6 ("drm/sched: Account entity GPU time")
drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
the input parameters.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
Cc: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>
Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: etnaviv@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v7.2+
---
Compile tested only.
---
 drivers/gpu/drm/etnaviv/etnaviv_drv.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
index 7bd7aef723c3..53003c31d7f9 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
@@ -83,21 +83,29 @@ static int etnaviv_open(struct drm_device *dev, struct drm_file *file)
 	}
 
 	for (i = 0; i < ETNA_MAX_PIPES; i++) {
-		struct etnaviv_gpu *gpu = priv->gpu[i];
 		struct drm_gpu_scheduler *sched;
 
-		if (gpu) {
-			sched = &gpu->sched;
-			drm_sched_entity_init(&ctx->sched_entity[i],
-					      DRM_SCHED_PRIORITY_NORMAL, &sched,
-					      1, NULL);
-		}
+		if (!priv->gpu[i])
+			continue;
+
+		sched = &priv->gpu[i]->sched;
+		ret = drm_sched_entity_init(&ctx->sched_entity[i],
+					    DRM_SCHED_PRIORITY_NORMAL,
+					    &sched, 1, NULL);
+		if (ret)
+			goto out_entity;
 	}
 
 	file->driver_priv = ctx;
 
 	return 0;
 
+out_entity:
+	while (i--) {
+		if (priv->gpu[i])
+			drm_sched_entity_destroy(&ctx->sched_entity[i]);
+	}
+	etnaviv_iommu_context_put(ctx->mmu);
 out_id:
 	xa_erase(&priv->active_contexts, ctx->id);
 out_free:
-- 
2.56.0

