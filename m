Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943076;
	b=tHTWBwKJiFSPw+n7u16aI05EqwGcGHuuzvrJIN/U30Ei+brvjieYpEuWSTaST2H55hOs
	 8DJjm80JhK+9ibkZdFMyhPW6NJxldGj5e3odUNNTD2gdoQ9pdv24mj24oXm54e649hJ86
	 uHlhdeOHH2p3ksxaNiSnmgVddvDBC51BV39YRl6WFSNAD7+HuTuufV/34hqPHATs0ARtm
	 tdKFtgr1zPbNQAKPPJJxY3rBNEvKLK+KcwSFJZHpnIeczvdbquEklwJqLg2Q94krYh6k3
	 LbU6PdxXxbP7KnCBI8ojDUnHDTOr8Po62dWBnMbm3nzQtS5YEyW+53ImdyBboF3Vcsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UnddXCBosBEsoUvaUpK4rtw16U6YldgT1qlON6RiHL8=;
	b=nQYFpdkYl0zSUW0TJbxdz/LhvyUg2aVUGGiBUyLKTT7tlW379SxWwQGC9YK7u/uuxuHA
	 lL2s3MTYTRFMAi1V8F5KlY5yELKA5KCPtWuGOdvBsFea7FbLemGGBCQ9zhK46O6ow0dAS
	 yUJF6deRMUGFFkx+BdyRmDsgYzF88R3PCeyLoMnvfDIuc4LCVfgF+drRRqN3Sfy0Xpter
	 qSD6/gugoSwFQB33lmqfOONd7D7YbCCnQaXscpZd8Z2fywkNR3RcHqKGm+fZ1nZp8FJU2
	 insqTuL50JMOx1yD3Aa1magJJQOChrqoiXQlpnVYyj+Nh+DzpESFvEx94EIF2Y8zIcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=fYqh19ud;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8C7606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 22:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D8C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=fYqh19ud
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8470d7d430fso201070a34.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943074; x=1797547874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UnddXCBosBEsoUvaUpK4rtw16U6YldgT1qlON6RiHL8=;
        b=fYqh19udnpa+lCovqfuVNexjChtjP+7ckY4DTT3Z2MEVgwOATznuIFMifBmLCj84Mm
         0yUvTt9wuJdQQoX9dfLZ4WHpzXKsDZCqqEF/jofCP6J/8fD7kxBKH/wE+zrrqn4J4spO
         f0sfqXrsmfQ17SKLBEm3nEG8FvEefdFr2o87Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943074; x=1797547874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnddXCBosBEsoUvaUpK4rtw16U6YldgT1qlON6RiHL8=;
        b=QzuTmlsQTfhujOa08x67KhrwACrx86sin7NTXSzNbjYxULVUVMvG0QLpLWyUBGLa5C
         qu55haZsNwalv7EbFqEvgzZJ+W51xYsVsoi2q4mxU+rSJ9bqPFwybejAd7XGDk7pzRi+
         VhN3oSg0ZNC0stBtxBGWnciFCqgy7rZptL16osUfHlEMe3pDxFbQApJgnAqkeNSrJpss
         jgsn9b/DOkJv+DRMEupODniEUyiUg6oWiHFSWbXyP/z9R5/UjyyMRH02Obd8XHcEZdk/
         x402PkLBPBG0J4StwAHTp6afPZKadyUStXNF/U3AXqExu+PT9tjQgqPaHNb6qwiWjKT7
         iXew==
X-Forwarded-Encrypted: i=1; AL+hErEWRFl2KtR+uo6aevDWFYzecQu6ZU0mFbR+w91DYPP+BpcHFpWp/zS98HxIWcyvyJa1rL2Ad9Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aCt+uyeZLIkuIp2EmuzwPV/5wWGCMYkHe6QWjbhyFfrJjvscP
	Dc2rWzayyGicovJ0yhWM8w/OHVhHETYpkzOKMh1iSZEuuvFmGrOB7mkWwWFoLcZmXSdyErEFfdS
	3qtEEQ6s=
X-Gm-Gg: AZFdTZcWRrdz0FB6qnWTIXQRl8vYb2GwmYKoJdeYocns2Vz0ddPtnhWrEPMO+7+toZP
	Z3OaeZLKmZk7BNZKuSzAIzAzOnHve6be3ywJfbEKh9hLF2ul2jwMwmAFOF13MgrenS+Tjh5U8Cz
	Q0Ko3C8JpxhK7AyMrx20NU7KQ1J9jl/320efdw79nuggK+/V9yZg4q5dwzJvBYzsiVTv4sMJlJ8
	VeG4B6ZdN+OOklJ3S+/TbYqflg+Znl1DSqGBBYucSloMbuERmWFAaO6jZ8OBTjaod8nj3bziygw
	yGZNz4XjMOidTtHeuwxU23H7TWa7S+WC51jUybtT6gZu85hzCHu9L8UrB+vuIKWtPBQQ6ok+lZ9
	8CLbG9nR3bCVn1C9cpXBNwq5rfWYFWWhRVf987rD89HbauAep5oQAbFAVBVp9YNUPxF/SUSYZ6L
	tIDFsM0Ur1nYnazax42TBUPlvUiX5AlQ5RLeaYPj2rRvIDCo337WjLcWqMX9Hse1gmZT5uBqLLb
	7QukalBn+i1HJgriaCmhCogQL+ARe3lpsWwjfWf5so7BOFvGIl0gLy8KlSMhTAmVdd4rK3EVTOq
	mhPi4hDAIJeqlAeyEuWjcHVIPdybmSxvuXysBo60YoKcYHJaBeraoodLh5C6
X-Received: by 2002:a05:6808:1a28:b0:571:b166:3d76 with SMTP id 5614622812f47-57fc62cfda9mr907501b6e.29.1796943074005;
        Thu, 10 Dec 2026 14:51:14 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fc9415b0csm237214b6e.3.2026.12.10.14.51.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:51:13 -0800 (PST)
Message-ID: <e1f8c425-1e32-4b7b-8750-8ca92c909507@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:51:05 -0700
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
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
