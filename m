Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796365763;
	b=zNMkoh/O61TzlPDouBFgF0U2PvYb1flGmmGbu3KXrfNIc9rusyYXQazk9B8rxgYD57PD
	 GJLY4U4qd0e+AhjP63mYaMz0izf+rds6hEUobS0EFOpGjn96wXVLN5vagLj59ig7BkQyt
	 FHLcH3m4or0h1mIa57ck1HKlrIw6q6I1rTYisYAqrSLjqKQSnlt0aHBTmiZl2hC7BkEtS
	 Zq1GdEsosqFQI7YGezaXfqeSWIGdztl3J8y04XeC1Lu9ouQpzeF73GMWVpJH1WSXwM/9B
	 kKsdoO5BNWTfB6LZEbZnjIHYzbJ+p2b0CYTg2ORLacgPdxyFJHIolg7OF9dXqZhXPXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
	b=qlrBR6mycJ9CQ+UCH2zg5bW7lQDViMiMwy5lyERCetAtTX2F/fZTcOE4U85yo9BexMmJ
	 TgeBOSPUQgwSQY6Ft9J6lLfkbClClE6FGAReyYS4tjhXrIT5vxt6aFF255M8s/4UR2PMl
	 P6d250luNQd8Fio/mQUebTgivXxgBYZJcfBnYzqo/uc+W+jKghy34mxnIGR+RBG5MG8G2
	 vmJwNitk9GOaLc/d6FK7LUSLO8EKEoEW+ajh4QQ1/GZowKLUBxaGtjsuo4HmWX7dXDhza
	 1qL6lye0Iy8aMrjnS0VbWTgQbU3V2ZxZ115FBiCxJGXqxsSYH1IaPVqRekaPHzSsuWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZC5kiFiY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9EC606A332
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 06:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9EC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZC5kiFiY
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-675617e81f9so564658d50.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 22:29:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796365762; cv=none;
        d=google.com; s=arc-20260327;
        b=UETs+S+TdpEF3fKyKmpLWSA6p3YjPMQ0X/P/QF40uKT4nZ+fk+deIodYI+PtQ3DAo9
         79K5XMYR9tPxyWw3MmIH7LnO0ivL92M9A9EZV7B0aDpSO8hNmPVsTczn4Hgl/fZ5colO
         +W6hWC+56MyrTOTicEOrBlonIgTKshRj6ficDjTkD6Q2kd80kUGfJz+adBClmbKXgZ7Q
         gBd8bAvgtZOm1weOfv3/2kFHRpWvdsECsk59ZOPfA2wg3OEaKHEsumFAPEDrj+G7bFWy
         UoO7KFL5tyEorpugBQXicgIqkJRJdNN3mHyEpLbYTdarSXr//XZZcfqJrr94R9Tuo2xW
         d8oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
        fh=oZum2K7U1B5BjPaQG1st295bsKQfFOcotPTkmzoHcug=;
        b=G60rt8aF3DH/kwi6Hb+KmofyYnaeDhpRCq3/zQghS3dQ5hgl/YalMMTOY8pX9nPKVg
         vWBlELiElI3JWTY8NM6qZ6NT8FFvj+vr7XsqJqbd5d0S7m3CFfpkcSbKs3OhnnET6B7x
         la3nDXeWGj1jx2RNEV5KcxIqepgbrvdZl1Q3pbOUgnLxcsbwWf+5pqLkB0i7W8W3EHq0
         TnJawAWFDuQmmXQH63YGw9pVmtMy1Zz0+qh1iVDm72uRh8ZuVzhzX3FdVZvAh3pUyUkv
         FFRGKUXWpyeSwBgpEOoqpOhDCMcq65ENzYjB/x6agXDK4vmmcAcXYgJufTl6AszGVW25
         ic7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796365762; x=1796970562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
        b=ZC5kiFiYTuYdxFShr2/NnEo0DSKVNsrtbTgVVjabtWuZLjPR3guHIC1UNq5iuTzYzK
         KduE/XbQExrJ238K6DUINXsmgyUZGXPPjaNOdO9InbipC/M1Z4JEd7oXdYqfa/9/oNFr
         0Z7zxvC4P9hEtGpIHtSp0A1cHUJwwdqFvmM5I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365762; x=1796970562;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
        b=BI2zhInJ6EDrKf4qCAs6gfx3zy8o+sC/9Ot92zbMKwQtKOQ3y5pMGl9cX0IwD7rV3G
         d37jVu/wVW/lO2idrS0Aes5bT7xYL+cARMBf7jxAUqdjo5bdkiVe5Da9itE5UiFxPBIf
         LBqqU01WKFvwKUMYsPJY42Lq48cmSyb5nyWWv0jaUYtnqFdq4sLeXzNWwcKTK2H1iMJ/
         aXnT3KE62KT+Cus+XnU3Dc2CcfzVwCvlxL6qkwn1LqkL/Y7bpOQTEDKufvyFsskwJ3ud
         VoWWYzH1TfuMDam9OdrpXradCRWI4TQnzO0JUo0k9aX8BGC561ZRP14GEA4ETcKjEIs7
         y6Qw==
X-Forwarded-Encrypted: i=1; AL+hErEg3/+H1nMFWXQ3CErOPKRFpS0xFCkGicMH4VAo5ikxWQD2ovMCgJSoCetB5q487avUrun/JE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbn8amydW5rTcmTV7Ii4EkXQZa6Ch82K3Q1s5UOOtPVSPlqoG2
	F+Z6IkHQtvKC07gUPlATrKZ8hBDWwChfeuTN2xrZZioZlMHIBAyLXAU2UQGEQZKyQt9KWPP3R8M
	q8dKfmGw2eCBEKLcHL1wB98Dcx+lO9viZwvGaP1lv
X-Gm-Gg: AZFdTZc8p1EzD2r/4hoZde+BKQcJHe428vIRncBxy/4Vr2pgSbpNuOhma0w20o19dcu
	CdzuOdo3j75zcUASoC8O+TQSL125cKTl353W7qUQBL/ZSXSq2gcgkFbS5plyEWVgPWrrJ/IF63Q
	68Z+TFkAq4Lf7xvde5OGker5enNdzzbJanI3JUcrfiCwD98pr7GRvsCiQUS0I2ucp5itda0X3c1
	Z8LQzlFLJuMD40k8M3fXnU1KSp6x3M9ai3/N6vYgY91I3YqTAz7SfAL1TvDWOOOAfF7lDlrcZJY
	Vd5RWid5WrS5GvL/REKQeHCsuZwb2jTYPo4k4mLx4dnrfSixvqsZ5CwxhRHkHqiOFlrZ6Vos/ti
	bk2+JB0l6hMahS4gg0CBst2fRfWFG6cdqmnm1EA3SW0gOtNC4m7phPO549jA1QYvkWrC8QWE=
X-Received: by 2002:a05:690e:169e:b0:675:617e:6c2d with SMTP id
 956f58d0204a3-67f6ec4b405mr729255d50.25.1796365762542; Thu, 03 Dec 2026
 22:29:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org> <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
In-Reply-To: <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Fri, 4 Dec 2026 11:59:10 +0530
X-Gm-Features: Aa3M54oYR0zDJqS4qimbFB64crWtIsabFY4gWJf0zUth8WVrL2j10A3xMUwmbow
Message-ID: <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
To: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>
Cc: Adrian Hunter <adrian.hunter@intel.com>, 
	=?UTF-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook <svenva@chromium.org>, 
	Tomasz Figa <tfiga@chromium.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter <seth.coulter5@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resending in plain text for the mailing lists.)

Hi Ben,

Thank you for reviewing v2 and confirming the LPM ordering on both the
runtime and system suspend/resume paths, as well as sharing the earlier
thread context.

On Thu, Dec 3, 2026 at 7:22 AM BenChuang[=E8=8E=8A=E6=99=BA=E9=87=8F]
<Ben.Chuang@genesyslogic.com.tw> wrote:
> In gl9763e_runtime_suspend()/resume(), this appears consistent with the
> intended LPM ordering.
>
> The only difference I see is that runtime resume now restores the HW sett=
ings
> as well. This may slightly increase the D3hot resume time.

The reason for calling gl9763e_hw_setting() in gl9763e_runtime_resume()
as well is that PCI runtime PM can also transition the device into D3cold
(not only D3hot) on platforms where runtime D3cold is enabled. When
waking from runtime D3cold, pci_restore_state() restores standard PCI
config space but not the GL9763E vendor registers (AXI_REQ, L1DLY,
HS400_RXDLY) or the AER replay-timer-timeout mask, and gl9763e_resume()
is not called on the runtime-PM path.

Since gl9763e_hw_setting() only performs a small number of PCI config
accesses with no delays or sleeps, the added overhead on D3hot runtime
resume should be minimal (microseconds compared to D3hot -> D0 and SDHCI
clock/PLL stabilization).

If you or Adrian would prefer avoiding those config writes on D3hot
resumes (for example, checking whether the settings are already intact
before reprogramming), I'm happy to adjust that; otherwise keeping it
unconditional is simpler and ensures runtime D3cold is always covered.

Best regards,
Athira
