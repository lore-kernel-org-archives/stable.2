Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479329;
	b=GTpx3wLJ/ZVQr254GtN+mtNVIOYZCvC4z9K2xMjFrdwsEuKhd+cmlH68u4WmFk8Gv//u
	 rmcf9mQd0z8nC6J0hPgcTRNu9SlnykLc17RiDAYcjo0OYqztaAz/mwCxmtXM7SmCVaka/
	 9aqorejILiAetIVzstkK+eZRxrZzlkP5i889vRBGTd3nuabLRVUGF3QQ0CBaEfms/Au+C
	 L6yCllZQSa7nBssjN9Y6i5fhRWVVEqx5jyO4g/lWyve5n2m/tXgkQZJEtBNpaU2CWLo38
	 RKU03UXvJf7x4l0AHcqxI7PhsDfywvzIsolPrOncsV1pmQ8WLxAHLKa7LI6HdXCdNgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K3Hg5PmtG2cmV3hMz/W4w/T25x6LgQph8vX0gn7pbIw=;
	b=nS7y5sRMTx2lLvg1CoN9UbsrUCr2GmkSWC2jxFlIVY0Hv0C6HXqIO81Do64LOocJQc+F
	 ej2MgM3k0S67tyHKQYJ3blojGOZaaJnJGhYs/LNy1k2Xzu5NH8hG38EVoQCwmn0PmKUuk
	 UE1upOCSzvUIl6VBaX7z/FbLFK78tgH6mnq8cSDJjNAbkb9UoTzE3cueZSB1NSeb1x/fz
	 eduqeoLU28puCo77QMAiL/DgcR//hTt4yCrNgGoY613LYTiPyQY9FfxpscPcUsFkrJfgn
	 p7wySadK/ZXmrxk/a2Kad9suF/rXf+I222ZGzaiCQXI1ZhBU4D1ENC3MGGjqSQdi1zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="P60/YTc7";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D968606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D968606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=P60/YTc7
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso172123f8f.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797479328; x=1798084128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K3Hg5PmtG2cmV3hMz/W4w/T25x6LgQph8vX0gn7pbIw=;
        b=P60/YTc7BoMYTjrtmpYDzwbmbc1Z36hQ+UX/MGcTsngsYvp5A4Tb7TXaXE1/0tIBCN
         mpdp+YQen1eVOpwnr5hWrs8iKDzooAP+8g7paJP76Aw+79mK1HeKF0SnTDNMegK4kcu0
         bbTENdYqxE77XzD63qjIF66XZBXqHZirwgnx7AeTlI4nfHvLZOBLLcKfYHpKfvrt845D
         gcMtUETvwZJdG3UbKWrvURmdD0DSwg5DG6sm9XNEWcQ101S0KY7kGMVAYUcWYbnRHIdI
         y46cg2E/OXC0Wr+d9WzjGwNcglBFoUbJw+Svt7eQlJBb2KoQPGXs8eYbUCeUzsCjQ/50
         Ue4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479328; x=1798084128;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K3Hg5PmtG2cmV3hMz/W4w/T25x6LgQph8vX0gn7pbIw=;
        b=ekAhRJgJBaDdjPtw3t/e8vrdY/j4BngrYQ34gtOVQsTYG5k7I0AEUGAmfPf0rjwLd/
         dHZSk9gWaE1T3vPtgPFZ9wojBitnD7GRTzTlFG7TgJzX6AloFuqAs424fjW2F3vtRqhN
         H8XiQmGfDSN2i6Lbav1u0MrUt6TLgdMHCQWqzSyEN7UBsJehVFjtyTGVFwbe1S/BoYUn
         a7bZ8PIb04w7iyYpF7x7E1mJ1iGPlUF6MGsBUem5j3YrF9oeR0TPA5zC085xbqvR28hu
         cKd/jtpVgwrtZcgpe3k7P5glhwRFz4UTfB858hJ6bXUMuSV+dXsB3HGzgcVRvU2qo0XA
         BqEw==
X-Forwarded-Encrypted: i=1; AL+hErFyCTfOEWPcIbGS3oyL7nwuNE4K61OQ7O1jGD6BGZEIccwmyrC0ahyW/JlOMJIqamNU3FIi5V0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGILLKK9qtnkI0AMNQfVtwSPepFnIXTWPMA7wWDPQJ2xijBuA7d
	CZcrBPXWQTHpMhaqPRHc0fnwHeX0zXvs4c3bYGBqoD07yLkGjHuGT+4=
X-Gm-Gg: AZFdTZePJjfbki8ew0bGCv4IEPAg+bAKxzAxoLkqHzvMasskCAr2HXL6bKRKGL8XEfg
	IX5/+MYZ4nXgErvx7RyRfh+gSTkRvTQ+FI0+rQLBpSIZROOWRrfig5CorxfAggn2d0AHIKGmXQc
	8spgcxfXAsXABbZxCsuj6LKwHcp/eUWlwxuWb+m01sIdYN+iCuktyC8hGKW/G1u2I9JpZZlAv2L
	/de8MXEVCXn+Tg7KvTzbsECpppD4nVfN/pOQKsuvtdLTpaiKL8stycYOrQ/ipG4mOxdeQbA0jus
	BPkb1za/dbw10qcfnInxI6tz8fhy2zC3Jb4lHtsaSb19QkC1PFJvlO0YpLHhBMFHQQTKvrvhjtZ
	qcbNxifYRLmeBY5ZnYayMm4COWbNEY4/qiE98J+B7MQEgQNvbc3SEbJVk2qbn6+GghM0J3zj2nI
	UdRdA7nUTyi4jvl9JzhYsdn0mL8cNXsx27LQIXOV274+MV2WS+gQLYI5wkrhCCxqJyLNVqW0mU6
	RXwvFsbMoafssX/gsuS08TFr71Rtd/HKZ1zuD9XXd5W1p/xlD5XvbWrcT/RLyro4Wam5zml4+A7
	1w1W/t8o6JYERjGsy7Dkbjv07PXGKscXj17MTYoo2kfifPq1e2UkMJZa4vO1N33FIRJ5Gp6byZh
	K79pl9GGdHGtqdM5KBzV3j8YW
X-Received: by 2002:a05:6000:2dc7:b0:4e9:afdd:f87 with SMTP id ffacd0b85a97d-4ec1f679864mr835297f8f.45.1797479327654;
        Wed, 16 Dec 2026 19:48:47 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm11020842f8f.14.2026.12.16.19.48.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 19:48:47 -0800 (PST)
Message-ID: <7b470bbb-be8e-4f14-a2ab-58b422bd0fc6@googlemail.com>
Date: Thu, 17 Dec 2026 04:48:46 +0100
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145245.998752809@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:44 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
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
