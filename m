Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427436;
	b=iuJmyx44+WcN7T+WTyJyosyED3Dyy2cxmhzYz3p0M56eYWsqdAyoQ+1umATZQ78e0yxE
	 8wkzPbQDtX9+242XJZueVAaOSTmmyt0KEsT4LN77Zp4wYCMS9oAhLVRqD7YZpfsf0W7he
	 NgWKrjfHrrENXqc95TH+Oad20uQx9a3LcroiMXyhAD+QeuD6OO53XKshZQsyNz087j1Qy
	 w8pOktpq0ogQ604fvPf5GAGMdIf0Y/KqEPNVlgfOnNSgb+rU119JMJR1rsI9j/H7NEmk5
	 qVjdcMyUhIJSv4uAMdJj/qvtuSyxy0UXBiL1J7XiKoDtjSnSX6c2TT97yqbi0I2JPwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=twrtOfMe4P5OY/FRh9QwNXhlFrTZSRrR0fHoDLsAev4=;
	b=s2w+wXKLJbeKUciGmN2ErxIcpMCmNiK5nUJ7udgWiXetmrKe7ZMaLFimn0IzuyWloE3j
	 nM+YFon71jW5hnDn6t5dEcnX+qk8l0+20ORsSWEiM+6TCQNJEEhlAVdoQsoelgGMci1lr
	 XbdQSx1cEj0iA61P8Aalv+73+G63d6v+x/k7KKq92EsNfamWZwk7pEhRTR3C1PStvdEIU
	 ZaS97hRotdm85uLix+voiDjbPCU094hVKJp95fPypo3yF6TBXC+QmJoqVUE+POjDRlOA3
	 gxpWBdl+K2sS7/+xalEZg8E+At1kOkboPs/2SMSt1BB1YRTFFZwIJ/sD52uwBp6gjYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHGY9IPs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31B960A3819;
	Fri,  4 Dec 2026 23:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHGY9IPs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A381F00A12;
	Fri,  4 Dec 2026 23:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427436;
	bh=twrtOfMe4P5OY/FRh9QwNXhlFrTZSRrR0fHoDLsAev4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VHGY9IPsHRd2cnldMyaKi4leV18C5gf/AbOuSVegPGh9gOENAoHlmrTLwq6mPsWB/
	 MVFcwAutH/slilr/QBadDHiGZ2LER/QeKwW8abk4ZgzhQdAtOIzmeJp1MJ7qDNoGDb
	 OUb5s6jYNvZkujexqqbPF16MEWPsyZttREiy9FwKyUXPmoGphqnXz/RccKamthD5QK
	 Objfkx6bbcb6g+KLcCrTFJTK5dW/aRKOd3Gzy/qNwfE7l5FgV4zJdtRVSFtV31pvWa
	 Yc1ZAPdyDW4BTtWu+0gIudF17xLRQU3GpM4UIWaNMH/dZ1+IlF4XDPYbUz89w8JKMJ
	 nkVZZjZvGT+xw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Yige Jiang <yigejiang86@gmail.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: llcc-qcom: Unregister the EDAC device on unbind
Date: Fri,  4 Dec 2026 17:36:34 -0600
Message-ID: <179642739336.1649732.13819572268204543899.b4-ty@b4>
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
