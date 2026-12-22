Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962405;
	b=xswj17/1xoo3A9+SFbvtLzMQ2pxmhKhiOxFwJ1yq8fTfv1FQvw+b9psOQp86pjD95QQv
	 uZSBZU30AIQJQsvgwR+Fqa7iugiHXZJ0CvAzV/Fp6qqgrxdShn6oT3Qcw76ycwAN1xpWf
	 3JDPhfLK2AC7OKvlmdKrTZOe2SvpGqLgBaQYRStKDsZ8MK/bdoP8CvkNSBp24+fcWk+Vg
	 L5OKRX1NVlaYLLn5Vzcn2O/r3iLjccjdVfzrnsl7HFiPU92AhnafxnvxOxxwiDpcDQ7+v
	 gnn0sme4aAxGGp+Ijr6BFVZwcW/AESjin5JN7U+FYwdaSo4RFb7GRSXViwdmQqazsBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VYprB4ACqoTRvCmPoK3n5fmGGN1RonxuwthhOXbnj1Y=;
	b=Yey5QZVTE+F7of4siqzsTRWPOPj+Pt9zm5b8+zyzLFqV7WDLQBYkTCFYZsBYtogmEoeP
	 00P04tVBxkiFZsqsGSt9GN5FYB0l+XGu45VNFdKPSlH6Fwy711Deo3HLagso/q1EABMxp
	 crojIjk9aZAWvvUAp9hnBylxDf/l4w6XNchkMnkkn+hlZSD1sr5KjQg1JU3iMv7OKG9S1
	 KC9vkvkyiGcTpjda/liYNdbj6onxFFts86jNGzpz3V4kEIe5q4HMDw2BpcuC4Q7/7aa8Q
	 rfqRmZgCIJ7UM4pGDMaArBp7VdjFTf8+6ent8ONP0m/y0/S92V/MGKc3DnE88/o+a7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2miXO+I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CA3606A333;
	Tue, 22 Dec 2026 18:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2miXO+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41E9E1F000DD;
	Tue, 22 Dec 2026 18:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962404;
	bh=VYprB4ACqoTRvCmPoK3n5fmGGN1RonxuwthhOXbnj1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g2miXO+IDE5XhUHw0t0UK9t7ZuBqc5vhZrxybFKRJJ3MVzuQAgvU4NaR+kIrBYX3J
	 2fSnKCO4Y1wsboPRkWDn+cRfrYjGXMoSioSRNcIBJyMnv47hZZCa8tYg7KJv0Zc7kV
	 iAYTkfFpqkOPzmKFd0cAmiQVFeOdGaX4s9n5QIFKHb2nxMZW7Cj8rvGYr/pSFenufb
	 8AuGUc0yRaC5uyT0BWGApAE1hmlS4/pGoi6GDgICZbczmyUpCteySZVQ/uBf+utg1e
	 0ZLr/prQoZnqCtAnG/zrOiJVl/c65BldKaFl9AdJYujYjBELM19JCnhfrHgTItFPSf
	 Yx6TMdJCKBErQ==
From: Sasha Levin <sashal@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	stable@vger.kernel.org,
	gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	abelvesa@kernel.org,
	peng.fan@nxp.com,
	Frank.Li@nxp.com,
	shengjiu.wang@nxp.com,
	sboyd@kernel.org,
	jbrunet@baylibre.com,
	dan.carpenter@linaro.org,
	johan@kernel.org,
	dakr@kernel.org,
	rafael@kernel.org,
	driver-core@lists.linux.dev,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH 6.12.y 0/4] clk: imx: imx8mp-audiomix: backport devm_auxiliary_device_create() to fix reset double free
Date: Tue, 22 Dec 2026 12:59:47 -0500
Message-ID: <2026-12-22-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
References: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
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

On Mon, Dec 21, 2026 at 01:30:52PM +0000, Guangshuo Li wrote:
> Backport devm_auxiliary_device_create() and convert clk-imx8mp-audiomix
> to use it on linux-6.12.y, as requested by Greg Kroah-Hartman [1] instead
> of carrying a one-off stable fix.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
