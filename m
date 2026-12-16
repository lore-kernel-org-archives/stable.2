Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463254;
	b=NjX048fct3Mvhg4X5WJnILWvAvvUAQ6drdJCfO2qzdiWXUBmV6s0If38bvsfu5z5lfHl
	 yEfQdLUVT8sQx5Srs3BuqfDPCBplwqiec5OjzigN3PC/CA8vZHwqSyURSmtqol3Na3thn
	 7hwPtjOwjee4lGe+smPzeagDbJPAf0J00ue9PVap0IyLJZfgSGBnOOj4BO3WG3ATPW6gi
	 sm+zmh1JCrU1aS7buaxNFXPlSXT4SoiTtzuiNAmDwKrKk8pP31GXOEO/G2Qcs4VVf8nyd
	 asguKrBb5YYWSU1rneASFAiYZJ5fhJXX/zTbCfQVuHMnkjs+a0cLDecH7e2553ajn3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J89quf+rJSC65Z8YbJnv7nIDVeDUW9+pExruzfAG38w=;
	b=RoIJ57sNAsn1ct87ECu3nU9U6EF+ixDmGVreMXKJQV/h7K1IgL4YkEYM7Cg3bC/4bJnS
	 RGvdJYUVAdC8oVtcRmV7Oo7ZvMw3eIrmryXyUtwMWOYavZhGxP84F88eI8vu4wGoOJOAN
	 +ARfNKICf8oWzOoWI/v9IvQWrwwpTtww02VIxSklXHBSuEYiBh9p8fvk3XMYFyHxHRzG4
	 kjnKCdhWlKHGBiTnk1sJzqydd0C3Rg65Fv196PXvXBrRCJMPWCveOxY15KAcbCzS2CP1z
	 QsZMl41eK8qY2p9JWE38uA9kpEILDnEif+p/mdCmCprgd6JjNmyNZqjlk9v8Gwy/cKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=I4IuCcxi;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3773606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3773606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=I4IuCcxi
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so127288eaf.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463252; x=1798068052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J89quf+rJSC65Z8YbJnv7nIDVeDUW9+pExruzfAG38w=;
        b=I4IuCcxi2pKLj8m4ysDwmP1yhTk1X6X5ifGEQl0RdA5zjXXCrTibXRT1YjL71yL92I
         QLYS7v3oK3+ne65jwkvTbh05bO3hbt33DvimWvyI2azHu/DhmqXopucwSS7josqgI6+Y
         BfW8lXBncJUAMro7S/fOkiYqLQZkQ29eJ1FCs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463252; x=1798068052;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J89quf+rJSC65Z8YbJnv7nIDVeDUW9+pExruzfAG38w=;
        b=gUihO/mbeKYz3ADEGDu1s+Ippl1MQcJ7VSBLkuZNd1DC92VPR209PTBpDnpX1o1ow2
         zjghD7liW9x/DY1zEEdTqH5wvoA5PV8pogoPsgwA4DDTv5fJDhizjQzFJ1bNCiD/e5+8
         GqQSrpwKvIrdAr5PCkslvxIGLJSiZWRYTBE057XsmCuC88Daz9xsTfqVnn5d5WLay7ib
         m6SuHDyR+h2BqhH8WrK0dt7lthx9RFmFicyal8ubR4K0UyhFhq8TK7r3kCaWZfk3QZ1X
         xssqeCssNLguk+5lPF1R1bVybtTNyFzcfGus4JhqS1/mllOefI92ciMpYyNj6bx8fwjX
         cbWg==
X-Forwarded-Encrypted: i=1; AL+hErE9ejckcXi7g+zA16RQr0hLLaHATAgnOmxvMTmBH4G794uHQY3gHK5zJ2WtqC1cWRXb1htiY+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEumfd/pXLhJSKdYt6rSFRD4/ZzIGHd0+Z2n+7hAKallCUyVYT1
	pZ1BOUiAxw4S44aDDHa1GyxssTq9yACO157D+PE51Ue6OYA17t0BQCiPh3aU8ZTYaRQ=
X-Gm-Gg: AZFdTZeEh7kj+IgKF8wASK267OBUK6hJ46h2tVzkwmSGFNS29wKiqhjLQ7Dyg9PqfYf
	z1XXx3PW9w/ASceWh9Pu29NVWeb/slkwj9majwDLApQzoOGaaYm1adxP84YRHy5FgyQJpVb45uv
	y46BSKOzqvaR8whnlYZgcdUIYl+oJ0brtyt4B4PZJzD7NwtGusMv12qLj+0ViRD/cc8ZHd4JNC0
	CvkPauQrjFjq69qCJwdBimCo8yFEF3NVznUNmNfzsm0d0Ea5bah3lY4UI68cZa+Q0Npb/h7BJWc
	Tz+Xo5e3vV8Xb8jkEdMnmcJgaJP9Y6BT0xc/yGNjFmYi+3tb+9QMkD+yKRqRQQPBl4cwPQPSVgJ
	0ds6yJ91LgY2tOSQZ5C523sFDkdFJaz80hNZU9pXaqPafACqMbKmtZlkymQF+JO4YjLP/4olfjx
	Sby6FLguTpFvqnN0YXbVR0CBf1rE114+Fayr6OSnkt0+cikzUBL3LOolYcWcLDJMDAe3pKxc4Z8
	ZbPLa30+oZ8y3WN4bGofTmvCnocyAdFtbFWDnUVbTa/D5NMjwJmB47F4X+u4inUaxSONRFx9uRJ
	+4uVQ7diCryVNT4r0xYxWzy1JXL7H992Zhnjc/qv43+bYOjBLryrFZBzuIdO
X-Received: by 2002:a05:6820:612:b0:71a:ee95:bfcb with SMTP id 006d021491bc7-725da69d69cmr68585eaf.69.1797463251858;
        Wed, 16 Dec 2026 15:20:51 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865962017b2sm7182534a34.25.2026.12.16.15.20.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:20:50 -0800 (PST)
Message-ID: <915b2f91-65d2-4164-aba8-b9d52435f8bf@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:20:48 -0700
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:44, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.196-rc1.gz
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

