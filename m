Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585852;
	b=E33cZ7uI7vJGVBEQxPl214kMEFoMKY6B94Yt0N06y7n8VfLI7MNU02n9mC2OsCwIM/ed
	 V2PZ0RCiF1+/cjLtmkIBaayHbxQTjY4CWsx1SreOHgMergnFmzYyUeuXVLwSUyW/WxwHa
	 rc/aeNXOIEVQZKYgi41V8EYcjErRObuMxbIa9Y8Qbfp9yWTb99UbjE1tb75MQ+rF/njti
	 VFfVsKoNfLMgQcEYYBABl604uT5KZqFLY7owimquS6l3N+6EvFuaRYHKfamCig2CRiPHd
	 ZVdHR+mHaTrNha7X6DkgYCvpt5Nmt6+1pqTvAc/C24QUPjMfBI4F+MhjyQ/z92Fuybg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585852;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=twrtOfMe4P5OY/FRh9QwNXhlFrTZSRrR0fHoDLsAev4=;
	b=gWBshdO3yW9tzZwVof+sD4IQgQIS4qHKgRUoko+YngQ0dbNbGzUezGzq9TTX6UanIpxG
	 smazYsT0sLZ5Ewv01TiHwI4aX0ZNKQZTqJFygCC4hCymKro/OrNyxtn1UImZzi1SHYpbj
	 QGOi/mJpyPbf9Fa8aB2AsXmSHWHFEQ6nj0TPsjfytJrJvwKF+NioFi2sk/jbChfsGEy80
	 GZnEn790IrQfabgszSgRfExYjjKkeTFvD50JFuoglLyZnwTMNPmYU1b0cVI0uP7A6ZCmb
	 FXr5u4F7E7GGX6py9N9att+ZiUOK1NXpaK7rk/o/pDpwoG4ShcvpdUPSm5pBAH2sNBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPTB0CQt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE19606A322;
	Sun,  6 Dec 2026 19:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPTB0CQt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DDE01F00A10;
	Sun,  6 Dec 2026 19:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585852;
	bh=twrtOfMe4P5OY/FRh9QwNXhlFrTZSRrR0fHoDLsAev4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dPTB0CQtMf+i46If+X6sKrAC91u8SeR2oYhqX8ijQ0SQmkgSXJdLnY/rw6ZKlMeYx
	 HMkUbN4c6tMNNCyli2pglr4bVXJwxWLHk4UlazKhosM4vcxeFaEed6+NSzn8L4zSov
	 tCHhvRgPfI8aRawOX5/7XI7Cl05dTTLu9R6EFXPXXYCgDyf3aPeabfmGc08tqIzeGl
	 i7plxDyJz5YiviNpQ06F4hDnkedbO/Rm3kJfsq5t4fBXarFKsT9icplDkGaHlF12bg
	 PnFKJ/gR/nKbqz9tDqSH/udyBA5+8qmvIHeOnwOL+weDu7kc2xphr5poaZV0UlILZB
	 FYN6wfb6keLrQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Yige Jiang <yigejiang86@gmail.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: llcc-qcom: Unregister the EDAC device on unbind
Date: Sun,  6 Dec 2026 13:37:24 -0600
Message-ID: <179658584171.2764422.12885292387026692695.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202233909.fe2f84b3eae2.llcc-edac@gmail.com>
References: <20261202233909.fe2f84b3eae2.llcc-edac@gmail.com>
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


On Thu, 03 Dec 2026 03:15:46 +0800, Yige Jiang wrote:
> qcom_llcc_probe() registers the qcom_llcc_edac platform device but
> keeps the returned pointer only in a local variable. Nothing unregisters
> the child when the LLCC driver is unbound.
> 
> The child's platform data contains pointers to the LLCC device's
> managed regmaps. Those are freed on unbind while the EDAC device
> remains bound, so its polling work or interrupt handler can access
> freed memory. The remaining child also prevents its replacement from
> being registered on a subsequent bind.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: llcc-qcom: Unregister the EDAC device on unbind
      commit: 1e5bbf63105d0b367efc6df0bf87c7fde0f91995

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
