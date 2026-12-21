Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888373;
	b=gjQisjK4D6mvlzFushMhC1umTdh1aH8W/3o4TjvY7GCXePqoRkmVZjME0FQsLXKC1xpc
	 1g4didk56mz6P3hguwHN7Z+rvRzvp4jR7nUZBp4n0UisLK1hk/cCpTZdaQGuX9P+lQjc/
	 gbunGmzyIRtzQ3+QnX1bCtRdlT12OJkEoo6hf35IGdoMf+3La+eRXFDKbJNNGdSp3TwU4
	 MWHyNnL90dL3P1Z7eZ5jCMTznn4soXOfuSu7rAPs9qyVx67aNF6KhZW8A0mFD6+ELmQJD
	 dFz7fZ3xTqEpw2spVxRgEx8gkJKbzD1CYdUFkz84C2i40rOaJQhlpaYJNmDgGmWcv8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=x1vZxXopxa6ew5A6TtRq2mWRu4FLI1LV86uRX7jMofo=;
	b=IlzGMulMeJjKwxO7VFGhU9Kc4B8WNDzQbqkoOkZOP5xo8+IXvPak2dE4ZsqabwgM4l3b
	 71EtsAI99x55bHnhChladMuGIgQ2BE8xwCsiFQUkFN0qLkZdmuDP9gLm6ZjA87WbcwkTX
	 fsLZ5fppTmCO7Cbs8PMfa3ziCHNQeEM+/yXPN01FfURDsnwUSSYZCMUP3DUjwwG9/Zhz6
	 XA2v4YuHA7sOSbgIHo4RKp+J+dRw4Js0LwME9WF7VqJsDa1tJPUG8NUE6Qsp9583+XMMj
	 wxRY2DRZZdES7AtEpgd4nllH868YCpCpSzXW3OSstuwfXc+H+S5eWxqTjlp/H4YmBnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=JyZbdDvd;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06516606A330
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 21:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06516606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=JyZbdDvd
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-865799869e1so111680a34.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797888371; x=1798493171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x1vZxXopxa6ew5A6TtRq2mWRu4FLI1LV86uRX7jMofo=;
        b=JyZbdDvd3VTRa7qPy1Si6qPI1tRm6pPmRAjGOElTr2zcUk6ybkQr7dh6DMkLoY7bzf
         PqSCRdYZGswNF7Q3TYaOgTx4Sjg7jJI12smhqOExJaQmaHFfOlETIzBIvyfCxaK5fPsp
         Ds7p0hchkyw2Nj9NDhtI7+ENRCyJ7sfkKXFgM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888371; x=1798493171;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1vZxXopxa6ew5A6TtRq2mWRu4FLI1LV86uRX7jMofo=;
        b=ZB9IjhGtZaagvXkmFP2UXo/WiZMo0CH4Hhoh6gvzXbD5qNMewuqpTEPKboEX7htLDU
         TwgcWbFNIDphI+jQAcPOM9YEkQvSlw5UgiSLkIcoY2iEZ0yDPYRTekueBJsgD2A9rQQO
         7n6xicQJMc6175gZQVNdY8U+qB88JG4J1nU5ZtTSTOI20uTdVlbHFJdrGruZwOHQ/ZGI
         JC1iD4vtW2+srzP2ihs4kcej4XqQ/Ub4cVMEERigRtRdhj6kzNihRQEfGtYw7yK1cfv3
         e7omTbeUXoPPp51A7uhj8Ewkn3/3zOKKmb6v+ys4sLUEzwjUOJ2LQmlBdkoaVpezVjyE
         Wicg==
X-Forwarded-Encrypted: i=1; AL+hErHk1B35xMRJ1U9jq3DMcLsLudRHhZ8HQ2fRZufiSj/QL7WfgQpMCJPeG8qXlG0MsLFG0YTxeyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uESMdaxy1VNO+rMn6fk+cTQSOJayFaJYMJKOIaPbxrVKt/Gj8tg
	BnsG67JbjMwc/J+1nBp/IwfURcJwS32vxnTDotaP39Wjd7ptGFrO8rnU2eDsUrlIYFkZDWQC80A
	le3p0X/I=
X-Gm-Gg: AZFdTZdrLxt/orS7SjO+tUUJwVaU2wpOdW9C0hahEQvsPGZcfBnn5bWQBzDG/9BqMKN
	oAheImp6bRGnHdfnz4UFgN9TC52KEfv2lwQxYT5whxO6vO6UCdUgj0p4uenBIEJXRddIAanfd9+
	w+Yw2VB4pTIjVkq5NQF2FZw4YDV3EvqjCaOOXF+7AvxA88wZY8puKTCsUsBKl4nINu27qX1D+1h
	Brs+v9sVlmwUkW4b1oUtOTz71ojZUHK+0bgbcz8M3vH6KT6HKjvkHxv+WM6wbIqPBEevc4dBQZX
	l0O9etRyC3GL8wpS5GjYvt+rU5WBEafkmDOYMHGjlLJud6xPJoSIjhwsImTolYBQerJ3ItBEPY1
	11gESQiX5uPPdwe3McJrrFeVHRO1KlBT9GLMD4f+saEKPkCFNvLi5puXJ8jiCzs9Vlbjy8rpPkp
	A0GNipNlaK+kCOTQvvLIQJQY06hN2Xr53jYeRahVLzVvz6w/9ReyntyDDWT8krpdj6PgF5/nfHM
	HYUeon3gBHBAXhUO8E9PVEntaA7FQuB8zIENFmLHGyKVIM45fwQlENWQDP0DneQ63ul12VQ++LV
	pPGC8Ss1s5vTiic2C+5Tu2wsbAl3u31hwcSB/W4CAo4aBhNNZZ6gJaM8NmebSO6671Ci2kHt0dN
	9gqMn
X-Received: by 2002:a05:6808:c2cc:b0:4d6:90d3:e183 with SMTP id 5614622812f47-5899d3b2341mr45944b6e.44.1797888370801;
        Mon, 21 Dec 2026 13:26:10 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669e8674sm5495030b6e.13.2026.12.21.13.26.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:26:09 -0800 (PST)
Message-ID: <6770015a-d992-4928-b79c-c83b3ef46109@linuxfoundation.org>
Date: Mon, 21 Dec 2026 14:26:04 -0700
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 08:48, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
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
