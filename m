Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163060;
	b=4bVtAr3E9mF09dspL6GmXYwOjM9oMNNUgW3Pk2gNCJWrgIJ+4JIjqD32ITaU6BqXYMw3
	 cVpeMGFNpBYsX+0qHcDNC4WyaCUEjNFdVOtBlqij5TiDD09KOhpEmXoCo6N+BjUOTeBgy
	 6DB6WV4wOVq0lv347FPYFTo8cUMUzHX5J25+DTAqoU14hA3BNMgSOj9Na3tMAFTqHwv6J
	 pwuTXMYckfcHJa+nv5OYoP2sftCHARlDeFMnndjsc+P1T9tVzNBxME+k4sS1WMsGUaGwu
	 43YffdggiHmz3jozs6lqaMdutfdH9aScQDn8euFaH1vqVbGVvYDPNl7PiBy+X/AH/Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
	b=RioGJG9Mhqr4TjherMU2DHdiJNh+DvXh2tQScZwSn/HfM+k2foPfdEC9qJR+098cW+j1
	 Dm0vZbFTQTN2sLnTmfXmt1nmr2x8YYgp1n/KKveMlOrPYQ7f3Y1H3e+cX34uoVKx7Apu8
	 AEliFIH4pgWlJIQE/19d7u7AjrzG60yayF8vhNL4nS2eQFwAwb1r4YM6ev5JGuA44O937
	 D/KyFQ2tsMbn5RvHoasxNUalxdhK3XKreBxnxceobmnwUTG2u3Ymn2jeech0mTKMSmvBq
	 /fFJ5tuG7fMlE6Civ3jFwgx1No5Qikdk2R7QoTDpcPuejl5/awUI9SjNn8Ardcges1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Wn7equpU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B542606A322
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 22:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B542606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Wn7equpU
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so18929954c88.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 14:10:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163058; cv=none;
        d=google.com; s=arc-20260327;
        b=e64RZretazNPzwvA5HU2TQ41X8dFoLSlwFfXeFENMCAoQYY+yZ4Kot1IZmu2qONSS0
         kMOEZafA2AcG2WdI41DgiriXwg1yXU7NQAw5WGpx3d2KapyUjfkIS/nzqrduzyUh5yVN
         v19ALpeagRVRVwkNJHeHYEvtB0RLeok7CetPemjMfnQIsICFke1rOUosijWbKFTiF5xK
         8uidqIuRXMbh2uRPqRxrNxG64rp2/fw82ACyoc8EmwDV8D2CF+NPkoiDPbIEJOJJ4/Nx
         WE3RahlkAPlvo/G2xbrSv+RmeXS4vukL3Ia/Qi58tj7Al/a6EgA5PtAzWpPKKvO+AMVF
         vu5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        fh=VbKG0xgOA2Uk0tb38UCrI+zdI3Q2jt7WIcID/R3mywI=;
        b=QoSBNppbvfcMO+02GJ0vS/icPg1I8vCJjSzf42Q6ndlQ2GxKkHZGcYFPet41TrwvlN
         ENH0Crkugl+74KcHk8m8EGlpFcXUOpOqDiacvDSXStBJhmetF73NpS95Uk+yg0Dq4X1N
         B4CMC+gQPizlc7YGcJpl7gyhDvRKCMN8TbqTicLxNNKGxudrN7O33noQ8IKKwyHQJdGb
         AyJYRWaomYyreGN5UM+0XHjZ/BOoZ9piwzMv4U/2WTsMDfEUOSU9K28x8M6XVKjd7oS4
         f1FpLKzVztGNjY/LCbGn9FSh7PNo5S2cR78OEPpT3HKm5442nFg0SCoXKiK3hdBVetv2
         v3Ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796163058; x=1796767858; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        b=Wn7equpUW6JWNpjUZlhsqiijLVg5JI7enKImMTBbUlKSlTu5+ZNo8gA9t0yZ188vVp
         MERtP9Nlw9Qox37P035zfqYWQKjm9YHhPpcXFKQok9LZIwdbkTZDiZ99SFqHORGQQ0wU
         b4EDhD3KHIvTQ3dLAXuf09hxMkLoFAoLXmhXk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163058; x=1796767858;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        b=I7MpSyZoDsa+32M9cVWDEP70SktC3pihZJyA9SbRaX5KzloXct+dhmgKvwaMMGtoyj
         PmgtZ931vBjRPGkAKAJn/onsXWYkvQd6kz25R39YzUEsg9rXkdYpagZ/DgSilqdHVdSk
         tQKSln35KOn6DmfaQon5GBles746y69anDAy1pzPoKW0Yj7hz+jKd3jbw4zmxhUcOtRj
         9gTrlE1S5yKZkPMG97cQgHIhOpHfQaoJqFYRdoh77kPw5CjE6rswIeDJm5Pe8tpGBmS9
         RhiRMwJ3rygMJ90299KhC6BjI2fgpmw7YFYnVD7KR5YIdlo1RiIFEIs73y06TQWQnJPM
         0OTQ==
X-Forwarded-Encrypted: i=1; AL+hErGKBzwZMJpU2WA+G2178pSlLQynJS7J3v//ibErgN+n4aX6j0im4TKBgkUD5FlMnCHpycIRZ+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bPcflUStvJJ7Hg/04ydg0I+fLAdrzYHWhHKIE4F5FfGtZ11Dy
	fRLkmuKHRHq9rc1+6+LaD+TQMaCwAW8ZDk3rKfTej1UO6STKSYCgmaHgpUBkItDeVtWV7jkQo3N
	PtGaCIdt6Hd4r2ibHN//UNSHUs3QqalbzLNw9GJuVXA==
X-Gm-Gg: AZFdTZf+EkwVMa7AJl97EW1XqRaCw1DZ49x72jqQ3eZcadmLNleCDdCv+ULmgUqTv5Q
	LF1YVvE0uav4dPbEC+yMFCWodYXmK/UU2JtZJTB6xaSKEPjUpOhEEgX5Gs4jZZN2F+1acVxTyRQ
	w4Z2F0XK3+SNYcJo7YYpPX7I2O2kHy2ADxnGxH71if2UhQ1kNbqrSHvFlCo+zBduF+Krfzmmozh
	c0PkMYZHQN6znmYN79yTECZ6ZSiahjXMWszkGhHkggVHFqpHGOzXfURrE74ok2oKGWQEL2RdJNf
	RhiZHW8OdG4xULxxyectin60k5vAFBh4UT5Er3cQO6Ah38OCTdjer1eOT5lfjt+aV/+Ac++cBSE
	V0MGcFkOzIhJrOwvzFNs0LS8sLneShfFmNrNO7ynd
X-Received: by 2002:a05:7022:ea8d:b0:1ae:59d6:91d7 with SMTP id
 a92af1059eb24-1b5568eebafmr33825097c88.40.1796163058024; Tue, 01 Dec 2026
 14:10:58 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201164021.1170152-1-linux-dev@morknet.de>
In-Reply-To: <20261201164021.1170152-1-linux-dev@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Wed, 2 Dec 2026 07:10:46 +0900
X-Gm-Features: Aa3M54r9puh2RZnGbrk9pWr_UYeybop54jPV4RC1s0r9MZcToC01ooS1eCp-fOg
Message-ID: <CAFr9PXkFaigV91hEAigLa+pgVV_52SyvxHPLCFM=DLY-Ht4r+Q@mail.gmail.com>
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, 
	Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Wed, 2 Dec 2026 at 01:40, Steffen A. Mork <linux-dev@morknet.de> wrote:
>
> Previously the amikbd.c driver passed raw Amiga keyboard scancodes via
> input_report_key(). As a result incorrect key codes were transmitted to
> libinput and the input event framework, while a remapping was
> simultaneously being performed for the VT console via
> amikbd_init_console_keymaps().

I had he same-ish patch in my tree. For me the keyboard mostly worked
but pressing ESC sent F10 or something instead which made it
impossible to get into the menu for Quake and play the game :).
I pulled your patch and tested Quake still works so:

Tested-by: Daniel Palmer <daniel@thingy.jp> # Amiga 4000
