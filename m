Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342651;
	b=pzYb3EcusU55P3Vnm7s3HyDWA+gbtKBGCYYYLHcFd2Zd/FI2ZgmGcCoRiVtu1daNShV2
	 O6Fy0G8gNVYJQS/MuRcG4VT5fj5j7xkJXGDqVraFinNDv70UWqabiQGxLaA1wdW3h8Fxx
	 FhVDo2Kuujexlja2vFUdNZ7DsC3HoDiHb7fqA7qctVZnEoLJ5+dobhICcT8pFRTmzIvmV
	 8kjdFdk1dMnAC/Vu1WTDh1pw8ZhaaXwP91gPKG8VMJVf6Xg3iHvcQVfea3unU1AbaBPGR
	 yhCqDWqQceF0i7WhcdY3G274Ds0NVnIXjkMrsnGmbXh7VYb1GH36cUExR8tXdB6lHrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zqTSEgYrCAfRzarCneHfD6WlDbjEMMY03jr+4UpAGT4=;
	b=5Y/uhTj31S9hqPF31U9/sET3qgzLvVwhbhi39C67OjYz9M1UqhSZo0BwOLF4ZndlWFRk
	 cC4BeVf0HxDFcwg+2R0V8H+pE4rYRlOqJbTTMMZ1uoyr4cwseRSwkACLDXJuW8/cFfhOx
	 XUGJVYQLJXcED/uX3HnLDtP5wHp5YFgkgVEc9Ef9YmOtrnJdgI5VzBDznyMVJPPprg378
	 2tsy2PdjxtAmqQR5VDliwpFlyHZei0Mkxf7b7OCioApqN3sMHxczw6agvNHwQhn2KuB5Z
	 rkwR1hzOXSQ1B6/C8tpKZ5tIFwBJEypbjj6iPzlbMODyMI762ADpNDMKh+SCTMCRnuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O2V9qkeD;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F366606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F366606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O2V9qkeD
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so512071f8f.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797342650; x=1797947450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqTSEgYrCAfRzarCneHfD6WlDbjEMMY03jr+4UpAGT4=;
        b=O2V9qkeDyJEuOHi0bL1W8EwaFesn0TjXcE3FFkY2TuiHT+wTlYGIGfVErX8G81TSPa
         sFtcCRg2LSJ9WIyG+bAWGNGMfDOy2Hs5jg4CcoOmKWhxTLh2WLhnrir2LpZ3V0wVgm6W
         Oif4DRkj2cJTb05ST9FGj7949Hgi/ExeAeknxbwJV7Igb9xjuihi/EN5PwtnJTYKkUIp
         9RtPhObZtYqsIquxUpoOgruQAUsM2kHbAAjyJUNhifFt4f854RlhA9NEGX4P6lF4kR6n
         tz3VfSh8nJ0rKKzBvilUvIDEG06DTpe96DYof0CWGiCCgbNW0b6kG9oeJKKq4duqK0rm
         HlLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342650; x=1797947450;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqTSEgYrCAfRzarCneHfD6WlDbjEMMY03jr+4UpAGT4=;
        b=aslFyu3dS8mM+zXOd5e8VAgki+WO0DmhMR1Vbj/SZXyqiWpA+HkkEWd/ThaeB3jQDk
         GbTdcKyRY3cWorxEJ99qg3q3eKUYkUK14YwZlKqkoqU7xGMlZWLkos7e9+YP01mxtGR/
         kxAIpslAcAY+kBvTIga0Ss4dIwOiBvT67l4KPVX1/eytx+E4l/tyiSMaOIBgrGHp4riN
         Iahy+09J+QTsX+K7C+KBZvOBpkXSokmlOXUf+D+7hZg1iWZbTdLhlmTWzDu2/YqVWy8w
         1s3ZQFDBPhTx3fN/ZjALRqKHlnxqkidNGNp2y1nbPG0fF5OE7m6LPR2FKIpfsyW31VNJ
         ccGw==
X-Forwarded-Encrypted: i=1; AL+hErE3gZXzqzTmdGQC7bbDDIrWYWBr91cK8CNXm+LJ3i1SBKfpLB4FO18N+HsdsI4+OGzILCTO/PI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9SKH4DzfAE3rNzUPXJVSE+6RoLwNwMLcWob/oz/7D/VKgAX3S
	IU0zKnizDmayYzxxr4ntnb63+8sidMlTa5KZ1dAU0R94jhFoz36OpJLgyFy1GooCVoQ=
X-Gm-Gg: AZFdTZdoQ7aWdh2u71wm07i14+J5jo9UkGyaO4LAFMRhNyWURP3TUp16x8Ff8t7/jbw
	aLX06ohaHCau3ie91q45A7y2KWgI9Wxh6vYdZ60DL7p8HCO8SwQ7t0F0w67IUDyQvXnHWYlU1I/
	UqP9KjUO0YpTKhXtjhs2xUQJXMfarsBZi5jBSsVWujxmw8g8JYfBFxQHcwGw4keM+aRzIBY20xD
	4yMYbdnp5JquQTuEDfqVFV0KdiYi7pP+8RjSQ+PRDVyFuLPstDCwQyQzuU8hyZKr6xpMEZ8nzEV
	mF/eR+xXBMk3ZwGz4BM0SPJMypAeRYM+cXdr0fOnSjMTjzV8iiNKjTfo3mqkxBChAGkbHal2YBq
	0ElBY8zLm2gMYzQjr1/f6sRzs67lxq/5lEdfpD00WkbOTIaHDB/14d/mfQbsLNZZGCBmSRcnMcP
	5UbTNAeZPTjPsYRosS+XDseTtXmarKHdsm12UeBBTTVwBcav2+dhbHRSOUiji0MAkLa1rDNOBha
	VNZzh00uZeEYkjCBzWtMP+KMPd4mjo8oXLtgIISSdQimUOUXOSL5e2nCij6+RXDxkw7KLMGdGQn
	R61Hs/OKofz7Y6mCAu4UMLA/sPguFBs0LrQaqteQMA1eNvXIb/QIFooG5haZBcCf4LaVUg==
X-Received: by 2002:a05:600d:8:b0:4bc:2730:fb32 with SMTP id 5b1f17b1804b1-4bd8c196d1emr31791925e9.9.1797342649782;
        Tue, 15 Dec 2026 05:50:49 -0800 (PST)
Received: from ?IPV6:2001:a61:13e1:c401:a828:8c66:1cc:dd18? ([2001:a61:13e1:c401:a828:8c66:1cc:dd18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm65590575e9.5.2026.12.15.05.50.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:50:49 -0800 (PST)
Message-ID: <3b0b3796-5c35-4d26-b853-52eecdaf2574@suse.com>
Date: Tue, 15 Dec 2026 14:50:49 +0100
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
Subject: Re: [PATCH v3] USB: cdc-acm: do not delay TTY write wakeups behind RX
 error cooldown
To: Chinmay Singhania <chinmay.singhania@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261210164524.16269-1-chinmay.singhania@gmail.com>
 <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
 <20261211160432.89872-1-chinmay.singhania@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261211160432.89872-1-chinmay.singhania@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11.12.26 17:04, Chinmay Singhania wrote:
> 2. Checking test_bit(EVENT_TTY_WAKEUP, &acm->flags) in acm_suspend()
>     mirrors acm->transmitting for the window between autosuspend_check()
>     and acm_suspend().  Because RPM_REQ_RESUME is already queued on
>     acm->control in that race, removing that check from acm_suspend() and
>     relying solely on the PM reference works too.
> 
> Would you prefer a v4 that drops the EVENT_TTY_WAKEUP check from
> acm_suspend(), or keeping v3 as-is?

Hi,

please remove the check. We really must be clear on which races
can happen and which cannot.

	Sorry
		Oliver


