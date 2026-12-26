Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308655;
	b=URUhLNtRT5zRv3+Par34lAHuh2ysYG3OOvIFb4wMgMmAfZbYfIRSCU8/4Z/rIP3ejmK3
	 fVYI0fY0w8gP6a7eCQdawd6xpXdEgNt33fnFvf+8RafCyI+ci4nE5MtAOYXhlRNMiXtPq
	 RsvEzrLvSS3dpw0LXo++tRQOmJnmWLdU3xnzf9LxzzNzfm6naPbk/iRh7zxh4+YQ3Cz9s
	 cwgFm6wVZuPGykkZzFO75RY+heXlFSubdVstGs5lrwJ2tuq+jWM/fXyEb5QW4urGUm2XH
	 6tpoZelOdfgWzgi4aNpUVcHijzgj6lS1Q33AocNSdefrR4QK8yJuav6nPGHU6gSBKRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jATq3ADdrqb0dGHSr3MrAv+/b+NGMF5c/SEjGrd/+W0=;
	b=Udk4zhGDSMtux9gfzBRSZb8c47FPBH+GcsQfyWbewrFMbnGeeUwcseEYwT1JR1V5fTB0
	 Cfj1GfN1rXOhInvV/gs2pEmPAx1LOBmD9VPc1taNpfNpxJxh40YnhLvpSyeCAaeRp2+mE
	 GHaaiV/V76TDxvElSYwW6k/TE2dTTwlgioXRiKp0mZlLovexABJzlxy6kiRiMBqdmjqTx
	 FsOqRuZch0S/qUc2vf3YqffEoGbsA9h7R3uJvQiT7HnkQufRVATu6p5Nx1St7Cvc0yOaX
	 szWgT13OUxAGEIx3dGf9RdVA5rMVCwC/+mOB5uR1PmLu00RUUSRSK/0btaP6CrZFTFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdRlbXw1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE26E606A329;
	Sat, 26 Dec 2026 18:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdRlbXw1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308654;
	b=NdsZU5fAVbhGN8VzlluYIL17iugumK4UB9LPJwHRznktARN6pmJMvk9yDy3VdkO6sv12
	 FR4L0nPMN0FIdNI5g6cm4CeasI1PjQ4mSrTOIBae+3oHXFsMOgfAoQdaTax71wtbcC+6r
	 XnMcrp4AMTbXomOxaHlGGv/iRMpWZ7TSX9sRrTEm2RZ1SRIJFzVLrCGc3zY4NBPesdRWx
	 Kmkz9JRXebn9CZ/qRDIA/wvHmMoUjgunRE7kRgPvrVF8m+w447pbx4tQF/cJb1KpNOCGL
	 Cp85jHYy0ynZRDEG8DZYUx6hoqjhwY6/WrG0HzTyxR1F7QCql0H44gOiQx4nyam9I6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308654;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jATq3ADdrqb0dGHSr3MrAv+/b+NGMF5c/SEjGrd/+W0=;
	b=qkIikANtcxXUwq5IqR4+ZPD33fzKMNoalTgSjFrub4YwlBfq90BoAhA9Z/O+3McJC8Qp
	 4K2efEJ34lygQsdNUlh05axlge/8WZUk4PMoF9JQ6PDkzvbPHiXOEF+If65xgEyY3RBcq
	 fXSGnzDiM5CqRyd95AUGCUEt3fOz6JN/pZ7JkYrcljR9ikz6k5LlIEluw0COJjiBZG0kr
	 /stRgzlQHwbWS5lDdxSNtJnfMTEdgJTp5xJ9CQzwfCn9EqW/ie2zXI/LGbyIOSdEjhWll
	 /7zYpMWySnpgEXnbMKfccVEDphysbux3uFGuz7LAKOQ6v+8q3z+9F6hlrLTYUUhH/0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E7B61F000DA;
	Sat, 26 Dec 2026 18:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308654;
	bh=jATq3ADdrqb0dGHSr3MrAv+/b+NGMF5c/SEjGrd/+W0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gdRlbXw1Hn1Z4ihFjgU/nn8oMmxhpKaZeem8FdRpx9iDcSIliBvvOjG3jTxEboNSs
	 HEUIDav3FkLNQLKCxvRz3mfrXsozdYmXm2TV2XmmpVaCvmrWXzExmtgdVDxM6A1PeC
	 FxkNWkWKbIDh9hjb2A0N2lczTSFnUTVbyZImP8iViA1TlosR/miq9dwYwYqkS8Cl2x
	 wB/bD7o82TiN95K8Q/tc+j3r8Px+bJxTtd7FS3e6XKVddYLWSqcz6FHrg6rmdPArZH
	 JuwGtdiuSOv4+PwJ1FYDvUY0DwZ1Erm9oXPHHoZIZUOHOEYWHCazyU0qYhNaxLahIH
	 X8kBxUOQGsXGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D161057D9F;
	Sat, 26 Dec 2026 18:10:53 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:10:51 +0800
Subject: [PATCH] drm/msm: Reset per-ring cur_ctx_seqno on msm_gpu_hw_init()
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
Message-Id: <20261227-lumia-10-msm-gpu-ctx-seqno-v1-1-660c6d08d9be@gmail.com>
X-B4-Tracking: v=1; b=H4sIACoDMGsC/yXMwQqDMAwA0F+RnA20ESbsV8YOtUaNrNU1VgTx3
 9dtx3d5JygnYYV7dULiXVSWWGDrCvzk4sgofTGQoZslavGVgzi0BoMGHNeMfjtQ+R0XbNrBeNu
 Q6x1DCdbEgxy//PH8W3M3s9++I1zXB00RGyt+AAAA
X-Change-ID: 20261227-lumia-10-msm-gpu-ctx-seqno-37f0c132adae
To: Dmitry Baryshkov <lumag@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
 David Airlie <airlied@gmail.com>, Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, Konrad Dybcio <konradybcio@kernel.org>, 
 Marijn Suijten <marijn.suijten@somainline.org>, Sean Paul <sean@poorly.run>, 
 linux-arm-msm@vger.kernel.org, Jessica Zhang <jesszhan0024@gmail.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, linux-kernel@vger.kernel.org, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, freedreno@lists.freedesktop.org, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308652; l=1986;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=MATWRX5fON4mbcN2TEr2d5knATh2g5aNIh+BSJXvZMI=;
 b=DitOwps+DteidGzaiHAvUqWiQ+0vBzcKbVsJdPTOyU5iLxthExnIoXWprOYG7OlAvsTJaEeFP
 qtoSglIZ8W/DndRJ56XkmpCWLxuy7xqEvJvoTTOH+NGICZ9ojQzMW9K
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

Fixes: 1d054c9b8457 ("drm/msm: Drop priv->lastctx")
Fixes: 3241504ea261 ("drm/msm/a6xx: Track current_ctx_seqno per ring")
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
 drivers/gpu/drm/msm/msm_gpu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 1fa22d3d1..7a0690201 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -169,6 +169,10 @@ int msm_gpu_hw_init(struct msm_gpu *gpu)
 	disable_irq(gpu->irq);
 	ret = gpu->funcs->hw_init(gpu);
 	if (!ret) {
+		int i;
+
+		for (i = 0; i < gpu->nr_rings; i++)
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


