Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352990;
	b=vyYtI3Z/Ies8ILtWq8OXZ3C9qbov+ohV2+eEsTROxnh7I2ah+pfjJJHUYgAb00wY+Cyu
	 6K3JuGXJAdAQl2FD6ixFUXnrDpjQoJas9Vc+TaWkKsks8ChRor6ZMK+l9BHbzciMML0SZ
	 S8QYS+cEpWwuHgeVka+1gWXmgI7h4ff668rmpdOkYE4Dt37i96KppSYfbKkO/Ni+g/kP+
	 pxIzKJMS9S7p6eD60r5W44ZlJuBvubQSm6PhFVBuFRzTqArCAnXsEwgPiaX5Gd34XoZCL
	 6bBB3/7UX8xheD+d032T3pwwe1HUkoefFv73dA/WxLrtjbhEbFltXvmSE87h7res77A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vvZ7MNFTYccjWCO4CmgCMKBCuF8XcgztSnTXYSKbuIE=;
	b=J62rtvzGydAF/t33uTzCM0mCug9L08LtyQ2m54Sn4N7NPrkatsAfrEjkp8HlwmMyllkQ
	 f6elRN7oxdelUtvZi7FdkUddyNSK71KoacOBwiwq9aFEE/96Q5ViLObRYsv9ziBJwVrR1
	 pqnTB06yoHbxMbk5ib+sHZPBCzI0hADbndXUOiYkuE+yJM3a0O5uVEEZ771O5E/xTL613
	 K7aMWSiD2anThMQYlLozxC5mku04pV9e6pq/SubQEKqmEZnGBlMpFUIKSOMGYUnyD93Uk
	 0hl/qTwwXowsoaroDp3J3hgdBVHBcNdtlFBH9OJLmpo6qhDeRI7KPgIXYD5gR98nBKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKa4Kfgd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFB3606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKa4Kfgd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32ED61F000C2;
	Fri,  4 Dec 2026 02:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352989;
	bh=vvZ7MNFTYccjWCO4CmgCMKBCuF8XcgztSnTXYSKbuIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GKa4KfgdNh8/cpVS1jAQyDjlvPNluxBA35K8W6fzNduy9SakKRgIv1CmgQncTNSdl
	 UeygLQ45lTQD2KYuH2GIi3GLI3JHEBH+0YY//62nHEN3/XXqpXIjRjupAUX3bbIW1J
	 XjRdi/Psf3ivpIibgevejzhMTIUmDpeIuODEB3HLS8Iz2PQzdInU/MnmghA0Ga+hRH
	 wLExhzlacNEVmbaYt2T/FC/yltZWbI+/djjwMrK/AG8jDLauIeprgv6eT/VeAGP4vw
	 rEBOEiiF2LIbb1NUwpNV+c31MC2o/1VU8zhEV20+igiFQ4VGFk7P5oDxerlX42Kzz7
	 KZX3gn3uEbOgA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zack Rusin <zack.rusin@broadcom.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Ian Forbes <ian.forbes@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] drm/vmwgfx: validate backup buffer size in command buffer processing
Date: Thu,  3 Dec 2026 21:56:27 -0500
Message-ID: <20261204025543.2295465-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120256-envision-turret-e764@gregkh>
References: <2026120256-envision-turret-e764@gregkh>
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

From: Zack Rusin <zack.rusin@broadcom.com>

[ Upstream commit c1e6267b9dd3e04f9dc29e500414cc4fc237dec1 ]

vmw_cmd_res_switch_backup lets userspace bind an arbitrary MOB to a
resource without checking that the MOB is large enough for the resource's
guest_memory_size. The dirty-tracking bitmap is allocated based on the
MOB size, but later accessed using the (larger) surface size, causing an
out-of-bounds write in the bitmap that corrupts adjacent slab memory.

Add a check that backup_offset + res->guest_memory_size does not exceed
the buffer size before allowing the backup switch.

DX shaders and stream outputs never set guest_memory_size, and both were
allocated with kmalloc(), so the check would read uninitialized memory for
SVGA_3D_CMD_DX_BIND_SHADER and SVGA_3D_CMD_DX_BIND_STREAMOUTPUT and could
reject valid binds. Allocate both with kzalloc() so their
guest_memory_size is 0 and the check only bounds the offset.

Fixes: a97e21923b42 ("drm/vmwgfx: Hook up guest-backed surfaces")
Cc: stable@vger.kernel.org
Reported-by: Zero Day Initiative <zdi-disclosures@trendmicro.com> # ZDI-CAN-34068
Closes: https://lore.kernel.org/all/BYAPR01MB38301CFC012E873340F77E3D80662@BYAPR01MB3830.prod.exchangelabs.com/
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Reviewed-by: Ian Forbes <ian.forbes@broadcom.com>
Link: https://patch.msgid.link/20261027031533.2241918-1-zack.rusin@broadcom.com
[ sashal: Replaced kmalloc_obj()/kzalloc_obj() allocation helpers with kmalloc(sizeof(*x), GFP_KERNEL)/kzalloc(sizeof(*x), GFP_KERNEL) in the shader and streamoutput code. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c      | 8 ++++++++
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c       | 2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c | 2 +-
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
index b07c717cab247..a22dc74eb08c0 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
@@ -1811,6 +1811,7 @@ static int vmw_cmd_res_switch_backup(struct vmw_private *dev_priv,
 {
 	struct vmw_bo *vbo;
 	void *info;
+	u64 end;
 	int ret;
 
 	info = vmw_execbuf_info_from_res(sw_context, res);
@@ -1821,6 +1822,13 @@ static int vmw_cmd_res_switch_backup(struct vmw_private *dev_priv,
 	if (ret)
 		return ret;
 
+	if (check_add_overflow((u64)backup_offset,
+			       (u64)res->guest_memory_size, &end) ||
+	    end > vbo->tbo.base.size) {
+		VMW_DEBUG_USER("Backup buffer too small for resource.\n");
+		return -EINVAL;
+	}
+
 	vmw_validation_res_switch_backup(sw_context->ctx, info, vbo,
 					 backup_offset);
 	return 0;
diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_shader.c b/drivers/gpu/drm/vmwgfx/vmwgfx_shader.c
index bc89a137ab6d9..b53b8e43fa6de 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_shader.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_shader.c
@@ -597,7 +597,7 @@ int vmw_dx_shader_add(struct vmw_cmdbuf_res_manager *man,
 	if (!vmw_shader_id_ok(user_key, shader_type))
 		return -EINVAL;
 
-	shader = kmalloc(sizeof(*shader), GFP_KERNEL);
+	shader = kzalloc(sizeof(*shader), GFP_KERNEL);
 	if (!shader) {
 		return -ENOMEM;
 	}
diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c b/drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c
index edcc406590385..7a4bd668ff0d8 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c
@@ -284,7 +284,7 @@ int vmw_dx_streamoutput_add(struct vmw_cmdbuf_res_manager *man,
 	struct vmw_private *dev_priv = ctx->dev_priv;
 	int ret;
 
-	so = kmalloc(sizeof(*so), GFP_KERNEL);
+	so = kzalloc(sizeof(*so), GFP_KERNEL);
 	if (!so) {
 		return -ENOMEM;
 	}
-- 
2.53.0

