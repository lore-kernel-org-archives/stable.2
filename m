Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352509;
	b=2kFswErvaqtSQZtVonhT3y6IF1MILbVc5VUghjZjRg82YTUNDXZijB/AlJMlYbTN+ILO
	 eEByhNZu+LL1rWf3Yq6dGlCo6viGT6vf/bfa5V0J/8EVThvcQ6ERWwEG+PWi9zc4Xc8T7
	 mWygyS6u7QDXqQTIdLxe5b2AgKBovbi5MuxMHe7O2UflGl0EXQaXwFBft372/KAZKn0KR
	 TJVexcz41wjqHzRMNABjErZPL4YjNjSfAKhkIvfAXbq6ZIaT/p4vKP/u8Vg5+HnGzzydW
	 u1pQZ4VYLm6Tu7ON1d1zipvP/P4T9Y5ek6nwiTnY2GQ1Bhf70T7Y41Llp88HgIu/a/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=s9GdOT1KGYx3X2NrITQXGtzG8D1AHxS0bXZXH7JrQXs=;
	b=iieOQ2Ri+ZJVXf2KNNTlFxg7ybKLoVPZ4HcDaIebNq8qvfswZ/3LneNnZNyRywmj8Fov
	 5KdcHljl/1LukVupUq0z2FZaYwBu3KaUGwZ/0FT/a9dCRRU4A5KL88E1fw007GiqiL7VR
	 Vkcp1HImrYRFdcq0iQ9WAOvvsov9qn5K05u2qCTu3ee5q2wrgZ0baVc4vKOH26V80hpKa
	 LrueDO1rRdsNqjp4lBOA4IRbuydBVDEmDM8nWtNzCQbcbOBhA72z4BGzBEWMoGIfTueik
	 NqFEQe4/7sT5Q3VrkrLJeLR6YgsXBAm0KPlwGeK5BOgjilaaXqmgx1dJGXyiWMwMqTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiO5atta;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9183606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiO5atta
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8981F000C2;
	Fri,  4 Dec 2026 02:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352508;
	bh=s9GdOT1KGYx3X2NrITQXGtzG8D1AHxS0bXZXH7JrQXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eiO5attag0FRgYDLv0Us/FsOO8S4ACm+OVVzRdA49l8PY6ujvtM+jCAHSxaeHW8rL
	 XA8Ad3FVderHrN/W3myXJYIjJexamgUoOs+FhQnbHoLrfMN38Foyh8MeSizXh26Dv2
	 3vjgepvJrn2zaQU7bdSf34nLjR+X8gzdW2JmLhgAftAD8u7k50VO2KGPabrfNgCjGb
	 LZtFlJCHO1AhN53HVs74s02Iol79tV0Hf1WrAFM3Mx9mbSToiGOTQNoMU90dgJ3Em3
	 OeHZqHuV4HezEvmM+fC1ZoB5EnbE9rLh+1aZLIBvWrnk+XTxuhb3lO76UvCy07B0Za
	 isrstAxw5y6aw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zack Rusin <zack.rusin@broadcom.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Ian Forbes <ian.forbes@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] drm/vmwgfx: validate backup buffer size in command buffer processing
Date: Thu,  3 Dec 2026 21:48:26 -0500
Message-ID: <20261204024741.2285811-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120255-copy-dayroom-addd@gregkh>
References: <2026120255-copy-dayroom-addd@gregkh>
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
[ sashal: Replaced kmalloc_obj/kzalloc_obj with kzalloc(sizeof(*x), GFP_KERNEL) in the DX shader and streamoutput allocations, since this tree lacks the *_obj helpers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c      | 8 ++++++++
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c       | 2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c | 2 +-
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
index 7b943e99061e6..435425f1adfa6 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
@@ -1794,6 +1794,7 @@ static int vmw_cmd_res_switch_backup(struct vmw_private *dev_priv,
 {
 	struct vmw_bo *vbo;
 	void *info;
+	u64 end;
 	int ret;
 
 	info = vmw_execbuf_info_from_res(sw_context, res);
@@ -1804,6 +1805,13 @@ static int vmw_cmd_res_switch_backup(struct vmw_private *dev_priv,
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

