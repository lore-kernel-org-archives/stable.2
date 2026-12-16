Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463088;
	b=Pa2mvCWUqW5ZxXKaiwTK6y+bhXMk7NF6FFLZTdP0pBaaxuJOfDlWH/YTFF3+Cs5K1lHY
	 qY9eHC0tYKdIMpFdqQtR62PcNzC8RiXkuMCDspPEhOcGKISr9YkmamrvnanKFKV7WUi1H
	 o/SV48MRMaF/AamtH7bvkCVT9ysE7m6w/s0tANoyVbFaIIdoYEsGGtyT1otSTO++KPhIj
	 eJPBPPpKjlMguQ4k9sF17CXZsDlXSlb+r/p7l3sOBhkmdOAcshGp9lPfHaZ5aAXTX9mk3
	 G2HpoghATU8e8Sqsoh8IeQMQYMgKbZW1CL/7ZIjSQTCWROTX+wumLRv35ccn+5zNYxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S18EUWedNz3e2+j20wplupWu2smMThhG9GtfueohUBk=;
	b=hmRHaJjU21sHmcANRxifR6R04CZfh8zXQkmlA491a5GINQquuAHclnvm3CUjGaFDYh77
	 yB9xPetDp9pSyJ6R0oT1hlCZOwxZkuaeBq1ZQneSx3PwE+ChSMbBL65urzZrmxB/gTaDy
	 If85WMAX+EkLpwQJ0XlB4YEUIPMgD/SZ8HRZzTO+n0T6xPmE739lEe64aKCrG4dYCZMP6
	 27RAk8tA19Cnvva0L+QIuO+Fjo76UPGGSvfE0LIOtV75ic+QmxkyuPWyiawSb+XuAkiZt
	 uXMAQh3xu/rXqbBTFa6yQ4nAESJqQjztIs73otZl/4pKXiWS9c8i/s/PxNgTHvH9IHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=EBYHVFvs;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FB6606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2FB6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=EBYHVFvs
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57ed36fe639so102559b6e.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463085; x=1798067885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S18EUWedNz3e2+j20wplupWu2smMThhG9GtfueohUBk=;
        b=EBYHVFvs2+nbiJu/qWAir2Mc/rY4xIapTPPC4cpHzu8pDnLD+/vR7oyWGv7Dy382dk
         3YQuHK5ftGtXB6UMsraBw7ahG/1XTv+CVX4M02ErbMsbumsZ88rgBnCIbg8mM9fPFguo
         /+hA2bg5hAtlCmaQN32E1i1W3t7rhvBOHIYPg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463085; x=1798067885;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S18EUWedNz3e2+j20wplupWu2smMThhG9GtfueohUBk=;
        b=g4TLegTkpKMzaGEz2sk+SC2BGuy6HUZkWHUmn4UkPFqjGcoVdQVtJ4cnVGNrRqxC21
         gB8rgMlEUSpd/H+tIqhOaUKxT9q6m1BJ50xon1BmhYqLdRHeWp2LSqfgv7Xn75X+MiIj
         +cUNXXDL4rkvY1WtATycAtMKLNWpF5ha88glYmJ5oIb0bVQoo0IMo2Khcv/6miaDKjXT
         ItlymEZjR7otL9waZP3D9mx5NzM/TtWmGW648v3Tjt9g4+dh4fQPQBMDDXHiTZII1vz1
         cF1BAxaVMx5DKqPAYf4i8mUf9PbJLCycHZCtUpn2jVYjyDyCTYkBba1J8s6z4AJBygoO
         0jyA==
X-Forwarded-Encrypted: i=1; AL+hErEyLsZViyzCANbQQpl87rCAFHcpEQEXlLGs781zgXcuqA9XPUIByim531uTm0gmseJfWbjL4tw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE30osbXJ88JnXidXBHBqV4MCeoeknBPyDR/TVmN2GGt+kfUSiF
	ZLPAXWdOXqwRl7iXfj0RJ/HTQKmJKJgDQRZ6/af34EmhH/6q1ZJ3q+f4e21hjOcoSwU=
X-Gm-Gg: AZFdTZe/RVUZifNkdeNHiPvw5Rw0XtjBaWYVkKM1VUg9rlYflM1fXZqAxurZSRGvhqh
	y5FlhvAXaBatYhQAlbpvMCrHkZa9uSu8RpCbiGuKeSd5U48us9mXeL9Laa6SHXeDKrRWetPJWDt
	OAjnEcEPzOI+lmjxv9TaEVxq+2DH4MUwY83MT7jSWtL8U6Sm7yIs+f5y7OUJ+cjmVof+qevbsus
	Cz/NEbFvgz8Wt4XPZy/dpP4Jzs0lmjJwgIQmmpT8L0L4oYdCiMnbf8Y53TTLPNOA0FAtAY7UgWF
	6gzkGwIlq7iTYyyJLKp7TDAsp6hjFUgRIe3UBJVtBO+zbzjlgVeY2RRPXB2hbjZFpCOOWhbouJ1
	iIvsFaG2KgyCwaXNMO+wCHVIVTlqpJiab9WE8xzx5I81F6oNOXth7uVILP5XsMNGL2wKZ62vWj0
	97wfsG5nmNcHl5N88V/0798kDoTqNstoMO46atEJ6MeSoKIUg2Ur9OuqyXId1uszrHILygHLTaS
	KkFgVt0e6iGEKZx+b9XoicjAJLpu8WTacYaCjSsC2gsYZEQYCFrtR7r9/8v6+7D8MsY6gvfES/U
	5AoGAq390vC/q6JbjiONsZjOvVIRfZJUBPrAbJyDKSyDWPCTLB66pR2GxYii
X-Received: by 2002:a05:6808:6410:b0:4f3:e98f:fa26 with SMTP id 5614622812f47-581f2227c8fmr4292867b6e.58.1797463085634;
        Wed, 16 Dec 2026 15:18:05 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm5362573b6e.12.2026.12.16.15.18.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:18:04 -0800 (PST)
Message-ID: <e5643c1a-d66a-4fcc-96ca-81e695696f2e@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:18:02 -0700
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:35, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.10-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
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
