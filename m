Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796415135;
	b=BaFm4gmC9j7gwDmkksJRGRO5pN/jsa1xd2pZZXpESuv4IhsVUWJcN+nxgb/6kSO7x3vH
	 Tysfy+iMjC0Y1TsY/cKo5WbVgfvXUDCq2Pv1i1gHH6IWizuoqWEomHNEhYD8VXlcHbKnF
	 l2EUo455S6nBw25xN/iJkHnhaoi7mrHSPEV7s12QxNIwFwPPJ29lJQ1NouQUQl7sMgiO8
	 /mmkAyt59cre60+eOlQU4FOYAGVK7tW2Pl9IWf5/bttQc7C5M/h8TLN94Wze2+O16GV3d
	 YP8LpfQMr6/EWtfwS/o0ZSjkE+GVXve02kXiOIJcFH0NhZA1jHD7pkbiociYaiS6PVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
	b=qnjtwjJGRt3fdcE4QpZ1JElNxmwzq2eiTd4ukCbn8vqdkck4LK5hT2bOH2BleVG+PMze
	 xwc+r/T8B/ICw1SghKPrZXAO1mA7zrkvFHonlEDXvRsgJ7BNWYpk33GP2PYUYhRr7kZDS
	 /4hQbSme83dvxILUEF6gg4T/9V1AqaLL35GtVAISpCAhPDRyEdM5oiP3AcjzMyb+eO0wj
	 R+dLuLznipJLWyo5a8Rzj/6XLlsmQYZLTAwxvriyyiIU+hXClsBU+ZqHPU5QC5zYqoouH
	 IXpm+j+gVvWSrMqFfahOhHy1ckBd4zsd7WL4jNL8iWpD6bAExihdPXOn77A3Z190lyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scVA5aM7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6FC606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 20:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E6FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scVA5aM7
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7d2db6408cfso779155137.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 12:12:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796415134; cv=none;
        d=google.com; s=arc-20260327;
        b=CmB+vDS3rq98tSXyF8hrrXk5hIabIRtng4R4JOx2V5y+8hpB3WSTCBS8VhyLsrIjFA
         v3Q6f5qopUV46GCDL5TJW31x1bF3q3dWHYASt5bCLrnYOhCaxCWkEP08GNCscrylJ9vQ
         rX6F+HO2BWjciEEj3RriqfYhEOMTUPJ9g4qDg1RzaEKYRjtqfS+YouQxYmEd/WNjIf8N
         N4XaEFrxxv68ZY2GWC+v5SdEtzGqw9B1Vd1ww//a+DTUFXYDOmsLrLaNDj5JZkw8wpwM
         xCYp2QXAIOvlhbwbGOO9Hb4bQ7Y2giImP9GAlt8gmtfgH/Gwi/aRf/VsBOCEoJQJcDXI
         Lp5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
        fh=dd4lQy/Uyb+LShq2hs4jVa1FYFDza9u89Mp/SmYO3Uw=;
        b=fOuzHnUtK0jWS8gNrUjoYfowmPA9TAyFMzFeGE2yjoSBqk94Y0RCA0/OVi+2u3C9Qs
         FPPBsZq6V8btXoAmpsyZjWoTVE0vVQNgjhfEXpMv0ZUn/blkLHnphk2IjWbJ4m7zRlZY
         SfX+m+zLeRWlHyY0uRtvgQUURAzW6txr8Ya9dFgtA+/Z0QeL4IUA28vwQVQe37z4v6lD
         L8E4OsKU29MzZHbo+5hkP1H19PzlwIiKOElcVPEHHjOG6CV7hyvAQ7KaIZokcSQ8JKb7
         uK3qaXAByfSMyM514WAFQnaJkD4XWVs/1csOk2XieEjHku5CQOazNr1hwBMaa3w9y0Qw
         poAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415134; x=1797019934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
        b=scVA5aM7c4ErUTGbw9mJpcY81Ao0uiMGOkyIcfDaMWT8JwpcFZ8njdvhgkLE2LTeYc
         odasM38XlzKDi8GjTa97Ra3wJJRbqPhULxAYY+hhYgmk1oxrNqCK0UB9VCuVNyFtSMQN
         +zNblqDgC6MU7LZiOnjcYq78R56WxfK8TqU/zvj7ippUboX+pNKvmtGhqJ1+ANNZGPzh
         wyhsLZ9c69mHaTiskgwAs5VAxuqdHRfF6sNzn7P9XYyAVnz8Pi+Ux66ma/2fxb/gMVNL
         5cqlBBSt3QRM6aAIeUcd8WPl3aygOcxi/5KhFgS59HM1IfGOnsNwlcdCFxJDGjshT42G
         x1Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415134; x=1797019934;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
        b=wv4q6Zw31CsWfStnlPPozHxJdBK5KxRg1wdEMjhNXz/8YMBImztavRSweHtRTw5A4r
         +WtoLxK9t5pm65hnS++YfI9R0hwyKgU8gwecYLOzaMN2RhUYhxQJm8LRftu+BkAhqSOb
         rimewdih6W1muBKD1MiWajmAKjs7IePlbgK3W+2/Hn5JHIcS5mJoe5qbIFMuoTzRZUAL
         fA9qbK/efT/6aeqdVKIYJviBxOkvmDLRxPh59FQ524tmxaxSGd0lUCFIXDyOflrB3ajA
         tJbWI4/Ny0GEjTB3U7MtR2s3ZiV7t13fGNEeVlRwboUjvNEbMXWrJlVDyc6fIYs53R5f
         QQDw==
X-Forwarded-Encrypted: i=1; AL+hErFa+zUUmXt3tnpvnHv0cpFOXg1xpYeEPo0n8HnolubxENhbyw0Uy3jkN1zz+yc+hlA5zDA6mj4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8owTGzQxQLF35yV7pwugy/6U+41yzEkqqZgZGfJhzYYUOwGsgB
	he9GaiEUrNm5M0Gnx4USsNR0OSYf1roiwPYytTQvrXMF92Ps9g4Hd6fZq7gos3Es/yn8QuBU2dH
	wVEoYjTE2PlTgqs5FOg/YpxnnNnm02DM=
X-Gm-Gg: AZFdTZcfLwBJ6GEhuIMEXd2Ivv9HvIM4evFjdusy3fRCS9WbhOrm7ZLIGYg/wyq0zs7
	G65HCTUa3NNyJ/38eVU+jvgVyLXk+LCcfUZ1ik1Xw6s/Gitka09VFspzkAlElDTEGdNGYzYclA/
	J/wiEniT/ulQdsX5/c30cdossVyL6YpZOopdy1g8HnN6uPQla3el+/ZfqXPABUcob485H8iBuEM
	6/QMqENouuD0B0wjwj1YuEaCIdMgrU6jhKpiSkoFR9K1iaBPCMPlXbTtWL97pFBfndzQIm9HOpj
	kZ8jQgWLyBGnXGknlmfDVB7tbMgZpGbxSobYzo3xkmco9FFw5+3QRYaJOz2tNuEt5VYO7Ley+bS
	RPVnlTtRU9s/R3kklktgwthrdb14cAkuwjRisdXdnlM6hbljAy11Qny5ooIeaP1mV89v40BArK4
	ao//cDI0dc+Vm9fkvHDKiOGntN4OEna4UBBL29mGTAe7mwrrIveaZn/CAsIQE75VHaBDlN8axdh
	A2idLatyLXYg0ik1IhQKnZEv1oJ3XM=
X-Received: by 2002:a05:6102:4408:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7daec7ea5b5mr3057312137.21.1796415134289; Fri, 04 Dec 2026
 12:12:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com>
 <2026120446-unmanaged-divinely-cd16@gregkh>
In-Reply-To: <2026120446-unmanaged-divinely-cd16@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 4 Dec 2026 13:12:03 -0700
X-Gm-Features: Aa3M54r8QrjR4atcmRw72Ro-Myw62nRFJiGsvuhmz0_ROSHiFtHcRRMbSIzHXo0
Message-ID: <CADvTj4o4CRQBqARWaJXT6GeDXzUSeZ4z3VUgXSHNTYsPrm-W5g@mail.gmail.com>
Subject: Re: [PATCH v2] serial: 8250_mid: lock RX DMA timeout flushing
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
	Andy Shevchenko <andy@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Raul E Rangel <rrangel@chromium.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:07=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> <snip>
>
> Wait, why are you sending multiple patches for 8250 that are NOT in a
> series?  What order are you expecting me to apply these in?

I posted them separately because the two series that build on them
need different fixes. These independent patches actually do not
depend on each other and can be applied in any order.

The series that depend on them however do require their listed
dependencies to be applied first.

>
> Here's how they look in my mbox:
>
>    1 N T Dec 04 James Hilliard  (2.4K) [PATCH v2] serial: 8250_mid: lock =
RX DMA timeout flushing
>    6 N T Dec 04 James Hilliard  (3.5K) [PATCH v2] serial: 8250: release t=
he transmit PM reference on shutdown
>    8 N T Dec 04 James Hilliard  (2.1K) [PATCH v3] serial: 8250: calculate=
 TX length before preparing DMA flow control
>   10 N T Dec 04 James Hilliard  (1.6K) [PATCH v2] serial: 8250: account f=
or partial receive DMA delivery to TTY
>   12 N T Dec 04 James Hilliard  (2.1K) [PATCH v2] serial: 8250: check DMA=
 channel configuration errors
>   13 N T Dec 04 James Hilliard  (7.2K) [PATCH v2] serial: 8250: prevent D=
MA callbacks from restarting a closing port
>   15 N T Dec 04 James Hilliard  (2.7K) [PATCH v2] serial: 8250: clear RX =
trigger callbacks when removing a port
>   18 N T Dec 04 James Hilliard  (6.5K) [PATCH v5] serial: 8250_dw: preser=
ve BUSY-safe fractional divisor programming
>
> What's the odds that's the correct order?  (hint, not likely....)

The order in your mbox works. I checked the posted patches against
tty-next, and any order gives the same result. It's the two later
series that need some of these fixes first: DMA cancellation [0] uses
six of them, and H616/A523 [1] uses the DW divisor and RX trigger
callback fixes.

[0] https://lore.kernel.org/r/20261204-submit-serial-8250-dma-cancel-v1-v14=
-0-b691fec8097d@gmail.com/
[1] https://lore.kernel.org/r/20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb=
4f79635@gmail.com/

> Please send these as patch series.  Think about the reciever of your
> patches please.

I didn't think the individual patches needed an ordering note, since
none of the eight conflicts with or depends on another.

In general when I'm sending patches where there are dependencies
or ordering requirements those will appear in the b4 metadata as
prerequisites and/or in a cover letter or patch notes.

I didn't put the 8 patches in a series because I didn't want to imply
that they depended on each other or imply that they needed to be
reviewed/applied together or in a specific order.

The two series that do depend on the independent patches
explicitly list their requirements.

>
> greg k-h
