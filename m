Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962779;
	b=uRjQ8RS0wXPp4pBEcrZMtT2iuFmMvJFvZuQeJbar5X8g7TXP+K7oHMER2l5fzyDxAcjZ
	 FZiozu20qmUV/QgnRpGMw7Br1M1m2c0YYGIZIzXRWutzMC/aqzHKNihUQ+rPnsoFdePqY
	 0KMu89/iLW2CXp/meLMi/1r+Mvx9GglWTCs63vowq+QClUHl8HyKFLtI/2dciSNWsnfHi
	 VEyf5KtS5TtBwX/qZLTBpUIQ7hFXrrZmgo/BLlj3jqyqqfWbSl8mdFS5hrUE4zXiVmtzN
	 7ydy/GFibnO8dvT6NRads3z9YR49/Zkq7/Fyp7g34eO8QN1/XOQ0ghOOsog2acJBcrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jxtd5hykVYrl0m3umCD24NaOe3uaYP6np66QnNkNHdE=;
	b=qvQAFadh54G6myaA30O24rMNv8f/t2b2ZmPZY+3VUwoYbiCF/TPBawg8AgCG6LmUR0UQ
	 tJtNR0jh7MDWBYyDcN9tQONaKmJO8WHHufjPjyVgeFM8YWWzrGTXHt6sE7HsSjwZet9kQ
	 9yKjYor1bCn8KqUgcNFNGfTjemUZC3KHj4VA/k87NnPFwtK4n6A1GRcv0eA6huJ1pVbqK
	 HzMYpe3YNCQbx4vAyYAEj+rj5jayNBYpKxEx5yyFn9MfkBE52JJCjOCmBRAAIJiPndWTX
	 GxnxzJKlAMHLgnWJfS7vlJ6H9APnGYHA5W4ZJgVqiBl2CCy87non70CjHdjoOg6Ey7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=tL7FraHM;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE488606A682
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 04:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE488606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=tL7FraHM
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso241882f8f.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 20:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796962777; x=1797567577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxtd5hykVYrl0m3umCD24NaOe3uaYP6np66QnNkNHdE=;
        b=tL7FraHMr8/7mUZlKE7vVoa5+w7O2aKv8gGyeCVWuhTPmGBHKOFbV4d2geVig9/lYs
         gnv0qHqhjpc6lG/i/xWcdIT8OVPZxcMoS0XyiwmtJ1f/KWIQIMFySjKpgbuvmtuzKbJA
         cnEt/cLCR2wydhsPE+5uNkk9qIboMKLJtFan+aQLTK+uphvTzEpo4Up9cVRT1qjhQ5cm
         1WgqbyybEecD/87XmuYT+TXfq4SxtgvEE/OUtkVghmbqyXhUsHThr1/WiIHgTu9Cl1dD
         /JwOtYvJujTEwqhfZ7U8GOBb3G25AnANl04r6CeJ2QojTGijDxsmv6haU9NPWHmJsS4y
         BpSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962777; x=1797567577;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxtd5hykVYrl0m3umCD24NaOe3uaYP6np66QnNkNHdE=;
        b=TOzZmL8W2f13Sm+rNI2rPSR6yHowZsCFZ04rfwacn2+zsyxVz7IPwM4v0s/lz7kuWa
         4KgOn2LsPjR+6WVm30KC41bTqHo6EHALgdoZpIt6kiwCYTFerokJq9xzc/xWtLLQgU+c
         065gRDbvq6PBhF9B//hvssE7d/6+WxH3TKh3SEMloSwlPniILo8DPGcUbg6Fz2pZfXtF
         i8D2Q4vy/vUis01MA95vmSmR5dSLmqiDFtg/iTt0fPIm9mzdqES6xaeHeh0q3nTdqYPf
         dYmGZ8CpJU9gjHaj+gJ+POoQ3OfqKxq8QDECbtq4ZGX02YdZrtsbpKaPlZ5Q/90eTTCz
         4c5Q==
X-Forwarded-Encrypted: i=1; AL+hErHFwergxDtFN4bfBh/kp1EI/A7HuTOFPxpO7V9vCFRyrdYKsLVPBjYFfIH/9Axvr5g5asVtHkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5uwptrHKNl0otGgOJU4bMt4sDvHC41JR/2ShdpfcDYFQclr6M
	mgrxf4SvwipKQ/aYlCUD4i2JHa+0lRDmw72PUz9Hfa3dUrun9Z7JBS4=
X-Gm-Gg: AZFdTZd7trGPL0FbbaHMHPwn/ye1LZYttOYTSAnrjSSDEI+Ag6T7rK493PSDshcH9VP
	FZEjoRhm5HPWWzwbUzf8W5g5RJJfiBBpINalANmXEXWjE4iv9/GTV2tirnIo8SnAphy0Wo8avIc
	lf34yfl0oVgXA73btVS5gGnOBk0dIjSB8OklabHW05aLTNkJq7AZC9GSisesaoCcvDdqIaq+L6p
	1OHunfzRq7EzM0kvF5WL+/R5k0VyTaLj7mwIcicI2/TyrBl0tNCckEjI7FK1oc8Aa6OGNRRyZlz
	HWuAQvZS4Q9cR21UnQ9ej+JgFq62KHAHndut68rkyQgg1ccWEJiBY5Y4WjV10iWOrPHk4vKfVri
	I7lfwycjOFB/+BSi3B2yP3T6KtrjNKFKzp9QZVZLTsRM4TLwcyLomS4j+1PD4dVonCvfCpsg3pC
	bgF7GkFqgkUhva7e/PFbwG22eNKBU2dgtESDcYF8tACOqsbZtGsGpHolhyWkbQXl0cYZifh7Khu
	Wyvq7PuuRHuqAIk/Rhtxo5aThNm2chKN3y9cD2o5ZAx9xf4d0Ir7AL6bS1y1IxOG9sED/IRRzYQ
	922rPJVbndc/uoLDzYvIAJYiiwTSxeuAKVeroUUBCtlm9NxQ6943Nmy253AsRQywad3gsDsVdVN
	uM43i/qYnCtfYmejtQKXaAVvA6A==
X-Received: by 2002:a05:6000:4810:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4e33a13d47emr2001968f8f.4.1796962776967;
        Thu, 10 Dec 2026 20:19:36 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm2813512f8f.55.2026.12.10.20.19.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:19:36 -0800 (PST)
Message-ID: <3303abaa-34f0-4045-a835-1f5cb99e7c2d@googlemail.com>
Date: Fri, 11 Dec 2026 05:19:36 +0100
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
Subject: Re: [PATCH 6.12 000/592] 6.12.122-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134032.263532301@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 10.12.2026 um 14:31 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 592 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


The same as in 6.6.165-rc1 applies for 6.12.122-rc1, too: 
I don't see the build error in `fs/nfs/nfs4proc.c` that Brett and Miguel reported, but in my .config I have:

CONFIG_NFS_FS=m
CONFIG_NFS_V2=m
CONFIG_NFS_V3=m
CONFIG_NFS_V3_ACL=y
CONFIG_NFS_V4=m
CONFIG_NFS_SWAP=y
CONFIG_NFS_V4_1=y
CONFIG_NFS_V4_2=y

which might explain why I'm not seeing this.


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
