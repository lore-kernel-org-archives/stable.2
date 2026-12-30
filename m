Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668164;
	b=k+5iNe/a+ZJaSb3ylQ9dRKrDG37JnxMPv4NsgEu4rHJXbroRStZJu5X5wnZR5tFpctPZ
	 NU7h5UI6kMunLwNdfb7FdU8r8FOZk/E0JVL96EJ05CQx12Xht0tUr8lteNBHourzL/5ZV
	 UeL6gpBgZDEW+8I+EdUf5EYAK920u077UQ3hBgOq2HFts4cme/008o3ggtimmmSedBzjh
	 j6cnJhbW3XOVc04D/HQ6MpmFdx3I3So8M5/NLv93mg92G47MfXFBjMcgGrkMFL+wvffYZ
	 4vKE61+FJHYmb6uD0oioEKDyJZss6vAeIRdRnLnus0S+IKeUC4eS4LU5dX8S5KKJtyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qdX762/JtLlPPZ+W380o4h4yajceqv7PgFZJMugb+Ac=;
	b=erXfgB/z5I1hBGRhoYZVFp2/EZz9OI5KZCSQr5jtAvtCcU9JE4R/g7eZBSz+uyjjGqkD
	 eJfccTBMa3u7ksp8lT26CMTTEIy+3wfp+qBGEHPRWA3bfMBRTEZe3nMQbA2ptlNIVWYHD
	 6yfagCH+OAJuZZYm/w2F7wThyDRRwfDvRUmt0HmOWpsEeKYTC0sL8RC+qnYE9RrWlCpQR
	 /qtvW0Npw+/4KLTTxMdaIGKeLxAmrdv9/SkAPZf/QjeJM8VB/59WyOPkNxDSH6zGRQ6hF
	 EAT267ZkTh4+E7bzaRHfq/o2rxh7aMB3CLBR5nrr/eRB5FiuVFsTGCAAzkxj/7uww8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qMPrvHlt;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCEF606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCEF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qMPrvHlt
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so68779025e9.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 14:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798668162; x=1799272962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdX762/JtLlPPZ+W380o4h4yajceqv7PgFZJMugb+Ac=;
        b=qMPrvHltP68ALt9CxOLvI2xI0wg2/V/BBJnExfxRqvGKqT6D/s2JtBW+yJubbC27eK
         wIJ/28ziJWtd9juNduUsaA6T/rVYkP8ZADA1quAAEsxU+EJBvK4XVosuZICf7xISj4QA
         8Y7X/UQIfHRJpQRjaRcNk69hbuESZi0z4B5OmVaMb8SKyL5OZEoR2MMJjoxKzKw4qhXp
         cCs6h6Tqh82FToSYpZGGYNU/wmY0W+QrAKPiBp00JDoZzYx8bMNklJDVtmBymle5KSX8
         mJb4KoP70lda5RtsuQCK8lsJqen/ilxZIdvODhLoraxsTMf2ogYcsnSLSOeEfN36VvxM
         K2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668162; x=1799272962;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdX762/JtLlPPZ+W380o4h4yajceqv7PgFZJMugb+Ac=;
        b=dxTl9ka3j8PEgyxHFQJEN5lWBxbIWlNByiZXlvFhLHr0l2vyGHxczMUFBV4YjW4W+n
         Z39+QYuJkxXVsX67cT4veDI4kbWFlzVtw3KneTHGk8dMSF/E/7GQLouxKKGD6lib22LU
         2PloHLUKflFoWa5lvzBmp4LCNZXhJpbP9kKcg8NuxxHFhwd2Lea7TzuagFOq/ZXyEP4A
         R3lPfft3LUeORwrLcW1ojl5yPPl7DABc35FVLsoe0905dilG9e2r7IeVeX0RJlsf2ED5
         8fHCfTX2SCFMSviOn0SEOxtjcs5MPpBrvzWAyo1A3r9hRvnMEvJ3w++qs33D/BgkoN04
         iNHQ==
X-Forwarded-Encrypted: i=1; AL+hErG7Ug3ZaJ8C96S2whh3d0jdVw2oII1G+OrL/pcuQIxvjHy7V8Q0bla1ogkA1CRCE8IVqjnIOl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn5wej1802d8sZ6UPwVJxaER30dbQzxMK3cFyq8IBCZ0L0k7u3
	ajzyycWtKPeDQR0mch7jNU6Wiy7FxaOlIFBLuinsa77vxV0PJq2+MpI=
X-Gm-Gg: AZFdTZeF/9IoNt7YYIsbdyY1MDv1bj4YYXSxhJYXelI4cK7C2CdH7WU+y4lpsJjAdve
	WF5Eoen5DlJc38f4HHUip9/fx9T2UqeffkX5ScXfOE9+ZPIStweNPA6fqcVFFg9tP7V+mboj6jy
	TmnK2xH5BO6s3TIKrMnJcIIxuWaVqQAvHQ17nzCLdGYcuDDDYoEOa3k2EVC7uPLwh4R5xn6ixB2
	oPzao4y+2pzrDvoq6Pqs5CoB8dRkx+Xc4g5limcd3dWMFCsBi4jh+THjhJjs1KsS2xTdiOIN+lm
	B+6mYtdL1mnlM+U+k5ocjj9XCo2+JJGEOMEiPMt8ggnkqDGXVHlVnpV31Hi5BS/yoBTsz4/uWIz
	SOStfxQA2zwa860oxWLewpcAPQhZ/ko/biURs5ZJ5ae3rpn8Xd9d840GSATAWcSTTSaov86Iiw6
	43k+2o/ciCBGg8K7YL9fqhQukQ7JR2QaLN6xly3QiZZCQjG8uiR4zM2v7EOP6Cv5NVXPPGbo8Uj
	65WiDzVZQ3lU9sb4MzbYJ6tuIZSOh3lKhuFMevF+UwYMvycDXtL87KShoNkozao6kTz6Mbqyf5B
	+pbrNeh6F/FJImL/cV8KLEIedhdZliWTmDJVoDZY694IyG/vO4TSu/y27Sw+xZZtAWjEg1nIsdB
	hO14o0o3oidGYMmhGHgapK3PfdsI=
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr426749935e9.23.1798668162122;
        Wed, 30 Dec 2026 14:02:42 -0800 (PST)
Received: from [192.168.1.3] (p5b2acdd2.dip0.t-ipconnect.de. [91.42.205.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm587849565e9.3.2026.12.30.14.02.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 14:02:41 -0800 (PST)
Message-ID: <0cee09cc-a589-4671-8fe6-9be2b26d56d3@googlemail.com>
Date: Wed, 30 Dec 2026 23:02:41 +0100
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
Subject: Re: Linux 6.12.124
Content-Language: de-DE
To: Brett A C Sheffield <bacs@librecast.net>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>
Cc: linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
 torvalds@linux-foundation.org, stable@vger.kernel.org, lwn@lwn.net,
 jslaby@suse.cz
References: <2026123028-amusement-survey-0212@gregkh>
 <2026123052-passably-asleep-5e84@gregkh>
 <azVFccdQ2HtE334I@auntie.librecast.net>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <azVFccdQ2HtE334I@auntie.librecast.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 30.12.2026 um 18:54 schrieb Brett A C Sheffield:
> On 2026-12-30 14:32, Greg Kroah-Hartman wrote:
>> On Wed, Dec 30, 2026 at 02:19:27PM +0100, Greg Kroah-Hartman wrote:
>>> I'm announcing the release of the 6.12.124 kernel.
>>>
>>> All users of the 6.12 kernel series must upgrade.
>>
>> Just a short note to explain why there was a "no -rc announcement"
>> release for 6.1.y, 6.6.y, and 6.12.y....
> 
> FWIW all 3 test OK here.  Thought I'd better test given the changes to MLD2 ;-)
> 
> Enjoy what remains of your holidays.
> 
> Cheers,
> 
> Brett


I have now tested all three of your today's 6.x releases, and so I'd like to join Brett in stating that they build, boot 
and work fine on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Because they are already out of the door, my Tested-by is obviously just for the record, not for the books (git) ;-)

Tested-by: Peter Schneider <pschneider1968@googlemail.com>

I also would like to join Brett in wishing you and all other ppl in the stable team (and everybody else who happens to 
read this) an enjoyable remainder of your holidays, and thank you all for all of your hard work for making Linux what it 
is! Much appreciated!

I think I've already said it some time ago, but I'll repeat: you all are doing an outstanding and extremely challenging 
and difficult job, and I'm so damn glad that I don't have your job, but I hope you are glad and happy that you have 
yours, and that despite of the sheer amount of work, the stress and the responsibilty, you all still can enjoy what you 
are doing for the Linux community every day.

Happy New Year and Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
