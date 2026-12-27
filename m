Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798351329;
	b=QJTSPHYa0/ubGeByiHpWXOXKmaTuJVQWFP/M9XrzfkTJKMkjzxkffSioCKCY5zVXPi+i
	 9xNek/pJLSwXv0/Wz6Bpmt3dJ0hOVjIaD7HZJ8R1d7pe4K0eDToapbmYSRla2Z/Kloxeg
	 TuO3XQVFfLJd2e4dEehP49UYyBP34GiKI8rr5uu2DcIvn98qVcLWJb8evPnMerkXWLt8h
	 Pai+zIrhmVjWgRFAoKPA/mxMskLXxX0gNbbty+BBA3eCEr4C4etxuT/LAZmYS9TEi515B
	 wmGFgKsO8Ae5kd6f7In1iEXPDjdcLjAnngnu9ukDwvYSuDZ2UdL5dVMIzC4fioTNTKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351329;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RMwZZldCViuQJ51XjZXV+yo2wFG4mdGJgxwxIh0pVgo=;
	b=2d6nOrXCwzPvA4Sr7Gf6S3yrbbP76yiKlhf4RocidrraIr3y8erZrMHVMBEZ5sbVLHOa
	 vYUTwiVl9XbG28kBogAyhve0SEcvddl4B2abuSrMCj3+qFa1eP5P1q50fck7u9vWRsqHt
	 p7gX+xEcSTa3EpLGZwm40OwXD/TCP4paSRE+OxXoAvXu+DqDgVREHbmVhHD0PMW83bQvp
	 KsvINrCw5PfiQe0JQCi4LUVfT/RLLuaiKfeNJaLRp8p3Aj+P2reP9bCUvY4/+HAUqYIIE
	 tKlpk6k7+F6VXaccfUMlWf080JgmCoGs0AlSmNO27E7eM2qJkpOctFe1oPxnWSD3L1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpSsHt3C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EB6606A31A;
	Sun, 27 Dec 2026 06:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpSsHt3C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798351328;
	b=emHjB7zhUcfvYoXKD6VeqFaFy1VgXxNo1zwLZvenS00JIilCgiiXxe4MN0gJUlOOI5Wi
	 pp6SUt8FN2i6IhJNVSkECSURUYKWCmuSVRZjT6quuJYS7S7GiuoWIE8WHVDFflPw0ykBD
	 jSXkCx3jACjIXWQP4kXXOv4MLHBrT8EDL76NHtHW+ht/7sud5K+h2xVssKFMbmK0gPKsu
	 pPOiRjBDAizbPwp+JZfioSWMFgzGvjQho5TJuSwyllABpWMDqAOfHdYWU4AoNxMkDKu8b
	 l8jK+ZUxfwuXH8BY7MZvhcXRVY0uHgK4eyUj4+erO0zY2JMCFBWJzs2Q13/M0wkURkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798351328;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RMwZZldCViuQJ51XjZXV+yo2wFG4mdGJgxwxIh0pVgo=;
	b=bv4lh7DozSSZvHXl10B+7w7Y0+e61dJxebwY80pfMxooss+HHc+2Ie/0guWGcTqbpCaZ
	 pGLj76iQfb7hmXSkMA7mza/juJxHO1UP9nb85lyQ0pxhcLR6SDTWV+KpV6bc5LIlEPvP1
	 DIGc4QjIT/Xzu1rLU6QqPuP9GxZ6fwFT94xgaxu+mVhAeTigUtAZn2FSyM/Z4rePJ6rZc
	 vkGH7mNm9/LYAihvrOx7G40ydBHabhJf8uYNIv5Y/YowKJBcxR5HR4XGkfz1xy4v2Lhrl
	 bZCLEWGRCkukDW2rh9GKG0HD+lY5v7rvVO4/EEidWX3FoOOItwNPRg/qVNjtfKA+WVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 38FA21F000D9;
	Sun, 27 Dec 2026 06:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798351328;
	bh=RMwZZldCViuQJ51XjZXV+yo2wFG4mdGJgxwxIh0pVgo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dpSsHt3ClD9RxVL5HjJ5zwX8bunik0MdQaBGc/F0SgoMIF+hrGNOa2G+NrxCMfOEU
	 V3+5MmQlPzoyQuYTLHhxbJW3IcH3dES2sP+hUMWt0RM1IF5aikn73Sd/VcIhG4KjmL
	 a8T6jor3YPikz3DVGDagofKtlQzfAJogCnm3KSvfxffLOTZ7aZyIjmOaL4eXbUbrBS
	 nrELoGAMAsM+Ej3UvL+FikdrWTQuXZEusRWup1FeJusK8cYRzweOkxyPUevWRyGqNS
	 Xuohz7GjeCT13eoVcHHYtxT2w+qtEugmuhcmN9zEW8b+3J85cHO+/g5JQhPUKHlvyZ
	 AD2XBoC+LQBpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB1C257FAF;
	Sun, 27 Dec 2026 06:02:07 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 14:01:59 +0800
Subject: [PATCH v3] drm/msm: Reset per-ring cur_ctx_seqno on
 msm_gpu_hw_init()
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
Message-Id: <20261227-lumia-10-msm-gpu-ctx-seqno-v3-1-7a41e9d4ad6e@gmail.com>
X-B4-Tracking: v=1; b=H4sIANapMGsC/43NQQ6CMBCF4auQrh3TlgjiynsYF6WdwhhKkQLBE
 O5uwY1Lln/y8r2FBewJA7slC+txokC+jZGeEqZr1VYIZGIzyWUmpMyhGR0pEBxccFB1I+hhhoD
 v1kOaW65FKpVRyCLQ9Whp3vHH89dhLF+oh03cFjWFwfef/X0S2+7Q0SRAQJZxnRl+NUWJ98opa
 s7aO7YdTfI4JSNV2PzCTWmk1fqfWtf1C5sdQAghAQAA
X-Change-ID: 20261227-lumia-10-msm-gpu-ctx-seqno-37f0c132adae
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, freedreno@lists.freedesktop.org, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798351320; l=2575;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=jyhoC5/SYW00zlvpUXRIBoeDu5cVo5EUNOdA1w0vDp8=;
 b=Ff0zTY4Dn0KFbAVnoWy6YswjOD9SSwK4hL2vtDLKlXZJC4rw6EAOBEIA8n+BrLzDoRL/5Lwfb
 R2yltkMR9paCLIYgvRuqSj48Gtj/seVbRqjuDUhuCi7ksV3vdoJ5bNL
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

a2xx, a3xx, a4xx, and a5xx submit paths skip
MSM_SUBMIT_CMD_CTX_RESTORE_BUF when ring->cur_ctx_seqno matches
submit->queue->ctx->seqno. While a6xx_gpu resets
gpu->rb[i]->cur_ctx_seqno = 0 inside its hw_init(), a2xx through a5xx
do not. After runtime suspend/resume or GPU recovery triggers
msm_gpu_hw_init(), hardware state is reset, yet the first submit from
the previously active context skips its context restore buffer.

Reset cur_ctx_seqno to 0 for all rings in msm_gpu_hw_init() once
gpu->funcs->hw_init() succeeds so every Adreno generation restores
context state on the next submit.

Tested on Nokia Lumia 1020 (MSM8960v3 / Adreno 225) with runtime
autosuspend enabled.

Fixes: eeb754746b14 ("drm/msm/gpu: use pm-runtime")
Fixes: bd6f82d82894 ("drm/msm: add basic hangcheck/recovery mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with auditing
MSM_SUBMIT_CMD_CTX_RESTORE_BUF skipping across runtime suspend/resume
on Adreno 225 and drafting this patch; verified on real MSM8960 /
Adreno 225 hardware (Nokia Lumia 1020 RM-875) running Linux 6.12 and
rebased onto linux-next (next-20261221).
---
Changes in v3:
- Declare the loop counter inside the for statement (Rob Clark).
- Resend with full dri-devel, freedreno, and linux-arm-msm CC list
  (accidentally dropped due to terminal line wrap in v2).
- Link to v2: https://patch.msgid.link/20261227-lumia-10-msm-gpu-ctx-seqno-v2-1-9f750dbd2fcc@gmail.com

Changes in v2:
- Update Fixes tags to point to the commits that introduced runtime PM
  re-initialization and GPU recovery instead of later context-tracking
  refactorings.
- Link to v1: https://patch.msgid.link/20261227-lumia-10-msm-gpu-ctx-seqno-v1-1-660c6d08d9be@gmail.com
---
 drivers/gpu/drm/msm/msm_gpu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 1fa22d3d1..e5e01e016 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -169,6 +169,8 @@ int msm_gpu_hw_init(struct msm_gpu *gpu)
 	disable_irq(gpu->irq);
 	ret = gpu->funcs->hw_init(gpu);
 	if (!ret) {
+		for (int i = 0; i < gpu->nr_rings; i++)
+			gpu->rb[i]->cur_ctx_seqno = 0;
 		msm_perfcntr_resume(gpu);
 		gpu->needs_hw_init = false;
 	}

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-10-msm-gpu-ctx-seqno-37f0c132adae

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


