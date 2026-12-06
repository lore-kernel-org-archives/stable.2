Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574795;
	b=aVBSMzCDBk5Qmvr9G1QsPX4+dV1XGvpTtVGWtq2DO9Ot4lDa4U75zw1cPKylB1FJmR9R
	 JlEaBgy3HEM5+pa/Ge+s8xzzIY+21VgEfTSCc/17dGUQrMjxnRL5565bIuQkld4tbyCUh
	 /fDccPA8zPo/LetYO1Pkqy44NRFCUjSqb1pcJw5T8jZ7hxx4607SUw+Hf14/FnPjanssj
	 Zq2OfiPys2k91k1GjjBo9c3tNOssflw01zidnczRxcBC24iSvIALajXObKkE1rCgBweTB
	 6CS/CO9Eb28hYEGHv7fvQGU/U4prcYAXNTp2qXBG+BBZi3iGx/FRGXEyYOZPtKxyj/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574795;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=lir8I9xObvyi5ybDTV9/grUp+alOPpIIkbDhL5p9Dgs=;
	b=xGc2c0RRKjB9go91DzQEymDhT3nL2OlMOUemgg38s4WjqOSRSv/Yk8hRElsF8l52HIAi
	 1DOL1Y0sisaEc7vAHkfP8u1OvoZnhnHzZygsik2yztJO/oY6nxzX4U+tC6bGDPPmDfd50
	 1LaxJ7vKQDCru5I3gxlPhOmSAjoGvo6bkC3JvTeSh7whdvjIVohmjrHLpczdNZgV9fLG1
	 MiBajpu6I2zYF4TMaohjSkPw9pKBeKii5BskPtnQ2ZEqlBIl2jh1h/pipFszgSYUlVwaI
	 R2T339I9mrpH5SALdZS5O0adm82BTVa8Aaor7qltUWYM/00oGNwBsdybNFXH8n2BZtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430EE606A32F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 16:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430EE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so698737e0c.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 08:33:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574794; x=1797179594;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lir8I9xObvyi5ybDTV9/grUp+alOPpIIkbDhL5p9Dgs=;
        b=rNENKCfuSDWplnlKbTEUQmbTAiFgYcD81tzfl9OQrq2yUw3j6ZW6SjAuKF+tLJDDKk
         /BWJhwRvCqKXb0ZbaixFEO7n/rRmnrAm7FBQ136pWgPQlEkCJzizDWvGNi0zD/lrscgK
         Co/+vl5F1np7qvs0nOmIgBejKC264lafBsM+uSWWsmGzniq0L97WJUMkUj0eeugr5Gpi
         5DuJZ4nJVFLEkYdxLjoJ8Uslz7Di7nLFobFsy7pDnHoZ2BykeUh1yRVb4UD15Wp7D0wc
         riHGJtwsP+KOeNZlvbSpZYZLWzF1qL2LsoZ4zmS9sozaNymLixz1GG5J1mRBSOLgMKsx
         nhfQ==
X-Forwarded-Encrypted: i=1; AL+hErErWHePGpWE9dnX5gThKP9mVPO4+wJzi82Y90FGFiQf1B8tqSu0Q1wjGAu6uRYuyxwTjFJfGiY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KDqv8wMBT0COSaLXpLKroHOsTFzDT7zVR75pUyrzBs9y7zHrR
	wvt0f1fwR9MOZ6vuL/UkG8no1X3pdffiO6iVYefIo8QGI5p+yB2NMRv1+r7S7sdO
X-Gm-Gg: AZFdTZcYmG6t8ONMCTJSLgtHV0AjqEcdpVc1QotPee8fytB1tjK/fOzD9oXJJIgYw9j
	vO5nxgrIlf7jFcMnxlJnhBMbhJa4ordbJX8YyOHl5jkFh6+jxfKdzEGHv/PvcB2mxmHQxzmbbgg
	XomQGsVnme+L1LIKwd+enWRbzDMm9hW3tDI8zuY8Skmr1aD9hQ1R+eMEh+rIEU17qZjpHIfsmrt
	0worfm6P+zirnBK17DxZb4m8M2d3FACt9WRP8x4qxucsuR0c2M9eSqHSIz0j060PnAzVLF/nErb
	LoEAAvibnQONkGx4BP98hDbXs4gGVGqnYlUst4Up8OK1BrNM6BQN+HnQpclshH6KPaIZeFV2Rus
	y+uHCJqr9Z86y3TfIrpNOJ4ARqqcjpew9rsamgJqR8YC+qqWu+psZ78/Dsp0uyAVLx31mka+t1p
	HmRKKA4XmAP+S78M/QSeP93w6+v/69PXLkVxE3v7dI0XlDRjEooynu/92DqW8O1JQhEPkuLPbVB
	X6wb7KpIziDxXV3Cvt3EZ2IcsOPM4WE/R9IU5mbJhF7pK2Aprb8N6ltS4Y1uEhT0SkYb0MhzSgs
	WAI9DlILL3HdK/9oNMb+iaa0jtahYb4fjaX3LM6TqnU/QGDSNe13JDNSimZHGgAvEw==
X-Received: by 2002:a05:6122:2889:b0:5f0:3a4c:dc1a with SMTP id 71dfb90a1353d-5f03a4cec2amr725751e0c.17.1796574794095;
        Sun, 06 Dec 2026 08:33:14 -0800 (PST)
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com. [209.85.217.47])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d200988sm4688438e0c.1.2026.12.06.08.33.13
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 08:33:13 -0800 (PST)
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db17787a16so47649137.3
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 08:33:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGOCngq4M5zZQN5wofSMdZIX7Tg/qpevZh902AitJbQLhT8T7KiVg5KP9VBEhXzXy2Sa9p/T3Y=@vger.kernel.org
X-Received: by 2002:a05:6102:5345:b0:7c0:1d48:b2a2 with SMTP id
 ada2fe7eead31-7daec89e984mr6534672137.31.1796574793089; Sun, 06 Dec 2026
 08:33:13 -0800 (PST)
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
 <99f5d4890e592841187d73efeb7f4fa5@gmail.com> <0679839b-d603-49a3-a065-9f16f1bbaffd@morknet.de>
In-Reply-To: <0679839b-d603-49a3-a065-9f16f1bbaffd@morknet.de>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 17:33:02 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVYemmm9Lz--acnXCQr20_nvtJhV6MjdaoUt7dEM=9_ow@mail.gmail.com>
X-Gm-Features: Aa3M54roNVGlB7dzD8HAbrGXXDdUpE9NEVRI7blX7wNsu6qQeri_D96ezDBAMDc
Message-ID: <CAMuHMdVYemmm9Lz--acnXCQr20_nvtJhV6MjdaoUt7dEM=9_ow@mail.gmail.com>
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, 
	linux-m68k@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Debian m68k <debian-68k@lists.debian.org>
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Wed, 2 Dec 2026 at 16:53, Steffen A. Mork <linux-dev@morknet.de> wrote:
> Am 01.12.26 um 23:10 schrieb Dmitry Torokhov:
> > Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Amiga
> > console keymaps working, and Roman Zippel pushed back against switching
> > to standard Linux keycodes when this came up again in 2007:
> >
> > https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e78c@mail.gmail.com
> >
> > It has been the driver's behavior for 20 years now and changing it will
> > break setups still using existing Amiga keymaps. Unless Geert wants this
> > change, we should leave the driver alone.

> IMO we should rethink the 20 year old behaviour since there is no
> scancode mapping in evdev and X11. So X and espacially xterm is unusable
> with the actual amikbd.c

Unfortunately currently I am not in a position to test this.
This definitely needs synchronization with the distro people, as
recovering from broken keymaps is never fun.

BTW, which X server are you using?

AFAIK there is no more support for non-packed frame buffers in recent
Xorg releases.  XF68_FBDev was removed ages ago.
Same for KDrive/Xfbdev, which gained non-packed frame buffer support
just before its early retirement.

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
