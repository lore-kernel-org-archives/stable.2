Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136905;
	b=kptz3AjR0EmVnR+OqKiO1GIDTHuisQRN7eOgRVkLYH78OlvTNkCqclzvHIH0NjIfTtoz
	 wkeSixMDlvGB1fZsslT9WrVRFEqk1AYy+A2jf8q62u5po6Yg/tCxnp0I+dWeAg81KrQR7
	 ViUfN5GtJyXSoT625+Ec0JYK46jW/egoTCv7rOHw4hUfUETtEtIwuf6e51hwGp73f0xsK
	 Frv4qtLZnQWVMmGDCwfFzr1CBhpIHSuFK4Vh3y0S9tp31hhQzg2IQzl2NLdoxMEdIR+bz
	 ACX7FcR/auyDZBOk1l9Ti+0uX6gj8vA4xq/Y4mL/fAGr8MsK1IM3zA6fn7GjO8YDzAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136905;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=EfKTbCTUKhP2+0Vmic7bhGLYmcBi7LXw34/PbuLJtj8=;
	b=xxkLuOvuhCyl5p4/kraUJ9uOmhmE0Xo5hwOlpK3Iu5YBW9FKhWtXFj3IOaxlp5tGd2Ga
	 4xOu3inPz2dCSVMKeKeeLr4Ojs9zuxseZuTKs48+RIc1oWmUBmKRhoesnB/c1g12tSy58
	 onQENfaGCqj6l3PTH2k3nxQKhiWNEmb639mvAxYd1QoOUQEhGcrvzkQHEEyU5w2Cnk/oN
	 BG5MmSJcMwLwJfx1pvMrEHHo+DuYc0yjqwDYsBB2iTPxw1Fv1IR8ss0cF3gIBDloL+aFJ
	 7yrNd+BNH6tdaigyzm6XchbYCaEukMjAVpa7U07Jxunhj/297HWa8PaGxMBt+jzAHrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=h7gX5qGx;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A0F606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=h7gX5qGx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1798136901; x=1798396101;
	bh=EfKTbCTUKhP2+0Vmic7bhGLYmcBi7LXw34/PbuLJtj8=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=h7gX5qGxJ726kOOjLSXpHXa6XAfhBXzw2Rj176ZXoUA4mcONh8JYQHC7iaHbs3S7v
	 PydZUmSG9cHeBClj7jTZa/PtgxppOp3zc4vCOOz+WDYrcSAqKZG+lVmlIS8gIdcvUN
	 oGk8K/FTSxdC4sxDfZypToiB9biJCi8JPwpHGhxHgXsENuonHJ8DbOe+w6Liy4evcD
	 3SG5/GWXdoOH9+yxt37LeWPRz2Y0ei7pJYl63zVos5eAgYFORQC4oNZX9TG4+9NAyg
	 pue85QqtlrIC3AAElGd1mHFLv+2G9uGuadmwFJiXFpIfsfVnFwv9GK0vVZ11qLPYjI
	 kGYarT/M+HtpQ==
X-Pm-Submission-Id: 4jwHRl0YZ0z1DF7v
From: "Beat M. Liechti" <beat@softbase.tech>
Date: Thu, 24 Dec 2026 19:28:14 +0100
Subject: [PATCH v5 1/4] drm/msm/dpu: always reserve the DSPPs wired to the
 mixers of a CRTC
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dpu-no-resource-swap-v3-v5-1-986dfb46f037@softbase.tech>
References: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
In-Reply-To: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>, 
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>, 
 Tyler Baker <tyler.baker@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, "Beat M. Liechti" <beat@softbase.tech>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Every DSPP is hardwired to the output of one layer mixer. The DSPPs are
only reserved when CTM or GAMMA_LUT is set, and
_dpu_crtc_setup_cp_blocks() only programs reserved DSPPs. Nothing turns
off PCC and GC when a DSPP is released, so a CRTC without CTM and
GAMMA_LUT that gets a mixer whose DSPP was used before keeps applying
the old color correction, until the MDSS loses power or the DSPP is
programmed again.

This happens when a CRTC is disabled with color correction enabled and
its mixers are then used without it, while another CRTC keeps the MDSS
powered. If a CRTC drops CTM and GAMMA_LUT in a modeset, this is hidden
by mixers[].hw_dspp still pointing to the released DSPP, which the next
patch fixes.

Reserve the DSPP together with its mixer whenever the mixer has one, so
that every modeset programs it and disables PCC and GC if they are not
used. Mixers without a DSPP are still rejected if CTM or GAMMA_LUT is
set.

This also stops _dpu_rm_reserve_lms() from clearing the reservation of
DSPP_0, which may belong to another CRTC, when no DSPPs are requested.

Fixes: e47616df008b ("drm/msm/dpu: add support for color processing blocks in dpu driver")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/179812256487.2039800.15463528572196046351@oss.qualcomm.com
Assisted-by: LLM
Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
index 7e77d88f8..d905af876 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
@@ -301,7 +301,7 @@ static int _dpu_rm_reserve_cwb_mux_and_pingpongs(struct dpu_rm *rm,
  * @pp_idx: output parameter, index of pingpong block attached to the layer
  *      mixer in rm->pingpong_blks[].
  * @dspp_idx: output parameter, index of dspp block attached to the layer
- *      mixer in rm->dspp_blks[].
+ *      mixer in rm->dspp_blks[], or -1 if the mixer has none.
  * @topology:  selected topology for the display
  * Return: true if lm matches all requirements, false otherwise
  */
@@ -332,13 +332,11 @@ static bool _dpu_rm_check_lm_and_get_connected_blks(struct dpu_rm *rm,
 	}
 	*pp_idx = idx;
 
-	if (!topology->num_dspp)
-		return true;
-
+	/* The DSPP is wired to the mixer, so it always goes along with it */
 	idx = lm_cfg->dspp - DSPP_0;
 	if (idx < 0 || idx >= ARRAY_SIZE(rm->dspp_blks) || !rm->dspp_blks[idx]) {
-		DPU_ERROR("LM_%d, invalid DSPP_%d\n", lm_idx, idx);
-		return false;
+		*dspp_idx = -1;
+		return !topology->num_dspp;
 	}
 
 	if (reserved_by_other(global_state->dspp_to_crtc_id, idx, crtc_id)) {
@@ -358,7 +356,7 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
 {
 	int lm_idx[MAX_BLOCKS];
 	int pp_idx[MAX_BLOCKS];
-	int dspp_idx[MAX_BLOCKS] = {0};
+	int dspp_idx[MAX_BLOCKS];
 	int i, lm_count = 0;
 
 	if (!topology->num_lm) {
@@ -418,8 +416,8 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
 	for (i = 0; i < lm_count; i++) {
 		global_state->mixer_to_crtc_id[lm_idx[i]] = crtc_id;
 		global_state->pingpong_to_crtc_id[pp_idx[i]] = crtc_id;
-		global_state->dspp_to_crtc_id[dspp_idx[i]] =
-			topology->num_dspp ? crtc_id : 0;
+		if (dspp_idx[i] >= 0)
+			global_state->dspp_to_crtc_id[dspp_idx[i]] = crtc_id;
 
 		trace_dpu_rm_reserve_lms(lm_idx[i] + LM_0, crtc_id,
 					 pp_idx[i] + PINGPONG_0);

-- 
2.53.0

