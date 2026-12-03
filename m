Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308574;
	b=bkdq1FAxxv+y3OidR/MKPotH1wIbfVVSwXskQ6gjiM05zRcrBmikO5/WTL26+POXyzsG
	 msVDySqj1I1LxAN3iptMi/ZWbnYyRDWQpCYjlqgWobsTchPynTwVXDQMjzGXYI2ZimMFe
	 bjV8Y/WBYAn6LCrSDdrgeU0yxJYuGPYd2XwjbUrWke3TZK4sjPGfkPDQQhjFhnVjEbxj6
	 aG1a12R/mefh+HBlH0X96SoLljTcoKwUrs6G/x5ztXsK8K4DdjeKj+4muh9Z+oKW7vBZa
	 ZnJDeG1kXh0QVs4J3r5YdCqfi8bgESPtG0jzbvWNWJ2CmvpDReWmdGRwx7TfSQc4+ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308574;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DNaTsMQ/snxpavHzJI6vuPCnXqFagH63wqEamMSX4pw=;
	b=rV/NvfqtxhK5peYF4A95EULoVHcWFQPEtSm5DfxvaWVDrraU/jeUOKZYX8WI7Vp4gW3k
	 Xa7aJkwWAAZNB2WP74EM4rdNM17WWmwQCMqbEc7n+OoBdHGApOGnPNhSrO3npa87q0GdM
	 mgrFIvF+LSXQw5jfH/8AITshN11k+FfPy7VGnDdNsmJ2N3B6AU4X0Jmr6HOCDqeM5AekZ
	 ryozhNKqDubBOz99Yweu2GR9ThOhSNtCP0TnIlRCrKVpwR1eIVfiMMPm1eqhtEplSg5+N
	 8vBrMfkDxT6BeA0/flcRDN9D43sGuQpEFDrDO0zMLNQ9EOaedRIbj7Y2Gvw/QuHKqOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Mqn0gJHS;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B88606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B88606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Mqn0gJHS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=DNaTsMQ/snxpavHzJI6vuPCnXqFagH63wqEamMSX4pw=;
	t=1796308573; x=2111668573; b=Mqn0gJHSWNZBsMrDUCSiwT4FOA7HHXCXQmi91AH+3FQrQZz
	MeUW9PykT1JISuUoNs3LvJbstgFkYFmssrjP1aj0MkE24y8WzZyM5HI3+AY7KyJ98oYpVa/rkxlSU
	A8WY52lI2caTx+kly7X6AJdSz4CkzvFVbiYLM/kZy5mNse2d+qQk7IfswzsxkddyXq3SlKfeFHM3k
	I/YtCTWTiPE7lh2u6jr4uuJDbyg515TvG/7zCXUtaCiTjjTq8/yMU8LbAJw8MJJh6ZGpR1OYmMBOC
	OUG1To59ENCBpZP47kSeowfo+nOB2FrDZB4Dr1m45dmTm/k4mrEGJFuXC+Zw2c8w==;
Received: from [81.79.79.1] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xZ7us-00000001gUW-0dWY;
	Thu, 03 Dec 2026 15:36:10 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] drm/etnaviv: Release context id on failure
Date: Thu,  3 Dec 2026 14:36:06 +0000
Message-ID: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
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

Cleanup on the etnaviv_open() failure path is incomplete in that the
context id is left allocated. Fix it by adding proper onion unwind.

Failure mode is that when more than ETNAVIV_PTA_ENTRIES files are opened,
subsequent open attempts leak kernel memory via dangling XArray entries.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: d306788b6e1b ("drm/etnaviv: allocate unique ID per drm_file")
Cc: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>
Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: etnaviv@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v6.3+
---
Compile tested only.
---
 drivers/gpu/drm/etnaviv/etnaviv_drv.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
index ec1352c1b09f..7bd7aef723c3 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
@@ -79,7 +79,7 @@ static int etnaviv_open(struct drm_device *dev, struct drm_file *file)
 					      priv->cmdbuf_suballoc);
 	if (!ctx->mmu) {
 		ret = -ENOMEM;
-		goto out_free;
+		goto out_id;
 	}
 
 	for (i = 0; i < ETNA_MAX_PIPES; i++) {
@@ -98,6 +98,8 @@ static int etnaviv_open(struct drm_device *dev, struct drm_file *file)
 
 	return 0;
 
+out_id:
+	xa_erase(&priv->active_contexts, ctx->id);
 out_free:
 	kfree(ctx);
 	return ret;
-- 
2.56.0

