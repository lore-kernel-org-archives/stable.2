Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381264;
	b=r/tvdPLhk/OE19O2YZKmve4rzHgu6H4UdFlB5dYOVJI6Ny0ypHX9m9Ggp6lGTesWOOjS
	 CcEBFNelzNe7WMC83wYUaf/okT+tlxMzry4uUTz7U/Q3IKY7ymDFodPXDFfxb1TjneCQE
	 bSJxX4zE6D8QxuYKE39rdciy5qwwVh79ZcNtcpMRx+ZROqrt9xZSamG5xmxDKiLA4kwMw
	 oZd5mIZo09vOP0NcQ0b6Wu9tj0BF6ZUoR9bft84yT6elXxtp8CSAry3IzEpkmyy6LPgu5
	 INHaM7um2cGKwqRkzqFECF1gWhx0z7MTk5pINPCgkB5sYOkqHMYnTkNu0czNiTaZtsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+CsU8DwNiA+EYcRb3spv8B2eqWI1a+6RVOuUFCQqmKA=;
	b=YiTSJe06oWL+mV2MLvESKDaCTYrAxBI0gUstTZA+M52Y+GzpUEaBF1IBRyb/373qLwxd
	 Wpc2A+AeFFYKlGPED7PSpG/oU7Ak1VKAa6ZgTrOeKy0vtrFcpIv3I2xkEPYpQ6vW/wvy1
	 Pf0Ae3FwU9g0+cx/aH/IFcYbMVw49coHbmDlj1GZh6fg4ES+DfH+AZsK07HecrG/xPOrq
	 j8RGfrVFF1832PawK4gY4tuoXO0NbQQ/5Ce7vbCvMqmaYBZzH7/kv7iVSI5EWPzX3gTiQ
	 mZ/112D0F1Qk2VGxt3CnJaqufvGQ00O8VMAd70k1/69Y9c9ZDGP/b9ZY4+scpKoyaoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtxFdCIT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B75606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtxFdCIT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC94A1F00936;
	Wed, 16 Dec 2026 00:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381263;
	bh=+CsU8DwNiA+EYcRb3spv8B2eqWI1a+6RVOuUFCQqmKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dtxFdCITgRXEDVI3XpoGcuY9pE3eFflyk1AUVKJ7r5BPnReZrty4vJpbTpnxa8/2G
	 89nqIOaEcOhH8kRu34ZgV2xA1bUxFmfQMseMpk9YubknpNfvVAqwba6y0EOqBvguTh
	 kisRGn9GsvQ9qhRMHgcb6/c0IPIFTo7ScHrEoarXan9X5TBHlRwKToukTwzkMa519q
	 YWEwz4/dF8ikq0DNX9MWzyALdxdRznvjGqplpvnIYBSY/45WItBxlHptgi1sRBGENV
	 j6YGs2SBecfyQbFC+6MWuLetzN6HUDWtsdJ2ry9nNhYfxkxnZel813wlDxOUXBM9A1
	 R3ztn2ZF/7b0Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 7/7] drm/msm/a6xx: Fix stale boot up BW vote
Date: Tue, 15 Dec 2026 19:34:16 -0500
Message-ID: <20261216003405.882295-7-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216003405.882295-1-sashal@kernel.org>
References: <2026121526-rimmed-skeleton-5ea2@gregkh>
 <20261216003405.882295-1-sashal@kernel.org>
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

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

[ Upstream commit 0989920b0904cc27ee79dbcdc384aef49298bde3 ]

An initial bus bandwidth is voted during boot to bring up the GMU. In GPUs
where the GMU drives bandwidth scaling, this boot-time BW vote is
redundant and can be removed.

Fixes: 7047e655a567 ("drm/msm: adreno: find bandwidth index of OPP and set it along freq index")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/762796/
Message-ID: <20261024-assorted-fixes-oct-v1-3-2977f974ddb7@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 16 +++++++++++++---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h |  1 +
 drivers/gpu/drm/msm/adreno/a6xx_hfi.c |  2 +-
 3 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 7a902ccdebc0a..a001c6e7a7067 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -75,6 +75,13 @@ static irqreturn_t a6xx_hfi_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+bool a6xx_gmu_scales_bw(struct a6xx_gmu *gmu)
+{
+	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
+
+	return a6xx_gpu->base.info->a6xx->bcms && gmu->nr_gpu_bws > 1;
+}
+
 bool a6xx_gmu_sptprac_is_on(struct a6xx_gmu *gmu)
 {
 	u32 val;
@@ -121,7 +128,6 @@ void a6xx_gmu_set_freq(struct msm_gpu *gpu, struct dev_pm_opp *opp,
 		       bool suspended)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
-	const struct a6xx_info *info = adreno_gpu->info->a6xx;
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
 	u32 perf_index;
@@ -139,7 +145,7 @@ void a6xx_gmu_set_freq(struct msm_gpu *gpu, struct dev_pm_opp *opp,
 			break;
 
 	/* If enabled, find the corresponding DDR bandwidth index */
-	if (info->bcms && gmu->nr_gpu_bws > 1) {
+	if (a6xx_gmu_scales_bw(gmu)) {
 		unsigned int bw = dev_pm_opp_get_bw(opp, true, 0);
 
 		for (bw_index = 0; bw_index < gmu->nr_gpu_bws - 1; bw_index++) {
@@ -1167,6 +1173,10 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 	/* Set the GPU to the current freq */
 	a6xx_gmu_set_initial_freq(gpu, gmu);
 
+	/* Clear the boot bus quota to allow GMU-driven BW scaling */
+	if (a6xx_gmu_scales_bw(gmu))
+		dev_pm_opp_set_opp(&gpu->pdev->dev, NULL);
+
 	return 0;
 
 disable_irq:
@@ -1602,7 +1612,7 @@ static int a6xx_gmu_rpmh_votes_init(struct a6xx_gmu *gmu)
 		gmu->gmu_freqs, gmu->nr_gmu_freqs, "cx.lvl", "mx.lvl");
 
 	/* Build the interconnect votes */
-	if (info->bcms && gmu->nr_gpu_bws > 1)
+	if (a6xx_gmu_scales_bw(gmu))
 		ret |= a6xx_gmu_rpmh_bw_votes_init(adreno_gpu, info, gmu);
 
 	return ret;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
index 55b1c78daa8b5..f3efb9e950603 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
@@ -232,6 +232,7 @@ int a6xx_hfi_set_freq(struct a6xx_gmu *gmu, u32 perf_index, u32 bw_index);
 
 bool a6xx_gmu_gx_is_on(struct a6xx_gmu *gmu);
 bool a6xx_gmu_sptprac_is_on(struct a6xx_gmu *gmu);
+bool a6xx_gmu_scales_bw(struct a6xx_gmu *gmu);
 void a6xx_sptprac_disable(struct a6xx_gmu *gmu);
 int a6xx_sptprac_enable(struct a6xx_gmu *gmu);
 
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_hfi.c b/drivers/gpu/drm/msm/adreno/a6xx_hfi.c
index ef1365afd767b..61182cbdf8337 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_hfi.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_hfi.c
@@ -740,7 +740,7 @@ static int a6xx_hfi_send_bw_table(struct a6xx_gmu *gmu)
 	if (!msg)
 		return -ENOMEM;
 
-	if (info->bcms && gmu->nr_gpu_bws > 1)
+	if (a6xx_gmu_scales_bw(gmu))
 		a6xx_generate_bw_table(info, gmu, msg);
 	else if (adreno_is_a618(adreno_gpu))
 		a618_build_bw_table(msg);
-- 
2.53.0

