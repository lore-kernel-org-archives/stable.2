Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561356;
	b=170Nd7RakEZ7swOkg6cFBzYoG/qD3Z7DzVnQsUMxWHv8kVijLCknSgNOy1MqAuez/kZK
	 7hdSkcc/66ASIvdxAEOTcNqHHlnxoDPK8ak7VdfjfnDUx+e5+5nKFcRC0135eCdRi4FbD
	 BCdKs6SMCqppjhPOH5ggpjOTwKdADbZ4sYDj/oXVVYHbGkN7hFszNyInFl69hEAP9wKkF
	 iE5yxTY6VVs+hkKjtFzgaKP3qw1PklARV6irov20/P8vD/lUr3Y3NNjyO5WA2Tr2LMBAS
	 D1MQdA6m/tEWFeUtxChmWZ9MZ2ZL9sX60quHzLb32VDK0ZjYLMVHwNTXFNAhTSfTlTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561356;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uYlXassIuaisxsj4+bx7m8sAPW1zgr24LsvJHGXrZ4I=;
	b=h0RlZbvDYMNx0crbF/o4PQPkWhEkDC1D/W78hUSFNA6bdps0x/51mDdiJ5WKIzUPDFnq
	 5va7QfHY/BbdyLLtI7f9EiBmkFqMlrEmFyfc1c7YnxaovtdowGC8VPV9eGTFFRugLyvMk
	 BGSPUMnBB8hkuJGdNXI7bKzd0d5hzMpMo+cXokZx65eb3Q1xQVzQd0+2sM/BWg/mOv45p
	 CtaFKCvHay7RXxik3fr5uKW81pWvneMC5Q7k5HDAKDn/lWMvg6bUtj8bGPPziciM2Mkrt
	 uD55gi6hnNB+ZEVHSL1r3bogbt5TllvdmO5siHw38wUDFIcBFUn65BIrMZxssZJyG0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUZWNbMK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D91E606A509;
	Tue, 29 Dec 2026 16:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUZWNbMK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561355;
	b=o1+aoScpGt/y+zGR9Ull+YqpJfhpbpy8/Gnp0qcrDWhafRu4E2RX0tIMmh2Da8NiYtGs
	 6bEW9w3GaE80TLegtPAzPIeNhbOvaKX1iAvOQOjcvkdYHvvuZ0nhglA3GIqspk492LZ55
	 nZ5BOI6JoSWajJ1T3/k4lhrH+072S4SDx2QNY/lnz8o0Hnx0DqVqdVw5O4vNY5bT+nvI9
	 O/azrVbswFX740nMMRmsczhuZPcFiMRPKKjk6OEkxLaVG2020SXVPgeq84mkpFR99wZGb
	 12h4sOb39PEOpmFPKUZJn2nuidmNfiJWv/4sD0GF2StXPi8dSdjAgnhSBu5j7PwSuoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561355;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uYlXassIuaisxsj4+bx7m8sAPW1zgr24LsvJHGXrZ4I=;
	b=MUTfYDBU3G7sMB7nbhcn5R1uUve6GLulzLvIlGEev81I8fgXtGsHVrhNhfj1OX3dVnwY
	 iCHQIiWQUuhn3g//ajN9KBWSgUl/h9prsizV7RQOhGLX7wyL5dqoAR4vNM/qcR9selYw2
	 CUNFykg/cEH3A6YcSPIp3VzsVC/QruLu3nAAqArvFfdV3yh8zmhjM7XIPHCYpxgHoXXXY
	 JVztp4oaIoVPVqc0xcjqobEu4SVn5jXzmYlrU+Qr4bS/n9hz1wgnJ9M/4gmLg1OE+PFxX
	 eMZf2+fzSirNsQ3rIbo0TkrIuIDI2wzRAR005W+DPIoY76u3z3DhUxfwzsQpw2TFUWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 462081F000E7;
	Tue, 29 Dec 2026 16:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561355;
	bh=uYlXassIuaisxsj4+bx7m8sAPW1zgr24LsvJHGXrZ4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=aUZWNbMKl9rV17c+COIgHuaI73TEFcSfB3vOsXTlu1fp2VkZXHuYoI3598IYp6USa
	 vgw5PQZvKXwzaYulA6e7rl0+jfZYmITApnKojNjUknUdjOmyoajkJdhOoP3axdNwy3
	 GL/4IhJGbBsgym2P82djfefN7E9URDawKEqjB69uk7syco3fEbszMLfpoTyu8iVInU
	 SeFMxxjyMh+lSzW1sUBBd05VDDjJEXGFz5BKrpwcO00PEToBaLm5jegtR6jsS23a7V
	 s7Wc23lH0rRP0/9mA2UJj7+PlVbv8s62mUrjaGrlQWzZ5TS/oCPVAqYRUGHRg6JWez
	 db/1dXahA++lw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4BBF58790;
	Tue, 29 Dec 2026 16:22:34 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jialin Yang <zeshimengxin71453@gmail.com>, stable@vger.kernel.org
Subject: [PATCH 1/2] drm/msm/dpu: convert CTM S31.32 sign-magnitude to
 Q3.15
Date: Wed, 30 Dec 2026 00:22:34 +0800
Message-Id: <20261229-dpu-ctm-pcc-fix-v1-1-87a29ea6a672@gmail.com>
In-Reply-To: <20261229-dpu-ctm-pcc-fix-v1-0-87a29ea6a672@gmail.com>
References: <20261229-dpu-ctm-pcc-fix-v1-0-87a29ea6a672@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798561353; l=2599;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=qC0aXwRN3u0HhXtr9rjZdBqYP8jYGQem0EMeQssmUwc=;
 b=o/2GmsCgzsQMeNrteYUkZUWxVL/YpfO2mzEHag8Ezpoti+eeVNK/IelIfQ2YdrlMqi6dxsL6E
 ZUb/GcxUHQ4B3DSKWW0nsca9vedNfKeao3dpPuZkn+EhtY97nKGHONT
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
Reply-To: zeshimengxin71453@gmail.com
Content-Transfer-Encoding: 7bit

From: Jialin Yang <zeshimengxin71453@gmail.com>

CONVERT_S3_15() stripped BIT_ULL(63) from struct drm_color_ctm entries
without negating negative values or clamping magnitudes that exceed the
18-bit signed Q3.15 range. Any negative off-diagonal color correction
coefficient was therefore programmed as a positive coefficient.

Use drm_color_ctm_s31_32_to_qm_n(val, 3, 15) masked to 18 bits instead,
so sign-magnitude S31.32 inputs are properly clamped and converted to
two's-complement Q3.15 values.

Fixes: 4259ff7ae509 ("drm/msm/dpu: add support for pcc color block in dpu driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -14,6 +14,7 @@
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
+#include <drm/drm_color_mgmt.h>
 #include <drm/drm_crtc.h>
 #include <drm/drm_flip_work.h>
 #include <drm/drm_framebuffer.h>
@@ -41,8 +42,10 @@
 /* timeout in ms waiting for frame done */
 #define DPU_CRTC_FRAME_DONE_TIMEOUT_MS	60
 
-#define	CONVERT_S3_15(val) \
-	(((((u64)val) & ~BIT_ULL(63)) >> 17) & GENMASK_ULL(17, 0))
+static u32 dpu_crtc_convert_s3_15(u64 val)
+{
+	return drm_color_ctm_s31_32_to_qm_n(val, 3, 15) & GENMASK(17, 0);
+}
 
 static struct dpu_kms *_dpu_crtc_get_kms(struct drm_crtc *crtc)
 {
@@ -802,17 +805,17 @@
 	if (!ctm)
 		return;
 
-	cfg->r.r = CONVERT_S3_15(ctm->matrix[0]);
-	cfg->g.r = CONVERT_S3_15(ctm->matrix[1]);
-	cfg->b.r = CONVERT_S3_15(ctm->matrix[2]);
-
-	cfg->r.g = CONVERT_S3_15(ctm->matrix[3]);
-	cfg->g.g = CONVERT_S3_15(ctm->matrix[4]);
-	cfg->b.g = CONVERT_S3_15(ctm->matrix[5]);
-
-	cfg->r.b = CONVERT_S3_15(ctm->matrix[6]);
-	cfg->g.b = CONVERT_S3_15(ctm->matrix[7]);
-	cfg->b.b = CONVERT_S3_15(ctm->matrix[8]);
+	cfg->r.r = dpu_crtc_convert_s3_15(ctm->matrix[0]);
+	cfg->g.r = dpu_crtc_convert_s3_15(ctm->matrix[1]);
+	cfg->b.r = dpu_crtc_convert_s3_15(ctm->matrix[2]);
+
+	cfg->r.g = dpu_crtc_convert_s3_15(ctm->matrix[3]);
+	cfg->g.g = dpu_crtc_convert_s3_15(ctm->matrix[4]);
+	cfg->b.g = dpu_crtc_convert_s3_15(ctm->matrix[5]);
+
+	cfg->r.b = dpu_crtc_convert_s3_15(ctm->matrix[6]);
+	cfg->g.b = dpu_crtc_convert_s3_15(ctm->matrix[7]);
+	cfg->b.b = dpu_crtc_convert_s3_15(ctm->matrix[8]);
 }
 
 static void _dpu_crtc_get_gc_lut(struct drm_crtc_state *state,


