Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366941;
	b=uHDtxpbkm8Km0OtAg2S1kU9ML5QB/9NXD2v0hSOp+hBMjvIad29b59qw8Vao/Gp9QFod
	 SUSOJU4mcBTyQrNfVhZ56w8Y9CyR1/DYiGge7WhTjQgsm6WCJMGAsa6FjiFQreaH6xFVZ
	 Kw9iPvuEd2Qd9vth61IFh7f4KrEu/juZZ+DG/o/LTyaUevjdtRI0y6dyuARKX2YjkkjwR
	 qRJpOMnG2uFEKrqE2InHJd6JxdJR3ouy9NHHvuUnYPDgZ+2vDh8o09XXrPL+f+/DQstSu
	 qZwBpQBTEEFu3Xrep2GndiaNsta+nJG6nwHdK78qv0i5p/7sGSD3+8KFc2gP9DEa08w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lv9L/r4gHDvhm7Dn8VEn17uVaJB//bDqeZk4lSHmQXk=;
	b=kWjqNSTRAB/0zu150fe4zRiZauX3dv+LDJvDRzEg86m9/BrIcGfMTJ6a9hmqmG+0f9oV
	 +vUNNOkdyoxQG56QmaBHW50VhJxYynsXpJs8Ev4It9voh4xEVLhWQNSwrBqLtuneEKyj4
	 3WErw1Lc2vTDkg69wFkOu+11e4in8behXOnvl/Pv+piBskYY1v71Bc93m4jIUV1/oh3X+
	 KWON0s+gfntWl3aN4bAMKPe38+Gfn9sPJjAJ+pEaasxa1I5gRFLNPDw03nzE/HmkbG+gI
	 Za8lmMod0/1belUmTjUdWSyBaVbCSjyhbRSzgC+xC6W2+dHahd/FkvokqtdGXgg6Ilg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHinI6D3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEAC606A31D;
	Tue, 15 Dec 2026 20:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHinI6D3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEFD1F0156B;
	Tue, 15 Dec 2026 20:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366941;
	bh=lv9L/r4gHDvhm7Dn8VEn17uVaJB//bDqeZk4lSHmQXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lHinI6D3QmLBdSLwnNvpKrDvIMEqu5zYruiHSckji0KN7gf96n/StuukgywSyQFlp
	 m5y2o8pDSzmecIMowNCfRNstL1j+UF+cJ3xUjVdf60KRZajR3lhiQ4qQFm0uQ3YGxm
	 5m6Y7vbsOBnwkxED9Da9WAKSLORYmeMlm/SVbkLOtabbV0OBeZZBI0hK9jUqxRJbU7
	 82QglCgMz0zdOT3ViPMDz8NrSaaCdCueTkmV64sNMtHDgFGVX9J6zNogGfHdKoHYgQ
	 nN3kFBcxzxlrJkSy75Ed4Or534vK8z86S+t5YmRNc3Z4ey4NwfNTJ+XbfTpWXkwRSW
	 MCQjYnJfbMb7w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ye Weihua <yeweihua4@huawei.com>
Subject: Re: [PATCH 6.6.y 1/2] ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params
Date: Tue, 15 Dec 2026 15:35:21 -0500
Message-ID: <2026-12-15-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215024037.2817460-1-yeweihua4@huawei.com>
References: <20261215024037.2817460-1-yeweihua4@huawei.com>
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

> Use guard(spinlock_irqsave), as upstream does, so every return path
> releases the lock.  This is a 6.6.y-only fix; mainline uses guard() and
> is not affected.

Queued both patches for 6.18, 6.12, 6.6 and 6.1, thanks. 6.18, 6.12 and
6.1 have the same leak from their own backports of the ownership fixes,
so the copies there point Fixes: at that tree's commits.

-- 
Thanks,
Sasha
