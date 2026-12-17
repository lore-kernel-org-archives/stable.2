Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546894;
	b=JmOEnfWubT6+j5zu953wOOs1Mt9+NDuBp+z7UiA9uuN0UtchQ20yQZiN33ow2KVbFTWW
	 te0x4EgCSXUR5Wo/q8ySuwivE07v93jGIEIA+8d3KA69QB3tfPt0eo1d6TLhs+JEZsogi
	 M549zsHJGnhn9pSAX+h6h0ahOFchhxFY+ClJOR0ZEvxsCNa61R3A6epAIjQrgk8+jjz5c
	 Do9oLVsmkMO9/bJbnn76s4/Euiusw8i6g212y+x4KWzPSlIbYdgnIKl6tOgNAbQp5j0GK
	 3e/QoYLZKPyyzP4wb38i8sR09JmHLLcLOp49lgLd1QcWtzE0PeeA+WCVOIuC5kCULrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZkmTAKaQUJ65N7M30B49sooWijhWSOLQJzcgqyIUuuk=;
	b=xHFrWk84kaiqojhvkDvVKBedOd6sBs/KNiHQpVq7jkovmnPM59565W9B/OT20dJxy1vR
	 97TM6FYehgprVHkgOz7KYoB3OG7RBC21nmbYYK5kf0ft/tFNL1cpQlzdpt2RZ4Wsf8Nbp
	 9IhV5WHyr+sxgor8OTWJZJNJhO9LjFA2fRzUYfcO7C0Ff2B3dpYKRCTIfIPMvzwsm/Oei
	 ZBadx7aQolNcmrrsNwbNQCO4ZNjP4Eeg118FZoRRhouwhm55CejEz5J5z3sQiLV9xWShc
	 oiBeuIZ4qIpDk4ZUlLOysAtZK5SM6Bwe7jzQ3X6I6YJaWaD8G+41SVlUozuSLfjV7yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zECuPmZs;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7E8606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F7E8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zECuPmZs
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c93485068so109645985a.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546893; x=1798151693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZkmTAKaQUJ65N7M30B49sooWijhWSOLQJzcgqyIUuuk=;
        b=zECuPmZsNM91sMKLvPJOwY2Qc8xTL7lQrOMasXhsjHxqbwIspUhnHNZ6pb7gPSC1tG
         afAf/dH+BVgsDQ+Y+Wo9VJ/QGnBDZgkdxDEJcomxgJxjwyG0j2Df3lAvgN5SNdYUryea
         44r8/uGIsmrgc5Qz7j3VY+kGDiLte//Ieewv0oITmTdjgWl2Vc5LbdsvJG+bJed2Y4ko
         exsxTd7DNO2wSJ71xxWHn/aZdpBzbY+AIQuL3ahscdVbqOqKElQm4OGxavw07dXYGZS7
         A5xBj893p9F+qZsNTOU6CeQK3nMLjjxqK1xxCC1e07Kn0Yn/qZeVsloxbnWl6xPMF3a0
         wjeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546893; x=1798151693;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZkmTAKaQUJ65N7M30B49sooWijhWSOLQJzcgqyIUuuk=;
        b=PLuhmv7HB5jcZWIVk+hAjTdTO3OXOzibAmgvE+eEigpszEV6xVvAt4XQdooHDKoX6K
         6700OQxN6/VSPhbUSvc9anjaFuppIFyQcbmk3ruSvhEfw/i21hPfEaN5c7aHXQdhJW7/
         HhlVzoJvVbYWQpi48W6GYYILLLmy5Ba0jnTl4piIMV8tITWCfu0aq8K89A731iZMcIXm
         MkfWq22kaZC3ixtEXGeGCYf1cpb2ROhtWxFVXEs5Ic0ucHLf5EOwN7Q4KbUlVn6YMRT+
         n2D8t3rBrF5nAVw67vqGan/cvaqGFj/IdJx17ZM0pY1Y/GPtEaMJVi8STZBhpMCK2jh4
         f0jg==
X-Forwarded-Encrypted: i=1; AL+hErGyghv+0qoJkg4TByLvZ/oCAsxut2cyzjh+F36uYEjHaHKfKH7OjPVMlafrHDKBOIhA4kkvrkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJZnb7EZa+O5ce2f7UVjuLivyd766tGWyTaunIWvxtCTa2Y8zq
	XgwFnRMcDX6yVuAAh6L/9TP1X4MKD+FMkSdKrxWFZGhcys5no3BLhWnj
X-Gm-Gg: AZFdTZe0NqlSOvf0MT3Wu2hmfDjl91fXaitrxzBEioZQX9PeL3Nif5lZos4+1vyQ4gh
	FEBUsx8gU3EP7aTxTVGSqoZCQ3SZNxBRvU008eP/eAMOjDHoGO3TmmVzg/KXzcMnYEYrDXdulOU
	x803cEKrqnCTHzV7UKaup9ymhXs+d/LyGpCaqkHJ/pSatd68r07lfIlNbW9AXfw5iPFEWfCQATj
	HAvlV+C4v/+4OykTXjolL9YRnfL7BlrKwQ1PRMXFlTxFx5Wfdg0vMNnpUa7bOHUaP/EtLCptoXC
	D6oJMvzSG1c+8+syz01WCuUnS5hOeYo4Y68rYJgCGPkThdkPkfP28Ie/jcxgX4uF8p2JgpdDsi5
	C2fDGFe6eiKd6U9NSY389s3iClOAAzTy3KHp5ko36MfCp9eNIgIFmtOvelD7O6xLzRinjSvTZX0
	O7ofWgXOzhZjhBiuLv1/2sXx0G0ZaHIBiH01aeqynaWI44qXZolOUBqaHRbIHzU8xCSoJuDtvFh
	9koZaDilt3t07ipRzmeog73pPd7H178aulP5mDacPd7iBrVJU483NKKhl5V088uZOSAqyb/CsxU
	q3ltEZhghvSWdm76HGt2R6f1Iz0Pp3KyP1eTUt11FB5zrFYHtyakGGj0syvfPhUPT/YxsDB0ksa
	1Fg==
X-Received: by 2002:a05:620a:a901:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-94f11c101eemr480700185a.45.1797546893134;
        Thu, 17 Dec 2026 14:34:53 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e650327sm512769685a.24.2026.12.17.14.34.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:34:52 -0800 (PST)
Message-ID: <4411b398-cb7e-4c46-9093-a3e407a8dc18@gmail.com>
Date: Thu, 17 Dec 2026 14:34:49 -0800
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
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:35, Greg Kroah-Hartman wrote:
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

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
