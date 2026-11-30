Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067059;
	b=0yeKTJoYlCzZP6qh3IM0Et/xhTz07Oopagal1T6JMsMZqTPh0efDsloXy9NNjhKRhxc2
	 a+CIq0icmQUXEmL1uvoYKLBfpn5ix6w3WfMSudtmCnDBKqnMd3V5Uaa//eqxSMG/L7Fg3
	 5OupRVsjYKMx4YbBk7qVKkgAhd+iu7CY4eNNf+JQFKm5JV8OpxdqFCv6wfsHghdu6L9lX
	 orHv3sCM32Q5XsQQ8meJ2NmJZQuatFIlZ4kNZ+TVFHt8NpE/KoGNnjBjfWNYtQkl16ToT
	 jw49whGxAJlq/Sd2HhRKZzegp1cC6P53MVyixAR9BXXSxUrlKP1auMa8zOTIG5h7UbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067059;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QZDYKgSuqbVcwIFMQzgIn5UzWHOPpD3NAbqxiByrwKE=;
	b=G3OxvRLjt4eTGcTsP3nQjRWJb+b4Gu15E53u4GyGnC6abQ6GJ/JFeitHNiXsgs3rWH7A
	 a/xkNfOyloH2zARliWopDPzzVSP+obVWdrkIs/CC7cCLZ2bPMsHGWnhdVInWipXi8wm41
	 gzARpFQk0W6DHK3rcYVUhknC4etmClw4hOJ2KuUrny9dAUssVSi/2iuZpH7OMm/mxpFeG
	 D6ImYbVsZiLUFboSnwXyJBKAcBcdKe69YAEdycEXdT99pjyil7cyNmNd2e7qXPiCGg+Rj
	 HViyZxd18qjHxiHsfmRDjMY4BpQbyG6clyRjh1DGaC+SM7zOFh8UINtn/XCfCkeBZCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z9UzSA5/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678B2606A320;
	Mon, 30 Nov 2026 19:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9UzSA5/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796067059;
	b=Hx2GjuwAOPqGeXTi0RdM5hVtoMLLdnr7eTILuNHMGHCy0Jdwxk5t1aYAR56VFF9+ASur
	 v72AG7SUqLB9ivKViQ46jRlM+88Rw82s1ywZ4QGjUrzY5qtLcv5GS6IuieDTCL2+LqVNx
	 FlHF6uNGjNYa17Xr+kPOlC0id6NYtivHOVLMLEnVfDfmiEur25NuDNnz/d2wJKIliNgUY
	 8QCiaeIBzV3rfVTQvm+XyTieQEoaoZbvZ5czwtLQljQrcjljAUAk3LjINTwOk0EOIoKmq
	 lzoaDfJqUQ4JnTWbup0tWplTzdflBfx5WlbkmaiWN+O3t6dOsaCHX81VEg4os8lS+Cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796067059;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QZDYKgSuqbVcwIFMQzgIn5UzWHOPpD3NAbqxiByrwKE=;
	b=DWTn5boz1eqyCciXbE3Xy42h1iXcmLUbdKozNUVNaTlqtJPlvBq3XDug7d9W7L0maxRn
	 XvK0pw3l5Jco10gdQ5FHNRcpWEhm/XkSZqeBRDjq1JnVM//zsD40sGsCIjktGOChSG92+
	 HGBQ3o6MqCDcI/PRCzWS9nc3Ba2QygcGXVqVdXJct7yZDsuND8mTttt59vy1XzZB1C3Ct
	 YEE5NWsxsLaidbldYMYy4ASYmTZjfy9/MWXZgURLhCxWYJshT6JeDg1uLkT08ULPnq5mN
	 r1lxruYcXHfxH2GWPAhx4Toj1AKB348ZEd5mhKVphBNIkqoI+fFAZJk/fAE0/LvN7IA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F4AE1F00896;
	Mon, 30 Nov 2026 19:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796067059;
	bh=QZDYKgSuqbVcwIFMQzgIn5UzWHOPpD3NAbqxiByrwKE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Z9UzSA5/JFQOIi+fYvFfDsRyMNGzpdsBTiXhUD3441RCUtv9Ig0diFGQuxJyQRrzU
	 NYkKeXYHDYVOKSDgYS0ND0lxn9DBHCrlE2C8DspWcjl1EVcLdlm5chtDbqjYqi63kc
	 KxiBmEEwk+8qOIBczhioaSC36mGPo045upml+aM+kPQ4JOOpYMaPivfG7uprv8CQUS
	 G64OHixU3sbik9ovn61t/Iniqq43KHkf27laLOCOhowyKOE5uoR/qg3CWOR4F6Q84Y
	 e4Vd5Je6ZbB1tTzPZTY4jxGtyj2XEdguo7h9dt6z3d4c55RXhSmc/Z2Xed6l0pEAS8
	 DrKM6ehWzPJ4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EFDE64E992;
	Mon, 30 Nov 2026 19:30:57 +0000 (UTC)
From: =?utf-8?q?Alexandru_Andrie=C8=99_via_B4_Relay?= <devnull+alex.andries.aa.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 20:30:28 +0100
Subject: [PATCH v2] drm/msm/dpu: use single DSC encoder when slice_count is
 1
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
Message-Id: <20261130-upstream-drm-msm-dpu-dsc-single-slice-v1-v2-1-0df82a030ab8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/52OUQqDMBBEr1Ly3S2NxKb2q/cofsTNVrcYlaxKi
 3j3RnuDwsDwYJiZRQlFJlG3w6IizSzcdwmy40Fh47qagH1ilZ2zi9a6gGmQMZIL4GOAIMmHCbw
 gCHd1SyAtI8GsIc8torNYXA2qVDdEevJ7n3qUP5apehGOW/+WaFjGPn72L7Pecn/MJmkw1hjn8
 6qwxt7r4Lg9YR9Uua7rF6s106DyAAAA
X-Change-ID: 20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-557cca7c984c
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 =?utf-8?q?Alexandru_Andrie=C8=99?= <alex.andries.aa@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796067057; l=2873;
 i=alex.andries.aa@gmail.com; s=20261118; h=from:subject:message-id;
 bh=JiHS4zMCsNN4LZxTBPAtvgLgcOe+TM8aQi5SK6QrawM=;
 b=MkFGlrgaNQLM0rWjP6Hw+KldoPMubujQdVXk5dNFrzi8N7quVIShdQvUaFXv6gIzc0/kKqBgt
 tvLyd8AmOHUBKSoSB/9VKia29zzQ2JtAUX32yHwKLs4YWXAdVu4UrJ3
X-Developer-Key: i=alex.andries.aa@gmail.com; a=ed25519;
 pk=kNAqgavfB7uUd1mA8o8TszhGxzyqBwY71PGO/oK4v84=
X-Endpoint-Received: by B4 Relay for alex.andries.aa@gmail.com/20261118
 with auth_id=1564
X-Original-From: =?utf-8?q?Alexandru_Andrie=C8=99?= <alex.andries.aa@gmail.com>
Reply-To: alex.andries.aa@gmail.com
Content-Transfer-Encoding: 8bit

From: Alexandru Andrieș <alex.andries.aa@gmail.com>

dpu_encoder_update_topology() currently selects 2 DSC encoders whenever
catalog->dsc_count >= 2, even when the panel only uses a single DSC
slice (dsc->slice_count == 1).

A single slice cannot be split across two DSC encoders: merge mode
halves the per-encoder input width below slice_width and, on DPU 7.0+,
computes num_active_slice_per_enc = dsc->slice_count / 2 = 0 in
dpu_hw_dsc_config_1_2(), dividing by zero in
_dsc_calc_output_buf_max_addr().

Require dsc->slice_count >= 2 before selecting 2 DSC encoders on a
single interface so single-slice panels use 1 DSC encoder.

Fixes: 7e9cc175b159 ("drm/msm/disp/dpu1: Add support for DSC in topology")
Cc: stable@vger.kernel.org # 6.15+
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Alexandru Andrieș <alex.andries.aa@gmail.com>
---
Testing:
- Tested on a Xiaomi MIX 4 (SM8350, DPU 7.0) with a 1080x2400@120Hz
  single-DSI single-slice DSC panel; dual-DSI topologies were not
  hardware-tested.

AI disclosure:
- Debugged and drafted with assistance from Gemini 4 Carbon
  (Antigravity), and reviewed and tested on hardware by the submitter.
---
Changes in v2:
- Point Fixes: tag to 7e9cc175b159 ("drm/msm/disp/dpu1: Add support for
  DSC in topology") instead of b6090ffb30f3, and constrain Cc: stable to
  6.15+ (where b6090ffb30f3 added 1:1:1 support) (Marijn Suijten).
- Pick up Dmitry Baryshkov's Reviewed-by tag.
- Link to v1: https://patch.msgid.link/20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-v1-1-4744ad5b9747@gmail.com
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0a6be69a3e83..ffccee6b41f1 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -680,13 +680,14 @@ void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
 		/*
 		 * Use 2 DSC encoders, 2 layer mixers and 1 or 2 interfaces
 		 * when Display Stream Compression (DSC) is enabled,
-		 * and when enough DSC blocks are available.
+		 * and when enough DSC blocks and slices are available.
 		 * This is power-optimal and can drive up to (including) 4k
 		 * screens.
 		 */
 		WARN(topology->num_intf > 2,
 		     "DSC topology cannot support more than 2 interfaces\n");
-		if (topology->num_intf >= 2 || dpu_kms->catalog->dsc_count >= 2)
+		if (topology->num_intf >= 2 ||
+		    (dpu_kms->catalog->dsc_count >= 2 && dsc->slice_count >= 2))
 			topology->num_dsc = 2;
 		else
 			topology->num_dsc = 1;

---
base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
change-id: 20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-557cca7c984c

Best regards,
--  
Alexandru Andrieș <alex.andries.aa@gmail.com>


