Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798747150;
	b=RkI1bynecyLU5xMEu8oS3IyedttQDrer5DwIzM7fl/ZuzeMXjWM2Ices+LBYRv3woOiM
	 57IvFkrftWAtOq6osQP22Yek/ZrujI1uPXnFAAKzk54ESuvWukeEeAw/36b9y1cRR/Y6+
	 ROGhwJu2nNaLf+3OFpIK+IMpHbvoLUIL9wuzAi9HXaKGpH5S5lELa8WgXh75xwoKj5uKE
	 meNBcX+zSUNa7Um6euQhxM0Lo5dHqb54Bo5xeZYgDyah8lBJSYYjNzNAQOY1KhimSaExu
	 sj5lu/2prxcX4Ow9fxmV4rYEsE10wiLeey7Pk2Clbj8P4kkKMt4WKO8KhX0r7/K7Bxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
	b=XcZJDxTirx4GZakeHgQp2iGMcO+Kh0KWVTKd/Xc1SGO2M+IDPsLdceCX19I5qZjYtKqr
	 7GpWmRLn2CURguQ4wpBxvxdpKIY6UlvbUveeAf9uWBfjQSQ3GlyeE1Ea+RXyCErWM7Zal
	 eaO+OKOh8SsCxQJXA89s3/iSJ43e4kdHPvPthJnDPOCx5qGpzFw3b8IGDTkN+7ZZ/cw4K
	 iSaafL4Jwx5vOwSTt5T/hjH1TyaA37QTf3geIaR5Xw+8SM1aLrig2gbTPjyV6Htu05jVx
	 WhCZzT3c1hSc3ee+J0/tpk/bLJlXJuH2StpMuwbHBtMRPlWGalrJQ3sOzaQaS6QI0MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDuPn9VG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317D2606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 19:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 317D2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDuPn9VG
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86882c3d721so1809961a34.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 11:59:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798747149; cv=none;
        d=google.com; s=arc-20260327;
        b=mMAhaAPkfBl6LlIUkU3CXYcHY0HTRnZaVpGSkdpWLLCWb7n5JoescWmghkpl3K7txy
         EMsEcxdgs0mA+BinlYf7kJLjl2Ng/tbJHo+lCOE/DlfFCWGSUzmM2lSodk4DVr43BART
         JuCcz9QADj0LnqjmI7GJ8c2cYK9dk7IHZPr8nGJTFByDtVT+bAhz+eatacCG2d5J0zZQ
         hihVieN5oVaY9q1BPXjZrgrP+fpBSK7k/rMb9F7Fj+EQz4we0cT1l//iEvd1Whz4wRUR
         1EIIhsRZ+q41UiqTivyeGbJugFg+nJv9+mXcCZcbLR6gci3qI7KP6MFt1yQkKC5p4V94
         T3rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        fh=J7M4ryxCBcH2WYqUDsSvWPXS0BhL8nN4b/KuzkUyhnk=;
        b=amEK3KLTxSlXW1cX+3640/Doo7G8/sR3C4T/pvIHf2+OvMKLYFFTDqdzuW8fKYDB+n
         E3w29MuV/ilHeCwZ5clsyYQF+ExnPvIpdDj1WE6BJJhKMRtGvwdgAje0zl9AWRt0PByZ
         RL4sMxKZSAFx+Kivbg/UjnYKamqmpi0dOWsCQK6rcpI1FT9tWqD4MFD72UrK78vDGp6P
         xEVSjcPSI33a479qlyLxiwTDnd3Mwx3laBXc/WYX+Mv+ImUZcKAoqgSBgculwDLIcApq
         zS6FDs5kP45Fk4+HC+fDQxdX1ogpicyeF3nWaFejlWWhYPSa/q+wO2hJXXKOa9QrPDFN
         iJgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747149; x=1799351949; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        b=CDuPn9VGMDwoddCMvP/J7OQnw5Tsa55RvZPrgVowKkZpq+Cyki6jTya3um22/5eTfG
         tqw7XEV1HfpU5Iac9X08tPFGo065T2mJW/+F6uNIC0PQfhuOUDfuwCgrfSdotO90P/Kl
         i3oi5FImTxA/ef8AiyCazfXkLMR8nciXamXrjs87Jl1hO7iYkzgwoQ66s6pCFOBCnw4+
         xLSGqxq8rCRbLwuolC/GSOysnPxPnbfxqUYl1gO9QDZwkYjG4bUlXikHuU4ePgopuaPX
         q5wpVPmcIcuAwaEENR7w0upzUouwbTi33L1kjRTUXAj2x96Z7FhLjK8SLJGLjSpb5jVI
         mquA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747149; x=1799351949;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        b=oslmazOUelwsZP+/otJxrqju8e4rFaMwmyC6O2sRZc+HJpR+uZYJplu9LZE3JrUXM+
         N/DwNGoleN1Q0d1inAeU/V1ZfbZUc0miuIfgywcmr2uxA0kMycVh9OHayKc8xy0UV4M3
         qY9qoFkcQWXKeIsiIiExI2mCXbq9gAWcDBPHBTuZOlEbfLB+u7JHBrSc/Y5HCFOVeHwy
         0+r6yCpfocYISvPHBKg+vze9q5Jtuf9TJU2RkDE9n6ASCyqLRhHUUpUH4kUH1DvuyvQd
         D2zFhIiIXzdEYU/PUDEyfUfR7MeOIt4Uhjd2iVXWABuTRIJo8qGi3Nlcd7PYbFWr0c6h
         op6Q==
X-Forwarded-Encrypted: i=1; AL+hErFY9itNNbyJ8/FI/6bOs06Ei5OVn/Mp2YWh1CwEmtCkNGxvFDEmmlgLTpqXkPqzGS9A5dJYs90=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhgZ3XENFVJ7WUkROO63M13+Uws+wcCGPlWQxDSxXsBLkjv4wJ
	IOwhy2A168l7gm04mMeeI7DL2KfsSxzLYk419RoGIJ8uxky4hzvNGxOHgBTXj1m77//j75nYl4X
	lQIdnNt/sDJntTncIJVB2Zf8JguMhTI4=
X-Gm-Gg: AZFdTZf2FC/cOG87SxyQPFr/b8jsg0DIh95Hm5ChdAyqnfUdq9dcsv8FaoeWU7N9p/U
	cDIbXVwaxF+YJ4To1+nPODvwYv1t2Ikn7kfw45sKa7Fa7RTcsslo8wLThVAg6zzj0WfElgzksec
	iylK2WhelAyQ+fNBrC0tfb6K02AxfZE2olGvcDYRz9Qz9paBX7iJUXPyo8//FGiHtcDmag9Xus1
	cltPkJfdFYJTr4hmQeRB/64NDk7OG/0vybRakpMSiY2gDn6Nj88UD1rk3cvkWViSw0s7h63ydSk
	k50QwSltZqc9wINILryWiVV9z3dpo8VEx0ZrastxSpAZMwDeztCw/OaVV8ksscbrI3VSiYqz9IB
	gS1B16NlN5U2Zbql6hMxQxj4PTBptZXz5dZ7nAp03ZVpwT0uF5Xw6hydgzw==
X-Received: by 2002:a05:6820:2221:b0:750:41de:2dc0 with SMTP id
 006d021491bc7-75041def8c5mr13636457eaf.13.1798747149096; Thu, 31 Dec 2026
 11:59:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
 <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com> <20261228171740.1393396-1-leow149@lucidmail.xyz>
In-Reply-To: <20261228171740.1393396-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Thu, 31 Dec 2026 12:58:34 -0700
X-Gm-Features: Aa3M54oSqG8hNwUxZFpblLPJoz_bPo048A6jWSKaNOpmqpCoUp6ktRBKPucWoMs
Message-ID: <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: leow149@lucidmail.xyz
Cc: ulfh@kernel.org, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Leonard,

On Mon, 28 Dec 2026 17:17:40 +0000, Leonard Widler wrote:
> If you have time, it would still be good to know whether Wi-Fi probes on
> your RG35XX Plus with plain v7.4, without my patch.

Yes, it does. I booted an unpatched v7.4 on the RG35XX Plus with the
mainline sun50i-h700-anbernic-rg35xx-plus.dtb. The config was arm64
defconfig cut down to sunxi, with rtw88 built in. CONFIG_RESET_GPIO=m
was left as in defconfig, but I had no modules installed, so the
reset-gpio driver itself was not loaded.

pwrseq_simple binds, there is no "reset control not ready" error, and
wlan0 shows up and can scan:

sunxi-mmc 4021000.mmc: allocated mmc-pwrseq
mmc1: new high speed SDIO card at address 0001
rtw88_8821cs mmc1:0001:1: Firmware version 24.11.0, H2C version 12

Thanks for following up on this.

Marc
