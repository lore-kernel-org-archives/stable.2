Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344147;
	b=1QZ4tmwkpev/m7QsUK1ka+15jt0HztWLLc2K0PrcvU/tlte/41PuUG+QORFoG2ur6z4y
	 5twlzfOT1HQof6MkODQ9gN3xYkWVhcVCOiHtU8aOQWzxls5QyfjMJkguNRr3LhkXUX72F
	 D9Ok7tJY8voAy1KaEK4BigiUm431z7xRejxEoyoxpc8MRBEXgZmdQYGY0rvEN+vvAefTn
	 GNV4hOZ4uN0vALgjMJj4IVgt76y4ukFaANh271qVwJ8lFEYy1MSRNnmM+F/ckU8bNGGOF
	 Ud3DUKCMpsDOUSQK7g8Xz8EYbwIO/9KnR4BiSDVkkl+T8nyIUbwmSFJlDCIyCzWOC2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344147;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rsp8CtCmB3sxSib0CTLx3jpjL5zlRLGL2mWV58LvN2k=;
	b=iBsa69CEhAmucqjYPAOHDrJOCH2nfUVl63lZRFJL3hNsB5066CyDJ3oTSsPhIqP6ruCN
	 C859HqpWk+X4dXu+0yzoSXg07U74F15dGnDKNrrk7+/SbR4m6r9H6yElqhmA88t8cuPJn
	 GsqDZYhxU0gU7afw7+1hlJedT+QC5eseD1C3DHPEsxEaZmO8sTQwz5uXtiCU5T1i4jK2w
	 Xar3jPBujz0p9u5Abn74mp6phG9vuZ5LBd80UXqk7qP+bovtsSeQVrOjQ+YSp4pI7B1zG
	 JS9ca4zWL2GQDLX9Qhk3llZOOX5TF9hD5sBhomJsFDWWkCJ/QY3Z0nUeNAjbj8jD5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+DWWSdb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72EF606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+DWWSdb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1AAD1F000C2;
	Fri,  4 Dec 2026 00:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344146;
	bh=rsp8CtCmB3sxSib0CTLx3jpjL5zlRLGL2mWV58LvN2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i+DWWSdb7l4ieVPD+s/wWOjbja4GgANWAfvAvDgGDchYSwPeN06ZxjyU1M/lq2bUK
	 VAkeqYuHONnG0ZMaQUKSZ4b35WxqlgzWE05BnsthXxDekkS7DuIJ/FkdKfY59M8RtS
	 MHtTQmNb2TWlhuJp6maeHqkD/YlqvS31WabU1kqaSIm6gHTftGl6ceeVfVjVKFRvpK
	 J+sbLvDHdohVH0TMheUkt3Iw1qABE/2NjS3dZzM8/U2vjirAga0S826qFbdjQt08JT
	 oiB2sf4iK4UiDWk03QwpZc+Rp+celhBMs0gnUQElf7U19z0MP44zpY0menghUeqX4E
	 faAR5ikfGidzQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Joe Finzel <joe@sudmix.de>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] drm/nouveau/gsp: only handle GSP interrupts routed to the host
Date: Thu,  3 Dec 2026 19:29:04 -0500
Message-ID: <20261204002849.1470310-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120247-debit-emergency-54eb@gregkh>
References: <2026120247-debit-emergency-54eb@gregkh>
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

From: Joe Finzel <joe@sudmix.de>

[ Upstream commit 54d3ff1b5ac08d0e28029b93a1719ddd9ff670a4 ]

The GSP's interrupt handler takes every pending interrupt the RISC-V
IRQMASK enables as its own, without looking at IRQDEST, which says
whether an interrupt goes to the host or to the GSP itself. One that
belongs to GSP-RM, pending when the host's handler runs for the message
queue, is reported as unknown, cleared and masked off with IRQMCLR,
taking it away from the firmware:

  nouveau 0000:01:00.0: gsp: intr 00040000

NVIDIA's driver reads the interrupts routed to the host as
IRQSTAT & IRQMASK & IRQDEST (kflcnRiscvReadIntrStatus_TU102() and
_GA102()). Do the same, with IRQDEST from NVIDIA's register headers
next to IRQMASK on each falcon.

Seen once in a few boots on an RTX 3070 Ti (GA104, GSP-RM 570.144),
before the login prompt. There IRQMASK reads 0x01049042 and IRQDEST
0x01000040: 0x00040000 is enabled but routed to the GSP.

Fixes: 830531e94712 ("drm/nouveau/gsp/r535: add interrupt handling")
Cc: stable@vger.kernel.org
Signed-off-by: Joe Finzel <joe@sudmix.de>
Reviewed-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
Link: https://patch.msgid.link/20261023-nouveau-gsp-irqdest-v1-1-5dd6131faa14@sudmix.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/nouveau/include/nvkm/engine/falcon.h | 1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga100.c      | 1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga102.c      | 1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/r535.c       | 4 +++-
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/tu102.c      | 1 +
 5 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/engine/falcon.h b/drivers/gpu/drm/nouveau/include/nvkm/engine/falcon.h
index 341f133dc38c2..eb8adaf07fe5b 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/engine/falcon.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/engine/falcon.h
@@ -63,6 +63,7 @@ struct nvkm_falcon_func {
 	int (*select)(struct nvkm_falcon *);
 	u32 addr2;
 	u32 riscv_irqmask;
+	u32 riscv_irqdest;
 	bool reset_pmc;
 	int (*reset_eng)(struct nvkm_falcon *);
 	int (*reset_prep)(struct nvkm_falcon *);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga100.c
index 223f68b532ef5..ff8167dcee844 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga100.c
@@ -27,6 +27,7 @@ ga100_gsp_flcn = {
 	.enable = gm200_flcn_enable,
 	.addr2 = 0x1000,
 	.riscv_irqmask = 0x2b4,
+	.riscv_irqdest = 0x2b8,
 	.reset_eng = gp102_flcn_reset_eng,
 	.reset_wait_mem_scrubbing = gm200_flcn_reset_wait_mem_scrubbing,
 	.bind_inst = gm200_flcn_bind_inst,
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga102.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga102.c
index 4c4b4168a266b..490aa9c179c34 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga102.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga102.c
@@ -140,6 +140,7 @@ ga102_gsp_flcn = {
 	.select = ga102_flcn_select,
 	.addr2 = 0x1000,
 	.riscv_irqmask = 0x528,
+	.riscv_irqdest = 0x52c,
 	.reset_eng = gp102_flcn_reset_eng,
 	.reset_prep = ga102_flcn_reset_prep,
 	.reset_wait_mem_scrubbing = ga102_flcn_reset_wait_mem_scrubbing,
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/r535.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/r535.c
index 5952f0abc070c..d400e4aede17a 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/r535.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/r535.c
@@ -838,7 +838,9 @@ r535_gsp_intr(struct nvkm_inth *inth)
 	u32 intr = nvkm_falcon_rd32(&gsp->falcon, 0x0008);
 	u32 inte = nvkm_falcon_rd32(&gsp->falcon, gsp->falcon.func->addr2 +
 						  gsp->falcon.func->riscv_irqmask);
-	u32 stat = intr & inte;
+	u32 dest = nvkm_falcon_rd32(&gsp->falcon, gsp->falcon.func->addr2 +
+						  gsp->falcon.func->riscv_irqdest);
+	u32 stat = intr & inte & dest;
 
 	if (!stat) {
 		nvkm_debug(subdev, "inte %08x %08x\n", intr, inte);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/tu102.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/tu102.c
index 59c5f2b9172ad..c4d522674e0b3 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/tu102.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/tu102.c
@@ -152,6 +152,7 @@ tu102_gsp_flcn = {
 	.enable = gm200_flcn_enable,
 	.addr2 = 0x1000,
 	.riscv_irqmask = 0x2b4,
+	.riscv_irqdest = 0x2b8,
 	.reset_eng = gp102_flcn_reset_eng,
 	.reset_wait_mem_scrubbing = gm200_flcn_reset_wait_mem_scrubbing,
 	.bind_inst = gm200_flcn_bind_inst,
-- 
2.53.0

