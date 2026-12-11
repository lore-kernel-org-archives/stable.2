Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026054;
	b=wnTpo6iq4LxmXshN+WcvqNfWI99Q7pF4BGxtCI9BAo9+x0YP1gpFHamVJ7jirxxJ5vNa
	 +gmiZpWyt5AwZ/PQYh/mSMTt47qbnZRnKarUGXqfzkSkUxsxnnE+dEF7O/wW6/GRcKexY
	 UTl3tZDY98eeP2BrtHcPd0Jh4ZgEv75x+ZNJk0PPdKPqvaarBqwHxKfLw8GytPHkzotQF
	 UzpRY0+MYUv8IkTpU4rD/ns4cZczhI1v+oxkJYrkca7IWnjuADSKkIwAA7QPIKSCuSirg
	 TgXRXliGAiAJhkdyyD8aJj7GCNLY4GnGvTc/2VusMY8T4SCQ1HHjcdrizfQD89k0Yzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=G8qxFJWgLNNtEczhVhdQ423Npy57vHOUPw5pJvvU37Y=;
	b=akj+0AA9nNNH4GNCbOtbFWq0Ogv3djjpXo0TxyGt/ojGBwIe23ri7pAe75Y5kgAXoruR
	 VFX9R4C6IjZm5w9Vla6jAX+PIO8rQ2hiVkyNGqqVw7q5ljz6RKAVQWPhfFAJ4ewr6VYjM
	 bgF31lQb2Er6TWFU8CnSUvo9Iiqq2r+hKpIWpu4lsv+XzQkFboRRHVGX1aXmKVNckKSy/
	 FzVF6aBflCGTIaPr9DAIi7WimbHL5NhRSZIWJ2hn0Sv/d8AxhbiLef5tNyk6L6w0uxX8V
	 tjzDa1K4TWk37SO9IGuYThMbFUPpecinM8/VbBTBrvgJqBjl1eoX1rvbZRU2LUTgQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=bUzApDOI;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D702C606A680
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 21:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D702C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=bUzApDOI
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so13449435e9.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797026052; x=1797630852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G8qxFJWgLNNtEczhVhdQ423Npy57vHOUPw5pJvvU37Y=;
        b=bUzApDOIO5nn+5o837DFHlT0MEp4sdYpXStRFUHDbK3HHlCo06Ku3Rv6BST40S68yr
         55hO1TD9LgCAw/yK8Dqp1WvFcJu/nNU4pN6GCoLA+C7vWQioYwzmQ6abbtG9yk2Mn9SN
         YYPCYl+rJDNwNPSHJItXmL3gIFNhZemTdehCzDxLkS9EzEVtEK4T/5GGEdMmX/IVsT+H
         KD/QEafXjznZ7s1XKgT+Sb7N+3+O+CWOXGphyDcwv9j1tgvkPlTusQqA/c7v7qbv6Wkm
         NwCnLmm4b5uU2jpSJA8cCYFdWmymUVd0+ySJkAXOW6fHmgpNBWI0zLtAVablJ9hWuMA8
         h4cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026052; x=1797630852;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8qxFJWgLNNtEczhVhdQ423Npy57vHOUPw5pJvvU37Y=;
        b=UHsEmDpbt+KscI7AT5WGpmLxOK59D4fT7en68UVbi0h7gILSAu03vxeTzHUxAdFdJ3
         j1a9mtHUXOX8hYjAzZgdzI4jvQk2kV4f/DxU3vHH4f2YIGxIyLnY9monOdmF2Nw82cjM
         83gKGdxQZiRykqcztF2nh8dbjdFdRqSu7FcIE0u4HXSDG2SfxHVFB8jBIKqc7Is7iozL
         ITvL/DuonC9RjdCF+ja5sWGkcs3jOf7X1xpPbOP3B3Tlyt6KyuaYsYKS4MYdZxxSoLs2
         wvXX0ZwcfleHTCHWn2wYe/Njw/RzlikeFtS7g8JiAX0dgUW4Tzh4jiUcEM+u52T6yf0V
         pGzQ==
X-Forwarded-Encrypted: i=1; AL+hErHZ4xXjhRj2FPTT7OB5s7BadNRDJnLOYLa20Hfnd/nd5PhAATtlSxPBkVopriGQgwkVz9/fzag=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4ml4+jMWzR0UnHW2MGD1+Ia7/73e28QqbBEmlShN6OEM38irP
	rz6L0K7BSeIqG77Gb/yMlNgNdd+88FE05mysuvVTohrvs8UXogfFICk=
X-Gm-Gg: AZFdTZewxvVstVQq0C4X5ZqpIuMUI43nAVc+bbQjX5eSQdolpOZnloWc7sXIStNaG6f
	qloy/2RLl5yvL6h30/1mtgc+quTuU8CH7ax9qqo7td+rTnmd71suNxrSEJb+/klRWE9qZpVZzmJ
	d7WZ9iJvjQVxiXVtEAcichT9fmcs9UFm9w4/Mq/9F7b9hnPXWImpZ+A2L5FXUsFzods5R9m0D0e
	sMQ6cunJl4wXT/XhKb8exa11ylJIXBjTqQnGR/xD0heLiddyqx5hlJw5qhp/qWWOpg9ocRbvopK
	1vy/z6VbMwRJzjReHpKKRA70iCsJ9tZ6oUFa9L+YsTSaAB5uArII2sV7crLNA5mzrsaZbyJZxTB
	OT1FZh3fgeoQx2ww5ooztophqdYCO5my4D0n3tE7kxpu4gZgG6dpsKU1Athe+0RYacRXWFWP6rQ
	4dXnmhYANi0xwMwBIxD2UCu3f30c4b9y8IuAahCIorSuziXFlMIeajyU37idewAO7unGiK0LeGF
	xZVFsqxxFIRlWa+qxphdbKKNkngvYMs62GSzC0rV41ZuffJLgYD0WA6//pAxjrEHbXJDRQ8DftN
	ZBshUIqpBsUILMGGsW02WSFu7WfSeOkGLHo9NGNCkvCap16oPC9l5jMyqNJjXP1oqp2akh+SnXq
	Rci+3
X-Received: by 2002:a05:600c:e556:20b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bc27a06bc0mr53528025e9.11.1797026052210;
        Fri, 11 Dec 2026 13:54:12 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af86f5sm34419675e9.3.2026.12.11.13.54.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:54:11 -0800 (PST)
Message-ID: <14da9276-07e2-4c38-b13d-4d885fa8e896@googlemail.com>
Date: Fri, 11 Dec 2026 22:54:11 +0100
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:06 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


The warning message from -rc1 is still there, but that's only because Sasha dropped the causing patch only after Greg 
made the -rc2 release; so I guess it'll be gone at final release time (or with -rc3, if there is one).

[    7.691437] ------------[ cut here ]------------
[    7.691442] WARNING: CPU: 22 PID: 479 at fs/libfs.c:495 offset_readdir+0x1ae/0x1d0

Otherwise it looks fine.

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
