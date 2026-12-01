Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138828;
	b=DTuDlnw5/Phv0CQDbiF0GZy/FC6ze4jz70eBVaDpA6X2rHe1VqkEtgACW+5+iUvw2kFo
	 dHHXFHtdOOfOW6N4MLF0W3zBCodTitsAAhsQ7At/ENIe6r0/4UR1siM2mDE4RAVXzyoa5
	 XZny+AG8seLd81IioVojPsn3vorwV0MmI6zDYQSQhifgyAKtZVW241+Oe0+b7woZBFniA
	 HRLSdkqnPMuTLAqUjxZvDa5xZYhUtE9mMnNDO1y4J4RGdsREpxvaEJyJXxGmCWanqwKFV
	 L2c/n2AumJii4MWSqRhuLmwT5bR7N51Bj2yxsp13A+9qZLLWUPIsqgWUxb/4NYbd7/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138828;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YjHoPPy2Ya1T0Jou1HzhOOXieyIz1Avqi8MB58HiOwQ=;
	b=a21xSMxxma+02meX+yeOky/K5AGIEt/utixxXICk7JAKqoISoe1n+cszAb6EL8/XYKgI
	 HLeJiR38FTscBWwAJ4/exlViac2s/jB8tLsa8dxfESB7Rux1sld80IeuoLoOuuff+oKph
	 iP0h1BkuEX183HQR1ekJrYJQ2ALAp1sAG/Kibhef6UUGUZ3x5DOMA0iOMUemCb9ufEpqF
	 0bc9J4qUS9ZyYossWzaNgXI7J7XOBV65udTDm1Lj7gbuCmwZvovuhdM/e1d0HtJRR/de4
	 27Sy8w0Izpuwdc3T/AMXhJvuzWEe+KsOD3gH7jRgC82qHynk6GCci90qQ2F/jwkmOtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlGGWe26;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7A0606A329;
	Tue,  1 Dec 2026 15:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlGGWe26
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796138828;
	b=BpYTrNcf2lLNzE3eA8Qkj6/QKUfHf2AYSeLxBLcAY1QyudybXv8oJHsqGTtqqSbIG1Pf
	 M+UMcXY+vxPRGrdFBUHbhqg8q/hmCEwdcrS1gbWp7OPQqfZunugP3uXgaRmVPCPa8IrPN
	 r9J97hwjLOm+jxau83j+opFf9YU637T5FnDxAWWAoRL2isguWESoVeVx4HqDM6QkTtfHo
	 azD+MuHdvR3qTLow7x+OP+gn/VrVMtYlI6T4FgqROnUm0WET9+7mv17ERXtecmK80KyHX
	 e9zHmWTvY9h6aPU02IRzWWbhjcds/U2tBNOgT5nQO8viXcVZxLefo+v/goR7yxlE3bA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138828;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YjHoPPy2Ya1T0Jou1HzhOOXieyIz1Avqi8MB58HiOwQ=;
	b=wlP34KiRphZYapZgQpQTWCA8eMNbJusOGncz9fa6J7PKEHzIjuAMjKhnqxHPmFCVzEup
	 JpDlZiqtwDuV0SDmZIERmHYs1OsyeuF0/6WMljtXFHDCLC67YCiGL16iWVD7mkuiNIcnT
	 HjQiExW/SpHuib2j51BkdKNq0n79G988h57g2yEBj8meaRl6rMG5jcLyY9YfLUecxPp7Z
	 zYIBlMwdc/IJ584uYEmlqE02TK77eWvn7aee4rE6zuwCjvdtDsJCop4TJt7gHjp9LhSGk
	 3oR165sEAJ49Xrsdq5sX7Z/Z0JWtFU65tDC3WTOWt/EYjOKncf70rpME3mD3Y9o8U7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D6451F00898;
	Tue,  1 Dec 2026 15:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138827;
	bh=YjHoPPy2Ya1T0Jou1HzhOOXieyIz1Avqi8MB58HiOwQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DlGGWe261i9GGmk69nwprkyQsxE9C78ytWr+284TiPdcJK8ObHiuOFHrJHT4EZQDO
	 1T8YKEUrPrVyYJXqVfWBwSiBswofoSA2ZMZBggsunka6XEI7TDMWfHZR1wGj16fdGE
	 8PBZ34npMkPmF1CDjgqi45Fp5byEb+qD32ykz3ZDoJOpZ3/F44L0zLUZRJxT9EdJgv
	 fQuj6Sqg+T2vnXTR6S63AVwZDpcuKXBMF0qjKsQgfFT4Vv0uMOexoW3eiBgk3bkdzY
	 2PqetMMVt8c9PyDxcZpgUG998xBWYQXLQ8W3By4DJF9ZcLHxnN7goOcSSYjTFha2OF
	 7WKixI8kVjMkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A74ED4EE5E;
	Tue,  1 Dec 2026 15:26:57 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 15:26:58 +0000
Subject: [PATCH 2/5] media: staging: cedrus: h264: reject a slice header
 larger than the slice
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
Message-Id: <20261201-b4-cedrus-bitreader-v1-2-678ded51faf1@gmail.com>
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
In-Reply-To: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796138816; l=963;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=T76nhLvJBZq9g8P1TbaUzzVZJrDUUzRLXIRhekpx50g=;
 b=3NcuFgycv+B/5Myd5Aj4wAD2buoFk3OcaRD0+pE53iZiPXXztafZxyD8MtK5xXLH0NMhVmWgI
 DGzeT0h5CfDBWB2tv/A/tAMarZQS4dgOMFnqhqgxHiPqw6qHqs602S1
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

header_bit_size comes from userspace and is not checked; skipping up to
2^31 bits takes seconds. Fail the job when it is larger than the slice.

Fixes: 61ad123318c2 ("media: cedrus: Fix decoding for some H264 videos")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h264.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
index c683f1261da7..5ff13fea9f55 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
@@ -384,6 +384,9 @@ static int cedrus_set_params(struct cedrus_ctx *ctx,
 	u32 reg;
 	int ret;
 
+	if (slice->header_bit_size > slice_bytes * 8)
+		return -EINVAL;
+
 	cedrus_write(dev, VE_H264_VLD_LEN, slice_bytes * 8);
 	cedrus_write(dev, VE_H264_VLD_OFFSET, 0);
 

-- 
2.55.0


