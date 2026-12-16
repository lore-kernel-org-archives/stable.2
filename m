Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463211;
	b=nQQ7Pj6YzBPd7mHXlqnT9qar2EKq1SJbHHptmyDsFtYmcSq8OvjDwG7CZGambHfu71F4
	 48HTdBD8xxR83yeIxqFq4tvP1hp+QTsbSuWgGp5ykkTyeRD7zJVEIs5ar9RdNIKOCAzfh
	 4Hd7amiHLsN1gi9jJtuEd7ZD183LHvL9GlQp8YZnR+ntBGwpp8nQpQf6ep6JFXvjQMuRJ
	 ywEjCnb1SVapFv35YVE8wkjNZQ3zBoo97G0qMgQ/EPZJztmNrkWODmeYbu3dLkBVvFvrC
	 ddJ7GlKLsfwyH9wwByKnF3bWTu4ttiKcvcfrDSLlgk3H6WPcqb10v+nKxktc9mKepcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iyNUcEnMctwbUpmmBQismjw1s4PjUVZz99q2GhES8Gw=;
	b=dBebzG/R/jOVq6USE5Pr9iXasACmQ9PrlKAV73+6eCe1ya13e084nlS6JsZvUgoXh2/B
	 cDd6dpzpRUH7Xh4197zlNRoKP8U1Dc+ggDMqSGc8niVXgZdGhXsT1F2k1aqzvBxExLDBR
	 NPJ9yKl+hTMqL5EnJjM59dR0r3eETUjU8rWmjpRn7UbBi3otV3HbyoR3kVY50vN1ahuht
	 6/NL1rR8BppcWJoJPTqwBJPoCJUpeV/tvijBb0mcIP/yBxhq0webPnzK9tlzLRUu3pOa8
	 dxeugHFh0nsNB3/BN2SMNf1cX6EaSNuxHYftmOWXI481G72bv5o9qCiF/vHqfga3aiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Ex3mb7M6;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63439606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63439606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Ex3mb7M6
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86611ce2fabso55854a34.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463210; x=1798068010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iyNUcEnMctwbUpmmBQismjw1s4PjUVZz99q2GhES8Gw=;
        b=Ex3mb7M6BSngNeuMeNljKHOUZPoacr0ztAgmCtUzoAF5MGF3xF/lDF+tVFos1SODjB
         Rtj5/hTo6qy6qTeCfg/ZRTfScMaAhASBm9mOcBJp1xSm5aPTV9wA1vd4zhPQ4q/T+DWj
         NKN5LLb1uUyl32CYD08f+eUEESE+AZpAU4wK4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463210; x=1798068010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iyNUcEnMctwbUpmmBQismjw1s4PjUVZz99q2GhES8Gw=;
        b=Y1e3hucF6T43eip6hnEdn6OkLCjsCrmmZWwd/0o8zITQ+cqhSVd0CvoSfCq7K3dlzR
         iVF+7VJViEougUi81pahbOa+2czrPMgHek1gnsKrztNt5rxgkBq8/wLzO7rmW1QIO0Mo
         rbi46xyk2V7RcWfsBfk/bJMj3Eanv4F//p3dpQKe0RV7kPlDJ496jrF47xKo8i/f7HcS
         IRYPP/t83rXTg/EDTtdmZ2GQ7V/HqGQs2aCnjNEkAJm8h2dpK44RDJTv8TxMIgqlkwUi
         JQqzzvfqahSPUz0rT+MObOgrpARv0K+AghQVWX38skLI9iBD7AGMWd2fEFaKiQDT1Yfc
         +B+A==
X-Forwarded-Encrypted: i=1; AL+hErGPbCi19nVaVYSDVbW3cED274BwMLGq+gof+km4IWvvRN75Q3RCMMcKTbOyDj6YmvF4tpGjvVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKxhjPCi0XTNA93W+KNLavDqWO6xo7BFEj0JeCWStIla8t7DKx
	ZtEYNqfz8xazPRP2sATF8p2ayOiw9BPMP97bqtaU+AXI+F0YadoTmDQ8nLhELgFTIHQ=
X-Gm-Gg: AZFdTZcsWw6BLrQFyx8mWNy4teEiUeYrh9Mhcg7MSUH2RGx9lthmTIMiLfk9vyJs+nc
	XlDv4dlHD3vqNZXWSV8ci0Q65osXD8Le87zHKRMzyZYgsyz1kL0sPqkKO/F5AFqxUWhgYcgg2Mb
	ZGBObGip0+pQJD9wzRBrgMRMX+mBOVq6YN6H5sKX3aMdMtZQpONI2LdSSSrOZkNBKP7++nlRl3b
	UVRL3KCwaDDZHFuaitVvgK/MPkjyNXBwUJ5YWP8L58kb7/ectwrWMoTTmg44tGmcVwLBTaEBlzW
	MpWjm9Mj9lhwHuDEI8+xxoHbisABoJ52l+A0CgguycYeTHmgnsvCS2bleoEc3FA2yvjzP0TDO/Y
	kNYBHCpnIxXmjG4fnE1zk/qj1GxQiLnTrv1uqVHdpDeKFcIIO+h4VCj3XO0RUKA9ZzZM12UW5ee
	DQDZE+vJ+5l55EARUk0GfpI3j5aFYku1ohK+0XswPUdsGXVCR7Cl+2sjhsf2wwUI54pf18RfUf/
	Uf7C3Rk1fsqnSThkH9A2i+iVE97BUWHNXruqQGw1FJNkDIdhn0HDjqQURVaqyHXlKoPJMyhvfgm
	VZFJdywGU2lT4pQznSuap51V00wBrQ5EtKIHJh07tcYimyYv9f6l2UV8NNNO
X-Received: by 2002:a05:6830:2e12:b0:866:fc1:58a2 with SMTP id 46e09a7af769-866304bc8e8mr106013a34.20.1797463210385;
        Wed, 16 Dec 2026 15:20:10 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a9568sm6824380a34.16.2026.12.16.15.20.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:20:09 -0800 (PST)
Message-ID: <684f7a72-60f7-455d-bf4f-50e13c5a0bce@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:20:04 -0700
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:42, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:47 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.166-rc1.gz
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
