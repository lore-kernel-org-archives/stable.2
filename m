Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960343;
	b=CRnExYnzxv1NzXRrisJ16cCBkgKWdC0B9NHDXdgEmGpTlsy0TOJdhhZUZoa/Bhj0f7TB
	 fMVfVcvfrknxgB403Ms0SYKpzffqPd2EshoREM6heU5W7EBEFzsEviOFMNE925fFN3qAC
	 KHJtT9UpRGVlDkNMmrYeF8n8H62NJCSDNRIpeFl44/hBWm4R36ZW/k0V/7msyTUG+Ew8u
	 gaAqUeYgOnkxaLdPmzxq3gUm4ZLL9DgzYNJ2xgIpTI5HJVOJRKs1mb2lR4IKicQSTF+AQ
	 Wbl4W4TTO6LMTRPdR6Soj9ABAZ9O8m1uzOrBWjvHFL8qy6Ug77w4MRUK9hhcC3dhCqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7ODEoPkxINmYEh2DDWSVTP3Dj8zwj6oGLopQP+mXyXU=;
	b=1gjSv+HDQ2iRFu2f0GtkomrvKH39F13UZL2knEPgRGFusQjLof+9Z4C6bGnIwDYsMeu7
	 CI+LRAJJNjRNzWq4MBDEDI3TwH9NTmBy5EMl6ccGFdRRARsNwrDaR6yxPPLIF8XvXjxfQ
	 6t9BDweDULjKbiybCycuMLx9xOINTY6hCg3QvH6eeLNEJph8wplaIejWCdSpZowLYQjNR
	 sJWYs+bYY8ypJyvrLxX6Q96qRfVhPLW2Rum/i/7zso/5HDEYvu1tiygwvg9ts62AiwRhU
	 gq/11WJLLEg38n4aFs9HhdSNGRPlMI9jtoxO690N3q714u9x4FZgjzwgsX1U0hyNv7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=cpRXrvlg;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2C7606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D2C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=cpRXrvlg
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso50530f8f.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796960342; x=1797565142; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7ODEoPkxINmYEh2DDWSVTP3Dj8zwj6oGLopQP+mXyXU=;
        b=cpRXrvlgEOXQtsrTZM2ZYd6m9xbr47sj3mSIRs1VvlZywYxngFsO01eSf/H2y5Y6AS
         WZyn+Xk3agvbuJYkWzY+5IUQGo71JO7voxDTrqasgDOnmI5TCNf5FSrffglp03YHaRb+
         FBWd+nb63DtXUuQObdO3JfJlvWNVWLviE1lAncDMaaj+Z3JTyYZaIqf2FiRm4ARXkwSr
         iOx5XhRNEGQlCRTQpIIwD9J8lLcE8WPf29cdkwATdqAi1U1DF25of7qZ/9U8iY98PPfZ
         aTnUBmcECQdBHbpQackEk8qZL5p0BHmPOhK5q2YNC4S95CIqKhBjLtWd79Je8WrZhzPe
         Y+Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960342; x=1797565142;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ODEoPkxINmYEh2DDWSVTP3Dj8zwj6oGLopQP+mXyXU=;
        b=jFZopE+OCDHMyh0cfir8S3azTWWr9YavuYVgpXem0BAeJFtn0DauPZ29s2tEPpTZPn
         g9roY5Gbkt1KqG5hv07JSmxLjxLN2KbESxcbDR8LAMw3oyv5dcoPJxD46sGekXdvU/hm
         iIr/cVUu9hNmmb9rAeh5r/PoR06T3AdCtO5qTqPnutPBqbFUK00SYY/puk3KLemDsLPW
         JHhOUfI6lgjq/AMB9rLthUvXj0Z1LwLfVymEBsJfc3wkKUeFs0nTC4gjDSn5cYqKWcxs
         PO9ZupyF/L7HZo9k2Qgi0EYu0Sne0rnJivhBvco32ZUOnW2qViQDgWGUfxW2a5X78yez
         NrBg==
X-Forwarded-Encrypted: i=1; AL+hErHdz0EArdFEPc37fDPf3mDgrEQCIrwSdgO2Y51wu3IvkNHK99zTcPQi0R6j0ho9ax+IqiPxhxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwTCbgWBRwXsRED9pOfM8RMWTAvvAazzYEX9IGkXJYsx3Lkw5x
	OQL5S5itB/+7p8yabLkXBQ1MJl7YiXI5SoLdZpdyym4R/OZPdmcv6Ho=
X-Gm-Gg: AZFdTZfIEIAzD2oig6uWFkt2Zj9xpqhMaNetUDKcuZXfOmqVKFmWC1txagnLYHpG9f+
	75tyRg7M0M9JDOLQvbvJjmUyhY+FrDGg0n8qNzr/zrm/yQ6FzDniy0doNzLugfxoSWL5KczeQqP
	YlUmPvsvvlUSyCD8XlA4zOUResNYeoVH+VsHhO1b09u5NQfu467uokkPLVESB+ftjnixCnyx7jj
	P4nNqF4t0kB7VETM+2bwzyQZOvtkI7dlg1kbkb+/QwfnC93NoOnt2UFi7LI0prDjgs87Vnx6OdM
	fuvOjq7C622XXXB6Om17G8TlfWPCTk3X5KFsHVPPjc7tVkFCncZ/i3DTuMjFvDdW3E6/1Sgr21x
	d5la4H1hFWKGO8Pf3FeI/wp+hxdGm5Sri6B1Th+DFedbRvieQjQTkJCGWD+GitIR39PwTqC0WzV
	aOmtW6IqU9ft7onT3JcUS4FP5P68qnclHH/g9HcZ1fzpSp0y52E174EyTKS74kDXQ1dQ7BstvDy
	EwavXEwqd19dmCNgicc0CHN4NQByYy0Wscily5wq5nl2WYjCjJqGXva23mOGrjPN+uQ0HkDlFmM
	TxvO5M7LB6WfZVtQVA1Nf3ADnN9HAFGqwuY2qqNS+ZN/Kas4evu6DB58E+xhAHAy/52G+O3X0U4
	zjGhMJw==
X-Received: by 2002:a05:6000:40c8:b0:48f:bba5:732e with SMTP id ffacd0b85a97d-4e33e59fec6mr1628462f8f.57.1796960341751;
        Thu, 10 Dec 2026 19:39:01 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79946sm2374558f8f.24.2026.12.10.19.39.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 19:39:01 -0800 (PST)
Message-ID: <c9155bc7-6cc1-4ee3-8074-b4c89ef94896@googlemail.com>
Date: Fri, 11 Dec 2026 04:39:00 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.6 000/502] 6.6.165-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.102649807@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 10.12.2026 um 14:32 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 502 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


I don't see the build error in `fs/nfs/nfs4proc.c` that Brett and Miguel reported, but in my .config I have:

CONFIG_NFS_FS=m
CONFIG_NFS_V2=m
CONFIG_NFS_V3=m
CONFIG_NFS_V3_ACL=y
CONFIG_NFS_V4=m
CONFIG_NFS_SWAP=y
CONFIG_NFS_V4_1=y
CONFIG_NFS_V4_2=y

which might explain why I'm not seeing this.


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
