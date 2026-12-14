Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231308;
	b=RMg/xtG8QiAUWOatYcYMC+8NWVc3UTeFybzi8AeDDAEmsny2/FV1wMwQpr1m0QqTIoR4
	 EnVi1csqqxCQFYEwwx/AtM99rWC2Fdi40DS3ofBwl76HmNoEBIJqPK2YTDcsPUfyOaG2G
	 68GLjRsRAXMGscApHVLnkjsfYcD4UZfUwmiw6tDEYclj9DUK1X/jYkTmSaJLiZwWvY6QE
	 cuMW1noX23DUfW0wYJwRpOH3Zw6xU7Vv49QHEYTc5iAIOKhl4mNjEdlq0uoYmTTAg2GYu
	 Ic4IIYDMMdZ/l8WiHnR4CR/mD6ydGFtPAcCmGfbZVLrwWc5xhe9/IJo1EBMFjuPfRQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=1GB3pKFpOH97crxjyuufNDjOrc4/mWxNLjiPqxfUT1A=;
	b=H/I1Pa0xnexEhL+gzhwkBBQ5Hc54SThpIzzgOaZNmzlj5u2+AiO0IDDGRmqBHrD9ghRK
	 492PcwyBDAhvMO4w4RsI6sk+yAiWVemxNPGGsyO89WmencUEvCrwdJaNctIMo79bAsDUa
	 CVtc6nj3L5rnZUPtkx7s9uf0YV5GTdrFLwYsEVxj0L9mIB8FPjqfv0bdfxb5ymMa8w/9+
	 Ghr+9wZJJtU/ZQlh4fdzcjxw5PxskEcPQxGH1K+b7s31IzIKXZD6u+4/be4Xz1jtZRUOb
	 cOQnfBLU42VkcHaG0E/ALwo3boOcOhr+hNPiSNfWwy81/W7nZ2qtISXEv065Y79bp/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KDK8ulZx;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65F2606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E65F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KDK8ulZx
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso1248988a12.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797231307; x=1797836107; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1GB3pKFpOH97crxjyuufNDjOrc4/mWxNLjiPqxfUT1A=;
        b=KDK8ulZx4kmMH2nIKf+drttDMWW18pFmL+uujjKp4EAoxaBb4H0N1mPx4omM9aWxiy
         xSGgYhY0CSRFX0+ejrmu0VZNXXCAKtPCiXYOXJPQxAazR6gkULhtGb8ZReBzo3+xllYl
         g2896wQXXzcTw7hVtq1d+B0xjOJnysdmUBU2FXOKf+LPp+YGyN5LnoMAlPYHdclFw503
         oiWHIoWwM+V9cbJA0JO15xSJa75mEB5K4qirG1SPZ77Nw/KSiHrQoSAzC94Legig1xbL
         si8XaVwHL5I40Oc4ZWbcokwEUbkoOMTDYarpJJvE152cgn/nDku9yDSeWJd0x89ErvfM
         p7QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231307; x=1797836107;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1GB3pKFpOH97crxjyuufNDjOrc4/mWxNLjiPqxfUT1A=;
        b=xu9kvIwuyd5Su/mwV+TV/Y9ZlghIvaeieuTJ3pgnzDuwZkggFzADAe9IQVgo7EHYDX
         NRFfLIAvwTRiy6Hr1cUz77dXjX22LvUAF4MnAR0Wat8W3UTx20WJ7yCXWJH5Bnqa11xd
         Q7mL6U9rmEK+p76RIDWB6lmZIHIJ66i1oIUg5wOpgqBvcQKSXxc2r9nbnxKgSNBKu2ma
         +BqiWirM9Nt9KJIcJqVSVvl8SQtLzQ8iN0YfvGCT68cBKyPg8z7ozM/hDQmHrdSI9uh5
         daBhzq5TfNW9EcPww9gooC9pIxhNWAco8bM2JifH35GYL8+tyQnfviKs4lOO7KmcmYdh
         1YyA==
X-Forwarded-Encrypted: i=1; AL+hErEzQgiAosE0ZGj7VjJBJPzNKDquH6dIp6R/ySrW5xefYEgnnt2z9xM6PbFi8WlateKURERCGvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZo1ywIGzNHBdSAbzwpb9tB4klnad1G+T5OUaN+nMkGEtGy0oI
	wbOWNXO/3HM/Nvs1aPiUcZO00GjSmaQqh204VjQustrFDQGNsFe/56NXSbWi0WpvpIU=
X-Gm-Gg: AZFdTZcKymT0ZzAxswbqkjzD6LFHeNyJwQTNPZRPhaj8D3ecv6L2hXHUlR2FTR9l585
	sE+tT4Q4TTPVoAtRR+GJyI8u7OCrQdGPWixwdmXvdTYmFgCP0isrzBtDTIOZafRbvP/j9kgtm37
	092/REEax5yjfji40dqHzU7ntwBCkETdPdOalqhfWI5Kf6+gKmBbJRiV031VnU82yuXXYv0B5hE
	kzx8OcsD+ATWfzpzwKMUcDYpu43Ss5XhvPm2+YyyvYHCZ5edP9fzm0sI4anibE7pFC+IU+dcwte
	QiA0TaxQFoU1eT6A2WtFPbOhB4LGsY/2Jz7A5F7BslH6Ot7+SoZWRwoo0ASDQrZKiMPSIXh3pIF
	m3XsPKmDLbxWOwnF3q0m5twdopiyylTDTvU9wlTTCnY5guCawJpvmfE1URrWbarogORnege5SPQ
	u8uU4KvHpY+uUWj5KJ9FbFCwDoZma3TX+d5aq9fZmbgdeWqF9oKfQ6fhiGejyf84WC+9xmEFb/t
	MFop6zOR80s66G1DUzFUCLCP0wtdcmT12M2Z2m4ayLrPdzsNHnG2rqrAP9jWKV/8ZJk2q7yqgHi
	jbqkvb1ooKEnuifg+RXd5O9xKEX1iRI=
X-Received: by 2002:a17:90b:2550:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ea025870mr4009665a91.35.1797231307178;
        Sun, 13 Dec 2026 22:55:07 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm15371329a91.9.2026.12.13.22.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:55:06 -0800 (PST)
Date: Mon, 14 Dec 2026 12:25:03 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: =?iso-8859-1?Q?Ram=F3n_Jes=FAs?= Miranda <ramonjesusmiranda@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] OPP: Don't let opp-level override the required OPP of
 the same domain
Message-ID: <ax-Sx1f9yqGH-Tjh@vireshk-B250M-D3H>
References: <20261210223715.3899989-1-ramonjesusmiranda@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210223715.3899989-1-ramonjesusmiranda@gmail.com>

On 10-12-26, 22:37, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> Since commit e130ca9d4873 ("pmdomain: core: Set the required dev for a
> required OPP during genpd attach"), a device with a single PM domain and
> required-opps in its OPP table is its own required device. _set_opp() then
> programs that PM domain twice: _set_required_opps() sets the level of the
> required OPP and _set_opp_level() sets the opp-level of the device's own
> OPP. Whichever runs last wins: the opp-level when scaling up, the required
> OPP when scaling down.
> 
> Before that series, _link_required_opps() handled this case itself: with a
> single genpd as required OPP it copied the required OPP's level into
> opp->level and warned if the DT also had an opp-level, since both would
> end up in dev_pm_domain_set_performance_state() for the same device. That
> code went away in commit 0880d087c98a ("OPP: Drop redundant code in
> _link_required_opps()"), and nothing replaced the "required OPP wins"
> rule.
> 
> That became visible when the Qualcomm PCIe OPP tables got an opp-level that
> holds the link generation (1-4), which pcie-qcom only uses as a lookup key
> (sm8450, sm8550, sm8650 and x1e80100, plus the hamoa pcie4/5/6a tables in
> linux-next). After link training the GDSC of the controller is left at
> performance state 1-4 instead of the RPMh corner from required-opps, so
> the controller has no effective vote on CX.
> 
> Seen on X1E80100 (Microsoft Surface Pro 11): pm_genpd_summary showed 4 for
> gcc_pcie_6a_gdsc (NVMe, 16 GT/s x4) and 3 for gcc_pcie_4_gdsc (Wi-Fi,
> 8 GT/s x2). CX only stayed at its corner because of other voters: with the
> two USB controllers runtime suspended it dropped from NOM to SVS with the
> NVMe link still at 16 GT/s. With this change the GDSCs report the levels of
> their required OPPs (256 and 128; the DT of that kernel asks for NOM at
> 16 GT/s on pcie6a) and CX stays at NOM with USB suspended.
> 
> Skip _set_opp_level() when the device is one of its own required devices,
> as the required OPP already sets the performance state of that domain.
> This restores the old behaviour without touching the DTs. Devices that
> use opp-level without required-opps are not affected.
> 
> The problem was found, and this patch and changelog were written, with an
> AI coding assistant (Claude, Anthropic) while debugging the CX corner on
> that machine; the measurements above come from the device.
> 
> Fixes: e130ca9d4873 ("pmdomain: core: Set the required dev for a required OPP during genpd attach")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Lets see if Ulf has some comments on this.

-- 
viresh
