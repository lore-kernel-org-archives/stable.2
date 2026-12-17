Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480904;
	b=D+8jdAPoSR9ZOxznLtT4iLjy0NTBBgKmezwwqe3Lmh7urqrBq1yaWNtYCBeU3qyMkaWt
	 Wl6LgmcKN0vj2u0j4OPXVd60dSw8TB9RbGVfoNZ023m6HTkBGllAj76z2y9dN9T9KKA0j
	 4VBmHvIlcB/pUmrSF5pFhV73vNmCeGzeQv4F3s7F5eFrw1l5Lvp47hY/avPoRNa4+Gwxg
	 xWp5fkRP2swxLoiB8bTmhtjaRcyDslImIFiX/HApLdFM8gFxHC3+Ld10IowTAR09St+GT
	 4fQGmjKg782Yf6wOMdWsulrEPxscefwGYloogkOcwcqkaI/gDwUH3XNDSEwEC0q1qUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/8gorbsVU+UUqT4QCQYBBhrWXoFvswEDDiO5NEKHh6I=;
	b=dknciMiflC2USdPZrWLcjBQ8QT/sQKMkabZjZPYdqXoEvE/m/1iW92evlk0yEOPNw8pj
	 /++CVMH6TGDi+XtaxVEjD+wYyNiH7ZI/oJ/4C8zwmXlq5jkMEt9n7SMe2LW5XmN90Ex7P
	 R0jBcbJoCCMqNfSNqdrlA+gX3z8wNPWfb/cB5JjSrxihEZ9cKBq69rCzCTY5VixiNmlj3
	 4skb+y9rCTXN49MJH6SLAWl86ilXleEWesf/Q0nu79vXbZPNbQCOm1NToPmjLBRU69psg
	 7+yqMDlYidxm/78i07Vicle1wGCfK+YB5XGqvsq8VfiaE6zjt1rcn+VTMhy36kls1zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKIQt01g;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692FA606A321
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692FA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKIQt01g
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso137646a91.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480904; x=1798085704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8gorbsVU+UUqT4QCQYBBhrWXoFvswEDDiO5NEKHh6I=;
        b=gKIQt01gnU1prJWkwavSvhYtA1AtHvbm1DCH7Kl4mnZVWy8CZkCxuAp7Y20naVPqzp
         R7zTEkHZJi8YOcAZ6xCV/tSBttFavpMC3kVTjh/gIWmVX3J3kLRQoDU5ZfWmqHPK8ZN0
         oFMdTtmHiIMMuyfLSfmbD1onozvifpdeR4EHFygqH6vZkC62m7zl3aMxxCoE/QPYu1f7
         z58NhOwGFLSR/NwWYIdAqUQyEEViyF5bX1zXgXzyyA+MTejwveouMx/Ss0ncS0T1dqBL
         S2l0BTfVv8oVFi7qv0g1K/n1B7nF9AvVWMOilJquarQhPLslWDlWp8ZkJdLPEoYmH7cW
         5G4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480904; x=1798085704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8gorbsVU+UUqT4QCQYBBhrWXoFvswEDDiO5NEKHh6I=;
        b=jP+dMiPskxUpVlMVDx4QQqm2SuD63moxwsJ0twKfTXIDGWS00KDYvKMR6qm/tVCe/X
         ptJmus9rfFj8b+OnwM8M4CHBVBF4W3g23JJxmjliinQCdIgJ6F8zXnTKPKCK1dw3zDV8
         la+vw9Ct3R91dc6Vpfoqm90W8lnEcWag321v2eBKIqDcS/4Lb8Ey509C9hkezpupLOZ+
         b2ErbB34zITaUbA2aHRFUwL3zJpehMjeh1IV9Sh9p2owfvo2cDRNounB4vdzfr1Uqf5E
         wtaBMOtyRiFJfB5p79bC+Iosil+efxH5ZB3aTDKNCn8Xr6cL10bcvEpptzeMjrerzSQc
         5HuQ==
X-Forwarded-Encrypted: i=1; AL+hErFSIwnGxKfNLFOKbOB+c5A04zCtc0PBUyP416KJNlhBrD4miTvX3FPel/purGGARuV6zpzFQ+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXBWqApiGwt5B1fDHTRoIhjpp1//6l7mHBGLeE4frX5lYt4kVf
	/4pk8HqjNKDBsN68ZBy6qYnejWrKwovnazIC9ZnsmqMDJSYM9Ns3vL+V93ngQvOD
X-Gm-Gg: AZFdTZcxuLL86f8Jqdwe58Pg6pNIugRI5EqBsQkIqw1yadvcSjSLSYhkV/jTF5ap5Wv
	n9GnOQBySraMm+FB42xACGNlZIQ/ZQAPoX9wkWDk4vdFPzl1vZNYiYD6yQiKrsdhhF7Di2R+cf0
	vtXDe8vBjNIQC8pybO3QixZUVeDQPOh4wZ5YzR9qvWqFv4b6NVLdMis1GyqiCW+YYD3EtbmjCbS
	v40aF9znK5XmEU0PB4b0tc2RJOtB71RYiTbfZX1Sxj0jXrYOyQlXOWu25u2+ImuX3LLpjWGghrE
	+1YvG1nZCvaCYc9dsjglVRLJAXCKvHPyxRWsKOrWsBI98ZxE0tKVnCVEWN5yeTtG/Ay5GHukWbG
	Md2DgHop8W6LcOd1F0aDWa/Q3JxO/IzSewJ7n8NOW9jja5Gu3g6Ucvr6h8Y858w9h1T7P6Ez39w
	Dv/TnF8oDxKPRJTpj5isO4zftC1LOjBzIAM0vwsW/7hlbI5gB/0kMi5hkax/1qu3ts1wYOfFKxr
	ij0Fgj7G0VadeXKxXPaJKCb27goO4RFRIYNRUFHQj4PaBkyHsVdNK3n2zX8tc3r/LQHgBNu1ZYg
	5hiojm5wUHu/2xCzjvnNQXnV0agxOStbDaO0gZWoNaM4ppXElrnfkTUlDJOofAlVD/BZqDuXLJQ
	GFIHiCJE=
X-Received: by 2002:a17:90b:4c87:b0:3b9:59e5:47c with SMTP id 98e67ed59e1d1-3b9701a473dmr398126a91.44.1797480903655;
        Wed, 16 Dec 2026 20:15:03 -0800 (PST)
Received: from [10.222.2.168] ([59.20.222.203])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm14083996a91.6.2026.12.16.20.14.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:15:03 -0800 (PST)
Message-ID: <d2dbbe44-e481-4980-9905-8dca2124b20d@gmail.com>
Date: Thu, 17 Dec 2026 13:14:58 +0900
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145329.350441726@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 23:37, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:43 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.69-rc1.gz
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

6.18.69-rc1 was built and booted successfully on my system 
without any notable regressions.

Distribution: Arch Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 6.18.69-rc1-myllvm-gbf93d52fcb62 (user1@arch-zenbook) (clang version 23.1.7, LLD 23.1.7) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 11:57:32 KST 2026

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin

