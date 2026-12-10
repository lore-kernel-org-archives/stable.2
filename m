Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943559;
	b=fc5iEuiSefZOZpPBAXUJ/7z4Jv86cAHE0Oiha4D2WPExYaodMx095iaKVrtvk2K6QU9u
	 AtaYLJL9ofF1RnABNUDJBMpzDw28avcSr8nnu671Gjt/nrxkjq0rHtlHqXzxLOu3/VbPT
	 z2/Bijv58IoA9sA3dp2CIVDfblZWemLgvL3On0DT3A0lgMCGbWk3tGeQKVJaq/iUqAc0T
	 E48LYMrBNHASaQ9SmZ08jnpnHfUG+i7tp08/1GEbjFLEUk4mBZiWDUkhN/SagJLQod0O/
	 VvK0Rzza3DTiiLH4X6xEW0jaYYxzJb/pW4QGrbffXh6rLjB9LrZm5HVvNPMrUMdgwgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xTlAsfqglZS03c3XCI6pasg4F5ZeCCRXc6oXCf+XXzo=;
	b=5I/polk3f/SXL/9RgK5s1ET6Bog7t2HX1n/FKd9lteP7g8ICt+DqTe0dBibCqVPVBdcC
	 pBK0QpngQKJZ5PAKusK/ICUzg6jNr0y16xO5P1r0l8szChYXuiy7hGFgPJiiU2QN1eygh
	 dxSMVF3jT4hjrbZ7IQTrzmI+suaFd0yElzYz1tocB0BCvMRsomGdM5ymomujTKyIkZriD
	 Y73yH2r0NDWr/kJS4PNcrTacyTe06MMCybmaBCh6rm2+COkZXalVQhUP0ZiSrBcawDXms
	 PWfhb0LH6RBjZ7u7tID2A5uNpB7qFmYrk9DincC1FaYgPBWek8BQaQ3pKye+beR1myw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Rz9svCvn;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342EC606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 22:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Rz9svCvn
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862b76e3c8cso223958a34.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943557; x=1797548357; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTlAsfqglZS03c3XCI6pasg4F5ZeCCRXc6oXCf+XXzo=;
        b=Rz9svCvnR9Tq3N8f5MPVl5xamCbzGpPbEUDJtT6/R6q/SCODzEVtZhTa99hkQgDpM5
         PDIKBLElAgFbCg+CIK+QVKow4pTIXZCxAl1ABACdhCwp+OTzn8qOgsEPCaBZecp4gchf
         2DxYnPdU5yLn6svve2fhuMIX/bgjAYxK6Ke+0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943557; x=1797548357;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xTlAsfqglZS03c3XCI6pasg4F5ZeCCRXc6oXCf+XXzo=;
        b=yn6RepDE+QJTUB5S3CrhN44RPrBYq2KaqMnaw2xi4FZhJlRIN4bdLtItPsMFvfwEcC
         r0pqpdUHsQxXqPIqrUv36oA/9GBDtShHoasklCq30giX+EW1XsP62/1PQeIlMfe9pWSr
         STWFIrr2biY/v85RvB4y7YeuMlk5diZzjmw6FDon4VFuU2mf1QY4QdAsWwdcAkyE7XDB
         D4GNroW1WaQgxij87fUWHo6md3Dtc7smDk1fs4YuVxaEdukWdEC3iHz7Zg+e9VloI13/
         HnXsnIfyQTb3+ZfaJaPVgS+HTdNS0W1IMMXTBpfiS5OylAZ7Bb/bmR+d7nZLe+CzkkBD
         xcmA==
X-Forwarded-Encrypted: i=1; AL+hErEXZZQwsjAUApjwwRKj294RXl7GM40j6yOxrf0hwBohyubv0RMXycD1E4xfA1hys0E2aG+uVfI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kXus1ikQaSqjh58yqXhIKaFHrxZtM+5gwh4PVvCU/pE2xdp0p
	uQz/W/OqhmsKYvNwXpa2xiIx/mljhBtJLLRl4MbvJvHBeMKNstXI1/jkbdSmQtrirKw=
X-Gm-Gg: AZFdTZf9jMTVuIF8NSwZBXQDtdsDvSgYZ2RbJtU9IJaEbY16bViS6JiUVYCEgZLC+CX
	x+1qaXBYkyC474IvKwwbHZJAm9fdTYk6hq0i9zahTq6OBMTPF7FYbFbOp5PmsDOtu758mAL+vy4
	SAX0wvH5DGihMuddRI5n7Z5BOHzptvIaSNAahWYDVSBkBwguNkPfq7D1CHT+TWg6rL9CpjCRD1x
	fvbed9hNAdtGG30DfFR6URe/Ul/LN7BchJen9F2wxHklfohJgtphskGF+SElF51JE9QYhHXhR0V
	MfjdeVVc0C5wEnz2Dqm3ohlWxGSgnyVPx2au2mkkmBg3xo9xejDYXZhCKhZ1DCz6iHVfNB/KkJd
	UqtoCecCiQkHthP/qj3kuOjNADCHQVHcHk31oc436rkRXjWqJtW2/R99RcJdh/qFACTa8uw0owc
	VSqSPt2Z1rxGvCdZ+EpvonFPKJUwrf/n00MWDwaC7BtZtLN2jJe+HzubBqsTdL+a1KgeRvGVn3X
	Nugih6AfWOd4BGK6Yo4kecVqmTjaScrSbTArDnRctEGKtNFpDOAn568lc2/JgCwlZOrrn2Ez5Hv
	YBZp6drlYDCBg+0IbSOKQ/WYcSO9H/pCio15NLGpAtPF72AqZrTDDHAj7WBR
X-Received: by 2002:a05:6830:2548:b0:864:4d41:1abe with SMTP id 46e09a7af769-8645baba606mr1493495a34.0.1796943557229;
        Thu, 10 Dec 2026 14:59:17 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm261019a34.12.2026.12.10.14.59.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:59:16 -0800 (PST)
Message-ID: <487fb5a9-533c-42dc-937e-a2c3cf4309a6@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:59:14 -0700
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
Subject: Re: [PATCH 6.6 000/502] 6.6.165-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 502 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:27 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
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
