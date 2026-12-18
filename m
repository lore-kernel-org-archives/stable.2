Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598388;
	b=DPniGr1fDKNh+56q3OR8umvT5JrrhxPeco+EvTYfi7zAE45e6HxW0nQt0iU1rxUCbCEt
	 krpucW1u1Gqj2RCuXDvHxVUCb6eF5kRBsMIlVlM/oadDjCQTPkduLEirScU3TbyW+sVQz
	 s598TMRE2oC3JnzrvVuioSyQiHSxLAgfw1kKp8i4781bjMmSAgF5atZyWCoM+GRGoihLi
	 f+YwMRscRFZKE1R3oQBSTnySk/Q9bnGSGPsLAu06kWPEjbTIdZrqKKD648j9VjD6hBgm8
	 6z7po39gsYl6BrRRPpTkvZvz1tDWwj8V1UNmmNcA9YU391BewS4rrhmDptBgCvmJk1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598388;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=n166uC7OD+Cd95QUxZPSYENuhfj5ZTUmL8Rgk6Sb0qs=;
	b=4Nx22+uep4DLJhYa9uV5jPi6jKxTy912P/0aD7pbX9aQarw2eLG/KCHTVSlQeRzK2yxG
	 Ffh1SQ3VFaY4uj58mlwVDCQLYEe7KPdrNt9BerkE2Ql3RjQnApFZ3uzszHrRjEw0fMqt+
	 GuhjJbN4UsNlZcV3InAkOzplB7bd0V69H8UqcPDY2RrEVcEZWjsx7O5KDJ5T2bh9pTDkL
	 SzZF62aVFTwmhaV/9jy41ym90l7fbi5uyaG0c5AKhBHRnooZ5jOoYqxi68lVHPWoSgYc3
	 UAVVeCaZqQkbZ5FqTlCfJeZgCfNEuT47nf8Mp046Qea0HXpjD0XtFdp34NRQS8aEimg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuSTplxA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A97606A68A
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuSTplxA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7FC1F000DB;
	Fri, 18 Dec 2026 12:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598387;
	bh=n166uC7OD+Cd95QUxZPSYENuhfj5ZTUmL8Rgk6Sb0qs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CuSTplxAddQNhKLBFpdbLHwu4s1ilWuuU3OfBW+ettIYY3HBGJjcWPVNJ/WssGVkc
	 TGKW8XL8V1Tdj0Fcr+mS66kcgDS+LqRtu71AwCmclzTEAaEPFvq3jP71p/VAafRAJn
	 u350c57aSGbUS0fTBl0BI7SecpFMCJJSzZcSoop29i/gU8SOinywRkyctVB1LdpiQ9
	 1n/IeuHkDSM4p5taOI+yMG6iPeYYe9XEq0PllUhjymzVrqyFjXEXBIGpqfFoiGu1Vr
	 K0oXF1HJsXdT9WHPxILR57QRWvmZgWdNfiEzZdxO6AX3t5Gr9PXcDZLEdbEsT3SyCh
	 TV5qbCNvsJ7Gg==
From: Sasha Levin <sashal@kernel.org>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	Kent Gibson <warthog618@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH 6.6.y] gpiolib: cdev: don't sleep in the SRCU read section in read()
Date: Fri, 18 Dec 2026 07:52:23 -0500
Message-ID: <2026-12-17-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216134820.2266274-2-aambrozewicz@nvidia.com>
References: <20261216134820.2266274-2-aambrozewicz@nvidia.com>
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

> Thanks for the backport, but it does not build on 6.6:
>
> > +	scoped_guard(srcu, &gdev->srcu) {
> > +		if (!READ_ONCE(gdev->chip))
> > +			return -ENODEV;
> > +	}
>
> struct gpio_device has no srcu member there.

47d8b4c1d868 ("gpio: add SRCU infrastructure to struct gpio_device") is
queued for 6.6, so gdev->srcu is there and the backport builds on the
current 6.6 queue. I'll keep it for 6.6.

> I can send both, but with the holidays only in a couple of weeks.

For 6.1 I'll wait for your version with the reader wake-up, after the
holidays is fine.

-- 
Thanks,
Sasha
