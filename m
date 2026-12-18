Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565161;
	b=t8Z+rnJy25nnFP+t6bUr/5Jja7ObUPTrMYjfAC8Ka/zuTOO4LQ1PGmpIsrPVnpF/cdPs
	 N4PpMzloPe7ZS1YLyRaMdK+enUKArzZaJfzbE3nKQR2Ni4LLXYVQjYZvLOR6Xl7GdVdlV
	 NVzkN7ha7n3ZGFsdIhaR/2c85OPvTXsS6KnI8itzL+JshgJS6kGlUAh9KIPsLV+UHLHxZ
	 Uu9XY32Qof573WKnTx6x2gyvmtzG4fX6K+v0a6nwQUJwHb/otXGSuX9wDTJzet8DP4RLh
	 N5cWfh5JAVxQPNHPX6X2MLCJtXQzhF63Q3qF1tDbwDQpEiy4IDGlhL7QiZ3UJVOv/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jIT3C1R7MM3NBaTdxTxN7YrpBMXryQBgmzdcbrHOuwI=;
	b=qv7pkxmgYFD1ZQh2Mgq4qOwLnCCeDYzi3+6Lr/YwwoETdU/pgP1OLXbaQ/CJjnaf6QOZ
	 Qo+Vf1vCvMAHbrJbbnwGg1gLRowXQrikBpZADflQB1d90xJjmqxNNmGPJ5bATi6hNUeQI
	 ynMVgY09d6yzOsdrXGUIokTzk9h3WhehDfHOStbZ1V5WJ7XRwuQPwa0CrVPSEYNHCmUM+
	 QGUOzEqn1yCkE4K4kdWz564hlmT+0cC4d0ViOAMtMu0YBYTzl5A6LdK7tBO18ZqlHxWIp
	 rBKBiOian2TEcYwYsl+qqyKTX3H3WUB07ciJRybQzIx3Q/sCWBu6/ZJ5wNCwnSZxH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RL89pwwQ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6D7606A31D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RL89pwwQ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so1359105e9.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797565159; x=1798169959; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIT3C1R7MM3NBaTdxTxN7YrpBMXryQBgmzdcbrHOuwI=;
        b=RL89pwwQ/HmvSMCrkPbmqHlTrrJxhpfCzQyQjjr8M0dYrMhJfwcLGulEXewtqmPSFc
         pCecHCMUGxEar5IOVI4bwDVB6fVZsEcx47nhdZrUT50czHtpryHAwZCt+C/qcwyRSm+/
         rNkR015ddbL20/h4UB9Hbdvqlj6Gpw3rkIJur4335DefctBWHOEfrXbQ+Y9CZaIWSpxR
         uJ6E7bYJQMe9Q+6Ne69SMGHQDx/5GPrgzAqzneKxzzvVW1TVtSQCAx0la3KHoAjseebA
         rNNEJcD355l5Zqrrsyx7TyvAqKuI8saUTNFDxqXgpmoW8gHMW/4wNUcwMMmaOqaH0ILq
         xePQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565159; x=1798169959;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIT3C1R7MM3NBaTdxTxN7YrpBMXryQBgmzdcbrHOuwI=;
        b=D/GFMsvkABzVYSS49DhZ/F9LvrzMpraY7gwahSKuNw8kDMmYK9EPWE+cQ5R6Pd/Z1G
         I7SoS6ueesQlRZYJ+U6xhnK491VNbObZkfQ8BuolPYCEYNQJQGUw387ZW+z7g3LMWUuc
         duCIQc9aKqPrRz9bbq7bUPu/hEeWBvAMpV1fGLhWxi7LEcl5GXHPW2ZwO1IxfX6dPFO4
         tuTjPUwStBD/664B71g7bsXLriXXkSI/cxdFF7Htoxq4tc8AnSb/+id7KtCMQJU3/y+F
         hpGJc4q2Wo3N8CjlJ0DfayC+frVCq4taaT2nk0DqyJYZYKcIirHPyfDrnZbJcFGVfwgq
         9JEQ==
X-Gm-Message-State: AB4q+uF4Yp5oYJxxriRHsTwe6UvOxbdrgPSxQTQ8tt0x7UIfKJEUAdfl
	Uk4wg4ePFVWdnlsEFM6nU2OYmlM51zSwgDO68e4sKzIyDRBNqBMHySgtxsoln/kBg7E=
X-Gm-Gg: AZFdTZcOoFQdHrPwn7/FC2u68+2vY1LWrefFC4Sh+5cm12nqXzBfcyV39x7H/4V9a5o
	vUI7ZZZqRh4OKIZKBjZGeeBhLv5M7jcH+4ao17312p/bOPzTNf39JDlxwd5ezlVD3FaVqhcxIuL
	TDS66D/tOTP6X2HO62ZuzKp61najfzdxkkwuj2tNFiFVMVbYuk71jRiW94dc+MyXwJdLpaPYwZ0
	4tIZUpLQ0PuHGUj+7O9YPTrbygU5z6b9OUjGPb+Zjibrw0V9XCcgIYh/kWx6QUBbOVS1hryeqBe
	3Sn3xHjY+etjm5YT3j97RygvHe5ZzcQOxBBZ20zjL3MQestG0UVcebB2nWeYNFPIXe4VT4Duly9
	Uz5SXNUYE7ENXP/Vj48/0XOr0EFQfZvC3XP6R8IgAd1sBI5pTj0Qbz5c+E0lgIBLGTd3BkMg8XY
	DuY8T+3M50bJan429zQxmTVZugiCF2QEYntbngxovpZnwdPQLCVKLrAQnTlks1ldjYbAGrtZpbJ
	5xDCCuduZ6G2k8RToGhWXSwFr/2GtSFMf/Q7By+yOuFGU9zGgndeVoQr/Jtw+EDRud+UMeX7C2J
	JHQSkKCx4uhzMDTfHRhRtaegrQ0S8jJsWYA5mVjhy5gT1fYq+riFvCeqNgXm4ad6WCfFkQR9Awk
	sb0bGf6AMTekh4fO9+H5nO/gw8HzjbfKAcutNHQnPTfb/JyqQzmXzKBjseKvH
X-Received: by 2002:a05:600c:4c17:b0:4bd:8d60:42e0 with SMTP id 5b1f17b1804b1-4bd9900e904mr72252625e9.11.1797565159242;
        Thu, 17 Dec 2026 19:39:19 -0800 (PST)
Received: from u94a (114-140-112-199.adsl.fetnet.net. [114.140.112.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm19417689a91.2.2026.12.17.19.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:39:18 -0800 (PST)
Date: Fri, 18 Dec 2026 11:39:10 +0800
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Message-ID: <aySqbkxkb_VejTLT@u94a>
References: <20261216145245.998752809@linuxfoundation.org>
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
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:44:17PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
> Anything received after that time might be too late.

test_progs, test_progs-no_alu32, test_progs-cpuv4, test_maps, test_verifier
in BPF selftests all passes[1] on both x86_64 and aarch64.

Tested-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>

1: https://github.com/kernel-patches/linux-stable/actions/runs/49864576032/
