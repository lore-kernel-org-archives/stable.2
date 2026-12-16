Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463135;
	b=Lv74/scNsnNBWvgBUK+beHXk1ATnGd7sP6L17eK7uGgaYpoCEvQqFYEf/CLk1DoXZKyL
	 v0XPmAuPO/GzNPetVVI/4/drs63X31hqw0Kmb7fVhUNR14ECFE1EisDIJiKGyn1L48Pw1
	 fepiq5c3EwktlxiK/KxqFlLqY8mn7Dbs2Lt5jOO5aEQiEplsRsMZ/Hj07flGOo1QeijTr
	 ZcpqniZUJSKtFsOI7S4VkjRPuWUtBwvc22FgWDh4QkC/EIOjNk3ze2FOzef47dl15KG7/
	 AJZp4ihEp2V790bqHKNcXoUnMRAI5pWo+WwP+MYAysieHqR59bl3diF26+ZZjUhqvPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fiCQmzwzTqVYUocPhL3jnql0jtqja63GZxmK0WSFwHM=;
	b=jjfeKEXbXaw2s2yo2UggjPpYGrOpUHkIPv8Aypuso9Ewgv7Y1KAg3Hwa26WE3dETIPhh
	 JfX8TCC9zNIZC9oqH0qqzhn3I/NPP6ztDRTepvgY3waU+WkOvagfcgswSIDr+kFKNArPa
	 EiJe6r//hBC6KS/i/+fGAzDw1Hub/VJLzq7V6f+f6ROm3g93E/VFner2T/jzS1ZQnWHxs
	 5VdKDLv+kQdyXG6ns9C0oQnruZq08mgGKaauWKAPgzNRozj6dcl+N+XwgDp5gBWtskA5x
	 HexUtSl6Ph0bwySJCkqWNmDF99r9j20RwP1pRevQwi2D2DZ999a/1FeeaE+DHDqyC9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=WhYIkiJd;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CEA606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88CEA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=WhYIkiJd
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-864aea1604bso29550a34.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463133; x=1798067933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fiCQmzwzTqVYUocPhL3jnql0jtqja63GZxmK0WSFwHM=;
        b=WhYIkiJd+SUz1tkql+7h6DcSAnSBTNTbKFk1DjB64q3Zxec0XkfvmVkC4bshmj9S/G
         /2LJDdY0PYINfVgLNHCRGilTP5PFNKIPYGRINYvtyRimz9pGTkom0NxRhvhUe/+SqS0h
         Xz806zSKH+det8n7pvO+n212KMyroxiaiGBI0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463133; x=1798067933;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fiCQmzwzTqVYUocPhL3jnql0jtqja63GZxmK0WSFwHM=;
        b=NuwP0KtrgHqB5mPyXJ0RDqGB/Q8bGHhXtoDgt5QNVeyiciMd83cjRmi8jmuicRuoaQ
         fDFzY7/hWlY6fqR6UZwYMjZfMaiItkkTgy4P0kRQsAsdxA8VvfFCeEMB67pNwXLpviHO
         JCnuc5ADwaGCbgQkvBW8nb6mEwET/cYoZEGKWftk2//gwHRqT3TGHxWgWDe+yM+DV4VG
         Fbcowx7nDau3tFI7Nlh870nn5iTatd3DcCE8njGa5uwgTyGkcsO1dzfvU9sHrlBPFWMh
         Dfj38jZ90C7Grd56hOowdXCxAxQwBiWoUg+aKOwKk68uYNKH8W+pwjmJxkg4qQiFFGc4
         VrJg==
X-Forwarded-Encrypted: i=1; AL+hErHIqtjBv6bkko1B93PSBYYb6Yfl7X/nkFtJeIcVJNyimzuMCbEanTorG3YcE106wZjSDLQnnn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYQgU1vdkFFHOWeSJJOo2Yg1HBFWzQ88n+NLfPdVGJ22PmKbLM
	Vq6LbVzT0TgG/MyyDo7lY+CD212Q2cy/fvu9N+La83Z6l9SbzA2IPqfmC0o5CjR4gIY=
X-Gm-Gg: AZFdTZfmTPtnNl7YRn0whGjTFdq4Mm9iJdaD7ghstPj5cLPjuUdq1NABuDWY7N+NUWP
	3QLIanLGUL2SxWIzdJVEmX19eO1YVPZSBtJN2LOTCHyISiVOC6mOfHQJ49ow4dhlhY4ew88CLRc
	rRC9lkoPDaWznOFP0BFZ6FYwEaKVDjvcNRZPosFcFEiDn/UrMZaOkZO56mwrvGCY1OFspDFYXOd
	Xv7vR8tVqt94IvAu2Uo5M22v15DXhDkDmy0zWN+d0LGh1nR2nUexGYCE0x0IPntA6XNG/jMEW1X
	+5Vp3gV6BMJ5sYK0KfpzHtbDyhKHrrzRu+UZvqPvRp699FmoQOnl4jD0mgA9usGmBJTBE8/yoEQ
	7/HBlzNPRL25iPHSM3/xzmY5hbtd1At/1wN+Fy6InTiFq4+DzEI9cFkuYy9hUJjFJ+tWJZbk31o
	G7ygZE8EBHpxedHnkYbjBP5sxAaS8xzGrKuFuO7qg7elyFHgbFpvk4Q98DMaUNriH/XE0GAuPt/
	iMtzIVRjr9c+N4GNaDg1z4XDvBHmZMz3DcYllsXuaQ1W4KWvK8f6f6+QE4kId1Tb2aOanHsz5ei
	LWSq2YifZj79V+DVyQ3X0R5aNb+Y5lrBtstGxmekXV93KyGvu2HkL07gDTZn
X-Received: by 2002:a05:6830:4387:b0:804:d4b0:a36 with SMTP id 46e09a7af769-8663043d6femr109986a34.27.1797463133500;
        Wed, 16 Dec 2026 15:18:53 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm7231685a34.12.2026.12.16.15.18.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:18:53 -0800 (PST)
Message-ID: <890c63a0-1bba-4b2e-8a37-fe3e015a42fd@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:18:50 -0700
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
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:37, Greg Kroah-Hartman wrote:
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
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah



