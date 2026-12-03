Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796263590;
	b=LK4gktHS/nqmgy4UBmLuPgwf+L6JXAK3gTOc0nuap2K3y+TcfTP8pxyQQQd/wOqP9qC4
	 B8KCTJpUnLpRFgTXck2eTXCZdbBdvT/ZHoTci9cmLsuJfaiv9ERA2EZ+x4sXpW1+9Jq/P
	 f/rAhN8dqz6dE1EZqwdIgZ6CsMxSmB71/k1ZTt+HBpNAg+bkuA68ijR2hr5SfWXY0VB6A
	 pr6qsCPBHvaWmSG/TgRLW+4kiZfTQklFJz3qTwy5XoaHFTueQrPweg1pg+k44MXt0o8nO
	 6+LTbtdS0CE7HuvZFF4p3qTNPQ69s1v5iG3WaCwbjC7Ef07fXwns+VfJNj8y13zHM0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263590;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q47sBmO0kdt4rfYt0KHQ5JW1t4wwiuSBbx4k9cV/244=;
	b=fjxxyWEo0NtRcYJM63U2D5IMzoLYZDKuX0xjdtFz2JjecZ+FxhI7UKNgOqLxTrSP82Av
	 v3GGDuF/U0F0cbmOYRxP/A90MD5HAhVri4ffqPCM77tCPwJj9XcIt8hENJZXSTpPSS+zf
	 RIHEBbblekMY9aY6Xov5KWzetVpVnK6CVyJWcUPNu1T9+VrKsQJ38AKa9sVIaj0FIYppD
	 p6LwKzvKY+BcR4iq4T4NDWOAsw5jMhnNlkFLGjtKyD9zM+0PwMD9zgXa1+vt6N1lkmAfb
	 eXgTjNYftuvBR3jK4KiD45B8HGwFhIcKEb50s2/Fhp0odB/EbQ8RtsF2IgR/iTznzxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+3uQZ0w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C52D606A32C;
	Thu,  3 Dec 2026 02:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+3uQZ0w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796263590;
	b=A1unowseAj3U4Zv1cuMVSvfkNZWggodqCbvDc+k/4so+rB3tfDg/iU5hr91WKHBwDcb6
	 67AxJlitjjdQdh2q5tWm4UeSnMUpzFws+n9FjCsrQlscj63qSGNBoJXLVNl6q9nxZHyRd
	 VO3lEHzyLa4ZEZN6o97hwwr7KvpwIbYCZ9sUlXtBClgxPTeJBKrNyPLH3BRAYMvI0WykB
	 P5BZgDdt3jrpiyYGE3Xcx2KaTbSbIp5g9+t3C0dNP3VqB8F6eFreitZj1ebtTCfsLJRP8
	 uZJW2U+URn3Dau4P6AB3qbPihxUI6TC7+Jd25Z+ZswNSv8YmNNgIb6P1/pZ7UwnjQrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796263590;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q47sBmO0kdt4rfYt0KHQ5JW1t4wwiuSBbx4k9cV/244=;
	b=Io3BynKdlFbrLDpHlMi2Y+DeGZeYHpannl5qbYt/rYEL6iHluGUrMub8qDpsBrL9iKzr
	 Ok2TjTfinrBPXSARGwc0bJc6vwGuO8Qa64nXct0h53HCmDN6PiZp3mMTgWJ4bq4aREj40
	 ju0eDConct/NKmdigjk7hBifhYS+PNWHU3HKtGvfY44qW5VquVbtkfF4NEOQWByXLu30D
	 Bsc9qbLXbLg1pIr1VyAHBmsBjpdC0e1th0u+Lmq7qyG1ISRm0Jol17O/i2CM+3NfrIfXj
	 IzFqX43RaYEdJ478RHhr8wRifXOWPBdriM9l+XCbWW0AsLL6ku7QLnSULE39LpMf89Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A59731F00896;
	Thu,  3 Dec 2026 02:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263590;
	bh=q47sBmO0kdt4rfYt0KHQ5JW1t4wwiuSBbx4k9cV/244=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F+3uQZ0wuqYYJdQwsQaipf/Z0fTKK6pfZHfpA4FY7O1UsslejXGiBVmW7ytILpr2n
	 g3FsprXQ9LuVkCWKgU+GeSMCyZvv/S6enb6N0Ox//ZeBy/Yy4Wl4K+SjNlO+9ebkJ/
	 Z+Puc1QEh6kfVJ1phcSaY7B4gGfpAHBYHvXvkWpzOpXSeiJdCWL2oZS2MpboyNiq4y
	 D/5Q+lj1TLIeqj8GBU+qWOn0CMtdV2vPyX5mmvci1K3CqWT3HDzZl/1rTLqBDGL0OT
	 O7d9LbNE7M0545D40FXaAKOixjp6xYTRiyt9qieuQxM2AGHLck671vHQZ6cAALynR6
	 ulEsNdgJQxZMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 30B1B4F739;
	Thu,  3 Dec 2026 02:06:29 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Date: Thu, 03 Dec 2026 05:06:25 +0300
Subject: [PATCH 1/2] drm/amdgpu/gfx8: count both wave limit writes in the
 compute frame size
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
Message-Id: <20261203-gfx9-wave-limit-v1-1-8575fdbae19b@protonmail.com>
References: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com>
In-Reply-To: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Nirmoy Das <nirmoyd@nvidia.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796263587; l=3183;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=vw43gDGwU9z6dnceV2F1Yq3p/T62u+xijrlGJCxRpQ8=;
 b=htZhgCLfyu/LB747ii27uD12JT4BQptgHh5uh8D3l9UTBCshM7MYO+iFfcpUnjatshvoyi7Qb
 C/F21DZS1FVBVS0U8q3x0XmiLoMtws5Otb+Icp5b+lvsKwFQRLzA0zW
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com
Content-Transfer-Encoding: 8bit

From: Eren Özen <erenozen@protonmail.com>

On a high-priority compute ring, amdgpu_ib_schedule() calls
emit_wave_limit() twice per submission: before the IBs to limit the
waves of gfx and of the other compute pipes, and after them to restore
the defaults. On gfx8 each call writes SPI_WCL_PIPE_PERCENT_GFX and
three SPI_WCL_PIPE_PERCENT_CS registers, 4 * 5 = 20 dwords, but the
compute emit_frame_size counts only one call. emit_wave_limit() and its
single 5-dword count already existed when the commit in the Fixes: tag
started calling it twice per submission, and
commit f8bf64501873 ("drm/amdgpu: enable wave limit on non high prio cs
pipes") then added the three CS writes, also counted once.

The other terms of the gfx8 compute frame size match what is emitted at
most, so a high-priority submission that emits every optional packet
writes 20 dwords more than amdgpu_ring_alloc() reserved for it. From
reading the code, this only runs past the 256-dword aligned reservation
when a submission emits nearly every optional packet (VM flush with the
PASID mapping write, GDS switch, MEM_SYNC, user fence), most of its IBs
carry AMDGPU_IB_FLAG_RESET_GDS_MAX_WAVE_ID, which makes each of them 7
dwords instead of 4, and its IB count is just below a 256-dword boundary:
17 to 19, 54 to 56 or 90 to 92 IBs on a dGPU, and 19, 55, 56 or 92 on an
APU, which skips the HDP flush and invalidate. The submission still fits
in max_dw, so the effect is that amdgpu_ring_commit() reports "writing
more dwords to the ring than expected!".

Count both calls. The worst case becomes 139 + 125 * 7 = 1014 dwords,
1024 after alignment, which is exactly the max_dw of 1024 that
gfx_v8_0_compute_ring_init() passes, so the ring size does not change.

Not tested on gfx8 hardware. On a gfx9 APU, where the same two calls go
to gfx_v9_0_emit_wave_limit(), the dwords written by high-priority
submissions matched the code only with both calls included.

Fixes: 22e4f3152953 ("drm/amdgpu: enable gfx wave limiting for high priority compute jobs")
Cc: stable@vger.kernel.org # 6.5+
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c
index 82b5a2d77b0d..d0eaa9456231 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c
@@ -6832,8 +6832,8 @@ static const struct amdgpu_ring_funcs gfx_v8_0_ring_funcs_compute = {
 		VI_FLUSH_GPU_TLB_NUM_WREG * 5 + 7 + /* gfx_v8_0_ring_emit_vm_flush */
 		7 + 7 + 7 + /* gfx_v8_0_ring_emit_fence_compute x3 for user fence, vm fence */
 		7 + /* gfx_v8_0_emit_mem_sync_compute */
-		5 + /* gfx_v8_0_emit_wave_limit for updating mmSPI_WCL_PIPE_PERCENT_GFX register */
-		15, /* for updating 3 mmSPI_WCL_PIPE_PERCENT_CS registers */
+		2 * 5 + /* gfx_v8_0_emit_wave_limit x2: mmSPI_WCL_PIPE_PERCENT_GFX */
+		2 * 15, /* x2: 3 mmSPI_WCL_PIPE_PERCENT_CS registers */
 	.emit_ib_size =	7, /* gfx_v8_0_ring_emit_ib_compute */
 	.emit_ib = gfx_v8_0_ring_emit_ib_compute,
 	.emit_fence = gfx_v8_0_ring_emit_fence_compute,

-- 
2.56.1


