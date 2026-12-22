Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941730;
	b=anuPcAFkLK2ahfY88yuoXqusBqLI5rTRcqbKvY228+/gMT5rokmlqY+SV9CApppch8W5
	 /Sle9yuyTv4qz+6SmmgZKFCgdPQJbOhd/qN6l0Og9amlyB8cQFsY6KY5FtpMNrA8kbLRO
	 HLAqvVGa17efe8IMpDBhOnwtO23h7udUwNGC5jcHkCxqqtCVmrIjRILoeP2TTP+LVstyc
	 eoIG9TJSIwyYMU3S1PUzsGg3knVGNwp7u3O08XBIefqxHk/D+jdMELy8y/GWznHQvvQaf
	 FoXld1o5bBwm3jZ44ddTdE2W7zQeYh3PCWpeGZyYYWpeaDF5aUv4JanAxWz1/7sQpBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9Uci0DSm+thB6Cd0rYFrtHFdve868oeUlLCq0UPoW9A=;
	b=dh1ClOx03/p2IcCJS9eygGJvPBM1Vp49IP9WyjtN+4Uq+c90U14odhod5QJTewjSQBqX
	 5uev82MYKtx6VYkXnzbtsoz7imz8L94N3VxEyLpcxLMHY41weSmT91ZB/26hW+SxMlf9A
	 8ocL6tuPMMhN4d48xwjTb5p1c21onaMk0H/EUCVweqv2SV1Qzhlc2peCdyMOvRRhGL9+l
	 vrXPlzWa5qGBA1sSD6sq37RUm8QgobVYsa1acX8Bv+LqNQ+fwFA8M3PSOvCy77ovIcMYo
	 yl54cF7rjzIOVfkc5o96RERLMydmpYU+QNjGYcoFXmP+/1rxMtl2B6d+nDYT5Xl1opw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="x/J+Vj1q";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4BA606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A4BA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=x/J+Vj1q
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso456877f8f.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797941728; x=1798546528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Uci0DSm+thB6Cd0rYFrtHFdve868oeUlLCq0UPoW9A=;
        b=x/J+Vj1q2iMEYZF5U/2P/Lw6mDMmycUvp4pLgNsfDtKyle+ZUkJs/3GkvCui245ji4
         qgUQtCjfHAQMNvtc8o5K5GiQLQvfcaiHDXE4eZ6uocR6UVWooh/FxkUESrHNrxsVobLy
         wkYO7qNmpvf/JF4qZFjZRwh79xDHHIMofYq8BrRC1DLtbyaxFvcNHqZm3T2U/6kFslYZ
         S5q7GZ7tQWP0TXWmlw/UcCc7d7ML3VIpl6BhEelhepxoN+w0uRxgAjKb86tEfTxLLztt
         CL9bV8l8aWBl+F9jPx8TedpkMf+uEvI/leJnxM89YBRG6gmmbFtcJLJilxmPLpZqUQkE
         LEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941728; x=1798546528;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Uci0DSm+thB6Cd0rYFrtHFdve868oeUlLCq0UPoW9A=;
        b=HRrae3tq3U4IOxg1w8FZDNIwk8XAMdI9DY4u5UnPzGrEnmfPTLNLA27FI1fk9fR8Pa
         +28wEOs2Y+KqoZZQlsfoGPL96J7ZQoOsjtNSFQ4Iqfqc/iHD+16aD4GrvzrZPHkw5tCP
         azJgQOLCYiTGwZxg9Kjwws5NDW+XUderc/UyyxQU40VFbvVnHQyCHmk+Q0NVHOSq2k3Q
         9113CJs+wtISkQOzMOonL3YrGSHId5eVXxfOKWI/WOd3oo92ljFztSKgeomvIfiKmxIy
         8vR7hEwbPkrX4l4MDCu2gTknAuIFx2v425ALrbmuZ02gLf4Njd7hzYJDC9OqEzqitBZP
         GhJQ==
X-Forwarded-Encrypted: i=1; AL+hErEVDHDQIKe7Vqgm9PS1AqTCKaqGtkOWTNCxRhkNGq8jXtjdjnN76KODnctgFLChGkD+TYkw/cY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG1tCvx0p244iykBAWwS1TqglrrWtvxm6XT+GETFgJzvCj7qAZ
	ijbRcsCL2AbNit5mFUlE+XJWKvWhygMlGvPCajJD+KjJkHTTBkW+Iy0=
X-Gm-Gg: AZFdTZdSvZIArIzHjZ1nJjzJ2k6n2AXlBP6IcxWrOI5iqZ77H19GqLqFUecNjcN30eK
	vTYIu3ss5diAbpj0rcSQ1jYCPcEx60F+ybyUk+lvB9ootCOlFT81HrYejf5J68hMtb98YTCSUCE
	DdF0vSYREv2VkZ0i4ofs+IRERF39FhcdWrbLuwRxaNNCr4qcN35/1stuMgYN9Nf2Fkv1U7t2iAT
	uxh03DaK+hGHS62oQ7cnjhoOgf7wkGtXdUfzJZ3qws9RQlHB+voHQeO0jPc8zjte0QrWgdIymbe
	Lk+C8hBvULFvoYHAX7MpWoP+tZJ5Gq5+CFfOAuTmrmVxDyAZh0BuBoGMyJWF8p97ySagRfR+pXI
	pRJKbJ0U1hZGNq1ffebyNtiNV0Yw9W368UTcH5sY8w0TsNPbcT2OPZHDkHBOIXrMYxo0gXFOpdo
	WOaAIzuMDRYz/5Q7fcalEPkxYgGdgBNJTCrNv3xcB8E+8tvaA+T1Z0aqBKKYBKZLuqfe+tJL2V3
	uXRLw4Dv8/3VlVaTkTpUnfvwplHVYA7oqdElnuPnb7MvUngIUEkFaQvevB4iWvuwzx3pJGsVsS9
	47zenAWZLyUonHyD+4pxxJ4idgpPvqVNB2+iNJU3i02b3o3lCHxvQYcODletZhcgKDgfKrvSuKs
	cyif2hNxMGY5mNyGu0ho14uGd
X-Received: by 2002:a05:6000:2c04:b0:4ef:f799:cea2 with SMTP id ffacd0b85a97d-4f00e1e5afcmr3037560f8f.46.1797941728019;
        Tue, 22 Dec 2026 04:15:28 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4a5a.dip0.t-ipconnect.de. [91.43.74.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm17025729f8f.1.2026.12.22.04.15.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:15:27 -0800 (PST)
Message-ID: <c6e5ee1b-7a72-432a-a9ca-fe9c05b1b31b@googlemail.com>
Date: Tue, 22 Dec 2026 13:15:27 +0100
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: de-DE
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 21.12.2026 um 16:49 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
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
