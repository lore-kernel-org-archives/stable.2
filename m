Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063459;
	b=un6txK9Qzm1IBID13VYuoOUF8ZetfKFotoWlilFkR2TdJakbd86hU9+qmbLOFHtW9vCI
	 GSy60+ObzZMTKT8tcidCm8dVDoYUWuZFKMU5y1MKytbekhOsTpJuXV2c8exqt323m89Nx
	 PhHsRCaDRmbA+jxOumOgda5kkExg6m6kI2ZR8NmMUdCLFzB9ArMpRakjLOA29Aza84Nyl
	 2zxtGtUh7Uj/JNxzfR3peqrHS3Q/HnHrg11lbbDX877GNH5IbRan6P3sSspb78iiiB+pm
	 XWf4uS1vSM0sAXkN9jQf/I7T5jlEcnBX3hJGSXz24xdQGU/sPPAjy0RXxE9mRDKKmkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063459;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7YUuPbGCuWjybQp37MKnjnIv13l44HART9LV8PBThrI=;
	b=OwnlF4upNpeOLL5czZq18A4Un7MtEfryKwhZ7z3+NAIoMtdmOGCVPlN8Z9nejBp3zf3r
	 C4ssPqMcr/9yHFmxR5p+6KS7Hm/a85qtT6ZQTkcX9BDNA/8mFR0KOiA2NkIOc2IkCnJNT
	 ut6QwZc6WskcdLTZ/29gPf/LN2pXwtdi37waCyJjPtoMa/O3nohzfI/mW8lXfWopcmweo
	 lmXq4fdxcJka8r7CSx0ftolyiILDhCq2jcdXu5cTuAxKx7GTKlTPovvFQY7SdxlFF4dAR
	 KnVkioAKaDVA3j0Er+MaT0rhNpnvh+QVLLmnDH0jsU6Dsa9D7DaqctHbJwMR+5dRmDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HBjNxQ71;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE14606A68B;
	Mon, 30 Nov 2026 18:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE14606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HBjNxQ71
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063456;
	bh=DywVOL9i4HFGptbG6R0I81ajkI7ltAdWIq4qwwivuN0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HBjNxQ71e3rW4rVoOMhfiqR7gTXko7ofoPfQ1ai9b8U1JCQgiS+R61KQemVw97MgJ
	 fcw9n51Dob93bl3l3/+DnkbcylIcIyH4QjHeoJ05YTPZlWjGNqV71qtRqmmlzTh2Fs
	 OsTVulJAjAupOZvPtE3i0PBU49P5gtyJYOBPPzGzb0OZSMZDLjJbN/b4emNJ50uutT
	 dm5DbX7tOdbAdljAVqQOOBSOF0H8dhfx7BoC4O1dPsN7mkS61zAoTqnULo5x/IZIe0
	 lUVdTqhAVS4VqhA5ooj1DxEtoOboXDwdiPpZC9vgbRarsov3pC0BttM+U3EnmIirfA
	 r/lUxjl+IcVSg==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1660F17E1311;
	Mon, 30 Nov 2026 19:30:53 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	linux-media@vger.kernel.org,
	John O'Callaghan <johnocallaghan@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: meson: vdec: reset the VLD before H.264 decoding
Date: Mon, 30 Nov 2026 13:29:41 -0500
Message-ID: <179606297698.348956.8963401318959501867.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261024174436.1835068-1-johnocallaghan@gmail.com>
References: <20261024174436.1835068-1-johnocallaghan@gmail.com>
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


On Sat, 24 Oct 2026 18:44:36 +0100, John O'Callaghan wrote:
> The H.264 decoder outputs wrong luma until the second IDR picture of a
> stream. Chroma is correct. The top-left macroblocks of the first IDR
> picture hold garbage that is different on each run. Intra prediction
> spreads the error over the picture, and inter prediction carries it to
> the following pictures.
> 
> vdec_1_start() resets the VDEC1 blocks with DOS_SW_RESET0 before it
> powers on the VDEC memories with DOS_MEM_PD_VDEC. The VLD then starts
> in an undefined state. The vendor driver resets the VLD, IQIDCT and MC
> again in vh264_prot_init(), after the memories are on. This driver
> does not.
> 
> [...]

Applied, thanks!

[1/1] media: meson: vdec: reset the VLD before H.264 decoding
      commit: 5dd69896fe03765759439cc790874cd537385e1c

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
