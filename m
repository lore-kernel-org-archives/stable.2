Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315805;
	b=UcPo+pnnDEC+0WHPHO3nSu2b4yFZUmRowgqnzSAKfHeiVQy5TdTw5Iz0vyO9enCIRkDJ
	 1bgNtXcMJXuSMw6yrTLErR3Qms6yjobIusMtvatKz2oq+w27k/FbqhqDCk0fy6Yldcohq
	 MI/srJF0ioyWAaRtFkNJZK3PQM8+YsqnVqVqWlpbwavh2sGlhvgXpO6AQr7+rBhyY5sTp
	 NoulLiccqUnbSMKjr9yg+FkSB7khp1m4KdWHBGbpfC4v4acSocePaZQzKiZBokfRMTtZE
	 IQYtRF+ruSj1JELbUFXXS8obOHE8eLWFzer9x38UImaAvjYFCC2fmHDUc8UTR4b8PxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ouVv+tAgryDJVyboqIKKoBnRc6d+NaBzvkPCLgs8NHw=;
	b=rESjDhWE+WjS+EBvus3ymCO59CPxp1wLag2QLP5IHt0geedi+iiterqcEQyMDgqwzO87
	 SAMZZURtFUlE/D4UNImKFHJNWB+54rC5xcH0vBAuc6Wc8zal3oqmNzkkhArT+ujNNmnd2
	 s25P7ETNmo+3yp17z0UfRaR7cwiRVxkyHaARNsMo5nZLj3vitHGVwOEFsERdnVN1DBzUz
	 sNH2baSexKEmhVvWaYrHTtsJitU+Tk7sqbVxbbfmCUI0i885vuPg7enOTlk7XcOumCVCB
	 X16WQZFCRxaBSS5sxoTQ+MI4qfgtDLQkrwwZh88bZ1/i8Mw7BMgEjmIRSYvyaMcT/+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="I/KeMoJR";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FD1606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 16:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FD1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=I/KeMoJR
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so133473555e9.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 08:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796315803; x=1796920603; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ouVv+tAgryDJVyboqIKKoBnRc6d+NaBzvkPCLgs8NHw=;
        b=I/KeMoJRYEPbcyEUmPMSaQK5zyPeGrXy+IRka+8UCN3hw0E1FzP/cULOSpXGCejBK5
         gttL5VtGvHVvbs69FNW1LDEOsLK9fvsuKLnYADFhQxFZ5xQ4QoOB7HC3eoG8M3kN40rI
         +E/HOLUXMNJXStERo5AkJr45jqkBl0p2cqBf81MPsEGMHwi3kHdWgmEG3pgRE6Sw2X63
         jWJ/O85nR5g12xAPuz9Hn4D3Auw1O1W2axub23lVuMa+gBt3s2uLACtGBkcKXTfbAUjk
         hl6yjA87c3gEhS0KN03llzUuXf0zO8k3GXBUrwq2BxKLuQ+kuMET+Hg8SJOiLq6TkbHZ
         F0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315803; x=1796920603;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ouVv+tAgryDJVyboqIKKoBnRc6d+NaBzvkPCLgs8NHw=;
        b=S9qMhbX7Ogb0Ff/R8cF+LwDZIpyyKx+JJfhxW7FnmAsra4FxvZ+ahM8LT9Hk36zjv3
         zMEbE53DTmEWeU/IvoPGoCR98mKCbm4kTlJ745Ad6EwD+RlTCIcMg+wtnmkWMJ2Q168B
         3oFUxe75iAykzDzSdzw4p4Clu/Xb0PQTw+hm3xe56nzitnpwfOWNS6Tw71Z5gaEIoLWo
         hFzXY7Jw41tzGpsl2M7bTZXIYPD8b8lJVstnkU1ZCfQw08saRfHztGw2V0eriyuedKg4
         yuwwkvQ2AIzvJP7GtBC+GdR/dvTSVCxTcqQKHMImtgadNhp5q2MOXLeBNYPo18cvH65+
         TuzQ==
X-Forwarded-Encrypted: i=1; AL+hErFknFDP1lg+qitCe+QnFWvQMFYe/psFPDyCJJZTVE/rkuyOshLGnE+4Yjvvouy9lLZRPkjo/X8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ipVCi776qOl5Ms9PqXpQQGVlpvGk+4pqPBjLSCLInfnM1Fjco
	vgh8D+CzARJyYjh8LTgLxdHa4nfqQd7Y9nToqnxDUPGzPeWymBrsiS4zy905RrgbV2c=
X-Gm-Gg: AZFdTZflmxPLHdRSHdH2SnsPsW/zgq6AKhl+VzKWxRg2q2DR/5O4dc375TZlGcmScna
	Lb5FMSh4q4jW9LAqo+VJymDqau7cXBXMZqQ14ARMhGp6JLZ7i9559UG0mbhpACuuIiKYCbbJYN9
	r4OhGy802espuGk3uYSAGEtDpXg60+uojsBBqvMgDnw113pYraC6Ns5cM6wNIVNH2mYrYoHkMCj
	NB1TfavwQYNakJECXYHkRQAjlc9bz3GDza2kaShZcbp4jsWXphLRxlFynYpj1w2nizj6Jb2h196
	MedZKSgS8SuG6CyqPk585awnwDr/cTRHc73KQDv7VWh5fs2XyTvW4wTvglfd3B/eNClHMSFk+H6
	/ahbRxjPnerMkAPPRoIL5tRCgqb/DivpZabLGHD2ZNj6jXPKnvToKc5DDdwJW3sM32PrXeuF9Cg
	fEv+wkeNpQR053MoRyzMwyK5jMLgCBt3mW/CSY3g11IxCF9EaoFv77cbydnUEg9FLdfHizMc/hB
	Cvy7RDVnqKkAUzFh6Hj70e5LEQtOOoICvP9M00Qlqf3Q9M72hLBBvV+1nC9Esav0SlSqwjjnZGV
	PRknOcuhlsx8sBIjbaALENSoQlu51jk7RA==
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr1115336705e9.5.1796315802665;
        Thu, 03 Dec 2026 08:36:42 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm787713125e9.2.2026.12.03.08.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:36:42 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/3] clk: allow a clk_hw to be registered again
 after unregistering it
From: Jerome Brunet <jbrunet@baylibre.com>
To: Joshua Covington <joshuacov@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <masneyb@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, linux-clk@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261203151954.139565-1-joshuacov@gmail.com>
References: <20261124231751.83938-1-joshuacov@gmail.com>
 <20261124231751.83938-2-joshuacov@gmail.com>
 <179629359981.3767986.8254684000680163977.b4-review@b4>
 <20261203151954.139565-1-joshuacov@gmail.com>
Date: Thu, 03 Dec 2026 17:36:41 +0100
Message-Id: <179631580115.3767986.8710364303949635390.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1649; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=ELCJjgP5INq6Zu3QPoeAmHjBPJOzIJP0LfpEoLwM53E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCs2a+/8Ief53pYvJ6FYnn7rOO3F0mvuBg7HvW72Vnf
 NI+ZTmmdZSyMIhxMciKKbLUcFeLv5PU+jJrus5tmDmsTCBDGLg4BWAi1usZGe4dNZkhtUzwx1cR
 swuyHf+OxgZrHthRJn9lUX7fpA8n2J0ZGd6cF779n++33ZmJKx5IWc7bzcf91z3b4E+DwISPtT2
 rPDgB
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 15:19 +0000, Joshua Covington wrote:
> Hi Jerome,
> 
> Thanks for the review.
> 
> On Thu, Dec 03, 2026 at 11:26:39AM +0100, Jerome Brunet wrote:
> > IMO, the short term solution to the problem explained in this series is to
> > stop poisoning the init data in clk_hw. The framework did not allocate the
> > data, arguably it should not be wrecking it on purpose or otherwise touch it.
> > Just leave it be.
> >
> > We should however put clear comment/warning that provider driver should NOT
> > be using that or count on it being valid.
> 
> That works for me, and it will remove the new clk_core member and the
> object_is_on_stack() check. So far I have tried it on top of v3, with
> __clk_register() no longer clearing hw->init. The tests for registering
> again after unregistration and after a failed registration pass. In v4
> I will also add to the clk_hw kernel-doc that providers must not use
> @init after registration, as it may point to init data that is gone.
> 
> The other half of the patch still needs to stay, though. clk_unregister()
> leaves hw->core and hw->clk pointing to the clk_core and clk it
> releases. Without clearing them, a clk_parent_data.hw reference to an
> unregistered clk_hw resolves to the freed clk_core, and KASAN reports a
> slab-use-after-free in __clk_register() in the parent test. That part
> costs no memory, so I would keep it.

I'm not too the sure the WARN() condition is needed though.
It is very late for such a consistency check and what it is checking should
be guaranteed by the registration code, no ? Can't we just skip the check ?

-- 
Jerome

