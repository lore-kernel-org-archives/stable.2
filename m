Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888448;
	b=zz2o9+aIvxUPM9jU08VF0/zpNUx2cQ2ajHkpNkritOoZTGSU9jlPdBwjDBt7pb0XGnK8
	 SizJBBpUQM1TQBVHtghKcrC8msnAqLjNaJPJQXZu9N2q2P+q0O0SI5LV2TYUhUVQwDHhq
	 FRpwDHHkdtsh4w7HtdK9U8tsxlUhuvKg25mP7yxgGEYKiGpyszFojpeOHLoT3CikFkj9W
	 euyKmMwKhw9GeaLK7D/gasrnx/hQQaCM44V85OrkgNMSvWOxZB4cnqx84zrX0uOaGMVDm
	 0mcpOHXpPMNGahjNv+xHbK7TuPepvpz64ZTxRCkdZnm7/7qzSqYXh4v4tOvUVQQ9Cvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
	b=DBmPv74THcPKCrk2cVNEisHO94D9dbEYyBSaah1UH6ot+wy3foPrEjmbEu/zJPPGy5eS
	 0qmgJ0s5BdYf0Wu7Vb7WGsiDMeeyVC/dj1LxGK3ECzi34+lkThHH4VUrRiGSSJq1H6Cl9
	 kK6IWxvYnEfz8qQVUZJaIskhTPLuWeaPghav1g/IhjApU0gx1ParLFhOn8f34EBJYDiQu
	 2DBoAdsevwJVXREMzHGCK+mtOHEGLl84FtasMssRBYSuYDNBR4GSQO3W0cZWX76A7zwhN
	 jmkrwlpG5bOqCX1hH0ChuPMnS4Ix1Nl2btQsbuzmCiKQNXUghAUNPEnPnP4cyQvUnqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=L2SIa5bD;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A190606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 21:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A190606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=L2SIa5bD
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8665653f0b6so108373a34.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797888445; x=1798493245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=L2SIa5bDjQLxu3ats6z67arsX2eQos+tQ0hXDl+nphi/9H2SktioMMMXJMgiudq0Us
         lSyDFsbJGx5JPrDkctdWwFv90GdVo/I/6nPgCtmXiY5GICCUkkQK543XdzfKpbz92RSc
         BGA0VVh6FeVDsbOsGyhZsh4fwYXU33pCRkPVE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888445; x=1798493245;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=pP7wZfTQrZYFkPWwx79jHDVJpv/bZVj19T3riMrrIlNvo6TgOVBwiojIL58Cdn2u54
         osZS8f9TUX/K1gHKCiCJQFKUTbhrZtBs/D4eHjcy0VDSOG2vgxES9Fex4/K4AqwbZusC
         mQGZNArLtolS/wWQ+t58kjJ7tp4HOiArUIYzSYuWRPxj8lW7iLo/kMqbcBnysGpaoP8b
         imJxpwK1TKs3JeHrAAaglMIo5lx7EhmHWjZwm4wY8IJxvOJ0CiulFl3/Rd+BSF2Xxlu9
         //vJe3y/9GQVE4eR/8d5/ubtzXbqneGrIBxIz3w/FcBA8CTE+gbBpHaN6qiab3J2U76t
         rG0Q==
X-Forwarded-Encrypted: i=1; AL+hErGpMRXkVUmSc4UZ7B92Hycy3idYnW+yWvkcXD5TxrobSfFn22bbAJCVe5vrjjPvddMCV9fs3+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIbNTzC05kPQvKPtvFrXq4/RDgBBRpCNZYyt4ZU7xWL29+pyDn
	MAw9176b4ENK7SDqbalipDnA/43cYlKdGBdexIBdNNre45j+qjQIDFS8UEwDfD6rjZCg7oj6DnW
	pJBKwx2M=
X-Gm-Gg: AZFdTZc40LuWBT5PO0ZYEtZ8DQLGNX+Dk5TjByU0iGRBUimJRWaZahHsb2ccb27ByZj
	LgUhHA291e5hvL8eQTQ55HpxW3tTEXfJCexRzQHJ5QRLHPYvJKNbQviKcx+BQI/XWwYgDzTyY2U
	Ezu2YjssyQHP0lw5hzQsApaGzrLA4vVrIapHna8iSuCfpOTxG+qmYFbDz9975Tifz6j+Vhs85Y4
	sKjbyCOat/VArJS778d7MduqtuzxKZZaFbAYoUlX6/X6/R+M4YVa6Mp/xgDdHRo/KRAQFN1IUwH
	H0BrmS8lMemMg//2T+xZceqEKuIgPeTsfVxVgTtQep+C4f7p7bi+48jSVHGzxXZ4TLUQ3gKXA+Y
	+MzwTqbB7uCZnC/5ttw49i/U2yzUJKL6vqz8eoCMXnczXGuCp7hKL7chegwX8Leqz+rBRs7jh02
	T5P8GgG3cpGnOWSapDMH2Jc3rdQ6eCzsDkfTAamcEkPor9plQ4WOe9IDgJO8m/w8nTZsSiHJQf5
	X2xTsYxPItXIoFcc2eFA/fWPZJ6W4vhgLP19vfbnEnLGASJaHGP70eWI8TrIqMYY5vtVnaSAJbw
	5LKlB4uP8zZren5hw4Nuran7C7m4WFTWvHHLr2lEWQG7b6N3RugvrTALxHWTXw==
X-Received: by 2002:a05:6830:a253:20b0:866:58b0:e6bb with SMTP id 46e09a7af769-86658b0e96cmr4403702a34.27.1797888445566;
        Mon, 21 Dec 2026 13:27:25 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866569193f6sm7759930a34.8.2026.12.21.13.27.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:27:25 -0800 (PST)
Message-ID: <9351be14-97bc-461a-8dfe-2c435167477c@linuxfoundation.org>
Date: Mon, 21 Dec 2026 14:27:21 -0700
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
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 08:49, Greg Kroah-Hartman wrote:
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
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah
