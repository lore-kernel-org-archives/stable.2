Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893588;
	b=k9Lf7/MAF5eSnurtRHmOjSFiXu/tBqqGAYBe80RpNa+WgDKI5nr24CfXheTy6lNxL49O
	 I4MVO4jAhleoZue4lFNyO8cPmbpLpce5/vxRyAO/EnHY3tw3QK8Dki/pSfqP9YM+F7CVw
	 em8JmXKA72nWQe+e/X1VmqtNgSfksLRpn4vetpt+ytnYq6tP7bpB2kfiKuB8HWU+RkHse
	 dIWXiEryVKF46DaUGbxlLQrYgPRT4x6lOGf1boTgsZDpL43HZdCb6tnvjxH+/QQ7/aeC4
	 yrp9581IPm3Sw0ZbIRaQuevk+4hCgLsjqou1O152TMHxqhNCKGm83PG2NeDxaW2H4xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Us2dYW1fdn7LjMw2cUejOIfGqEcHycY/575w2mNppIE=;
	b=rp+F2WbaPUEypnnM2Da3S7lg0yT9kLpi9d+KId3FVj2XtxNbWEcnfmeNOIZh4vOsLn00
	 DUZhOyEnbOjwxPlqjT22cA5RzZBRaazMEDIrWHDn/Q9Tuh8r4mldY3d1SZ0sXtuLAQ14H
	 sJ6GsiTi84/bs/CMpMNnE06BlpLwEWBhzNSw3AG12BbLG8d1dw92+//DHCznISE3Plv19
	 etiDVWoRSczs2/F6MiIlvsDMp6BCBnGee/ygs6xKG5M3yJrdD3ncYiZqkXf5Qtqai/Xs5
	 nXcNN7umTKyarplPDaQ26MmBgqT54Do1TJtgjH+UaHxMuhOaTB45iTuHeRUeeWGWkWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOYSY3dO;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA89606A337
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 22:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA89606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOYSY3dO
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso129029eec.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893587; x=1798498387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Us2dYW1fdn7LjMw2cUejOIfGqEcHycY/575w2mNppIE=;
        b=mOYSY3dOJRX0PYSumL/tv96ekIG8CJ6qbnCVw+/Zd6Juij0cnkNjWmorgrlWeATNfb
         rcwwzX+ORQc3x0A54v2Vu06V6wJOF58RyN+GfPckCo6/BLk9wqpE6JClWXAresVzjMDE
         gaNBVItYYcQFVjtnC77Tq4wmn2nm5Bgt0qFVtXMPzAaZ3pgZGXGpwdjq09bamyjd4S4K
         ghwLQ6gccHzGO3wHVown/VK6H1WXNPTvcywukrSGjxLyIZ5v63xW5qIzZpvI8giTHG1X
         RBrQmNfHY5gSj4nAnG7L1NslZ83pZj+COLMp4he6//282XyF/kE90u77iP7NIX6FYrQo
         cH1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893587; x=1798498387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Us2dYW1fdn7LjMw2cUejOIfGqEcHycY/575w2mNppIE=;
        b=vYQKtaj1IKoje35tP8piJTVX9xXIPW2TWbzDxvWfnyWqJz9ldyJQNgXCXeaBHbOCXz
         qxB8wnk39DnDdCJNn5tDh1ss0LIgGzpbQnMMH5FIJ1inyieSGOaIjb7/DPdUd1+9QcTP
         Xnp9wR4ZeNHgPEtl7TkCYUcpvQ42G8YFLrSlhgCGFslhlozZ4SUBhJgoY/4+Apj/kwmT
         JwLElB+wsnNQHuT0e7aJBm8zLduDc/wi8Pt6GC9omW6JMW1yPQ++HqX80mDlNiOXb3tZ
         92TbbeCWO16SplUCP4aiKJroYvupX9vR5GdBHxdJzbtY+Akc8CSXKFHtBh0w5AVg8T5n
         DhEA==
X-Forwarded-Encrypted: i=1; AL+hErGa729m0hcE8QTWT9Pmzx10ZPRi2ZFvfRH1/P5/r23g7JPitoHCI90+VsrJS/YtHcSgDB0TBro=@vger.kernel.org
X-Gm-Message-State: AB4q+uE05qiPbzvHIU/AIslcMo8q3fgJ1PZi8XSO/Kn+G7RsSN9gOdSQ
	Y1tsh33Y4fgbKJ/QkQsok55xZ6Z+Ys81YGIZVxYYu3aEQOiYBOgsZBE5
X-Gm-Gg: AZFdTZcz/W+Kf95/wVHaEJwN6JnyfsNxw5ALwHD0fzGqJ/i6C4SBGqUfuYNVuvlPqU3
	YQqmwV6YNIGytkgd2F8lP/M727TNfcu8rR1VLRQlsZcoYBk40IB+kC4vNQdNm6gDANqnmoZBqst
	zS36rjeOjwuBciSML6Ide9X25DBIElDcac09DwaS4cauzBKQ3iTjBR0r2571FN4J5uIhUrqNbEW
	MG8vTFPvWN2+zmHsPPh9LTnFCcXUeXVIXS5UB2bvGzJ+tZtcSXEZtRBFiaKstdMcMp84kb40hdJ
	4CRqansCQvs76eInpttsEBer/pSPv9jqrT3ug5AGltUmmsETA8AOgEQrpfbPdx6OsHGDND75wek
	EudRpch6YRWCjExav9ubH5HjJUbeVAwv2lnX8Ja0s2lwmOiUYvDwS6IAFZUQ7Wj/2zTiXacu5DK
	PeB8/eMiz7dkj4IDD2Yy5T+6sBpmCHKv/3Zo/zirObww+rvMZHbC9Hk22rXq8p5vpLbRVl1eqYm
	+8AS5vX/aFimbpNeQ4c+SzWqfcECuQEeZb31RZKlbyIzy2lqFWqyt+lvtLf9xLgNWtNY0qqjHHl
	Zi3Egayw9kbdvtmscnQ4BGq0WQaL3NfrZObq/iN5shX65nc0k0oAA0iP6LNzMcOTPeRZql3639u
	z8w==
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr42291eec.24.1797893587089;
        Mon, 21 Dec 2026 14:53:07 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm27695256eec.10.2026.12.21.14.53.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:53:05 -0800 (PST)
Message-ID: <770aee70-940e-42a5-8d6f-d5cbffc16169@gmail.com>
Date: Mon, 21 Dec 2026 14:53:04 -0800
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 07:49, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.71-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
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
