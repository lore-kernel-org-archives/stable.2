Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310012;
	b=YtkyaZmI3Ot3kz8YwO2fIvzovcQ+4g86BPWgmVH8QquFqtbQ/Uxlt91zWy0FBAdIzfnF
	 /g9GO85xevWO25LA/rSxtdYhub5RWldFf1v5VqSLyejyg/Y3Ci6SspbL9qezxKJhV/H5s
	 qzeN9AZGel8Z0f9L5Y4nn618mRKZ99hJF+5lSJgTtdXo1uTLU8IPCF0l4R62wEsNabmfG
	 OH0HFQzVGhS53H+jn3NLrhJWMBtsOBZ4gtmJ+g5e8ZHC+7jX5q0xmHi3DDJ90ukpHJwa5
	 tXfZXTO7lwSDhHckOsXYWztwZR6pObOkKViin4Z+eG7jBhuAUXPjTMmSX5A4MbzzNgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310012;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lxmnwdqpbAgeagEdgGwfcAWs/6N9LpfctBszIHTmXtw=;
	b=5hqDR9MWwc4F5z4Er7QT6Z+K1BQpKMjqZnrcbAngrVlHh6Dpg2lcV0pl5B5MyejTHLiu
	 /0epC6pkiyBBchFQIdnO5YhIY6hVb9R56Fu45HMEJO5Q8Do1Edcu7pVVMWb/rh/ldAijB
	 /2hJl4pnHZr5mQc/YrMcly1C/hk13hcSM1e80E4sTfliW6ykjhh4kOPByJaXVhDham/2S
	 pd/Sj+TZnbl9hY8LoCyBhmYLezKfCuXqzNGgCGO2ORuy+B3ochYTXcbW+PO3YVISI8mbB
	 W37Cw77dUXMJNXlK6FBgzKG3oHhw5yfzUE9n21mxOdjOt9fg0XFQgQQb6rSRSSxJpeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="afU2J/gA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AAA606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 18:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afU2J/gA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310011;
	b=lANkHGnmbaDACQFlwvRsd1ReinhT+uy2VZwIiY6tNA+0Eu3YEotGJDhuIPf+TizwBpTo
	 nsv43BJfd68qm2DUgA2xhyLaaAm7L1175ULhPyz+flGKYnxvfHDJN1wLz92BpOe5jkT2j
	 q4UJV/4YLascbcr2kBWz3rITusVHgAOCRCdyJs7val0n7rFhPa4VrSueIlXCYfkEFsY6b
	 luMwz1IXDjXka68wyDOg6y/BcXfR14qCnQ50bmB2SRnvucW85wU6cPB6lnUfTMtGKiuyw
	 PNohrHLoWYUFgK1DA/TbwpDAECtTB34E4xrYjbd1Vb5S3AZew503q6coe2QUyMwfNQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310011;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lxmnwdqpbAgeagEdgGwfcAWs/6N9LpfctBszIHTmXtw=;
	b=0GdLHF4ehFpUb5lrURmymjgwN9D9jostV0iVVZqILh+JQem5XK5biAohkORt24q9P8xB
	 xHbhWbEwfCx6EeUNbODqyuI58NIjx0CjKDgUoVjrTP+dpEB/eW6ecIQk2VuhyxHBIyCC7
	 8vFXxWWQzyU6Ve3K6nkzgqGzEmQFaGqGHeZvrv35dhrnUI5PQit7mupWvwPph2LGNAquZ
	 5fYTcK/9QrSLLRW4hACPoFdjm9SQ0MWLJsQGfrr7qNIhDSD9nvrrrfNop2SEV7p8O49gf
	 470nm0oeKe97duAKjPUTUOvclhCbvJlh6zs3X+OuF6+vuGJUSqTZAAN89N+KRIXfjRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 596AF1F000D9;
	Sat, 26 Dec 2026 18:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310011;
	bh=lxmnwdqpbAgeagEdgGwfcAWs/6N9LpfctBszIHTmXtw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=afU2J/gASNuteh2Q6oE9kIJzyr3xnYsaEGudRQ86BS8AW5XMe4sS7qfS8/+H5VVCb
	 kpK2hZ+gy/Kt15+KhhqYyDoaRopzS3K4kHS+9dy0g9eFso8nePylUQdg7ROapYKG+N
	 Ps0WTRSzBA+1CcQPqN8hvHblGIbTg2n32B3Uuy5PN+XdeJK6s98s34LabgFOnbYDVX
	 gzTlJf6BKvH0U8/XwkQmnq3aJsgxDBgEMy2xGTKc2TnrSu/0AtJkmwU2OjjM8Zw0cl
	 Tu/IU0JMzrWqykWgczSWXC5a9A8t0ZS2AcVCiFiYdZ4FOS3ZLA5uT1XzXoSWsCv863
	 FKz4OB8BI0C3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C174957DEE;
	Sat, 26 Dec 2026 18:33:30 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:33:28 +0800
Subject: [PATCH v2] drm/msm: Reset per-ring cur_ctx_seqno on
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
Message-Id: <20261227-lumia-10-msm-gpu-ctx-seqno-v2-1-9f750dbd2fcc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHcIMGsC/42NQQ6CMBAAv2J6dk1bkqKe/IfhUNoF1lCKXSAYw
 t8F/IDHSSYzi2BMhCzup0UknIgpdhvo80m4xnY1AvmNhZbaKK1zaMdAFpSEwAHqfgQ3zMD47iJ
 keSWdyrT1FsUW6BNWNB/xZ/FjHssXumEv7kZDPMT0Oe6T2r2/RpMCBcZIZ7y8+luJjzpYai8uB
 lGs6/oFX2zwctYAAAA=
X-Change-ID: 20261227-lumia-10-msm-gpu-ctx-seqno-37f0c132adae
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310009; l=2293;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=W/fvjWkjJqO4dQUDqkQiz4Ukmg+ZTExBVUnBfPk1Ib8=;
 b=8ZRTdYbwMYJtS0k5E2EywqSnCfTVb7DscK+UlQSHQrXJrwRWsfuNQM2KJO0xHcr/gCUo8ZHt0
 sZdL+BHj7bdAsR2SZZkXdLyb1fLhSK4sBC7kLTZzO5pX7GenAupAc13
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
Changes in v2:
- Update Fixes tags to point to the commits that introduced runtime PM
  re-initialization and GPU recovery instead of later context-tracking
  refactorings.
- No code changes.
- Link to v1: https://patch.msgid.link/20261227-lumia-10-msm-gpu-ctx-seqno-v1-1-660c6d08d9be@gmail.com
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


