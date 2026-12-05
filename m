Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428950;
	b=lxYus2an5DVefQLKq5z8Rh5i90kbDjBSc5lkzIsOcZ+Wvgjp4W+rLAEG5FSFhFBXX/4q
	 n0hFYkAFgbjk2t7DCfmbgG8S7UleGDL6/GOS/uvZywKu9/OhtYma7leI66XMNhmlFaEDy
	 yV5/rQjqYQEXtZ6tiSqyold1p3+u4+2qpFyEEWPYYayiB4SCcRrMq/Qvbm0ZCX7+geH14
	 EBvGHLNoAiCymodggKcpaby9P89ria3vpFyY6SpMXLn3H29+HusG3jxfp5hUkXs+gY+5n
	 4/9LvJSDO6S5ZoxJBqoRMsrZ3uh4aTcvHcl4gvYwClTa3C4H7+/c5LROpDDADH/YKkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jqk81DZAt94QDOslqjJze5Ch+UlCb+k0Prriv9umt1c=;
	b=Iipbt5cTcZ6iMjHps0YHOOe351HRZARfuknoPJvfzyu2AwPepKSG8ZdRW9uwsH+9qoGo
	 eeQBfthQF/ZG9obaPoL15q15FJYDEs6dmIEJoNKj8WtZxVgQw6g7Tu+urdzFb0aAQlmEn
	 FLrXkzB5X0VYUtfFcoGl1S7NtAZK0R5jD3GkWOgjTEiygktJh4TvT01vC82hkToTfsg1m
	 fBK7IVHQGwRt60pzIFw936aC3ox3jK6opvs/spH4sxFRp4eXclUQteIK8/3mQOc3gkRZ/
	 TnBPEKGUXd3VorSGm5r22GYL+NLwA7HAypmwpenIUh3AheW8Sv5QHV4iXbtq7ccxLcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfkxLiIt;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DD1606A32C
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 00:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18DD1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfkxLiIt
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55d2dcbb905so14641911cf.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 16:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796428949; x=1797033749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqk81DZAt94QDOslqjJze5Ch+UlCb+k0Prriv9umt1c=;
        b=YfkxLiIt402LcbSW8OcL8K8b+UbEzu6kiXv2BCSgMtOY1pFfXDo3CTWrdJnnwb84wR
         33IKF4b8etdjSwkyFtw1zJG8z5QELrRNEk8KDeG6L55+RByRHQRr+Wl+DDzN64r9VYxH
         K0MKg9hbagVVzdFTpFr3QjDpiaTCHeWi1CqY39qnnT2tibhgYZcglY8hliuKVH7zIxPv
         AGLaztsg8aDCumDMQ40UXxe0iLY2xTmere7+nKoMmVz1aJhAwfKncJtnhILL6WTRL9pq
         TuPNU3spbRJVbas1844jSx9ZxwwK3w4t0BCI/dgscwHKAs6y78t9Mo8+8JFxqEyoAwRX
         Y+pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428949; x=1797033749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jqk81DZAt94QDOslqjJze5Ch+UlCb+k0Prriv9umt1c=;
        b=y2qIgnQw3goqagAN8zqQe2zldEoRnL4OkLHk8IxXQXiOw0DLnRMlj9OkdC4LsFslFj
         jU3sqEnzjj6GQ6/jwNYm+ABqr3vt5XHKItNuZQ5CDrzCQy1ZrFT/yCV95zOBm7UElW1v
         wQSy7xyJrzRoa7l+qLAOpbxPYFfhsT9sazH2797DDbR02HIVxJR45D9tH0kBlt1Ygj7W
         nJUGJIB2/nt6E0V9ShSLehKcnGCa3bKX4X2Qo2/I4nP8HNH997jwQA5LL1tSD/u95wfI
         QvVHwzKCtXLHzffx7bOsoGcepyq7JLAXXZRyyJiata5viARaG3IicdyI98PvauWlQxoZ
         DC/g==
X-Forwarded-Encrypted: i=1; AL+hErE7wPVmKM+qKLxWcn2lhUk9ErmLoorLERCwSE8gHsaEdUsQQrPVMTSzO7FqXMbAeoAqzgiZqxA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PZ7OuxK1BrsPaczRul668sRKUeaZhaNgnGQkGj/LNYCVQkfC4
	Q/YW2eGTmwvhwd2/Rnvu5js42fk7a02T8pt+pkQS8rDMt1g03blCoAyD
X-Gm-Gg: AZFdTZdXaMh1R0K9bG4H/Xsb7Ydr34alWDO/F5//f9ReYU13M+qWv+40SKOZ7N+UF2q
	Of3SGQmBun1nMyRKdX4uN9XNz1JGOWOgMOzW+4EQmPa2gPsS/A5mfC8OqzIuuj/ZHmIbLxGZMMn
	SsBZ7hXcYwkzOw5BWfjsCd7aNhYJBfCXpobBGWQlsBFPcR2U/XvgEL0jk/MKzBHRlBtqbKcjnyL
	iyULFkESHwVdgie8juyhar6dRvnHlEl+enHsM6Jon+HKWts3SBAzX0JjulekQQ10GbjuiqadJXM
	nNbMEpi4ipqN0uskjYh08tzfNoZIEGS+YG8rRC+shiE9zFsvBYvW1SUrN8Kro+5UsBjKsZOYBHM
	r5F/Dzxne+SZmKyv4VLwbXvCAlCpjXaaYLIPHSLSg1lJSbLntrI6j2CVZox7zlCu3pPtPpgQNml
	4/SGNgZZwy+dvVDSIIGrqI5FbV4ApvWeTpFV81T32VJCYjG1UksVqK+EsduFNJzYbS1INtxoZcu
	Pcod8rCcLiBFV/dS6cU09cK76zTZmGSCskNh261L21HyWLmuSTkL3Pxfk/8mPdiBOtAP1SxG2A6
	mlslCmx85LpWq2PAM+u4rlJb6FeAFGmJRXZRz+acoa8T2qVHUrO80Ig=
X-Received: by 2002:a05:622a:1f88:b0:536:8e69:8fe6 with SMTP id d75a77b69052e-55e38977300mr55911511cf.14.1796428948928;
        Fri, 04 Dec 2026 16:02:28 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a0d57sm34544516d6.32.2026.12.04.16.02.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 16:02:28 -0800 (PST)
Message-ID: <c0d5d96c-a2b8-4c75-8965-9afeff5fb07a@gmail.com>
Date: Fri, 4 Dec 2026 16:02:25 -0800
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100702.047403948@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 01:50, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:56 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.164-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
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
