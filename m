Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411515;
	b=BbYAqNu2kRsmeAyGorqoIlL9iJOUn25uo2BFHFiws0SGx8fxKQgN1NtN5SfbVMxS/0s8
	 OLzmLSJaHxLAdmotj368wPA6Eor9cuZSeqlerK8qmsj1xYgO5wQqaGg4NlF6YaM2WaXvM
	 COODL53fJmsafvshHVcGE9YL48jiLPSCsYLkVDZBtlttn/Vz7gqaLMsOGtXGr0Lch8F2j
	 UelNdGJtboRYsz4m8y9rMldpkbMfJdmwtZyYqNvaxfkoJJJYsKBdHJbt/zSKZckPMhnMC
	 wAXwMutNwi/G95v8VW1taF5Mg8sijGM8jV8QeVeYoQqwG793B0OpjJjYXa4M5AdvW7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KF8oz+FEC5OmZOhc15f62+SSCSQd/AZHvjcBNI//S9s=;
	b=yTEfyLtqSdSpKFRgj8g+62vlpSKVZ8C7RDJ4NrbSOKvNX1ajciRrCxyo+WfteUwCiMHk
	 1/XgxhnUTy21IVcnNPWA7QEpmeb7Qj8wkeUbcOiF+dvWN+WDWBGDuXMaDuP4IuxAsXqL7
	 ZtEQcS0vogwI9NYMM1vzayZ1VbzljuO7EZlMqHKpjKj0w3nEWRKUTLyZKACze6Ic1t5Z+
	 xy4/URHVX/haOYJlaOFM3mbw83BBH8q/cfbJ4jbzZaghcm9Cpr21hZX1OuJanB+ad1kiP
	 BCx9J6lyPugL5+qokEX/PLMaesf05UlVZK9JIJYwo7P9fveq+j3fyrUsXUx+jkWO3EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Af+9pJAX;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3855606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3855606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Af+9pJAX
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso8907815e9.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 11:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796411513; x=1797016313; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KF8oz+FEC5OmZOhc15f62+SSCSQd/AZHvjcBNI//S9s=;
        b=Af+9pJAX8qZ+/exQYfOzYWtAe4qxve3ACxdA/uvbUzkrSX44bbbrXpoM+Vp93Hipji
         T0DsJSVOxPufPzeHGfeDWf3L7e55zLhnrX8BweVUAxOYUgKwEC42nxjhIOT2jOpq+S3t
         EQzyMzSP78cnq38iJXG+eqRbtIqV3EMyK9D0Nvjs2hsRWvYXrYzcCNEnCU98j4PBWnfL
         ingpBk97a+PNvY16rFV8qEagwllc86ZvYcSGEWUXriZ92/Ng9CxIjHFmDMQlSnG4PbfO
         NLQyjjj8Dc+VIvKIKTy/vnvcCC7g2At6hBSMlDhTkdmw+1ar+WCpODf7JVD3+Sxt5iHQ
         rdSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411513; x=1797016313;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF8oz+FEC5OmZOhc15f62+SSCSQd/AZHvjcBNI//S9s=;
        b=JDA6P82hIYBIWEVKw9cQXHq2glOnYtv1S0kHIwooRagxpzJB1gdpmpr52z8O5MbDBt
         7Qb85632A6OUVkeiISPLZ49qBtGO19nfwu1A1MuvRuz5KFUysu3cwInxkmNBsEqWJhMt
         bFuhPQzwaxBbEc2mjT0NB7KYWM/ezAx6e/BfZ6Y+mD6jGDoVqRme1K7GWCZNTnFOAcoN
         gxu6foY06BioJWEHy6l4KeRY8YuVWS3911Hkp2q4wSsh2523u1odU0E6rbOJq1HjYl1F
         U3oWWc6qcdO1t9wOh6lCp2Pm4h+EaRd/C+bp96pqPTGqPulL56VNbugYd3qlNz/uEQhp
         l9nw==
X-Forwarded-Encrypted: i=1; AL+hErHmrU8EejZz0hP42tUF+0Kvy4dmzAHvpOA6fIoIRGJEH+6GkTbpQMeNJ4FX5FESPmvXasN6wVo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XgvraD7w4mzQeVpBaW5ufrfWveb+Cdl2EQbDwpJQnUQridM1P
	SiyfP9SCoQ7SXjlhinmBcji5ulwBrjPkgo5ov7ZzchXZaThjQ0Qy3os=
X-Gm-Gg: AZFdTZeo3FG+/no+FAA7Ez9qLtCjFuS9WWMfP3YkmaNF0wdGAlnUZN4ySaSCYkt1fN2
	u83gGpphTTX8Gv10j4WstrH25Y+Ot9xSyhOMmGOI5AFqeYsuonDeE5PHhWQWGxalX5AZjuRP42V
	ag8pmVf2x32Vi500XctYcAvelmV1G//C42T0ivVLa5n0cgxQRbKNaXxCcPslyJZWwSWD9/GghFS
	RFfZZec/duOaM5c0dC2KWzFQTUtFJEOJeEpYSbNT4Tjw+NBHXo0a8mc3aNbI5LVx+ERMfoQF691
	CKq+8BzV+xLBdK9RJaAeDEtEDAq+DNtivbe2bse2l1AeY2ZWwswq8DgBpR3AJCvU1TqaBYh4yLm
	KgLa9IPQNCCadslD21Oitgxj59YK1VeXBOazqop7nfmiRl8tswMItAy2Bedpp08LNT5fqSfsn2p
	UDPpdZg2aGFGJoem/77vK1eoqJ+uIyc0MH/KHCekAlFIPSiNbiGKE0t/868ZLK63YCD6qD7UIgJ
	IvcSxOiHLfhv1VyjYVTwtIGszw8OuljAoTFLpk+y311PkDJHLMI4Tt4XeahKZaWXWqqXeO9kmry
	ijsJU+ApmNurGU1soOXrrYPvYeW0RHCvxZkdhGWJ7Jhz+Poeq60kYEQ25LC6EvxvnmSkmmpWK1I
	5VfOz
X-Received: by 2002:a05:600c:6219:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bbeb6fced4mr57528045e9.1.1796411512881;
        Fri, 04 Dec 2026 11:11:52 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm184488715e9.3.2026.12.04.11.11.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:11:52 -0800 (PST)
Message-ID: <b74874e2-55a0-45a7-8e8d-9c3452c58068@googlemail.com>
Date: Fri, 4 Dec 2026 20:11:51 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:58 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
