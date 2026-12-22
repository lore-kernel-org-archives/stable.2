Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941817;
	b=THhB2DoiwGSezIy8QERaIhp73gGEQ1V5RipQp1+r4471LjILoo1vGOuRw/puVtmNJBmr
	 vKAxrO3Y8hObHjS2ayP8p0zx7afFvQXXBnuQ9kVbY8Sxc1FfQetiFsJ0OWts/5nFRjNm8
	 FkY3TO9V9JTEPnZr/1iaqaBuTimLrSh079pg4gXumhWsMq8eNb8OL3cH2pvYxNwb6JCcK
	 I4eLcjTpTaBRVN2+iRuENsKVUqrDTM2L+NABCQjIKS6H/ghWhHUG1ClcJhcIuxmw7NnrR
	 wEB8F/AiJ8bn8vJ/EPj+SsC44BZY18j8k/gfsWt0+493prJJ7A/z78h7zASCZwl44pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4HKKyQKPgZYg0DY7Q5DySHEwTnaWiMhxtR6M9Pav390=;
	b=vsV5bZedlzInh3VZckr1p98qcPniROyG6QFaeY0H50MxSy7UAM11vz60EmItpVtiTOwY
	 B1nguJbF6Sd3PE8EmB1CuQYSzAvyaITA6eqr7gujqdMt5uuVd8D9k4FnTNzGeoDrgR/Hl
	 uUOjOSNXzgdmcweiAl8CRMt+sOT296TxYomgc7+opFMzciBPe8ZNLNocWIldbjgXGYwRo
	 3tMAKDwwNWhZW5JFs2+BxzewiSMydmZSpP6/q6qupoTQDNTkq9vh3N6npx9Aq6IOwvvzD
	 /zHu+HX492BfxDfZyfa90cQAzjEj8ZR4YtDVO6Hcewlaf3HQJXUqnuC24jEDQ+hZ3MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xW1+/Esv";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255EA606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xW1+/Esv
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so422582a91.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941816; x=1798546616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HKKyQKPgZYg0DY7Q5DySHEwTnaWiMhxtR6M9Pav390=;
        b=xW1+/EsvpDF1/3yyG56O8QyszO3MgneadoX9A03j5UEgyTWKYNZMETEmwHwEp3vktw
         g7hVXlEkpxw9NpjH5g9A+dlZzOf5ge6gudNC05xWRqYrmubI9UW9sZrEhAN2Oeinx+P/
         hbAcFnyJNN6lsy0kgTsH0KUVUx/lDdYWmTu1jTBQ856WJ/RCpZre4YAkex+AMxGti2CA
         dHO+5gC5rWq6HVZJom8jYp5epwnNxAkpfCHTkFb9V4+pQjC6GUWr0QpLq3/4wDaCnQbC
         6Qp9c9BWvXc+8R8dZmFWHyqfmTx/hax7tkTt8UFOIt6UuC3BkeIDDOs7HZJdoECdSoqp
         u/fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941816; x=1798546616;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4HKKyQKPgZYg0DY7Q5DySHEwTnaWiMhxtR6M9Pav390=;
        b=dbcaW5m9tPZBbSE5Y6BmvdkrAQ8cDW8yLnyx+M6C2S3B+NO2KMuS4ZamGOpfeT0RXR
         PR/tkPkhYjEILzPLNY9oqKq1Lvr0/97bkxN7mzFnXjHsNVSbwzfoQZVyrarhZV1FRMw9
         e26kT5UPARKOVumeqqbU0KTKcqGbTkF1VMuxtdEnDfETQeAM92rBnMy/hfl3AUYd6v4o
         J56QTOywGOtEYUdm5IS9X2j9AvBwdxE74gYtZE1zIdaEXgMjj372TB0WIJH3jFbZMROk
         otHy1n06yRrqXhuobYbzV4AMCnOb6Cpm6ovM0sj5RGDvI0gi/zuaZJTVHpu+ugRMdow8
         gFWw==
X-Forwarded-Encrypted: i=1; AL+hErGDp/NlBulUwtSkPubXki9cjagr5LDk4CyU+iiGq1qVtw1yVh7ew/8s2oRHuVw5P3rSjzHzjOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbkSmrJ1avULHtG05dmhctWAp9OAJfKqdVFDFcW1Xo5LicyaUZ
	TID3TqywqASojAWmCx4JM0uj8A/J1pdzNPD/W2+gmzwTSVKhU7OdY7YH
X-Gm-Gg: AZFdTZd8Cu4PZFeqgXqtYS9hhIcJv27AxM6H+Uwo0SbVpXyDKvbVHT0OUdb2uKtAEh2
	BQwdwgIjn7/QYVE+Vwx8ahj1pd1mHB70xwu4VoDus3I1Cb8zyeWACMo9Z489fyYbKh4D0cT8eiU
	r9SMfEDUsKA8UV+kCqoA+vKI7UOk4EXxGwvpTZ/EfLsADV5HFhHCP0KzB6LwDV83IPstUjkSDGt
	6+xoVYi6ShFKc0plmDybsVoLc8QS0w9erT6v0qTt+o/sby45QzrOeA8BLQgbFN9X6KALwO0Y6l/
	kd70FSFuN6lQaeF5sLU8SxOX4jpI5Yqg2PrL+KbfrTeC33FUfDifg4amUiXlsE9yj3QSmC1R2cd
	QOF33/hJ60cK94hAOEYmoVuL+7/xOrbbArdgjuaCEdpXA59M0Ds20pylCZP6qhtIU+djVCXMw/U
	5pepsSS8UVCtee8rYiKGv8kY6QTmHP0XW8t7bNPyoJkdbm7eqsnY0sh4Vw0i+NVesGIThV7X4dG
	TD6oMhl049gfrYx6TC4R/IqLC5I7HMEtq0SwJr9Q9WNTZgZ122BlPJX4P3rgMROUvv9Pp7LI/Qu
	GAjNNV86gFiMEIXas8Dfj1V2x2KT3NtZXIXQX83IEjomaU3SKgXzEHU8JurDn7fFfF9kmtlUtm1
	nwLz1h/jd
X-Received: by 2002:a17:90b:4b88:b0:3ac:b2e6:317d with SMTP id 98e67ed59e1d1-3bbbb4ba889mr1907054a91.35.1797941816441;
        Tue, 22 Dec 2026 04:16:56 -0800 (PST)
Received: from [172.16.51.50] ([223.48.249.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm16624661a91.1.2026.12.22.04.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:16:56 -0800 (PST)
Message-ID: <eace099c-edbb-4cae-b356-91adac4638cf@gmail.com>
Date: Tue, 22 Dec 2026 21:16:48 +0900
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 00:49, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.71-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
> -------------
Hi, Greg:

6.18.71-rc1 was built and booted successfully on my system.
No regression observed.

I am pleased to see now the distribution patches are no longer
necessary to build the vanilla kernel in OMV, even though I
have not tested with 7.3.11-rc1.

Distribution: OpenMandriva LX (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

[    0.000000] Linux version 6.18.71-rc1-myllvm-g47c8b367caa3 (user1@omv-zenbook) (OpenMandriva 23.1.8-2 clang version 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/clang 4998b793c17ac742a8b30428c93d882c50fe7fce), OpenMandriva 23.1.8-2 LLD 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/llvm 4998b793c17ac742a8b30428c93d882c50fe7fce)) #1 SMP PREEMPT_DYNAMIC Tue Dec 22 21:02:27 KST 2026


Best,
Joungmin
