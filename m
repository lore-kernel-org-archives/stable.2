Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505750;
	b=oQVK6OYGQ09vN3JS1D8ClR1WeX4ouUuAzfM12P4NYx8VKnhzkJny+XsexT+XDEUxXIjF
	 g8bdR85+ypHpMYi4Ft/Zq0wBQahecrUhqu0kZO687MBhzOmJuqGLxytpaVHo2M9hHt2R1
	 sT1leyFOxruQ+7RMw46uCiyjAFvRoroTYTgii1FhaayP5Epm9GQ/3QW4SJFLqvJeQPUg3
	 4HqqFs3I1qyySr3siMZ3lBbWdfkA3ZPfNipboD0VjnvxF4gMt80OYoaJQp+nQx7xd0P1C
	 2NjeI9FPrrfmOpDw4fauA7dWC6yFhpitwPoHRtXrmeMcd9XK/iSj+dGXs4MbzLNhJRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=MrI36Ddkg+pnCfg6rbzMlpc0MjoN/9tQ/P2Z8hQJ/sw=;
	b=ZrIoulIB0NpzNrHQnysq8o7LoDdTzVGZJ2ufpwN4lgMxMccRRK9VyZKc/j9b4uP6nPHu
	 NtWU4/52uNOf0mhAVxU+CCVNtq9is2tflBtuKy082S+mHkUHtW1rFWCieg2ifENUfpXA4
	 xrzdt8fKgBpiUwXyKCQiqY11pVd90xvFN3XsSRQLTK24A3L3M2Q9sb7U9Uj6GbOKjAyO9
	 q4kPIBZnuvUTt7u6dgcY1nIuEthcJX2RwpdB5GLnNZ6uR8fNvXjn3De+Dhvg9LfcM7sF8
	 P3VtYBTFxx0RvYif/VBXTB0HKxbZN+lEBxtfoWjPWFYV6spr+WeM+FrpMJHF20RW0Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8kjBHf0;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F275606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 21:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F275606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8kjBHf0
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2302294a12.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 13:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505749; x=1797110549; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MrI36Ddkg+pnCfg6rbzMlpc0MjoN/9tQ/P2Z8hQJ/sw=;
        b=j8kjBHf0r4CyFeuQbMOuY4zekZSZ38CDOvRpsCiRUf2nZ18ZtmVEMf40ibwoMVnEqd
         PEPmuLLBxI+5MMAIb8ov3/QzU06Ns1Ytl5/Y5Ctua6zxKhDitNs8JTkP0l1JzFnk6opl
         FjLy47odj8VVRA6SDElse0o3mEnCV3ZhaEcf10W++LALPQW1BdpRh1uupWr1uIUIBspn
         lIvKKiEARTyxOjObYl7ZtuYqzJqC3l9++YAWku6uS1Qg8pl40OAzJisXYP/9SeD7N8e3
         tEDCF62p4wt9oD2LlCDTx6v0Z8Ac5cq0oiy77/6+pEkQNrN2NK88h0g1Uq5aTUpqGgDB
         WNcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505749; x=1797110549;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MrI36Ddkg+pnCfg6rbzMlpc0MjoN/9tQ/P2Z8hQJ/sw=;
        b=gr+IbqulPXbLBYjJc6apFEZuuruvddQZPl64jCQc1wDZh0ddAxptrfr3onbD3Au3rn
         b7FBGwJE2zX9DdeJs+Pp21SLPy2PDREHZF+nXTiUBlSMEEQllz39D9Uq03FbxsmiYsCh
         etV7pOpn5RoHUhSz+sJy+2wBDq6QyYVMb9a6UZRFUYz1IJijbkprIQ+LzYZtjip0ONXg
         uyFYecBQUrz7VNn+cjjAYwqrwPqCdJ4UGg7pygFyF39Ulr8XbBb2eZnzIq0rfp2srMu/
         187xYEWI0bQzbiCOxeQpgqIMgwu9rA8zo9Kxhi8rCYI9yjBfiW16L5RjXdQs6VgNcLNP
         AYlA==
X-Forwarded-Encrypted: i=1; AL+hErFqH20hcNpYV5CnSjeviGaW/xThFYqfzm6NAU1VG9AxKteQ4R9XcIjITxyNh+RchzBqF7GAe8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM6N4CYcd/CrWwx3XvgwHii61CdiVOdgzSPwcE7LFigtFJePiS
	W7aQLN0u05lD4Wla0P5OPWqZm1N5/FKZ6e2lLbV4BD7HNy56lo4BUJSv
X-Gm-Gg: AZFdTZenkjLEDtSzQ4P6GqHm1pDahilAyUhlck6hnkjlGlWXpa+Pr7kxoLtzj4LFgY5
	egq6ez8HhO+gCnaG2frieoGaNEppbbdUcgoLXXSBWF5PMUBK1kVQBslju2WHj60oc9DDimrl+Ld
	aDukCgDuAFSckY7vvBTihcN8ePVs4v/z3ZGjhGHQ1JNft88yvfarkVA3S8+hF5Z1oy09OpAz1mr
	1J+XyAoyIAqYC1sIDJldeTW70invZRRuqOq7kZAr7sb1s25MdSljjwZIGFo1gQLzaYh+R8Z+byI
	nCoKEk+yGEJ9xRCo2UNo1ofRF/hdWAbqXcdpzPPF4t+u0MM3BXPL9PKO3vhoC1QK8Co4DtfZCaa
	ZagPUGHptT07/IXflNtEtkTVkPWWh05LA9eG4dMzxfyHlGZXrmfEXR0rZVyxjTBq8S1v/l3jCju
	OJ7SSgEAor1HfSEyHsjMbWN178+c4gKfPQXaWS92Yau4yjdnw2DHHKEvkyNy9ItmQSpoJTzylzK
	JdLYLp96d3I9PSTOivqfrdVEEZ70QJhN5v1JOXf9N5NumEIzU7+jC7fvqrYbDHwgjOEBOwExX4s
	3W96o/9slrPBTGk8fPgPs82zZqFamvqDVyhetgqbHLBT+MeLSbU1vOvfmbtoLja/G3LPtWjmew=
	=
X-Received: by 2002:a05:6402:3719:b0:6ba:b1cc:a16b with SMTP id 4fb4d7f45d1cf-6bcc1f2b538mr3176414a12.19.1796505748665;
        Sat, 05 Dec 2026 13:22:28 -0800 (PST)
Received: from fedora.localnet (81-224-151-184-no600.tbcn.telia.com. [81.224.151.184])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa1eb9sm2030853a12.12.2026.12.05.13.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:22:27 -0800 (PST)
From: Erik =?UTF-8?B?SMOla2Fuc3Nvbg==?= <erikhakan@gmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 martin.oberleiter@netixx.it
Cc: Michal Pecio <michal.pecio@gmail.com>, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Martin Oberleiter <martin.oberleiter@netixx.it>
Subject:
 Re: [PATCH v2] HID: steelseries: Fix Arctis 7 battery reading 3% on
 overlapping requests
Date: Sat, 05 Dec 2026 22:22:25 +0100
Message-ID: <npYpZnmtQLKdTiiymy9qeQ@gmail.com>
In-Reply-To: <20261203-arctis7-battery-v2-1-5ea29f516329@netixx.it>
References: <20261203-arctis7-battery-v2-1-5ea29f516329@netixx.it>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Thursday, 3 December 2026 19:23:07 Central European Standard Time Martin 
Oberleiter via B4 Relay wrote:
> 
> Erik, I missed your "[PATCH] HID: steelseries: space Arctis 7 status
> requests" from 24 October when I sent v1, sorry about that. Both patches
> target the same overlap. Yours spaces the two requests by 10 ms; this one
> waits for the connection reply and does not ask for the battery while
> the headset is off. I'm happy to go with whichever you and the
> maintainers prefer. The testers in bug 222298 ran this one.
> 

No worries, good that you missed mine as I prefer your solution over mine. :) 

Cheers!
Erik



