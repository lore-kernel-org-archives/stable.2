Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446331;
	b=30Q4MCkzniYzCGYObw29plOyFmodbEcNh/E/RAvff5HhwEdRdv6LAZnHRefGTV5jcx/q
	 TQiewMm/eva1ma9YDbU5B/V20H9si9hdO/RRkqqoxT8bHdboMjTsrdjdwePjiK8FKZ8Cw
	 pda41oJ4WsNm+wr1vrFYSaoU6Bw0ozNQk/U4nO75RFexQeDDLbn2xrAZzVuWu+XyvxaXA
	 2Ofi9a5gg5mssAqN0C1v7e4Zks70WYLIpGyWUFIb6ZrdBhPgmMjPsGM7v1CCk9BtNIlqg
	 97boKqmAlKtwzbn96D+uBvQaaFMi+4KegwNLteKsxOp7xnClEMWMoP7u2xLfrWWfGFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MxPI+nXNqy3nTLBjF2v0LbXfU9GpVI59sEsL/J5J7t8=;
	b=dxyWXdn+hwmBxFr7AvSQbf4SRTTVng7AfK2LAZ+bTlH30fpl/s2tKPKdvvnIYRyUcfl3
	 dBjzYIZCgcfyh8B6BTwFPwE4LPwBolZoeQG0L2gyaletbl7DHlMilG1JMxhy9pcTlKXp/
	 wzMLbJSOcvx4OkuafethoO9AfkyUPLw0rXUnwWSiFMLtbSoifpNbSixaVWEyGZ+MDNUOE
	 s985g9Gsd97OLHqa4ams4GPweKhsPvb1ZHwkY/S3Lgw7RylWoPRqKx2YS3Ll6tI83GRCu
	 nxVEUHTw8NnTTnJbXMSVFjafIwjDz/vQBcFHdg1NkrOG4c9VS95+uWlKhWpewKQlufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C55FzbRK;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056C7606A32D
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 04:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 056C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C55FzbRK
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so2174806c88.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 20:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796446330; x=1797051130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MxPI+nXNqy3nTLBjF2v0LbXfU9GpVI59sEsL/J5J7t8=;
        b=C55FzbRKUZPtA/QddY9SVHP/fn2JhitMO5S6v8/g+NO/MEeuUTh+CparA8ky2Oi7zQ
         EORV5w0Gi91PlAVf+1j6dRC3rA1zTj9x7Vrbwya9fs8YiT0bawUSM9qdYfna+zjX2nvz
         S40RWKUqBJHIP67KA1aZXif0OTIQY8EqFpdR3/ZckIX3cOg9+vkQWnk/eBkiZkhaFQDB
         IgzSfbV8Ft8proVW8Lzd4YN/Bdwo4xPZiV7z78mJikUKiFGlsD5SO8DncTrQIlC9NSjc
         ndkxDn43hcvnN0RE632xHF7J0wklVEa/64PXZiI/iEasoUldgY5If15nI6Fw14hYmZjw
         6eAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796446330; x=1797051130;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MxPI+nXNqy3nTLBjF2v0LbXfU9GpVI59sEsL/J5J7t8=;
        b=ZK4HB10G7HhQxm+3mnNqB6pKqwZas1nZPK1JSiSTAAWCdIgWJxj1oP3QiTgLBVqGf1
         bWDx68h6V+9OLgQe17lqx4eZpOyMYhMKGcbt/Zz/Z3b/zQOjwhnOIr1JApnSE7HdM7QO
         5BIK9s9nuWjQQvJGkfcVZrucyVMfmMFQkAw9Z/A+AnizKtU0iBvqTVdZMcD8l9x8iLio
         8Pt5ekYNxOVjoQTGVMgQ3WDotVxdSIGMBy2XSmHvmn64V0xrMfSk6SnAjd7r9g0o8L/E
         6PDF0C2DF7GrE8FZT2uYPX9Y46SDOBn0e3HipBdiylaaGWzdp6b2p5ZXdTX6qhKX4USz
         CWuw==
X-Forwarded-Encrypted: i=1; AL+hErH8z5s0O22sCZHhglqM6gFwtmYmMW9NJ58PSijedtZGHYC7jYabN5WAwIMIgBIgIPiG7MytLd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wsEgep+eIcbG2TM5jQRGlKM4+ziK/65vZ0X7c/mZ9JLh4LO8a
	Vgns4qqm7VqCYwp2edKVfuMDb5Ikc+8f0BFQCHYpSKpp062Mh+6rjAHy
X-Gm-Gg: AZFdTZdWS/zsrHQ/Az3OlYHLBoZFIlCotVwhr3bcVbvTN8d6P4ctva1klGo+JLJ2Sjd
	37fTdepm9cB89UmF1bus2x7XiaZ3dSD5z7ZUllRO8dd/LOydq2po8CS9mGSaeJwWWkc6bjJ73k9
	nMrJxMynDp0NLyQTfFWCbZl4NtQLTpm4sqc+YkPOervcKJ0MaaUbIPNADvK4+roVfPqV+1dEgbb
	7rnqvPaIx8a6oDCPA6emX8rN33E7SIcLhqQA+hiCPHsws+Mql5HQm5n/wTQvBc6S1Hzno5IKaUZ
	k6ez5dT8PGiQA++axw8+UDlnmqJ0OQ2oQ7HE4nouW1UMXv1lsX7HZ3tpMtIf1hQda2RoxidTH15
	mpSZA75YvngnJ4vtQLa5ryQVcZ1h+nBCk/0eVAM+7i3PFRsWKySNMoAMB27zNV/gku01lF3wo5D
	2u+SuopMVtLP8/h4Ytye/b5zct/b1e6f56KxLl7rN4cZDOSj7uCrDy07lU0NhDGJz2cuMx+B1uN
	y7RC44ageyuTAsKnqO62UQXgEp6RCjyDBbQsdOo5XsQfju0+nR7mnP1HqyE/LYz+lxD22C6Bupo
	lxdLJPBuVUk+JU939EYw9I7xZB00CtgCQhj7OdsbqCWZFLKIiVAq0LniO08nXHgvQT3deMdd0e4
	MeTWUKpqZT/bDMU0vdu4O
X-Received: by 2002:a05:701b:4213:20b0:1b5:888a:a1a4 with SMTP id a92af1059eb24-1b5d70e42b3mr3846233c88.19.1796446329977;
        Fri, 04 Dec 2026 20:52:09 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm21803863eec.18.2026.12.04.20.52.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:52:09 -0800 (PST)
Message-ID: <baa6ecee-6574-4a48-9a25-152bd060dae1@gmail.com>
Date: Fri, 4 Dec 2026 20:52:09 -0800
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
From: Florian Fainelli <f.fainelli@gmail.com>
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 01:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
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
