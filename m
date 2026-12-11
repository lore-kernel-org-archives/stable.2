Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016201;
	b=uf61II1+ST4vcAfrrKsj1I4B3Fxoowd92UZ7cCftpRde9mQ/gP+xD7A/jJSQufzY2vFT
	 GbaFCR0SSjbKBVB+jqUfX72yOen6xCTGOg2jmzSXAMJgy0rVmCzs9mgr0jo1Lur0lCm/p
	 dUg9ZhVOhyIALi8u6THw02lxrnUMCFVuEikwRsylRIhwB+Gi21RVEMiOWePYbQaBejIVS
	 jYOx6FNEGZ+M2PjqoAgc7N6XW7JZRV80nYrMCKT2f/emT2uX3XC+e8OqAacRYpEDBj41q
	 TnDU7jvsopYVyT6KCZ4JEB3ia6HWhdqP9sdMgbaipnPOAPx+jnyJ27juWPJxdfDGe0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
	b=XvLMUYzue/bFXB17+R744o3Vj6jDJ5hT9Qkh6mGWJXoKev0NKw7unf0hIx1HMbA4+HHV
	 Svi2ggMNqnGXpuU1gHlkkMfV8jiwvDBdvF9ACQxHqqieu9AXH0rKazy1y3O0mO5mbfiPV
	 AFC21Z3vgSDVG+IBa28pjm10MdKpOF58ZBdNd7dlMZuHMIDHINIU1o9MO1Cztp3ik2lz+
	 dSqDBkxHyN+6kRcCr2TzVbfh6MHMUQkTQy6DLxkwlKW8aWanKrsyQI4pEnJJ/OroN5kna
	 bv5Azx9X7JP8nbcX9Z/awGrg3aywAvgTmNd2BeQvpGxEg9eyXREQ8ICINgEo0AyrqeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNj6lNO4;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F992606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F992606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNj6lNO4
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so914897b3a.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:10:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797016201; x=1797621001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=yNj6lNO4aFb/WHqITsHPlg9blqKHNW0/0ROcaB1kyJMoMwm5v/BBH09+17KzR55x3i
         8RsEdkSqQZMnBN44aTOPLccw1hFKKxEcXKpXQT7AmbgnbIZ4LTbI0Jeko3DKZuNiyoL0
         tbLxS65nsUvNXuzLJJpWNFbGv0sSgzV82i1B4oReFkhEExAa/DU9HBddm6+a79K22dDy
         dB6OeNFgGLfnBwLL0Gtmqua+NGe66c0Ni2bxC9OS4cAWNtv5SSJ1slhjBcBA72JJBRV5
         bBz42gnqSsD0iafTvxIdydazyM0E3CX6Y9bgRzZt6WGw38S2gVTHM3JCVji7EOPw/ep3
         Gk7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016201; x=1797621001;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=P6qjYvvtEfYct6yC77cU/gfLkkgA8zEUiGo7TtlZuK9v9rT6c58vKo4xvHs1UiHmb3
         Tx9QFtfsc1gMvp4wnU9+L5tef9Wpe6q7OtLc5RqeYgIXAjmGWRlHjn4mBoDWDZb+aU2B
         eqxf8Og39PsC0bPdCs+iPQ+u0S20fB7B6af2z+zpC90ne/BXXgFWu1zTMr851Hw0haaa
         CWkoBPI4g760tfNSRm6DAz617aOSOZaGXKgU4KoqtqMu9Zz26IC5HdPLpatQk3zf0CKr
         V7l0i9cUitg7IhV9sRWVzOtADyVhR3Llpx482EIIeHs5K++EG0WWK4qqB0w74CGVEbMZ
         kwuw==
X-Forwarded-Encrypted: i=1; AL+hErEqjkkzkd6pPpN7vS8QuEu07gwZTq3OVK8U/r8oAbifLeGFWKup5UGvqQ/vUcZ6dnjSW+Aj1bo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGwnNhVT9czPTNzDYptnWRje5Ry+RGORu4xL5Imscaan78jqtA
	XIMTt5feBRDyWqsib/iKQyI2qx06wzaeU6Zu8QchWGF9VNm/i7Fk9zdt
X-Gm-Gg: AZFdTZeaOWP5IA2ic7d/2Gf/Oee6qWMuhpxGrRP9RmO2G4ZnVcQ9OsUYyvYjbWAFip7
	ThMpIyEJOGtDjFKvFuCHuEcmHTWJlLHtFvLrDclcPpdH/1RiG/vnW0CXFcas/T0/1K6/nPJ/eX5
	//zNhc7JVSjP8hEYNXb2zfqyL0cJHg0GOcULcjLiSyeDgyoLIiwEqg5z3qe6aThW69ophrmolGB
	c9QnOIEhJuBphwrC+OlQclsaU+e+ueNf+3BUPwTwwazzPmTYsyNshnya3+COMBHQbm7iS9Gxijx
	tZenubmzFvRkczB4pN7IozmaIZ0LS4u39pZ+RH68Ox38JUVI10Y1Q4x7JD51qjEjGDTi+6P8Ejy
	LPntqMgyKjtNxar5s99rZvYR/6Utly6v5XX8i4I3A8Ou5xieYGGHA1DjrJVR/lGeUIzEB8LNUC1
	M2TdSiXcAHu/n354TnsRCEPknOZwP78DvMq5E9U3u+exdNkPvU3pQGZR2TR0uyyFmC08JMdN2yk
	W+c2/k2u232cDOXDp/ULXXhrPmwhLq0DI4O+1Fq6UNNEIW1k/zTAxu5JZABx26q4y7nu3oZrPV8
	g81VzXmdp22Px9EBvOiPRDif783HPGJXOpTe3TBrZh5DnMpAhK62N4Id
X-Received: by 2002:a05:6a00:2793:b0:8e4:d84f:643e with SMTP id d2e1a72fcca58-8e7c4895caemr3821792b3a.9.1797016200676;
        Fri, 11 Dec 2026 11:10:00 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a35b3esm2366579b3a.55.2026.12.11.11.09.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:10:00 -0800 (PST)
Message-ID: <974899c0-cf2f-4860-9199-96d56c4f9380@gmail.com>
Date: Fri, 11 Dec 2026 11:09:58 -0800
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105158.476393655@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:05, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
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
