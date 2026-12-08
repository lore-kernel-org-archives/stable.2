Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749307;
	b=GgN78jdr3pz0ykUOLd5oyGmAlKjO/h2a3UcAAh/xILak60rGpDOhrp90hk6Ea3fHi+Hm
	 roQpgWXf0lJbjah1NAMLkaym8nXsJa0IyFQQgcmdqQo9yY3x4beR8rGNEvDzPRjLkCWav
	 lm5mvtdjaG4+6jAzq5u6Yx7gT/bQMC+G6gAZmChOyGt5KAAvQx5HRUQ7h4JBI5lZIHtZ5
	 9HBRA9EC/XNraQoerMPRgVua5YLfMxyLP0tUbBxu/+xP1L3iPnkihh7jOS1PQMynsfnON
	 OgfJDFN69IZHKiQLycycI9uPxgelxhGeS1yrlg5JrAUdlSl3sXi4WJRJKKKxF/jioFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ju/hY1csamKtgoaapyoG2yNORvpvQVE+ZLSuchXpfNo=;
	b=w7H8xS8v3remz999038DcKtOtWIMDC2rlxRSeVSRrlrVtDCynt0lokgKSWNqP/2TaN0V
	 CUKm7bf7+0qbB1iCMG/U2COrsiU+VpoQ2ZRyppzJUsYVPSYMmOmj2+WDS+2IzNMMcCgSz
	 /8U3IwuLK2qC8DPJutpFyCoxftv9Lo5eLV4xmwZh6uLvZ8+cSAYoxgJlUc4XqghAF7W1p
	 jVUYFRNqus6RK2nx+LjPiYVnyF6tmHKMel287fc21z4Fvtw3jJm/yOEzC/RpIRm8ww0uK
	 XBfbzOy4l27VnoXVS/rmkIApxGkF92m42uWHY/pg7lwr1YXdWAtAxlZAgKKcrzEbv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpyl+JDp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC7A606A32F;
	Tue,  8 Dec 2026 17:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpyl+JDp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38D591F00A15;
	Tue,  8 Dec 2026 17:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749307;
	bh=ju/hY1csamKtgoaapyoG2yNORvpvQVE+ZLSuchXpfNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bpyl+JDp416YFLbLbUxO5RWuvBo4RMbXFvgBQb+8GIUM/40TREKIkZ0YIa36qZGT1
	 HpcHc5k0yB4/2txDya4Xzwb7jjgVHHHjRS7DECqehb3qcXqzx8wVXpaLMWp4L3wobw
	 VaSLYuJ+wEoMBjgRCokOBMEr6agbSi/Ig3jDnkZCffTu2NEeaCheB0p3pPIu83RAjr
	 XsL549WSUaVshxT9eUmiE9Pk23hrB4hGOQ9LUE8206rqJ1SE6EYgKGkzXh5x0iqM8D
	 xF3NkyZhZ19WZAhC9j2VjxPFZPJ6ewPqE7YI0usYAFTDRLtk/vZhSrEUTnVuWSMUKk
	 EgWmjJCFuV2gg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	abelvesa@kernel.org,
	peng.fan@nxp.com,
	shengjiu.wang@nxp.com,
	mturquette@baylibre.com,
	sboyd@kernel.org,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH 6.12.y 6.18.y] clk: imx: audiomix: Prevent a double free on reset device add failure
Date: Tue,  8 Dec 2026 12:01:18 -0500
Message-ID: <2026-12-08-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208084118.2613916-1-liguangshuo@mail.sdu.edu.cn>
References: <20261208084118.2613916-1-liguangshuo@mail.sdu.edu.cn>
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

> [ Upstream commit 9d97a2fe48ae77976baff441edd5b30ea4e179c0 ]

This is a one-line stable-only fix, but 9d97a2fe48ae ("clk: imx:
imx8mp-audiomix: use devm_auxiliary_device_create() to simple code") is a
different and larger change that only removes the bug in passing, so with this
tag 6.18 and 6.12 would read as having a commit they don't have.

Could you resend it as a stable-only fix without that tag, saying why
the upstream commit isn't backported, and get a maintainer ack?

-- 
Thanks,
Sasha
