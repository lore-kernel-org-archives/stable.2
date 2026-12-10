Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943941;
	b=uWItCogej4BRQkCwR1ZRQZh/zIQO93G/sErR7tbZB939Be2VQJJEEd85QVlqLRW8C0UZ
	 zaIWYR1UJd/GAn+YZEtqfl+E0sle8RWPGZmQXI7eXK8NqEw54WsWx6BoeowU7Tv5jk8FZ
	 WmyrSH1bC8qJ3vYPsiHpc40IkGtKcVyINY2UNbRdBEoFKUwz57fJaVnK51UyO4HTsjZ7X
	 57PgVkiyySe/F566Zzv2DSIQfjQfTQPQCfcsneMrI4darBb477Y2prSKXV8vv0pm6TuI7
	 dp79tm1sPP6m4usK/f9cGhtgtbLtg/f7fc3gR7Vkot5ohI2gOdU0D2xGDNJENgbj95g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=X4HpJBkR8O+OurZaozSso6fd1i3xM7+NBDH/9fQxbNU=;
	b=WQVlaLjyYTPkpH16mwkieF0bUW3GwSo2/wGSkwQxXimTybc4pg4n1jYzMhglN/mg4y3L
	 rt8B5kEpW+vt/quSTX0nLybR5KbJimy+nICGNBIW3DR+rGQp1YObETlimuC/Iho6f1QCR
	 WpI6fUmhKWc0uq5oD6kOHLn7AxEPkWeay3I0pRxi2frx1a2xmnBTZilYPKlLk10/xUM7E
	 0LwAhi/C2oiD6S0c7HXrijliqkC1muIPeTYXTWVhnOePhw1JVFGGa0W+yLQkhQ97Qd/WF
	 p88gt7QHVIhJ3FCSD1lkAWeApfKbmW0pgUoTcxCEP0+cy63wBhSHzmPDJ4NLuhq1ZCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=FQsvDoUG;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EB9606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=FQsvDoUG
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8629c7cc36eso41264a34.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943940; x=1797548740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X4HpJBkR8O+OurZaozSso6fd1i3xM7+NBDH/9fQxbNU=;
        b=FQsvDoUGiWav0Jx1YSXKcDjsP/7jgE3k7BcPF3lTXLVHeKL6ytdgRC2Td9kFCWdWo1
         k+Tm2rLLsWkOWr3j3evBDLFmjOettYiv51aG1/pkoaeiKV/kG8sSxUIViQkHRlogmjl0
         7Tare9SugyR+je4vSr06WNuzYCbDTPS7roq6Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943940; x=1797548740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X4HpJBkR8O+OurZaozSso6fd1i3xM7+NBDH/9fQxbNU=;
        b=C0vvB5sYDk8yk/UDJPaFXayyci1USMtNa90omfGP3bkguSH3WLkicwOY/f7gxIXeMq
         h5kqQlmE2xy4IrfcUO3xVCPiA/unWMtEijHHZSjdAGMIe+rWiAeEyydDPc5AdySKRrCY
         5Lh0v+dgmVSlghNlhSwQPt1H3SkoKKOFScMMKLwfhtZTNsY5+AYDGzjViEddT7WYqiMT
         H69zmLr7d6VqiiZP25KB47tIUJhesNaoH5VVZERCPfZKxRLUI9qzJxaIz4AGvYEVPbv/
         qfoDQHL4ueouOm9K3XsHhRwGQ2dV8pDxdNKF7Ws16P2EhzdnOeO1yOCTN6NPRmMSulBo
         Nbfw==
X-Forwarded-Encrypted: i=1; AL+hErEHr2FDHRfM4inWP2RdRTyKarT1nFsYHyYo5VHafoSceMKLfLtTYEAXwW86oT8y3iOR98Bdvao=@vger.kernel.org
X-Gm-Message-State: APuU4Z98ZVVBcupXZ9BfQNM9+7sMNyPMOn6A7IE36mZojm5MGWsYXPEU
	YiBD/trZ2C82NL+XeDPBdwDg7Ux1F/Jmbbxf55uRosObC6x23YPMeIt27ZuQ8HV0cAs=
X-Gm-Gg: AZFdTZeU5Fm1Oo1VYRPVnIz1V9PAiSLJjje3ceCXBh+GfSVfEFr/4517jduDX9Cth5/
	gtOmQ8xbRJF37roiBw0jbjHnKa+PQGGfV3LvCnQnWhy9UhvgkoBNx1rJe7P06w5fsQpI4zvaGye
	YExxQjaFZ8TTX95rK/yrGviZD+umxqsLWAe7zDg5Rar/9dV372hcwU1Oditx3Id8rscPYMqWb+Y
	uMbu3u8b6z3ROZctkvobGgCfcWN9Rfy7o1Cg6SXalX+w3FBWOJLPwAM2LaKfw20AgWgEiqVw9ri
	fzY0PqMUBLomF5hRzm7YkDmwWlfGsSHqzNd+4h/CG5nK6PDUrz0Jr/xaj/OZPTPZgKfa3Q8uW5a
	zaKNgXfaebibappAyAYYmZSCIn7dmWZ4AKHPxBgXzF2yZMsNvqD1GvTbE+ObXa/fqGO+GwiQznV
	oCbaDKE0HNdZAiE3kGRnhmRpjEmWRo4LFCQw94eIFVMoO2VEX9yc4xHP1rSg5UW3Z8RGY3Zjr9p
	pZrPHDnrCx5hld+ldXeCVmLqiRu+0FuCkq2j3sfrl9mm90Kk/7CETJ1yVnU8X2kP0mxEyXJhz8h
	HSKzQzjWlP5/d4P0tnYEjsEH2myzMCtuvEuFl68=
X-Received: by 2002:a05:6830:4488:b0:864:4c2b:1439 with SMTP id 46e09a7af769-8645bf95b07mr1159983a34.27.1796943939872;
        Thu, 10 Dec 2026 15:05:39 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db4b1ffsm320656a34.17.2026.12.10.15.05.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:05:39 -0800 (PST)
Message-ID: <5676e5c0-8550-4b80-bdd0-281f2291a813@linuxfoundation.org>
Date: Thu, 10 Dec 2026 16:05:36 -0700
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
Subject: Re: [PATCH 6.1 000/443] 6.1.195-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:33, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 443 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:30 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc1.gz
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
