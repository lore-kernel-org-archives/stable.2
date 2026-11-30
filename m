Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075393;
	b=T87kwYS/B5R2QCoJk2GhJ4AzttP7sBQ8HKHKh9mze5mg/NkLcxlAXRNovza20jc+aCc6
	 Cd64tOFQddhB/pX+qfP1t1UAPve96OHNZyfEAOZvr5cWT5yypmvqFgSPP2I+1KKKcw+SJ
	 daECv8W5BMb/PAG4gfSL/flU6XbgQ31bmgWSKuvi550VPbJnWMiTbFoKIM/gMUuMEaM4Q
	 1h0r1LcdwuavEgpfAB26mdY1Z3hFP4u8OWqTI9eKwNHY0rDAs+Vnu9fU/S1Kal6nspKJx
	 2qXpV/mnGVbX8FYJfWeYdRA5z6Fy3ECtMDfPWgMEKfLmi2vG4pAyUQQBDMWwfoq3/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pg1osQ1RPVWXTIYL5ndaDRegII/Qi3uok3GKh2+zXgo=;
	b=E74xLYgb/I8Vu/08p6YD/7X4oBjs/iW8cdL3Nk4GER8u968JxFV+ZuZ7W94CCex40/l4
	 QhyPtV9WSHID2ZRCPlNG6S9w3eNrOUg1ZBDoQdmrPQzjufQEIl5pZcpQV1Hc9JkubNukq
	 IgaIKhJ2CDouT57hs2LdVvLBtG+fyUgpkkJUTkaLcKqJh2VkvmX97PKPkSbVgVeSK5d5Z
	 kZ5EAsj7y86WHT+slh/fAQSEfecDMOwoW1zmCziAKsRcnnFzbu7kdDuFgUNqOo9Fla5su
	 E7Kamf1RHIYKnjUPP6Uph5JbqlhlDv0znvqVvuQF83U2fO1Svmf12FPdMO9mjKlFN7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EicqLrKE;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F0F606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 21:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F0F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EicqLrKE
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f2f2edb19so911785285a.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075392; x=1796680192; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pg1osQ1RPVWXTIYL5ndaDRegII/Qi3uok3GKh2+zXgo=;
        b=EicqLrKEaLv0WmKjSgzepiEWGTsAebS0Uk/ZuNiim9AeQXj7Afj2Oh8LJubsoP+Cdg
         jF+zZQkD6TbGDvRS//9VhTS7KSTyJ2GvSZv2iY5uE3bOFGHgVgd/bHa339u3cotkhxLq
         /GZfj8qorMnw0NlQshfum6km3E0C0TX2aJJmvjwCusJQaE8wfL/nfif9u3uIUzPQvDo2
         GtR7gkeJSwo1PIRjJ0dlbX1XshLg7g6/LMWjkRXLG+BQfQoifm2yMic6vJpkcfPzE9Bh
         cOrkYAtvzOAPbIKH748i62xfbCxaXQb3fdHaU6vnsmkCJlEynbRpfXBEuRa62Av8jV//
         eltw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075392; x=1796680192;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pg1osQ1RPVWXTIYL5ndaDRegII/Qi3uok3GKh2+zXgo=;
        b=Xwk4uV7Dzcw/nrYeZAQ3jviK612iOuWBoaG7iHB7VIawWd1qg+x2VKtxm5tntTkTp9
         3mID6nX4ZIC6kY3Ej+tbMR6X8MjBVyPt8L3mX06kiKhsLPkfh5fPFpbGy72uQ+3o/7Ia
         anbCQMPxFGmpw3SjxIa+0BC4U/rhEaTubCQT3MqXzG4UHQYJa+brbOoS3iJUhX6Tp9kz
         M7wmJHUsKYRYz1KjBvCYWvlj1NdmME9DyUr+ZAJqMaZyLqyz58d9XIQam54P8bFWC+Mi
         HLZSxgHY1xzzIFMP3+G9Y7OdLEWGA3W+KhCOFgSE4c0dyT1zzk47xkjDcjL/Qk5+hNVL
         NKoA==
X-Forwarded-Encrypted: i=1; AL+hErHQT9FR/LTtFFxHo98JNEe+uTPhf80Yg6Cz8yvK0UzRGkVHwdzb9eTY01Ab3X0LT729nJ+mnpE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oG0FjpjRiYs2H5KX1npV6QX6lVxsGYApsQLPYlcE1v4GufsUa
	OomlQTufWzss3WgKOA4o4qAK5mB0ClyyuTCvRBXJrR80INEEvIuSGIUH
X-Gm-Gg: AZFdTZd+yjBo3n5/s/OcYoj7c/ot6r4Oijq+/JkMQKrG/8SZWBEVaufjNXHPCDjPEHh
	vXuVk9GqXo0pwXK6bx4fbQjvJ5u11b/C72hrhmzIrJ8MxJeIlVhJtODopWlvrkUnKywXyKl5PoP
	2mKe8DzbI0F1ePc5uzhok7PgHgXuaPKye9oZNfQR+G2g8qKNDHJmlqf12qcS1D4LJ0osI6y/zyT
	WH1tbUg2TCoFkrmywETsPAGexOxYL1GasaA8akV+oUukT771Hig7kQqq81WkKauIb1U6dsT4xxI
	5wT0t7DyEa12j2kqF4tLM7s+h55B2+KOKd/4PFe8D9FAYL+20GchSreDmV4SOpz0icZ1+XYxocC
	jKA5YX8kr/3rqJkTXHE0AS4FPgP4axT0bRzC2wTf4k6CsnWAoDDdeXs3doZvwLMY2VDU/BTHRT+
	7e2G1pBWLRlakc4RYYz2daigbSwBS+V4PAyN2LaneBI929900o/rIunGNSNkgCsDgpd6Z0rljo3
	19K5CvZn+y5vMRL0RW1TQ/bM1PqtpttFyVGNnGIsBZzoalR9Vm6IavHpF5reG4e/hBAOCQEBb5X
	bEM+oFrIrnqJLT0y9EJCWx3dzcbsqcFBfGmmbw053dYMJIXOmn4yLqD+
X-Received: by 2002:a05:620a:4625:b0:93e:c12c:43fa with SMTP id af79cd13be357-949bab78b0bmr6277510085a.71.1796075391168;
        Mon, 30 Nov 2026 13:49:51 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm2650032185a.36.2026.11.30.13.49.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:49:50 -0800 (PST)
Message-ID: <cfce362a-174d-4b5f-81e8-2106dd4fa97a@gmail.com>
Date: Mon, 30 Nov 2026 13:49:47 -0800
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
Subject: Re: [PATCH 5.10 000/264] 5.10.276-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261127052100.671985356@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261127052100.671985356@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 21:25, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 5.10.276 release.
> There are 264 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 29 Nov 2026 05:20:35 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v5.x/stable-review/patch-5.10.276-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-5.10.y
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
