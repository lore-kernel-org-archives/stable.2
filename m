Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489405;
	b=iJj5OwMpOQaVMpdb2jC22eofQ1jtat+pwJwjBhkqt3smYZgrS5yYB1l3og6wXCFnlUfg
	 EzqhUogmnxyw0XsAe05OLZiqWrWjSFDNMwtTrGz8dR4Po9gVDjPgld0IBVuUL2+qFSxKd
	 +ISl5Rcr91xnXdRx3xLQFI0Z+Oyy8UalpDsvhyNsM+ds3dNbT/gKoFjueuJH4G7wGaJ+t
	 7tUHlpyqlPqz9wSV2btdlyz/q9N3NDhxRFztkqcz9Jo9pcZr+T01xZhkJpHLbrmRcNy05
	 8P7ce3Y7bKFZaeVJJiw/rZzd1hZJZKQDzYw11ps6Prh4cL5AwJ4vSLz3Nkp24dvIHEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yz37wpUGd3SA2JPpccp+5RGOCNjE2Dnul+bSGFWC/60=;
	b=y19kgG92oVIp4+Ygg+jIvL4M4RTL7BrGrDSXNdeoGUMp7MTk8Z4gTLfR01NRVH+BTDVw
	 DjP+NGIp6bypSLscDQG6j5uyvEquvX+zmOKEQfZopMBBB0zzsxNDfc0qLol1p3w8YYG06
	 i/6ya6Ea7g1o+H3HxJI5Tx6uSEI4ylQqDVs33xNQRnY3fKKGeNWHSnWe8ZNJb7Ud7MMyF
	 pUoks9ZYSixRw+EorvH9tM5ktQs0bsg0QTwW9YxgfCTAVODoE6FfmWyrlzJTp83cSLAaS
	 eYK41LJ53yCYZ7NZRhHKYt8ShBkf7JK1LcfxGjXi2plqqXJERRbBSIJZlxKUKoUMDZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=kVJpckSi;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6ACA606A331
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6ACA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=kVJpckSi
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so3849415e9.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 22:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797489403; x=1798094203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yz37wpUGd3SA2JPpccp+5RGOCNjE2Dnul+bSGFWC/60=;
        b=kVJpckSiTpNgw7jS7aRTX2eV4AV1t+CJpvwqRkYK55v6i6Vvk1Qv+7UNvybmKeRFcd
         qjaykCqpHm13l2yW4wQrPii8Jww748MvR4BQmGUfzTrNAN5HJ0ht+PvodHA3tGvGhvUH
         vQqfXvmVjTx5qsIq/dRrCFgFITQ7AH5d+kTHfj702yAjBl/7u4xDr5/37Kgjjqt8Bn28
         0r/2ZcryNAI465F0cWk91Cutsl0+O4C8l8g1j/JQjpewWaUCUpBcaE81ZkqbKQhpIKEE
         HKZKzLHV3DLs5n73skNSHPcEo2xXdtaHCzt+Qfu2qTNB0DiXRps6Ss9EGYBgyRPX2aZX
         uRAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489403; x=1798094203;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yz37wpUGd3SA2JPpccp+5RGOCNjE2Dnul+bSGFWC/60=;
        b=t0CZ5JTlkj0yxirsN3yiBKR7Q/Zq6RLJPG1zDR5+HUbJDEnsWplq00dpMypV/0QNvl
         lulilkTrwgm+jsNZHWoJ7cF8tK0ck4CP/BV8qMU/9Qpe5+0cLl5fr6UE2hUUuOl64MMk
         c9Pf+/5ordxbNsIhU7iAWD095QTnuc2zWz9vnr45BWqqWJx1Uei0s5n+fKAck0+NKvUv
         gLnRX7TViJ9kZTt2b2a/AJo2DGalrY8O1BY+/I/6uzXaV1ojTpccJr2QM8KLc5mHulbT
         LyY1OfBJ2U+yjyQfkup+5w8w9zo3y6m79JrDXz5qfthPPcra7auP3rS/NJf+WtQOuq7N
         vLsw==
X-Forwarded-Encrypted: i=1; AL+hErGAbcpwwcpE+KKXhcnHLNZNrrV8Im+08wJEKSHKROYLDA0LKoUXXaib4pn9s9skgemMTzTG8S4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ/1w3mlKM8e1Rvz+aXUgOpyjAwexhwNvz7L3n1XCR6p0u2G3H
	qeBNgPQjoWDTfoWfDp8n0/xAIGYs4ldRfHvSNjnxj3bDhj9moPmE2lI=
X-Gm-Gg: AZFdTZfAN6OmXwAnxnk1Bp1vanO8qf3C5ND9lUIvwVtrIF39wmPE/ZADItLp7c5Egyk
	RYvwbP+J+yYT4z8v+rHBl+jwOvRcfZMA5cr99mu4pIF9Xj25cosAEMVLQFoxM0CBXA6bjsbf6XM
	rniYzi6zkv96B9zxN+bRemZ/TKCx4RltHwNWEEvLYo6s2ChWCT9EsGTZou2tG7W1pEOWwfo6JpW
	EGzjEBPetJpLI/bGZSMJ21yRg1WMt8AFqeK0IanNA+a8YvhHH7tg+CSuBxWP6PJne+7M1VKOQ+F
	xCZ9I8h4ssc/eSrMlMUyd2QDSIj0m+3XABtHl8y8xICFv7vPKKyxnX4fKmJuaAIpr3ssStp9scZ
	D5gXkNR8rvwcNntkfMFe6v3oIvlgzlc51P9tZJnMG+o823e5ZISgndkriWd9MvaLVK/4hOwlzoz
	fpbT36eMSHAPleLvc6T1vzkjs9HH8vMk46tTdDbhCj+u+zWijzXxqYHrSHWhOx06HemMlRXVeSs
	m91HWPyZsR/lPch8EGMBw+13p1J1ettLcJi6dBN8AQEcgKVsKdSKHeY75kPQdbOAVax+RKKV2eW
	vCSww3v9qqnqASUmz0XjJxc3+8H0kVrP0mcjJg12MTP73cgXbwaEnq/j948JJwMmDbA9zRywmRM
	l30sjd4UzUHoPP4BZRk7WEsrq
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bd9df4516emr13859875e9.2.1797489402723;
        Wed, 16 Dec 2026 22:36:42 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm12585954f8f.44.2026.12.16.22.36.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:36:42 -0800 (PST)
Message-ID: <c9a994eb-4858-42b7-b09f-c6604bc76271@googlemail.com>
Date: Thu, 17 Dec 2026 07:36:41 +0100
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
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145305.510565757@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:41 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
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
