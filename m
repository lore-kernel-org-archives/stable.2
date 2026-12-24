Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136905;
	b=VtOuw5+zKuwFqm/Ga2+bv8p5DYrXSD+it/T/+DBTpYNpeZEHLzzfamU6xxsWSWpyFYv2
	 d9cVTNvddfp8aDvfi3Bjb1GH3mrSCVDI0dNo3r1J9aMcNpJZ2cfiepnTaD/k7EEfPCZx5
	 hvwZaNZcBuWp50U4YwMsjvdaLkGrjlkAWlkUaMrLuySkLNZ3zXfKyMi/qyGxP7k1FGn8A
	 YC3Vi4pXCfyQXtADn2dSHPaWb44ODoyTR8qaKRrGSetkpBmXUfOPwRIgwr1Wg94HLhJIh
	 BYiAYiaWZCpJ7UAn+jgVh3jQ7bhPuXWNdO7U4rGIZuoIGRCYHUwXQGchx1N5oeDPKFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136905;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mGmj/MOUMg3lwBmjTRjNbFNs5fbW1U1E/u2kCHyvFEk=;
	b=3M7vhCTB5Z40kOZUThmybFi20b/+aOMjR1XCtZ+DLMWHVYJbp7Uqy7R/9ARSRNcTJTTR
	 S6ArL9UdSoVnFHIA6VEoB5LTG73mdyep9SPd1xA7gupBDeXuihezT8MoohbLWom98o6s+
	 yj2gr8Qc/fj4xchaM8+B7gi3LhLzCdigFzyJ2EiK8YtkEQ5OpV1AoXnJ5rqIL1FSfZ+ZM
	 HaayZTkCQ3X/YmPHnV/3oXyzpka/X014HjDgOOS+I7p7n1mFgTB0lT1e6wPGUbAkD+iAp
	 hK4dKGFevKWxcqYovQsPN/SXvnwznOEyN1Au7yDZdwm9SwocO3mNy+I7mbPbmr+GSFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=aqOH84JS;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42435606A33B;
	Thu, 24 Dec 2026 18:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42435606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=aqOH84JS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1798136903; x=1798396103;
	bh=mGmj/MOUMg3lwBmjTRjNbFNs5fbW1U1E/u2kCHyvFEk=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=aqOH84JSTcsHV0Wm19kblp7a47GYkvF1U7Z6qTYypP7wNnE+agfQcamLSN/IvmQdj
	 ScAogonfdGHzPtjY1u6lbwFwpqnjQzLLQnXG7UBmvYYd1gtUWD9++ovP7wLUjdsYK+
	 0OrSprIueZGXy0CadVg6zOtrBrV0iD5vUkC95jLaGnCm8jsKBbjN+f6UdS6q0Td8NF
	 l7ZZ9cC8xBZ0LBvr7G9En14enhfqFlqacdlLFYauo1QKuJPjUsyXjqxr4k0Vi8bSu7
	 37Gt+Wj0emgwk3T41sd34UNjl1Aeq4FOcjCy6sIG1KKy9bjKmA8WlQTa441YmO4nI4
	 4mDrSEsNDNGqA==
X-Pm-Submission-Id: 4jwHRm2Wnrz1DDL5
From: "Beat M. Liechti" <beat@softbase.tech>
Date: Thu, 24 Dec 2026 19:28:15 +0100
Subject: [PATCH v5 2/4] drm/msm/dpu: clear stale mixer state when
 reassigning CRTC resources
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
Message-Id: <20261224-dpu-no-resource-swap-v3-v5-2-986dfb46f037@softbase.tech>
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

dpu_crtc_assign_resources() fills cstate->mixers[] with the blocks
reserved for the CRTC, but it never clears entries it does not fill.
As the CRTC state is duplicated with kmemdup(), a modeset that moves a
CRTC to mixers without DSPPs leaves mixers[i].hw_dspp pointing to the
released DSPPs, and a modeset that reduces the number of mixers leaves
stale entries behind num_mixers. Before the previous patch, dropping
both CTM and GAMMA_LUT in a modeset was enough to release the DSPPs.

_dpu_crtc_setup_cp_blocks() then keeps programming and flushing these
DSPPs on later modesets and color management changes, although they
may be reserved by another CRTC by then.

The code this was moved from cleared the array first and set hw_dspp
to NULL for mixers without a DSPP. Restore that by clearing the mixers
before filling them with the newly reserved blocks.

Fixes: 17666e764f38 ("drm/msm/dpu: fill CRTC resources in dpu_crtc.c")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 42d0a529b..0860f7bd8 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1461,6 +1461,7 @@ static int dpu_crtc_assign_resources(struct drm_crtc *crtc,
 		return ret;
 
 	cstate = to_dpu_crtc_state(crtc_state);
+	memset(cstate->mixers, 0, sizeof(cstate->mixers));
 
 	num_ctl = dpu_rm_get_assigned_resources(&dpu_kms->rm, global_state,
 						crtc_state->crtc,

-- 
2.53.0

