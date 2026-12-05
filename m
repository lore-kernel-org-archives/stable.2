Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472373;
	b=QADc366WdCHavsypan9rKAg7E6OXl36nAM+pNmGTjplxRy+UMDtrIDb1HO/GxfrwVXT4
	 5SWEMA/aymwEp4+6gfkthBx4hjCKZNtQsuQX6aAv4BkQbG89Q2ohCOIm9VVi8YPZKmtWQ
	 LnvR7aFzaWdv702nomGczGRw1LZq8KF/xSBfv4NW+bw7ZVX5EvaFGZOOSk0h9w+EsDzPk
	 Y8hAlZQ5dxvFw4akofePgzspU4Un6BBAdMhrotV+d/ve0QCL5A5n/X93Ys+eG6pSmS793
	 K097q3pHIqhDpaQpd/g4MlL6Mc5V3OEoZDXivEzgrAPRvK4jUG1UvFlMelyl5JPQVow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/4sVxNle9Uvw0t9bO9Opw8XDobi/y5kagzMT8jJMyNw=;
	b=Fh7Pw9rkFGe3RVVRWfvv6F5MvtXaTLv0J8FhgNJKLXplGglr+q66iL8xzdbM1XBgPIvH
	 xmjPX2BO1d07kz9T+lEUesl0hnjYw8v5oVFYhzvZDlRUc8uKObl9KH0913gK3acczBdM5
	 Ey4y+qm4EHGV3SZnh5Fp61RCAoIPbFjCrAM1jUzyaSUxCjus2kcAh/Oqba8taX/69YQhJ
	 7GOyoYySBf+X/X4D3Hv6IvQNnRSKAgeMMOqtm4RyYFxlnCmmZB+rkdSSYSseOBtHWF01X
	 +QxTJovThU2mJCJxg1E12fJGIAI9KjDZ6X2XevhHadLSo4WcjpQd3tkt362qtu721KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWWrZWJt;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23733606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 12:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23733606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWWrZWJt
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1372460a91.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 04:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472372; x=1797077172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4sVxNle9Uvw0t9bO9Opw8XDobi/y5kagzMT8jJMyNw=;
        b=EWWrZWJt6SGrJI+E/ze+OCF0QaticsHvTRC4jCcRHHUDJuG6Pb3E7McJgS5+9qzFTh
         9xVtayUuVh4WgzW5xzhms+bQZBEpWmkz4Dtbiv3cZiYq6dsuH9c1woQWK0UJRES2htOY
         P7LX2XZ5co6+LUcRW33b/QU6wzvu5dahLejQ/0LRiZoitXIS8Im1Aqe3K31ObNP69mXT
         UwYUokab/69DDUqJ0mCS0ZWzglCUNUfR9JhriCamfOI6KLkbCQSYkWuTjGOPnbQ173Wv
         G/M0LFfFen/sNMHQnomvC+THiBPuxHcRFZP4nR2W6gbfxZHOWsf3CMzslJ2oISKoKF5i
         xJQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472372; x=1797077172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4sVxNle9Uvw0t9bO9Opw8XDobi/y5kagzMT8jJMyNw=;
        b=o+zJ8n91NWzwzFLGd5ZBiZDp1U5qOfDHwy6z6lkYknNxY/Rt+CZ7miiwgYzpul/8GI
         VsoMT6MHUC/fXjAz2sBji2bJjjVUbyTFmAEgSKMS1oW1Qhc5tcyeTuMwbFV+G3vSzX7m
         YR78U2YeOf8Gggy/DgEcWyj+BWhfGyH/DDetc6uSfdkrspLzUypml29sTBinKfRWcaT9
         lBXQentCvi9r3x5sXtLrxcSjY9lSWR7HxOaIAZ7RG7B9UCXrt3CbacGM8DkFhfEGIZHE
         bqtCjhQn41tjQhk6xhn37oaxMPxnBmET9IuKqHlE5xjcM/wEOq2AUtMA/VVN81tQeqc4
         NIFw==
X-Forwarded-Encrypted: i=1; AL+hErFsLEcR9R29fpn5VqIzFeYUgNa2mrHe0YEjxcWiJ7ERa1ba4q++Ki3GbTBT1OCo8S+PSQVYvqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAAZdgux2+X8iwWRkCyEFUh1HzoTl8UbO6NxUDVpR0BulsHZnT
	R1VJQ+itA7klYK+2/Bc4vyzR8e/V+NscXiA4lRTLYsyX0v/eIEVxf/N5
X-Gm-Gg: AZFdTZeThFj76/U9GPCDmcv9ZVNYGjVNES63XGqVDU2LYMbjJUvcJSWpzWnSn5SnIxS
	sRVeF0gSPYBUxp6BNkKHKS9+Dbt1SXeiAKjLwLT+zpapHlWb2fUoZM0TN9QEnUwuWTL04+w2uEA
	PzwIFJ5TJhV0ru8l4A3IzgRw+tvnaLN+Jnt66iBXpnP64RXgahbaIJuY+6OiHva+rLlWVHHxNqZ
	3tT4ZSTaO94q484EYRRfigL6t7H22ny57QNY1GXRhwE59YVeDd2JqHALj8LUQjAL5vEx0UiQByO
	/OSwbBhoyakcmifVWhJ/41QDoHSGAIiRagwi17q5vYueKozqu2qQGcIzuU4MudtBLW9FHyju8nD
	aSa62pLjz7wi76UzxqyYqFZbiDyg+2X4FBhMyIekAiAacPyNty6tQ2Da6EzJrxcOnWxrF9eK2EF
	8ylOMRKsF8wBrQ89tkmM2YKqLdxcpq0AOcQWF72vJD4uJX8BR3V6Y6RckNolp84QbQ7AVVKlIWx
	0zGolqJyG4DdZELbPQXQvLtEnwF9srEgqf47oGe19IGI4eooFj4WoG1OpC2R91mWJiN27EsnOMP
	J2AdwrcpTzfZQxmChlI7raHbr59SrpIi
X-Received: by 2002:a17:90b:28d0:b0:3a5:147a:3b63 with SMTP id 98e67ed59e1d1-3b5e0549095mr4205243a91.8.1796472372401;
        Sat, 05 Dec 2026 04:06:12 -0800 (PST)
Received: from [192.168.100.6] ([121.144.254.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm8529265a91.16.2026.12.05.04.06.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 04:06:12 -0800 (PST)
Message-ID: <b8e50538-b484-40ef-afd7-7f17eaccfa96@gmail.com>
Date: Sat, 5 Dec 2026 21:06:07 +0900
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100635.034361255@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 6:57 PM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.8-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
> -------------

Hi, Greg:

7.3.8-rc1 was built and booted successfully in my system without any
notable regressions.

Distribution: Gentoo Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 7.3.8-rc1-myllvm-gc85c34bac7e3
(user1@gentoo-zenbook) (clang version 23.1.7, LLD 23.1.7) #2 SMP
PREEMPT_DYNAMIC Sat Dec  5 20:13:22 KST 2026

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin
