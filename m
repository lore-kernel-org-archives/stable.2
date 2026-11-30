Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063477;
	b=JPbyAf+T04ga90uLYjnWZOqpuAYzsJ/bVclzkcle6cq+kd5oXaRog8Zf7fh96B+AOYt7
	 2zgu+xT60I40TtUG1bbfP2UQU8iOWqdk3nRRmLziKjycPAahNK2OQDcQljze0GUAMpOvF
	 dl5V/UyiK1z92tGDgkEjuN7hvcqbu0G+8Y/eBW61mu5uQQq4yu80w8ZxRKjUu48mA5s9o
	 UTF2VrjNzBbYknT+umN2V6VvbnS/TYy2trAP0yk+Qpv5EmmBxgG+l+4KTmK9Pfz6iOyi/
	 rk4iOVQWctuAR4iVIxr0iFU9hI2ZO24cQl5YpKbq3dTT8zYG2VPEB8kccR3ALfC056A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063477;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SKqG2gx7bDO2K4WqDAzZZzyzjDTRcdQ6i+pJFJIhYc8=;
	b=Y0vZRUHVtbVIiVR9HCdmaA8xdTfNE0IuDOV0tQAYY8B+usSVONGn06m3lRrp6O9JUqDo
	 7d22HGiseQkS6MXqZbYhHSA+hyLJs3DydnaYz1ZIEfC7hTS8khlhDHHUMGQNpeawCxb+s
	 3L/34fk2+j78bHHCeNCJOB64N7tcHCXFZ7G7exSVoiDzBgla6J9I7Qxd2oWDBQbwAzr1c
	 4VF+MWPMdX34JbrfE5B860BRGabgs3fk1Ubm9VABmC1LBbE4wgRE1VUhc3a+sSc/Jm/7n
	 rZdp1vqmyWhIHh7Ec+MrZyzaNw6utBH+wP8ouxfvoHcWPCc4R6jtQ+hAk/SGSEy8dog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=dZQ0SUVv;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498C2606A695;
	Mon, 30 Nov 2026 18:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498C2606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=dZQ0SUVv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063475;
	bh=Nc55gS3kQiHh3antpg9TDeD8fsSRObLWZVgclM7vUZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dZQ0SUVvZ6K+k9PasBgikuUA1qK5uPXOB1VTyO7esNih+3X4aAGoKwYQjt2I16HMx
	 Ss1qhQnl9d3JaiIHVJPlTMIHwfYWQfTX6W0F3VuDZf7CkTNHb96EevjeCIYMqHS90O
	 P5pP7/IuoZZu63clkb1lnRtulJUX0zRgp/agjg9/Clyyr2B+/GRZbybtdWUSkCWFFs
	 3cypIuBY2AHMtYsMmIbA+/eynICOn/80oheJj8QP8aXrRjY4U/YJyBYesWFuLPnisI
	 tR4pt7JhQwDwsnxGVOumBSUGIozeoveDHryC1cHbx0xOrZ9pwjqIYHBhoqY1lY8SHO
	 rI9/RnqGOcKIg==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CCF4117E005B;
	Mon, 30 Nov 2026 19:31:13 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sergei Khomenkov <shomenkow@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: verisilicon: postproc: fix the G1 input height extension
Date: Mon, 30 Nov 2026 13:29:48 -0500
Message-ID: <179606297690.348956.9161459718412800374.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104-b4-hantro-pp-v1-1-1d75e9b225f8@gmail.com>
References: <20261104-b4-hantro-pp-v1-1-1d75e9b225f8@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Wed, 04 Nov 2026 14:27:00 +0300, Sergei Khomenkov wrote:
> The G1 post-processor takes its input size in macroblocks: the low
> bits in swreg72, the high bits in swreg92 (bits 28:26 for bits 11:9
> of the width, bits 31:29 for bits 10:8 of the height). This is the
> VDPU1 layout in Rockchip's MPP library, whose JPEG decoder writes the
> height extension as ((height / 16) & 0x700) >> 8.
> 
> hantro_postproc_g1_enable() computes the width extension that way but
> writes the height extension as MB_HEIGHT(height >> 8), shifting lines
> instead of macroblocks. Every input of 256 to 4080 lines gets an
> extension of 1 instead of 0, so the post-processor is told it has 256
> more macroblock rows than it has: 286 instead of 30 for 480 lines,
> 301 instead of 45 for 720 and 324 instead of 68 for 1080. Inputs
> below 256 lines are not affected.
> 
> [...]

Applied, thanks!

[1/1] media: verisilicon: postproc: fix the G1 input height extension
      commit: 0fa3ee80b5e1081daf96ce5734d673ae03cd1e60

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
