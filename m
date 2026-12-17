Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525962;
	b=fFVmw6H63Tlov8qnEa0JreKTZpCHDAgB28TtpRiBhvsFbpObzlHiupNUJA+iXsVgfOgP
	 J9hPlGe6sP6sE+rW/jBJG80gsUMJAzKq992nBF7NqVy0I7ZB0lJGC41CS2LD6Qo8sFXpp
	 MrGRI5NGrhWx8P2t8h58JScU+KmyO1hMYtYWb9e/kv9agACvydeTrLtG6yr1TLslndExo
	 UK/uOX0PMM+l+CAAjVyfcDWvDTE5FPd8PiOrsoEp24yptNiDBHZNq4NuBn3ua5yGeswfR
	 V8JyHzoj1+1/AbkdW0PESN96qFgjeGX0wiQJ9JKrhBId16GuFGYA2F0UlI6YkVGvU8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=;
	b=whq0qJnwyPfJ48oeBwMXU2Q9sCVdjrirsdeEzBcaT+h8k9+jOSz3BSl4zc3IIzn6Ulvi
	 N/O8mUZFWFDPtoHtwkQoOEKQTCRpcxgOVgmDaBAesi2olYs+JH8Xre6H1bu8XOZCafYTg
	 SFVMhMsOpEcAnGe+dgZuflfV7DiiYyS8a2Ls4bc7tmwBqbOe5pvn0Of6JDsGxoptX4pJX
	 BVuWIvwyakqJ7dCako+SiaHOn2Dm+oDCX/0S6yWdj3cqjlrUR4M1HDk+7fxmQfV3H2d45
	 ZOYPwlo3wrg2RqpSDjKyBB7Dt8isDh8r7ERU1shdDK2McL7+QzdMBQCcoMzcilZz4uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MCjzFOLG;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC197606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC197606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MCjzFOLG
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f53e3f1f92so6605135ad.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797525961; x=1798130761; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=;
        b=MCjzFOLGJ7hqK8X17o7+kQ3ZBCDbgpu2V64ZSHFDOuTOxs3dt7zr9uHnpLwPrVTVzD
         r24ctdIhzdb0mNiPk9L+rq7LNsz0ZxvTpFK3FYMGZNIW4r5Hs29Vu+uyywNBVn2INV9J
         HrwrVUR20ja5G/Ojj7A0SalkLmJDni+CP7xQbmKDMecvkrKOJ27olTkQ//wBARGs1wqO
         8RhIE78vonObyL+a30P34CPauCrMRdbCIpWPtdY/Y85CGPygqSKsCdnNggRSYG0nn61Q
         ItuQu6GI0tVM4RphM/f+wLqH/Pg6+d1+mZmGyKaJODtMIWoZ31DwheTnN+2udX/1gmsJ
         xqJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525961; x=1798130761;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=;
        b=J6edYLn4g/L76GKsQZc+NAMO1mmanuRISyuADsqQBnrtA+FonlEtRrPF4Eq2mHoeTK
         vAyn7bPL/Rqe88shDJCA+lsEGjch3laCDzHPzsGLVJ8oX3WPTgD0es2sZGFzYf3/FZv0
         f40Yao2KCg39Jt0xof5t/DNPWAOx8Wh9LH4UhyXNg11f/JQxztP2vA5wLSx/wwOVF5Ec
         HoBhnmuj7ZKB1RroRGwuuuscoEW3OBo2TMTSHhJvYDFIl17gjYNmTk4Q201OoB55vEMC
         R4/ObA6QeLiVjewDOfOzy0PxQ/ig/g1D4xpLBXgNTWGZTda+qk70H+C7ghMyCfho2zaf
         L8Jg==
X-Forwarded-Encrypted: i=1; AL+hErGv88hna7USYSQ6/WWJQxhN+3W44Z6PFu95aJ7/SsOSDDW/7oTgG6/HEXY3oVNmL8DrA6lysOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVWNHcYAptTN0GWv3fSazjMUDBy7apNAWdF5kyXkSpe7ceehfC
	3QYMlguU7Ww5U1/ieRGupQS4VN/8jT3fKHsNppyDHYGb7X8F2x02rOkTTJHhRJ1sGB0=
X-Gm-Gg: AZFdTZdZ0ylvwr02XKfLciqASaKzjo1TJCFV3EXd6NZtSTtPY8j+c8+aHKm07jlwZEs
	UZcFGvUiRBfYFppn/ylbBt4xEyF3J8fvn9aXFred8q1ig4Rni5zpejtJwVr/GKOqo3zlbwrJAdy
	KMpRKgMgDd2wlI+lV1uiY3afcVr9LTx/6gvY4CyER6LA/S1/VrZ6z7AJRWv3oiJ8CmwxmEO4DxU
	gPFHhxB0VeRtXsZVwLcWBXcTqZroc/nTLjwuk+Vp9ZU8Bacbl6Y3NlZV14oc0QrltXBSIG7yeRp
	4EjUjB+O1L57fFMfL8gR1bhevaBr00BJEXbnJffAFJyAnYlqZuaRZYa9HExEt3iHT1+Oueaikog
	xO1ZQ7dA+Rn51FV6fyjaSQOGzEcryCjC+2yxBNEbThhT9uPOruXJhH0mZn+MAHWWtqOGmQZhVT4
	dhpTq4pAND0mWHwVRJ64wv8RWFedD31wt5A0u9DPN8/jlZ4k2wbrlB49slBOoNHsJndZeiACPHe
	/obwUmSqB0dN6Pf182nPVbAJ59pDJwI5Gai4Pn6X6sUjT2TQKK2obvYK9e65oFOwDVBB9qT2GmP
	J/24KRl7I5XsKIAEWDS+zky/iQ9/IrG7NSMUEDtRH5N4yLgK
X-Received: by 2002:a17:903:1b25:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f565e57730mr2310925ad.43.1797525960863;
        Thu, 17 Dec 2026 08:46:00 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f56332eeedsm4487875ad.22.2026.12.17.08.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:46:00 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Yige Jiang <yigejiang86@gmail.com>,
	Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] soc: ti: pm33xx: Fix nvmem reference leak on every suspend
In-Reply-To: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
References: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
Date: Thu, 17 Dec 2026 08:45:59 -0800
Message-ID: <7h1p7flut4.fsf@baylibre.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, 16 Dec 2026, Yige Jiang <yigejiang86@gmail.com> wrote:
> am33xx_pm_end() calls devm_nvmem_device_get() on the RTC class device
> (&omap_rtc->dev) on every suspend attempt, am33xx_pm_begin() does the
> same for suspend-to-RAM with off-mode enabled, and am33xx_pm_rtc_setup()
> does it once per probe. Each call takes a reference on the nvmem device
> and on the rtc-omap module and adds a devres entry to the RTC device,
> which pm33xx does not own, and nothing in pm33xx puts them. They are
> only dropped when the RTC device is deleted, so every system suspend,
> which root or a user allowed to suspend can repeat, adds one more set
> until rtc-omap is unbound.
>
> Use nvmem_device_get() instead and put the nvmem device after the last
> access to the scratch registers in each function. A failed lookup takes
> no reference, so the error paths are unchanged.

Reviewed-by: Kevin Hilman (TI) <khilman@baylibre.com>

Tested on top of omap/for-next (v7.4-rc1-34-g7f8780639fd8) on an AM437x
GP EVM and an AM335x ICEv2 (omap2plus_defconfig, wkup_m3 firmware
0x192).  Over five rtcwake suspend/resume cycles,
/sys/module/rtc_omap/refcnt goes up by one per suspend without this
patch, and stays put with it, on both boards.

Tested-by: Kevin Hilman (TI) <khilman@baylibre.com>

@Nishanth.  This file touches pm33xx.c which is under drivers/soc and
maintained by you, but is really about the legacy devices.  Should I
update MAINTAINERS to add this file (and wkup_m3) in this dir to be
under the OMAP2+ entry?

Kevin
