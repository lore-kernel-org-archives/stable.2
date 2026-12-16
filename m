Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460882;
	b=qGMiKQTbhBpaBCkFvmF01We8tchRS/A+9U8hJW7sl302AG/civzslVDKS7sTIEs8K7/5
	 0YvuPhU++EsH2g+ShHXd1A/ypp5e9LZ4EM0A2ssJm+au3NlOZz1FVGs7+Qm49mTsezLSv
	 da9CYEm8ZLV9rCbOJECWt6PK+uliK14P7RDAYmpO9A5Qat7Sm3amuBJNhl4q7UzRKtMZD
	 W5u5t3bUOAkQ8jfkYfvsdk30R2M3C45u9Axsa/iTF05h/X2BOsVZ+LlYFknaD4ffWNh8J
	 m5UlTQL1OqBotBAc8INVetKZZmaJWw/ZgJ2oREwSZpHyvgZFW8ue0O8gDBPWx09Evww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TzYF5fLATObnP5A4jSRpeGBjkmNDfRXdd6dt73v2BiE=;
	b=Si5DIGcVQ00EGmYtgLOOLjOPceCX4J4DzQWgQ2wWsefJ65MipKS5ZBXFCXFszBtu840F
	 oiNmWF7esp0Jj30xnlKeqe5f+o+7vmlyJvd2ETZJRj305mmXx+2tEVEuzuFOTH3UX5J0P
	 pSZ3zegOzWs0YeT+RaRoQosmVfoc3r3XkinrJSp0w/wJKV0DPDVkXOsWw1gL1gby+317M
	 iawOBI0Vzj2w9EQBzFlylXnrj35GvOV++eZCKGe3xxnADo186EdSEO57E2cf86E0Zf3lM
	 JSztgFIXyqk7sTH4DrG1SywteHWx7Xw4ffbQJ5joH83Cj7Fy7qkXe/QbQk1R52bk8yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbwNSNz1;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6018606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 22:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6018606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbwNSNz1
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56031b4d70eso1463891cf.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797460881; x=1798065681; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TzYF5fLATObnP5A4jSRpeGBjkmNDfRXdd6dt73v2BiE=;
        b=nbwNSNz1/AAanzIJxHdEAKkcF0x379Hryw7t85YdCbWzkjV5e24AoAybj5RJA8VwsR
         aM2IwHZrXCKLg8Hc4srbq+11x8KOlPHX0UsvGpnAPriMfGZZ5j+X+pynVJtxJ+tJDHux
         Kkw7lnYeGRqVaY0kDuh4mLX+wbnLFKcXINg8I85gSXWpdphA8EYXKkKNRzCV08mnzZZ9
         duiel+z2ItWOnpTuOX4zHdUv3Ekq9D5XPkyGrQ9FFxTZ89ja5yIuxDR4FMXqJjdyhcqw
         aMrSiLxngFeaQ91oCiv9M9iBoUG0cetczRg4aqzpq4NvUnSdhNxwUoYYIKfxAH4WDG+d
         O/YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460881; x=1798065681;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TzYF5fLATObnP5A4jSRpeGBjkmNDfRXdd6dt73v2BiE=;
        b=EN/O5M5YWXajGSj8dNiki2wasUs1hNyt6El9mRo/pt8fI8N56ljUE7XFxL0UIvf6CU
         Z5wtuzbtxDMzetCkETl6/gkNbgmJdl18XG+XtIjoUz/pwbkCtwrJmzia8jPa+W6jJwxT
         8FT/aep5Ihi9L+avD1+ApnFj/Gu57/2cynI1GX81H9Nqnm6WAkr/IK0gDyOWoxQ8YlbT
         Z8cHlz6x9pt8RfE7WyPazvHyhjpp/QtFARKUF0sl95iMoGhdW86k+e7LaTM1p3rUmtfI
         XCVr00SvmryKkmaiygkfEAuJ/kQC1XmdY2UBJiRlgS+YlHf2C5Kr25XHKgChnfdVEcPb
         SEKw==
X-Forwarded-Encrypted: i=1; AL+hErEHklk/ALAAfjudnXNt01h6ttoHcPIaeNBP6f6+YIs7Edaz2BF3IwaRjlasSv8/goe9kh5zx/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKnBS/3gL2cQmiUPqlXgnqsGiasBjvZ8GpKgRIVWaodcyzw90C
	pGR9nsMPlq8Hu2Vfe95GVt/fkTj034H1bGrgfWXPRk1TsQTlPnRV2G/p
X-Gm-Gg: AZFdTZf4btyt8fuZ9oD0LMewwE/8elbZQrTnMio2sdxDXmnUCiPlnPKEN3XZNPhbHPI
	Gaqpv1yv5B19KblilARcFEY5XahhGPeaKqbcVVYl+ar+voeo7nrCFfrjX8bZLNNa3Nh64SxaxTR
	tGMsz4jo0+dZ6gA+EWUHhW2LLZiGFJuwXjCG5x7Mo4Ll1nPy8Bhb0hgHDDrhy2eeuSHq/wA6QW5
	MRNmjel6IbIAgvBOJK45vM6+0XMQdiCmRO/5lNFjVYBIAWbJkmxSIWCTsktRmDJbr3ewu8hl4tY
	XoYBJNIELA298vRQlyFSoOsgzXCbaVjVsoaN1okn0JHxpPg3h71RoULOhtGsoNb++Qqf8KKksh1
	hqoOm6oR8GnBarMcdHjuUoU99MZ6TcEKCgjwRc/9Ym3qii4qYP2HJtT1gINwf8xdd8MY2XHXT/n
	tBHB+88VepyjUEktE9HO+y9jY6IU0eUAJDnZRL/7z1uc0PSkJCh28kthwqSB7qtqUhECavWiSof
	BmwA0uKFbxht6YnY2n4jaxNFAcWk8X6dja+Lq9puCo9PFMyakm0YeuT6ESuski89+BzjZ45jFaL
	WymrIIpBXbAqdh/bSGYfVMAqyrxcfDxbGIPjxKsUg1h95tpdrTsxWKDkx0FcOKpT3GFDyfdE0Vn
	9lA==
X-Received: by 2002:ac8:5a42:0:b0:55e:afd7:a73b with SMTP id d75a77b69052e-5603fe1f92fmr59066611cf.21.1797460880433;
        Wed, 16 Dec 2026 14:41:20 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0ccc85sm30181921cf.24.2026.12.16.14.41.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 14:41:19 -0800 (PST)
Message-ID: <7cd4b300-8302-4a41-97f4-b05afa9f8e35@gmail.com>
Date: Wed, 16 Dec 2026 14:41:15 -0800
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
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145245.998752809@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:44, Greg Kroah-Hartman wrote:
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

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
