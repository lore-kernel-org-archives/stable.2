Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796473119;
	b=Uw2EcgztnLw0k3vZsgAWPEyV8xCs0YfXjP+jQUV0t4ZtkUXkjR9FFS7XPMCsJ4fBZdWO
	 KtxwBTnqXpZjrTd5iskTC75ouwYB7gWqwHC+OVSqHz2MXehkNE5PRZtUIFeF5YQjwyD8N
	 qnOUMEvgSJQfPNpdwJlkxtuuVBctTdE/No5dH1zzPUjpDS3sFRVKYT+5dh9GuBaRV5LKB
	 ovZ9+UJXmW6wN34D/VMfA/2pbVElzIjE4fqELi9s6szW/gXw6X1iSynQrvntG5dStPC+0
	 YJ0IXrFFAh5sQoZZmZDBC/TvJJBdvnX9g56gBebp/+5pg+zEvlJe2pj+KFfIJWg5FTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473119;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p9LH+3W0fXxAN2Y+2b0H6cznb0dMGmYx3yFn/6BhM6U=;
	b=iA63ZvLi4kVySdMq0jOghvJC++H54Q1JHfKATaC49Y8qy0i/mDheD6N4HrqyCoGgnfYV
	 cNdxvtrzeXQfQvTBh/oBMrSQ3Qd8udUFqQSdcv1Qky8KYZT3EtUM68Xo6zogXrQ43jS/n
	 Zza0DIJiHA/D8QOi7NrP8mAAK2Q6arSkBzoxySRAx0EDIsU1IwLccHZgUnKE21lPRZCi6
	 VWB6yCz0l4FT7U6Vvct/ZQOsO5mFfpHem7O0AXGcZFbeIDI1NHi/Pqobaa+0OissmtI5k
	 LGddQa3azNll4wSScrb2sz8dyTLnEZWkIhieYfURT82HPfUcOwNc4rG8gUPElQivrow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/FsnxKj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81C3606A699;
	Sat,  5 Dec 2026 12:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/FsnxKj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796473119;
	b=Yo0dw9/Q+yN07qICzdcfqk0h72y6h/mYH1gu3k5eGudyW+NpsgrbsK3FOWnTnzmGT00h
	 A8YXBjCatRa3f3e5xPKri7Zt90lRLBNe4Axrh5BJ6NUSGKUvYLv85e7r+oFDaiJiB/YxG
	 67AwTHHhyJnlcTqwyIWDiFl8eSlVR4y4zkNUNcnvQZKaK7I7iV2S0hOCLU47xqroMOY/6
	 Dnkp2fYWFw2BEwlApfB4QGJ5s0ImXBOCPiAKy8DgtcPC7Qjp0+jL2AM1qcP6Fq0rHsrx0
	 hflyPHKz+0HPyBDtKltt1qqoylv8yI6+GH42tkph0Rvz00oDLSUdQ9EVMl19gmYhiIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796473119;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p9LH+3W0fXxAN2Y+2b0H6cznb0dMGmYx3yFn/6BhM6U=;
	b=UJsGpqwmwTHtkkgjCh9bFLm9JDwtaE3cqKZjU4klhKvbmRuF7xYk6FBRLSvYrUgUV4cf
	 NKvMF3BwHtEN9sAYEUJJhX0S9sEkVooKYPjTHmw8tTbMqnq4dcWeRpNF2acNVM6VeXhko
	 By20JGZHFFu68/UmUYygJGC1p9s3z/uW7NfUZ3jZ6Mb8an5s/AQJqWeWK34rnicth8Uhy
	 2x8c+Jz6CuGtyUchWFka/w2/H/zzbQPBym26w65qpcxaaqEI6/CySLaadmCgWaBYh6g9Q
	 duoiVtJytFaUh8WRmN3p90kgPM/jGNKlawLzKbQ/S2LrWZh/4j3w+RuXDC+qzPqpCaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2DBF1F00A15;
	Sat,  5 Dec 2026 12:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473119;
	bh=p9LH+3W0fXxAN2Y+2b0H6cznb0dMGmYx3yFn/6BhM6U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=O/FsnxKjO30lf9xkZ9DGgmmFQHT5Zf50Rl2IwswdiTALdvNrMzb7FvixQMbCc0TRN
	 zIuxJkkY2xkxfcwneJNa3aFiE4QDZ6ySxfsNsDcT2nL6RD8P+03vNbhTEk+edR+6gY
	 /CNcrbDHJNHF8z7Bh76qzFdyK3eDVTzYsSO7NPSwRuopn38eAJGfH2TTlmeRyNW7Ry
	 dDPyxobj8kunsWP9eiBQpHXGtSJLeWm/sRgYSpGhUjsInQ9veqt+WTzcED8LgvvHty
	 Hvd+GUCGitK60B12RKbwA6LyYb/BjFRhBJ12K3xaBHHUcS526iB8w2X+5WzHv0oAKC
	 zr6JJAYsCdJ3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06F3550304;
	Sat,  5 Dec 2026 12:18:38 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 12:18:38 +0000
Subject: [PATCH] media: verisilicon: av1: Set the monochrome flag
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
Message-Id: <20261205-av1-mono-flag-v1-1-ed0773444996@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1wUhHqVYqLiU50ik1KoiKId
 2+qy7f4/4AkUSVBWxwQZdOkwWdQWUA/sR8FdcgGU5mG6FEhb4Sf4AO6mUccGlez4achK5CbbxS
 n+/V7dbfTat/SL/8JnOcPIrsDJnEAAAA=
X-Change-ID: 20261130-av1-mono-flag-d6f4a2a921be
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796473117; l=1823;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=wj/7MSvRbzYkJrdWXXBqtN55zELqMyGMhpXbxaybvD0=;
 b=L5pZRfq7gjkPdTr1vTwF/N2jIlTTzQQh/DOEDgh6goxEMFQhVavnOK5UNdEtO2oF/Q1/5wyDZ
 gbYNVOY3fE+AmE3OTBn0e/Cr4pKgFCB5berRb/cffAQ3NwebuRVCRm0
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The decoder's monochrome flag is always cleared, so a 4:0:0 stream is
parsed as 4:2:0 and decodes to garbage. Set it from the sequence header.

Fixes: 727a400686a2 ("media: verisilicon: Add Rockchip AV1 decoder")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi 5 (RK3588S) with fluster av1-1-b8-24-monochrome
and av1-1-b10-24-monochrome: luma is bit-exact (was wrong). The chroma
planes of NV12/P010 are not written; a GREY format follows separately.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.
---
 drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
index f143df99cdb5..6c8c3f7de2dc 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
@@ -1259,7 +1259,8 @@ static void rockchip_vpu981_av1_dec_set_parameters(struct hantro_ctx *ctx)
 		hantro_reg_write(vpu, &av1_force_interger_mv,
 				 !!(ctrls->frame->flags & V4L2_AV1_FRAME_FLAG_FORCE_INTEGER_MV));
 
-	hantro_reg_write(vpu, &av1_blackwhite_e, 0);
+	hantro_reg_write(vpu, &av1_blackwhite_e,
+			 !!(ctrls->sequence->flags & V4L2_AV1_SEQUENCE_FLAG_MONO_CHROME));
 	hantro_reg_write(vpu, &av1_delta_q_res_log, ctrls->frame->quantization.delta_q_res);
 	hantro_reg_write(vpu, &av1_delta_q_present,
 			 !!(ctrls->frame->quantization.flags

---
base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
change-id: 20261130-av1-mono-flag-d6f4a2a921be

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


