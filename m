Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489253;
	b=3RLuBDftqebptjue8crN3WSL+Mg/xC09Dzck9jR+uqZH6L3XysAiw9IYmGNOjGuSzrD6
	 sofkHZtkFzkbqkugNCzBinVCxNL1lEupbOU8b29Q58oAD60+GWq3KTcsd/kaOxXfMLt4c
	 Pkq90XScvBVFonainzNcR4S69+UBpjfxtFD95HbppdEviobqubLuOFZxgZjUifULS5C/B
	 JXFMYJAWhEjNIiYZNEl+z3ss7TN7SBK1Jjk9ejJWIzNKhFZPlKFllZohPZQXMB+dbUiD8
	 w8Kvc3ycVrsD0SyxLQmbhmEw6QhoQ1NMdAQCav9sfSS+jfv0RnH+JBenzELLLs2Z1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mz+54WPNmcWipfZRBbSY4keLaX2z6vbtjeTSqL+RlK0=;
	b=iMCqOHrt3zHWvfkTd1h7Um/6oOIVZpsEENNa38ZFwZiidpPUiuum0E0eWUZRZa7z+0L/
	 t+CSMpEcweJWYITfqx1mfY4YRRczaSjrP39uY/4jegtoPHfkHla8jDn3K6Wz8lGiJ1QTz
	 CV7NPb9KCLcAMlu6Y4G1DgJeZbxo3k8oey6kKSoavgzoeCpkW+Y6EeiNKQF4u1xz/OdDn
	 cZ8+OrQhuBH+SLK8FotjSbMM7a6ncsAaEyLUJXkPX720o+4ePtBN/adD21/YQUw1v3QzS
	 XPJQY/YtvVO4DMw0AoRjIFCeHFZkA4ihkreAE0yT3r3KY4Gz7AHy+M0infXzyK75Zlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Rr47doz3;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A17D606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 16:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A17D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Rr47doz3
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-53dda625f63so1300724b6e.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 08:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796489251; x=1797094051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mz+54WPNmcWipfZRBbSY4keLaX2z6vbtjeTSqL+RlK0=;
        b=Rr47doz3yUWbc1VmYeG2GvcGAmMdi9s6V9LaCrsAEBe1XFNfZHXhCADxKG5kF/ddaS
         YSmX2pBGmtaNiYLxyXRQ2YFKV2/i9wO6t38fZvqoO+FJw5iVn+QedpGGAnAU8wMofOlX
         xpM+2q2ibwYjGpEOLYwbCjBgv9+nbSW8el0so=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489251; x=1797094051;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mz+54WPNmcWipfZRBbSY4keLaX2z6vbtjeTSqL+RlK0=;
        b=tjgiyyvZ4Ao6bR0JdRJI9yQTo7UdMyYnCP0a8N2K30msk8aBV7NstKqVDonmuydnJ/
         YXl4ajGyDZUNySmgwL9tUb4Rqu49Vl3XMuyOFaPG3kDvVt24C9ezDje1zEe1S8uSYP1d
         v66GioDUO3VX8fUbZYuKFQMk++rMh2B9BPMX3dLppJnxhpn68FAHQsyIQZHpRnCZ4H7j
         lBTKR3ztNTQvoIDYlfz1smdxezg7P01jssisLB7Bb+wgEy9HBBnVpJ1efWNkAHDpS4vK
         XJWehEmiJKZC8U+MKc9bTk0ukHKzM761wScFPiT9+GfWJ6wGb790OzvjFmdPcBWQYAG6
         JmVg==
X-Forwarded-Encrypted: i=1; AL+hErGbu2J+VvT+JGqeQAcZGDFT8pYiRxu2sbUjUHl3nC+AwOVCe+tPqPxtXamLFah9Lx5dTJq7aGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Z6C+CQ0srsmSmHuN+jGCf2VYdG1TK7Su/aGTmy1W1ej2duw4+
	jUpGv7AJ4Z3WYHzh+8Q2yFVKTG6DVeCVQf7eOHamcZRRIFpsBKYphuu3/OvqezFGpbc=
X-Gm-Gg: AZFdTZdA5iVEkN5BPpfwUWLOUrdeMPayaMriAT4RgmIiI+Kl2x+CLntgwWojirpOlY/
	eVhzU4PSQL/iXAcYFa3r2neTCYiwKxOAlWTIUM+sC3IwkxnwRkmoMs2/L6yhU4bDoqOXVtJnrcm
	DkwgrDSvXtAnh3CYAFsjn+huIQ51Bi5YxsBYSmvZmv65CExfz64RmtQ9+20iirCietqJ8EYBW93
	/x8IvREhGa0cXVQcyAeJOUz6L+76GrSNL16S4uKVJLxPhhqT+zhkS4V3o4Pn5/ffA070BdHwA2b
	llaAOtfDlHbq3KE71Nad+ycAESv6DC0xqHlG3gY7Sh8HqnaxfJVvvxkhBdjZtRDm3LykqGgwg/9
	FwNz9+gH5O1XksCOjtM/GVfs2KfxCkeiC9Fnj39Uhpt9Q/VtmRvtVEJwaCm7hjCxQ3ssH4Ft9WO
	is23oQIoDdqABoUsVO/JV5KP4wWiCecHCEA106H0gS+BG8AYfZ4yAlsm4FLSB05UKpVHbcqrCdA
	u64RR+4hkLR6FE7uX22h7v0nf0LLaP4yczd2Fm5MeAV/RTOMZJH5+akRNeStmXwE370rae/1mHR
	Dxe+CDOcMoZ1mWOaUw1wrcnQS6heP92sg8gj
X-Received: by 2002:a05:6808:1998:b0:4b5:5bfd:518f with SMTP id 5614622812f47-57f20791135mr6428277b6e.21.1796489251051;
        Sat, 05 Dec 2026 08:47:31 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c00ab0e7sm3578676fac.10.2026.12.05.08.47.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:47:30 -0800 (PST)
Message-ID: <60c045d8-e4bc-460f-a665-8c6a495a0562@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:47:26 -0700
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:52, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:52 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.194-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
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
