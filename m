Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796453487;
	b=NMaHNLUutiFUL9gtPgzlfxBbSUZvJfKQku0IVdWPab4UXYo6tqm1wNCRc4sL1q+lujGd
	 mYaXX+WPLJ/AlhwF/99rdYneKDZ+br312w/XjuIvxU3P368y3jlKCTcVJtByD8lZ54H2R
	 SQlHOIZQjgZG4AHcl7vpGL51W3UBFWgXOkKokYTbTl7jjqu4BNJcqtFlajj9wkGypvJ0f
	 /3TPDD5OjlF2R5oVNvsqc7e4Nr8ouwsL/zxVeBO+Oc4ePK8Fa9rzmRrPzscwlNUedLp5N
	 jGoyiE3+pqc8kOp2diNDvUPrqMPtoar6wwx12Tq3+CqOcKW1evBl5k4hWUHQg5oRw7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453487;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7XCr+AB8Wyt/T6nh/NfW64s7inyX1/OmGgJtK6XuKwA=;
	b=jAZAEi59f9YevFKyViO4sWOnpW4H8x78kFMu81dv8yTDlw4oCdnV36tqL4tw5LJomGPA
	 JoB2spOiGSC28FcVoMBhqxcT2kGteznPXTOU+CiYJTFIxIn1J3jKQaFfn6oT4Zbdmo1hr
	 QOi5CpiRngoLI4p3XQc19uT2WfHVCL3+OjqDvOfZY88Uykoe+U97WXsC/B0mNAwYBAPSv
	 msog80r89k6kYZ7hDslpTfcHuSdSIcn4Ug6jucfkFYQ3NlRWba4o5d2atCE3kAQUykaok
	 tjLVC663iJEVRxmAOcA9862rFawudGWqc5kxSWJBjQhQt7vc/G+mgwlFi09tNm2cX7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToAPlU+6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0813B606A33D;
	Sat,  5 Dec 2026 06:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToAPlU+6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796453486;
	b=K8VsX2WPvrz38mB1QcZtrJPpql4oXZVZwHiEcxa2ucdquA74z4YXvqHTKHT/cLa//e0h
	 4aE6A5aWH5G/6S7aJjLci1dAoknU1l2Ke8oaoqYUsB+L7E09/4DEJnAwPBuOoC7V1Z78m
	 XqiioLw9H1bZoiUspjgrQnjdh8GVMvhGtkP3tdfmYwbpd4IhoV25H4trG9IJf1Y3wH+5K
	 bKT6hYM5qe9mX5w4U0o3eBbAFnIKqa0ibBsrZ3FEslTVtEumCTKsy0LmL37fGYu6DBPUO
	 FanjHcRwaNA6lEV+r8+TjiBymw0sWCZEzK6HXLcTji4Y18vy+DBL4ASs4N2iK8fkouA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796453486;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7XCr+AB8Wyt/T6nh/NfW64s7inyX1/OmGgJtK6XuKwA=;
	b=mNvZbp6rE/sExCBtG9HNybn/UhCku1tgLcn32Wpoep9b5VM8JQMf+CISsPXWWWONIjer
	 UCTVnU6+90oU5N7gGbiWtZrHz2u3sxbxpwdOy56XcMktgoTrWVfXMslm0tVGpNknkrOni
	 JsSQBLePCcVR4UUL5sKfdXyo8lEwIARBcOT6Clzvchx2Kn/zf9RN7cV8XWAdhTUchV53x
	 X5batfXKx/rIiOMVaBFW/AdHzmTvy/8Onsp3Q5dmb463Ug3irJwIeBrfFdIGxQlIbO3mA
	 UXh+H3uR2/eW1wiFgwSE5TAYEVhFFTQK8kd09jiEVVf5hPLuy9jy6jROKdp5fxDW8Gg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDBE81F0092B;
	Sat,  5 Dec 2026 06:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796453486;
	bh=7XCr+AB8Wyt/T6nh/NfW64s7inyX1/OmGgJtK6XuKwA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ToAPlU+6gYO7xm61Fk3QFZe/PF2xCUDn02NE+y9PnTNEbZOOCwm5bEzYWR9M/kMPO
	 GV8AHhpC4fZjHVCFsdA6m1m8nlpClli3TBjB06IgZzDdUDImtfEbHwemMFpSpoab4C
	 UKg0zH0iHq8TvD7ZwXN2W1Wivavsa2qfoppfjpH1N+HsNCdzK3OSzNwVAaz6bU5zGx
	 Esjme+7txGDT66u3DsfHYiY1ufXynt84qO/crGJV/j3DkM1/0Xa+7iNH2lLN0hmVwd
	 Ftel06B8dVloN32tCkCGQ+w1d/pkEK+EbbT9mjVyh5aocGzh8j3vJGy3NEfVZU8R15
	 s3n99ZPPgBlHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 51BF7501DD;
	Sat,  5 Dec 2026 06:51:25 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 06:51:24 +0000
Subject: [PATCH v6 1/2] media: verisilicon: Don't report VDPU2 decoder
 errors as success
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
Message-Id: <20261205-vdpu2-errreset-v6-1-efd43e527e33@gmail.com>
References: <20261205-vdpu2-errreset-v6-0-efd43e527e33@gmail.com>
In-Reply-To: <20261205-vdpu2-errreset-v6-0-efd43e527e33@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796453484; l=1243;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=okAdGBzDDvsWDal+BkwV5SPJdb9yOgolroK8C/ZQV9g=;
 b=CQIxlZYoSh9QF8DiowJ+fZ5KlIcPIu4hXxMVv84XoTWE8zF+/uWbfTVstsu5tP5Mmer6bRVyP
 92vOIGoejp2CDygIBg5FA3cn2CEn2vaHriDbwpsSMde2hwDMx16uJVc
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The VDPU2 interrupt handler completes the job as done whenever the
decoder raised an interrupt. DEC_IRQ is set for every interrupt,
including timeouts, bus errors and stream errors, so failed decodes
are returned to userspace as valid frames.

Check the picture ready bit instead, as the G1 handler does.

Fixes: 879dee56a40c ("media: rockchip/vpu: Add MPEG2 decoding support to RK3399")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/rockchip_vpu_hw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
index 614d54e3a8ef..5784140f729f 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
@@ -392,7 +392,7 @@ static irqreturn_t rockchip_vpu2_vdpu_irq(int irq, void *dev_id)
 	u32 status;
 
 	status = vdpu_read(vpu, VDPU_REG_INTERRUPT);
-	state = (status & VDPU_REG_INTERRUPT_DEC_IRQ) ?
+	state = (status & VDPU_REG_INTERRUPT_DEC_RDY_INT) ?
 		VB2_BUF_STATE_DONE : VB2_BUF_STATE_ERROR;
 
 	vdpu_write(vpu, 0, VDPU_REG_INTERRUPT);

-- 
2.55.0


