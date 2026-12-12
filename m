Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093380;
	b=eA5HczoDNVla0WWUBvTjQbC+y+kGyplLw7R+mHLA5x+Zt0LKI5GOcQTpRbwNoLnYBcBu
	 sMPD7we4v4kzLFiOAOEF+D9xZx7DSNVZ4O6xza9BRdh70sPXmrc6jB6WiTwncbFEn6EJK
	 KXGBKmSaXTN1ihwqBakAFq2/787pBcbrXzrR094WWDSowQ5x2tKMO/MnMGcGZPYoJ4Ek3
	 xbMGTvDgLZKdwUrGPbuIj1QWV3XdhC0W/H5angyZKqaZ4OnNfLskaCGdGxR37LJcFKx9c
	 d2BJ9t+iqm1iGOUhnqVzh897lo0Q85p1eOvbTuQg1l9G4l+rkQWVgd8XVttNprOFFkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093380;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Je0PROKHcv5NSXN8XBBrAbpVgunRRJdlTFSOtZvrK8c=;
	b=qIz7Lmvq/+UB8TTOoSC7K+LMh2QTp2dTcNWUnwnmB1OmmYUSxB9MTSctpKKmakpFPnI/
	 fJR8rPAcnVsT/6wVOy6rm7lKz/bKSErnkKVufGFu0tTTxKbUZujjSj9a6w5kVkCNsblcy
	 O00wgPQy3nSTG+EU5ZkJXatabG8TuM+ckV0XlVZ8wmgvctTw8nDabD/SPGXONa3WZM5o/
	 d8fO6a93V3eJ9QhGEaSg6b14K9AX1S5VFlM2RTRr/T6sq/u4st2rlmjkkJARRI2NXacNY
	 DIbCzl8FIhCl7++dA9JLYiSDnFvQ4Vc2uLwPrjpqxAwICHu1X+REwc72IuO68KqSo0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaICGSwo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170B0606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 16:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaICGSwo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797093379;
	b=vf3GHe/BO0J3RJ5rXbsWXMKskoWN2dkBeUlC7ADRZ1FgxqjkoEwOxCJVi4+mFo56JgAu
	 9205LC+ifTheWAomwcnH8qH2UroJQt1UPlsEo2AQ/rlT6luk7QDdfcvMBr+jCB2eIe6bu
	 AzcfMlitdUubEDxA3X5gODVtK5Oo2+zj+7JUXUZ1PUBqVzfrwOfXzOw0onV87VDXR3p0L
	 pYwLtYrAhnUYgqTgLyYoPxPtzSzJC8ka5T2LZUrmGO28rUhAIPXnxIWzZr0c6IpgKJLZC
	 OGKRoZfFzjm2TJHCUw1DMzAuIiSr9UkK0tKGuvadB361gsO1Tg2ifjERgX5fH1gsjaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797093379;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Je0PROKHcv5NSXN8XBBrAbpVgunRRJdlTFSOtZvrK8c=;
	b=FLS7fG0RIpM2g9JtFuLRt5kdm087IJtleZxwi8FrVqm3qOJab0QXCqz2E+rJ90VCzgZ9
	 NbiSgt/oZ/W313SueNcTUyzXhHWUXA1KI4jPD6JKCsB3fI9+4vczMDLlUmAzpSY9zLNlr
	 sg/13m/DXpIssnR/BhB/Iu/MraEp2e3CVrGmzG4FIkLpdmotM/CT2hMGnvbsA4MzPD1GG
	 HTRj/HlKWPxhdzIev3C6FSc6GcdiTm9qkmH9UankaMKkLeGAz/S3IJcnoKrHDg4isk0pn
	 RoUqSa8RBcembpwHlcfkwbBXOTAnWKMMbQZgaAiho/EnOwk9SCTQnrwgZGr5S/5DuZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6293F1F01562;
	Sat, 12 Dec 2026 16:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093379;
	bh=Je0PROKHcv5NSXN8XBBrAbpVgunRRJdlTFSOtZvrK8c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TaICGSwoBsKgiZSjmB/JKTiJ3lvp39z6stauKZiO5OVMD04s78AGEEQrdXMwBh7YH
	 kw70IQDnqL+VaPzxb9bMF2aRtVnhPFEfvTtLy2pNwuxsoYtowt4MkwpamiJW6IpLVi
	 UpNrcw/h3M7L089N5Rz1jQPTgct19taASo7+Kvy5ISEg6WRFHydvHhjawAOW+PB5tT
	 cH77On+KaYc5q2Or3WvogRifbHXR9WfpUiaim03t5FlfDKeg+OqPF++JSKOXoiCBnI
	 iMr3CW0hWIdxvsgo7IToNG4NBbn70A4cA26ADHWm4sXr9WmAeTVqM2FiEfBSkB67/1
	 buG8aZSMC65dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E36D752F93;
	Sat, 12 Dec 2026 16:36:18 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 16:27:45 +0000
Subject: [PATCH 6.12.y 1/2] drm/v3d: Fix return if scheduler initialization
 fails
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261212-v3d-612-v1-1-7c9ae84142aa@certik.com>
References: <20261212-v3d-612-v1-0-7c9ae84142aa@certik.com>
In-Reply-To: <20261212-v3d-612-v1-0-7c9ae84142aa@certik.com>
To: stable@vger.kernel.org
Cc: mcanal@igalia.com, mwen@igalia.com, itoral@igalia.com, 
 dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797092864; l=1688;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=Oy+Q8+jLRfFbUbgGMfN7/h/NKcz5ld0aanDsKaBMAnE=;
 b=2sa3CLz+R/3uWYfmZLu/3bcKQ4BRM72ys6RZQSvTdmDEFEA5DbDhepslucp1wyLyiS9OaPGnW
 B11m+PQAlrjD4bCLBqwRt5H7fEC+yz+iLkJFN82rl7x/FkQsF03RR4k
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Maíra Canal <mcanal@igalia.com>

commit 56cf76ed784fe5347c9305f7f0f3d0f9cb8d8a3b upstream.

If the scheduler initialization fails, GEM initialization must fail as
well. Therefore, if `v3d_sched_init()` fails, free the DMA memory
allocated and return the error value in `v3d_gem_init()`.

Signed-off-by: Maíra Canal <mcanal@igalia.com>
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20240923141348.2422499-4-mcanal@igalia.com
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Prerequisite for the next patch: without it, 6.12.y's v3d_sched_init()
would drop the error if allocating the ordered timeout workqueue fails.
Applies cleanly.

Tested on v6.12.121: allmodconfig W=1 build (COMPILE_TEST, DRM_V3D=m)
of drivers/gpu/drm/v3d, base vs patched, no new warnings. Boots under
QEMU/KVM; the guest has no V3D device, so the timeout path itself is
build-only.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/gpu/drm/v3d/v3d_gem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/v3d/v3d_gem.c b/drivers/gpu/drm/v3d/v3d_gem.c
index 175304977daf3..a94faf42d9b3b 100644
--- a/drivers/gpu/drm/v3d/v3d_gem.c
+++ b/drivers/gpu/drm/v3d/v3d_gem.c
@@ -294,8 +294,9 @@ v3d_gem_init(struct drm_device *dev)
 	ret = v3d_sched_init(v3d);
 	if (ret) {
 		drm_mm_takedown(&v3d->mm);
-		dma_free_coherent(v3d->drm.dev, 4096 * 1024, (void *)v3d->pt,
+		dma_free_coherent(v3d->drm.dev, pt_size, (void *)v3d->pt,
 				  v3d->pt_paddr);
+		return ret;
 	}
 
 	return 0;

-- 
2.43.0


