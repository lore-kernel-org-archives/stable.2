Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081766;
	b=yBvKHYGBIKUA8lqG29pLlUenuRkIyEODA5fGvYuSzoOVhO87K8EX2UQ2QXvTJ9PeoC1g
	 jFRicuctxVJ4Ong9T4KtDCcUrRKj5Nv3ZcxXs28HbG5fbYSPJjGW0t2ndcf1Y6+qMIhyy
	 lEaum9wkvSGTtuPcGFknB/kYRi3eXHf+5c7Q9bydjBzjD7uslJrBzh60O3Dyf5AHulpN/
	 +tMRlzAmSWBrY5o8AgBcmiKdkZT0zzZ1K8Xqq92FSezniA/qqbTSNy4+caGbj6mSfZd3C
	 QGNFTQNU3XPLmmbscNi0SiLO0Q2KThw/gMc8M3CPOegYGVSH4Leb9A/uKdYzZgJChjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0jgTPHsBMG80Ot90lisaFeCuXpOIQ09GOkrvE6vGvD0=;
	b=pQ9g+mXT6MpDhd64K7PAouNZByJ/kuKZHW5FY2715Wml8+dLefF1BtRPRokj2pdQgd4x
	 GQZH6J0vrjA+vhnIx4YLTfMD5XAFppoh10gSqCM57JdfjT14zTbQK1ddzsk8PYv253ipS
	 KXXMOW2zK7Kc+YFDGvF76NLoJUDAgXatoNnHW3pp8GTkbuOLjtIjUkYlpB6dKH3/tJ3vM
	 D5aZaouGPX58GB3Nh7VdWi90w38l6cOg5WdlwQVfwFrWoZzYPyTNZvjNXZw+qJC9MX8Su
	 prbiu73KvKqSk2zhtMq+CUtd56qji63AI/y+vzD8WjoIFsFTkuo1dEF+1AFGhFH4wUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzNeSJzY;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCA5606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DCA5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzNeSJzY
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92130d3ee15so99080106d6.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796081765; x=1796686565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jgTPHsBMG80Ot90lisaFeCuXpOIQ09GOkrvE6vGvD0=;
        b=DzNeSJzYxdy5pJBrlWdnqkaYeueFT8FrhYTSHZPEb77xz3Jdq0w537YhZRwPKYs4U7
         1KAD5mMgYtikSMLuxjPaHsWBBM+x0HagTHZ4RqQG+JXeikcXjFH7ha2OIP9taz18iy26
         pWlu3WfLDD+ZWIpLka7qeDYjX0kFZp1P/QUJ9k7/1SedVXa3KO7TTnRHXo6b2cxTpuuN
         aQyUhVtyu5PorHsWSOdHT4s+0PzwiI+yeJak1Qp4PdQjR7p04V52Oe/jAhKr9jqNod6A
         q/ed9QzAWdKa7CeyNcCzWz+aaodO/vOxSWA+AmGFq7LEU9fAclzqwhnXmGv4zdxEfaMW
         qzdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796081765; x=1796686565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jgTPHsBMG80Ot90lisaFeCuXpOIQ09GOkrvE6vGvD0=;
        b=wbfNq3LGtP9P9RSCXZtzBtMSwqrmgYakkOFUxlgdiEbOCau7UklfapfkdFNTaa4pyu
         WDMiLmjNzLl3JfOtoDaevJdXwcVh/+O3G6KW/f9wqy643+u08txox/O9MxLiMASaaxPo
         JfgpdgkafgWUogmkayow/ZSgsPlKv8aJXGVqJPR/7MVUdd9aSbjcJSNkZdCZb0lI2Syq
         YCmNhaL5WjfFFE/VHS2pBbQKZlhNPrIzLUFiwT+/2qVNentzuoGtj3wmJ1uvDt6TJlPo
         MapPJs4uSKIAC0QdjG/4xNqQCMIWU+kLpkokGfZrGVcbidkVTgBYOPEffs2xplHCzh4e
         CEhQ==
X-Forwarded-Encrypted: i=1; AL+hErHX038NoF9jfgzA+4wsV+VwksDog9ZztH8/6f3OqKspbVdELELxY5xtiDhuywWSw1ylkZfIYZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oA73GEg8blTrVGAxBTEBmpzsL1uQwFehmFepoKhrKmXy/ipi4
	9UIfYe6ol5SL2XxbTmbdGTtc0HqeRb/6cKr5MzJavgTO9NHCb8vJBFt4
X-Gm-Gg: AZFdTZdSy09lnP3ra2IjwgV2oiCCdIl/kCmJNE1QraRIWrWOAmFGV9h/FlJiJkF/pwN
	d6efDIX9ftiUJSUekBqRHpBEJU+otQ/dWtg1jwn0muWmWdf0IJruwoJJIr6M3Qq2M5+PXTLbfdw
	7llnHaQBZ5zyCzCMPZ5qkx/TbSkXf9nBeyOf1CpyUo7SJjMYUuFXF6nAPa9x5qPNyOK2/nThj2F
	5lyRkwY0vA73lwM8b8dkfSnI6s9QHSoNFxEUrhApLFZGJS8jBq86cDfJnCr8MvulVTr4wEYQH9X
	neA0ea0yjXcudo4x17k6KLKrrmYpw7jIP7l0W63HRbyNti5REYgoZJT2j10VhHbNM64vSQWloRt
	L6i7LpsiOsYnk1+pg3UEqo7tWXKPsE2rZVaUr+bX0TS1eM8ABMrUovCshlGuDOV8t1CRF/wh7lF
	j9BKw/+qnWQA+9Dl2LOLI7GFZphm2wcv5xJw1RrqYEcV/W2JL5hqxa8h+Qqvopk7m3qHlliklwV
	JsxnMg1ywNX0s4CNiul5ljOze39/NtpB7UGwKuzlmnYKBk2QlbNBEAJ8BCxWsOk+/cUiy7UQmL1
	2UcYiijtai836W7r5pdt9xpAo47JBwKmxhcIJldz0a44GavgGLtvGzd7
X-Received: by 2002:a05:6214:29c8:b0:91e:a629:ff92 with SMTP id 6a1803df08f44-92134b6cf95mr652309006d6.42.1796081765378;
        Mon, 30 Nov 2026 15:36:05 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d2322sm312852496d6.19.2026.11.30.15.36.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 15:36:04 -0800 (PST)
Message-ID: <eece20e4-18a2-4baf-8baf-97d63d27f24d@gmail.com>
Date: Mon, 30 Nov 2026 15:36:01 -0800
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
Subject: Re: [PATCH 6.12 000/815] 6.12.120-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261126105709.009001842@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261126105709.009001842@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 02:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.120 release.
> There are 815 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 28 Nov 2026 10:55:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.120-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
