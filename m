Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063422;
	b=pce9b65D4Q7/GMmnLDqvd4IPouk8q5X+MAgdXWA7baJNVmqXcxm7YwPLyigr+nQy49Hv
	 mIlpO0AxF32DN29aeaI5eLClBJv7sVh1SzpmBA+FUpBNINOGg5IkAoHHCZj7P8Sl9+EVk
	 btrS9cajhi8h/URxtZ5PUIE2Dn6iVmux5uZLuAICwRlVvYDYDsVEAof0Gt3yJIKZbex3l
	 lU1wc2rSrsYVlSucGy/HDFShk5zRSOLcmsG5grtY0WvHmlGmrS6o/+A9ZJ99QMRnKbOtN
	 Thz2dzXmMxxvXMckYet8U3jXXVkhWAaUoTaMQ2JqhedFU5fDqtlYQtw/A095EbM9Ibw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063422;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4IxgUQ465QvRMc7wTtDBFeWoYo0JMrwOy1AqK4CsQy0=;
	b=Bi+D94tASfBMKk02KH+uDTbhcC9mFH6+BjS8IeXfQmszy6KaOieT2uLoViEOXEQZiIm6
	 n5qXr+9+Wa1KgGXEWcpyBlO264EbMI5JCivSVMqnjnhpfAWAodAUEfOV9du2QpeRXRQ5G
	 ZXnIEmDGku9SU9Ej75r2KCeQMwbZJRiyrZ7wb5nCHlFGNDK2nnDHudVgtyxMcw9TThF++
	 HaWvquI/SWggEmnkL9+3IxbWOQRo+heyUtbTcQV43AyYdERl60CAmtLiVXtDCo6nsCF+c
	 c4pyQ3l2cqHjQCZtdKT0KQ1HtV55onBjw8drt6N2gBbwtB34GWBtZ/qSIPnSMJ7zagA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kuch6DSc;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369F2606A31C;
	Mon, 30 Nov 2026 18:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369F2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kuch6DSc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063420;
	bh=dlkwUqgBi458ermBi0GrZ+WcVQRpmXxk/I1hGIPKUYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kuch6DScsDKggBcXfhKgT++3OLztiOFgStYD98lpJMfVcuvWDcOYhNN2lWZ3MXmaa
	 EsEkqJ3jpgd2JhzSx28SsF4gdztu5KQpxglW1dqWekcnnEgoSvtZbM3B837ShExul5
	 JxcTU0ZY6XNMQA0GEpsY+aV9Ly/umVii3Oy7fLFYBse2GaQFQ0uVwDtjeEcE8K6F2Z
	 XcPofLnL/JPp5iEPxkiyLKPu3jSk7lrnNyF4RNIEc+qHYyNtnQVY4DgQt0wukjgRP3
	 kz1cTStlEZBVOd1gbb35EgqQSLB1N2TbJG5prtP8RWqobwp2EpHkaNKZiw/zFzl48V
	 trj72lvLlC42g==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EC57217E07C5;
	Mon, 30 Nov 2026 19:30:17 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sebastian Fricke <sebastian.fricke@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Jeffy Chen <jeffy.chen@rock-chips.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Arun Iyengar <aiyengar1990@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/6] media: verisilicon: Fix MPEG-2 field pictures, 4K VP8 and the AV1 tile buffers
Date: Mon, 30 Nov 2026 13:29:24 -0500
Message-ID: <179606297704.348956.9345023149117291116.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112-hantro-codec-fixes-v2-0-f44424df585b@gmail.com>
References: <20261112-hantro-codec-fixes-v2-0-f44424df585b@gmail.com>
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


On Thu, 12 Nov 2026 08:54:54 +0000, Arun Iyengar wrote:
> Fixes for the Hantro decoders on Rockchip SoCs, found while running
> conformance streams and v4l2-compliance on the RK3588.
> 
> Patches 1 and 2 make field-coded MPEG-2 decode on the G1 and VPU2: the
> driver refused V4L2_BUF_FLAG_M2M_HOLD_CAPTURE_BUF for MPEG-2, so the
> second field of a frame could not land in the same CAPTURE buffer as the
> first one, and once it can, the second field was identified with
> top_field_first, which is always 0 in field pictures, so it predicted
> from the wrong field. None of the field-picture streams of the ISO/IEC
> 13818-4 main-profile suite decoded before; they decode now.
> 
> [...]

Applied, thanks!

[1/6] media: verisilicon: Support holding the CAPTURE buffer for MPEG-2
      commit: 19fb51bd28ef03d5d5b6b454ea31a1acd7198798
[2/6] media: verisilicon: Find the second MPEG-2 field without top_field_first
      commit: f52079d7fc874b2f3196e2782ded1d317af441da
[3/6] media: verisilicon: Don't offer VP8 above 1080p on the Rockchip VDPU2
      commit: fb493e19437862fa4785b3d608043ee33ead0acb
[4/6] media: verisilicon: Check every VPU981 AV1 tile column buffer before reusing them
      commit: 5bc5e79edcc44e41fc5789ce16693adeaaad8071
[5/6] media: verisilicon: Reject AV1 frames without tiles
      commit: ac8208eaddf3e8adb27149e84d2385c811a49079
[6/6] media: verisilicon: Reject AV1 frames larger than the CAPTURE format
      commit: 7930c2bd7f1365272d978e854a927afb43e9a47d

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
