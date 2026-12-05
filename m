Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488880;
	b=a0atVKy0wRqzXmqrXP3H4KS0oWK/V8eJt1DRWAzEM2q9D+U19Ob/W5QeTSMEZpsQabbL
	 0n9PI5CoSNk7yxIpFInDI5BOMm2cYw+FVoqwiehfdnJ6AnYJ124dEvIYiS2BQzDFKMWlC
	 aHgo0prhxVPZZstiGLX/sSP7Y0PCf2ZnUMa0I6dTJwRLIFtgA5De/ixvhUewPrPfxmS3v
	 WPBkZfbUIPiR2bFqK+DxEz2KPDa4jptIqdH7LwcCrgDKdKrZDYRq1PosoZLAMJQMTONcL
	 zZHkobwVueOqlyqBmS6KAFWBRk27uEbbJrz6lsGZPOAxeMnNvVn7dX0Ihw3pXQKvM+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
	b=FdES/Y9feZFfzYee4PVUfr6T7jaVJoRbBxcC1o4mmXPtuqvAwsyQoPQidlm39oy8+PmT
	 rDwy7sgbtTcmRDbkNtP/px5tKzjB/maR6c/dmG5SbF9bPv2ULjnsSnymSFb3m/jlf0vbO
	 +iGACDh5CvdSt/f6V48XKFn4z3w+cklneZs1YnR++afDDs1Sm4plpopHDQ3g/GVuKC2/6
	 M6ItOht6TckhGgQwSmtevaPv5gwNwJ7i3UXOudhaPX0lApi45/IgAJ34A1oAWGIN8oCsl
	 1zB1mR8MV1cfm/laxg3LzGmkx6PeiQUoYq1X2Uw7ow1kfl9hkc6AZ9Jb3nJm55l4hiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=KgfB+FYh;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202C4606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202C4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=KgfB+FYh
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso718284fac.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 08:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488879; x=1797093679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=KgfB+FYh/6bhwIb6G46oZee5VbJKWaIWsVgS7zj+L78/mPp1xS8o8ypA1Lj8DfuOQA
         bog8k/NK4CY2jaG2rH2TbyhIMPzrzSVaBtodUCRISM0o5KMQHAAN9JkzxK4zW+OL7e9v
         12nO3H8EBJqW9FFiywOaSnLfNod4OHokjXm0w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488879; x=1797093679;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=VFe3rG5pFLfa2ONHIT05NVejWgDGg7yOX2ix1FNL59Fq2EwkQZQVLqOlqJAtWsjsQ+
         8NXV4jBVG1lSSB3OoqqlmHDfHcVGbV7yqtntGT4RDcpkn/HLoYAPJqD3uP3BqbCCRMs1
         qFIHC8drsHDY8voZpqwrJhhve9z73Dmn1o6fW3iJ+Ugjl2Fx4PRDhbfiZYlcBOHmO9gA
         Pq7IaNfNB1z3fVxv+w0z+J8RhU2mpzpglVCm+w07gCNZYJAifLVCClR0E/uXA09yJhIt
         jQQoeK9jVWBJiNBfHuQRFsOzd7F1HWvT9HM/JHYRdlQw51mMUjaOHOhU6pDWO91837+p
         0SVQ==
X-Forwarded-Encrypted: i=1; AL+hErGsXg3aacUCmn6V7+TiS5mRYJn2rMWvYQz63lEqbjIjWuSMkdqPwluLOHp+GqbI8eHqIEptusU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlSZZqRPcTzqu4F0XHnOX/cqidRE6uDbIa3XjXEFR/t5zOu9vR
	HvuX9TNaHhzlTCxrUHhX5sAQohlqvXKOr+JE6BGNzEww4IwhD6IcECDNg4cNJrSbXm0=
X-Gm-Gg: AZFdTZdhkq7O5rHT/zeaHwJbSmTeZuXXpXl6kJ0DuGKxJX0+RhXdAugnR4rcipAvG1H
	as1o+60WLoEWH8DtivgPy5G0ao+RKmvQpR9CISJjp2AQzci5VXKisfr5z8XUpFuMG9/qAYSEGij
	9noFdBqdWjyzlkbuGbkd56to7GquOX+OHLx3Tl0Xgg8o74y6KTTDMkBfD62jEio1gBauJiYwwCS
	3k/pU2EBNzV1pndjjtV4YiP5gXwWdRwpY2/DyhNfUa2VFnRBwpYu3XITqaWpYfupXiJphbzfOO3
	u5MQ4nbXZAFZLuO+zWxIGavS5OCCoCjsVcPkQgQIR5SXLtr9UY5OzTeAjS4iD3UXjZaokjWGGpa
	atFBGUUfFDeQ/OXjGUQFCK3dr9BODatero7oqwGV+Lrkg8G/1eUeJdKNRYDThP4sKpCcxp+vU7j
	/bEWWN0tcqgyxamixuNgpLMStoieK3ulKKacKhAdQWrbAQhJMQYKbBsOgR9l3tYrPvFhhLNye5e
	NwU/ta/e/zDygYRZdx1Jm+ftCC18TuodnaVen/fAQfS8tzJan5RS/9BKz8b3fTgrXalOxAlLJmQ
	gLco6TSnyHiQYramS/DGiW04F+qH+TgJM+Bo
X-Received: by 2002:a05:6870:9d9c:b0:49d:c3f6:4191 with SMTP id 586e51a60fabf-4e3d4e67107mr4753285fac.18.1796488879037;
        Sat, 05 Dec 2026 08:41:19 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f07esm3464786fac.3.2026.12.05.08.41.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:41:18 -0800 (PST)
Message-ID: <a0608c52-f256-4be6-933f-c09aaadad241@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:41:15 -0700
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 03:00, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:57 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.121-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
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
