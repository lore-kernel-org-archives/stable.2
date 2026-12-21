Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830326;
	b=mTbM0ysttzP5Ao01OMZEWU6E+vdv2Km81rdxzTrBHGRdNfJkpwOCbMhuM27kuDXKHcK5
	 4G1+WKwrBws3dtMQ4kP3red7uXm4WlP2EbJ1659dswMC1ttXv1mnTSUg00U1VuWTJrecH
	 veVOT70mtGKYUgMg+wizR5qq5i/O9G9aTdlU4GzX6DpNjjWs1MBJtwyexcDHyfGu9tAUX
	 ZHnIK0U3rHuFpAQ7Nys4yvTp02zVESFIx4wJD6WvhuaehMrv8GuBfJDfI8olyRxFwMOzR
	 dY9Ss1GgCLbflJ05mC5iwSGHynLItEezkWbby6h21Prl+NklOqJit2IzJDF5GwORC6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ph9irUB8ZvAaoG76/BCG067MhG/07UqQT/o5GQs6JeE=;
	b=twqNbk9NTiiR747ANVw+sI6Tw6+PVCbGyNumbxuKNE297RIb1gZR6d2TpqWs9NA4WM/u
	 9/yTIqGFAtA6nMlenqzavmmvjaZahtOrayxJDtqxM953C9YrAXGYABuH2pqVRKit+kOip
	 0utathThNv7Iia55NnQfTtfKgmKy2SD4tZA4773t4VSc09TjdPRewzye9P7IiOTrlt63e
	 4og50vPVaK9u9Hxb3DlAddbGHj0rkM4f+q2qgCXLcHXZYgZzEc1b1rrshreU8d/kmYqU4
	 LVkpdnmz4BnCSuYwLT0sjr7wBheU2MtspOnoVi+jdxCWVWyIdYuKcayZsfZI6KIz8ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slP7I3EP;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D1E606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 05:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D1E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slP7I3EP
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so3359028a12.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 21:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830325; x=1798435125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ph9irUB8ZvAaoG76/BCG067MhG/07UqQT/o5GQs6JeE=;
        b=slP7I3EPpvxSYJ7XFAHxkPszZ9fF81JM7ESRV8fHN/9YVyj1kEcUdhclOKD9+pRu5R
         erZdNNVONrwhXdLQ9ehecuxSQFLdXhQmgIMSx+v8+1Iw551Un1GHJJbfG3g7P2VMMgsg
         5Va7eWS43ApWYzFvSsCaRaZ/plUowdG7pW2MDCdpdaYVVCMYbiUmcmxJ+6sU/noJvgfi
         uTk91QBx+hNDKEg3+pWmkYUZ2d3//u+e2h8MDrAqIftTXvUFlvIQkb6xe6XehJCsw2D1
         Flb2kjqT83mz+Wg5NFRLI4Jqjh43BtxsVM2ZHplmauQR4l4SQ3+/fcXvXnL6nLPBIV0h
         uaTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830325; x=1798435125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ph9irUB8ZvAaoG76/BCG067MhG/07UqQT/o5GQs6JeE=;
        b=MNdHT363LxN/ny+kXkjAkyRxMj47N81kyqHa6kbrm7EvzUvr0H0zYZM0i9rA+KVm34
         YClkywHLUXaWSGVLjf/WkXX+WsB2m/TKKdPCNWTn1j3FDrr9WU4OYowIavwRus+LSPZ/
         JEnj0jNKF/GS362dBgd/9gZ0vS0eLhvYqFq3tB/xRpdRU1TMPnDhVNXUYPyfPm4iC8mG
         mAuzfKV7OhnRgt7l8KHTslicdFLcHaXDYCYeAOYesF+10XPLvKu0NRn2YG4R08LA/GUG
         4fnbBsqWiRHYn9YT7Lqk6K5bk7NaxXp4RYBSKw0ntX2YrLeKClEo+83OrE9iE1Nhp7MT
         NFqw==
X-Forwarded-Encrypted: i=1; AL+hErGWY6lljFqImJIklpXD0XQjaFAr3k+ZXY+5X2IQGoWSUyuuhYdBw+GnZ+lCJ5L0mzBWe/M7twY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgXbVTEHHe0ESdyuWNKmy0+j0xKY6+fEftbAejH2BduPk3HCH+
	qP2MIcL4N4fQzhUo4Jbn5xDrJJmm1tX/KJYeHYTQA4nv2vNPRGg2e0L1hif1
X-Gm-Gg: AZFdTZceurAN6dnw9PHl5l+mvkd7OGTAGb70aiXXvVXxHNIiqfR7EtG8A9+4paQO1et
	m2kaZpDSqQdgALVT+OI7X8ioDA3QZgX/jduUz4zWTp0l5uANhXYgbjlNx81FFuIpPYtXBTwD1OV
	vHtmnT/H7t6vTGioNzML4FzjJsg4kgcv+nJhAThYPByPsx/9wcJyL6OhY+yUyCGmfmzMhBdgRWE
	BplI6BypR2Ji/RX0hFCJC0UKZEGOaFSonhN1hF7/MvlGUIgHLzNY8T2QLUybfMdFIkapuZKYGOM
	tJPYJGbS4q+DdvNoL3RWqKJz6HOp1JTdTeza8ntrRv8U1RTHPN2xc98AIjqAaJV2Wv/7T2Jf8RQ
	FkUFqyGlYjbgIpSvwU+jJGIM5DYSf85gE3GESebk/SmaotKDsWGmKi9sidRG1Y+Pg/QQddjyW8Y
	J2ejl6SiTBmfI845rFc0K5tWRHEc2a78iw40TYzDMkXnf8ORycU85TbK0EaTaNAcLITFXnkINLy
	IWP5ZdTGAj2FUOOIv3ngd9LG3cqqjN2Cy5tZHmv5xbzroIyxApslIKYB/xmD7tD900WDeC9e786
	uWTd2E32U5ncnDNczY2sfz5iMO3hdMiG+431SZBjmvfXw5DNZ77D1x2M0Qvylnj8AOGj4NUmo7N
	uDK+WZ32hwMn3
X-Received: by 2002:a05:6a20:3ca3:b0:414:98ed:1100 with SMTP id adf61e73a8af0-42cb7293da5mr4660037637.57.1797830324879;
        Sun, 20 Dec 2026 21:18:44 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:c97d:46c:1927:d7e9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm4827782a12.0.2026.12.20.21.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:18:44 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/etnaviv: only drop the MMU global reference a GPU has taken
Date: Mon, 21 Dec 2026 13:18:38 +0800
Message-ID: <rc-900-20261210-vc-389-938708764858@gmail.com>
X-Mailer: git-send-email 2.50.1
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

etnaviv_gpu_unbind() calls etnaviv_iommu_global_fini() for every bound
GPU core, but only a core for which etnaviv_iommu_global_init()
succeeded holds a reference on the shared etnaviv_iommu_global. A core
that failed init before that, such as the GC355 on i.MX6Q that is
ignored as a VG core with FE2.0, stays bound and still drops a reference
when it is unbound. If it is unbound before the last of the initialized
cores, the global is freed one unbind early, while that last core still
holds its MMU context if it has run a job. On i.MX6Q the cores are
unbound in reverse DT order, GC355, GC320, then GC2000: the GC320 unbind
frees the global, and when the GC2000 unbind then drops the last
reference to its context, freeing the context calls global->ops->free
through freed memory. Root can trigger this by unloading the module or
unbinding the driver after a job has run on the initialized core that
is unbound last and all DRM files are closed.

Record in etnaviv_iommu_global_init() that the GPU took a reference,
and let etnaviv_iommu_global_fini() drop it only in that case.

Fixes: e116be254aaa ("drm/etnaviv: drop GPU initialized property")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
The companion etnaviv patch clears the per-GPU MMU context pointer.
This change concerns the shared MMU global reference and can be
applied independently.

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_DRM_ETNAVIV=m CONFIG_DRM_ETNAVIV_THERMAL=y (object only, no new warnings).
Not runtime-tested.
Trigger: root runs rmmod etnaviv or unbinds the driver through sysfs on a SoC where one GPU core fails init before taking the MMU global reference (e.g. i.MX6Q with its ignored GC355), after a job has run on the initialized core that is unbound last (the GC2000 on i.MX6Q) and all DRM files are closed.
Found by our LLM-integrated static analysis tool under development.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.h | 1 +
 drivers/gpu/drm/etnaviv/etnaviv_mmu.c | 6 +++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index e89d591d7404..97d21d53931f 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -153,6 +153,7 @@ struct etnaviv_gpu {
 
 	struct etnaviv_iommu_context *mmu_context;
 	unsigned int flush_seq;
+	bool mmu_global_ref;
 
 	/* Power Control: */
 	struct clk *clk_bus;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_mmu.c b/drivers/gpu/drm/etnaviv/etnaviv_mmu.c
index e3572461b599..5adf93d64db2 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_mmu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_mmu.c
@@ -491,6 +491,7 @@ int etnaviv_iommu_global_init(struct etnaviv_gpu *gpu)
 		}
 
 		priv->mmu_global->use++;
+		gpu->mmu_global_ref = true;
 		return 0;
 	}
 
@@ -523,6 +524,7 @@ int etnaviv_iommu_global_init(struct etnaviv_gpu *gpu)
 		global->ops = &etnaviv_iommuv2_ops;
 
 	priv->mmu_global = global;
+	gpu->mmu_global_ref = true;
 
 	return 0;
 
@@ -539,9 +541,11 @@ void etnaviv_iommu_global_fini(struct etnaviv_gpu *gpu)
 	struct etnaviv_drm_private *priv = gpu->drm->dev_private;
 	struct etnaviv_iommu_global *global = priv->mmu_global;
 
-	if (!global)
+	if (!global || !gpu->mmu_global_ref)
 		return;
 
+	gpu->mmu_global_ref = false;
+
 	if (--global->use > 0)
 		return;
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
