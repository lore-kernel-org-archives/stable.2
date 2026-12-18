Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564997;
	b=ZOgPgHj9LYwAB+zU2Apwr14GJF8YvH7xzokcG0nt8OC/Ot66VCVgfrQav40oQ9IVVjvX
	 vGTMD4kLvg6vaHkAbWR+MxNRB8G3zE52RlllsfFf1GTUAhEUqEkhwNO0FhklcCg7GmfLQ
	 a/zmA3fWB+5ZuX/nUq0XAifXQkkKj3wvA5I7yv4TWFnJmCCtEbRirdfnQt15OdlOl2kPZ
	 Qdwj60McTLVUIJv1Fy9pgLquvZbC9+7j5e0IUzRN7Bqj0JjSvLMYPIPODjoVV8bj1XB24
	 XxYZNvjHSeAwa5RaAngahFldanAUZhbK4NjpDfR3iQrnb22w2OMccYePlM3hMt+pLkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IfgWNVUJUiW2kN628MGhuG6d66TIh6+gGmq5oVBsnrQ=;
	b=JL5eLMACMpgUBCnGTN9IHvZTgvTG6Hxpj9poesF/DVO6ap+Dv59CeNvHJpwoPCs4EWnz
	 0/8LUbLj+W86vC+L3l0zCACfJ3r29hbuH8XBmIApeCz6F89HIvh1CykwnI3uV5BGF5QvR
	 Gwf7sEJDnM/sjja0GAlliWYvrT5OxXr2zQSOuvnDed6IDDywqrM0vvKMP/Oc3NGjncEM8
	 TJTTCzvMt+PiL5vPtJJ1i1I8xNXjLaIAbhgFxiAZZxxgMFDdf/Rb+9RDBv9b1EWB8SpTN
	 ZQLkVyq0zQwQ6r2bpuQYh6r1CWW8DVpk1R0XTCDJ5mH8Rw4ZLtc6LMZlq5hLnhK5kCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aTBE+vp3;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC045606A69D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC045606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aTBE+vp3
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so13267885e9.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797564995; x=1798169795; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IfgWNVUJUiW2kN628MGhuG6d66TIh6+gGmq5oVBsnrQ=;
        b=aTBE+vp3mfTGs5eqdNEkyYtKY3yBMarLGjoyCiFi2v8XIcyFGd8sJnKE+zHamq8abK
         KHVYsPvl5u6Y2WXHetyG9N9NYsYWrSjxVY6d/2beyDcmd7JrzyMB2lZzABBBuuihE2hq
         m2etcFQ70JaFyjFW8DIvyQr7o9cTEYwYRPVc9gDtFeOHgWhBs2CbRBCnz/3GLtHSnaVw
         JvsO3S5zo6psIeGs+O6rksm8o8u6gp0Bk6ygTzN5VBgFrhEyBghD++9xRbFDmVShdaRv
         sMlXW0BgPvjHfFelbDDca9LbE1D2RuZBn5gZ7U8DWfegaSGjRxvez9BrO2jnycZucRwl
         4A9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564995; x=1798169795;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfgWNVUJUiW2kN628MGhuG6d66TIh6+gGmq5oVBsnrQ=;
        b=p5clv0axRJP5LLz5guAlxwoH2hGYBG9EgXnAwhyGpPoXdDIGKWtuMEG8AQzjgRNgr2
         qya3gX2UJGNINx3u++r8S7XoLH2N1TOuL+beQBca51DUAdnywfe1PejzW1L0ZwpUfHAd
         p0BBYac4M17mktHmJg2ZoCPvR6J0alZSkBy84R3PoXJcuaPLES0rGhhRaTxE5rXARjyZ
         uVLBUHqtfXnqQrrlloGiLQ6AFJtk16Yi3TUBsqCjQqeBRZMzZGBNMtsCL9XRlzgcyk4s
         7k+OPJFNelqYqTSeThgflr2CGrtEi4dCTvMpKiKbc2ai7GMlk08RNg1+UpdIDN5pqvBT
         tfmQ==
X-Gm-Message-State: AB4q+uHfqUxtDhiJXpE2BcvAhqvIncpTFDz/ELL2JR0PYL/eP+yyhdNm
	C8hEcJV+bXHcgGZrLvBUv+dgeWKZqO672WmooTsoYGcvFoMpvnHUppHH7aWVdsw3ecI=
X-Gm-Gg: AZFdTZdHDTf55EPWWQj+NidWLX3LTMngciycikUTaZx4WcddaeZeuc32RSqVDYoQX2X
	x9SX9+YjQtg0lEQwTXvQVVUI+aJQ5EIrThobvbd4ZzuFxd6nfQOCiDLJIyXuKzOjk/xMe8cvtBA
	eEQkFTMInu7HsAKxotIgbN4Lsltkg5xAFvan+UvGMl8ORoynwRySyMJoXt3UOJTXCv7xrzMVL/o
	xbVUKZNc1wzsrF+4wYSpACtcpfqd4A+L2P1/73jfKkbm55i7rpcRAtbVRMJAIxBcnjVAzGPSmYQ
	ymVm0P5VSkELIEzkRVwYUKPPEl1QOUqcZodFCIyoHc/rJn2x+tl9WLQooYtCjdEIFQ0u3OiPPGq
	i9uS7BMBkCko29khxa6TWPUoIzwVCRxhgYyGWA5sqjGLyArM3JMK6ojXSBBCZSGn3ar2XdWxwqV
	kQ9Z/qczWUc8234zgQQ4MgMolqgKhm1RNYUc3f4racnYhU6szi+fD6cPNz+W0d6qSiS3yw77+Ml
	/hVbWDCYbAffk3INhN1IdpdnVn5cgoSkR4M0DZ0nxc6rZ1+dd1zyya+0ApqvBpyz9famAXvx+nf
	jzpEDWa0zAHDfPuSgFEwzZbVYY9Rn1KZLH7XhaK2i5xLlArfFNywgq7bbfl7/x2Cz8l8xouUxnY
	Pe+slt6DDDiPkzxn7NR4KOCP4lndnnbCU294+0/ldL+5RyAm0OiziCGS+7w9l
X-Received: by 2002:a05:600d:1c:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bd9e0bf255mr50691365e9.17.1797564995317;
        Thu, 17 Dec 2026 19:36:35 -0800 (PST)
Received: from u94a (114-140-112-199.adsl.fetnet.net. [114.140.112.199])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6ac6sm84652185ad.62.2026.12.17.19.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:36:34 -0800 (PST)
Date: Fri, 18 Dec 2026 11:36:26 +0800
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Message-ID: <aySp-I25FtQi1Izj@u94a>
References: <20261216145305.510565757@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:41:10PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.

test_progs, test_progs-no_alu32, test_progs-cpuv4, test_maps, test_verifier
in BPF selftests all passes[1] on x86_64.

Tested-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>

1: https://github.com/shunghsiyu/libbpf/actions/runs/50166282616/job/154702246510
