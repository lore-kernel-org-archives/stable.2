Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797110968;
	b=hWl0jL9hOGf7ixaKXRs3AgJ8htaM554sSz5AgnhRuDmanA8xuniP/XXLGvk6UNysgk3C
	 QrsHDmPpLESqdGJBSNlTtCjb0Tbhm01zAWiCIXBgZcnUov7doG2HLAsX7I8bIB4w8Ttag
	 K92ge4sGDEHQNFeRyOkeHTivYbp8OOYwGXhIO0DrJjfOQmzXKbQkmLrfgwMaNUqhJsibJ
	 0W+TYDEM1sJWueGesz9+U+uZfQ7VkLwjcnDI1fpGgJvK8ahJNo8DPxD6ShQ3BvNWUKwFr
	 WtEu90DlWze+b52TZtrli9N21IJnyxDCyEin7clJiZUAY7fNfPgF6X+C5PqviRsrjlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
	b=wcKIBK887ASXe2j7MCr+ALuSaWAQl/n4DYI3Bho+mi48l0rk9mkY0Wo4olgZGEXJfwWu
	 fWBjwZLZorfYrECDRvRUjIQMjyxLk2pDBpNuJy7rKFfpdzdM9XGNhBxXhjB+KLnR7xMO5
	 QYUNmgPsNOA4z4cRDnc8YQvDOtqS2Mhj4nlpwNgFHbXJXC1tPNf699TfoCuiZEgu9aPF+
	 4NgpXmEPW2hPg0KvAibqbl+OIVn8V4Th/YLKEppoaQYNp2SdZiKBqI/GkPIpARcQ7uDMT
	 8FcUF6JCRIty9T4YeyaZZtzAVZucNHQXI0pvDk+SBn7QHg4/pQb+VBaj5E3dmM4RCwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y44kpbGY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C27F606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 21:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C27F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y44kpbGY
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a574bffso350363666b.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 13:29:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797110967; cv=none;
        d=google.com; s=arc-20260327;
        b=WeLRJSSB1S9+fAosFPyg+5SnaRW7bbujqAHcXselGxH6NTKGdRVIWAkhKnJ8nzvPYE
         zrJEMoct7oPrdNSQtZYuowGYmT8darQsK0F0YOkyoMMSJrL7CLZLwaFqgLFyuR6WTvH6
         DGIoYPUiPA0aycPfnJGlNFxUJGBHWdswXYlO+/Q7esktT9Ju7tmdjIjHhHaQwp+vPxy+
         dwBcM7Kr3UVn5SInp8w/Cr7BrHlknA532PuLM479Tpi1vmJTZHUeB3hkfEtWqp/8CFBi
         fr4ibpJh4pIU72sPvriB9e3FwzT3jbl1SHtTLGS5bQ5mjCIc6B4kx9Mw+I0UUGsjHcTa
         0G/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
        fh=E1jp8zwHKJeeEGPemNqbhqccQLGHqe7jsEgwN/KPBdw=;
        b=mz399j9uVe0CCiGC20/YUm7Q3cFLydHbiz0BkiiRitpgNWmDZy77kHKUKztzKmeN4D
         vKRyPD77l/WSJCdauMyg29ULMYyfMtn07jgpZ4jP6UbP8I6rrvmAUm/SAMxltm3TkG+L
         psbqSH2zn7+zl/uCW2HVWlT+KBatnk1len2sxPIfsZWnjncdPN15hNrsH9rO7LFqo/Hq
         +W1m4qXzSfw0/90Dl3/ZlQ0TnGYs718C5ShvXWNbP2DB5AUN/mTAAMlaLhwBvR23u5O0
         POKzJ2YA9/YbK9/4lhJ8mXJiwc4cQuLvU3cZ0cP9gitm7a10tHD8rRwNSd4LkIRQFJ9l
         CslQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110967; x=1797715767; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
        b=Y44kpbGY+xNYrdYOJxpqxfpWaDIm46bqzmmNxT0DgoQMxDZWbMIT+Q9h19gDTl7+lo
         /7yfojtly2PX+kjZj8vslujnG6Y4DzsXiDbxHREt/3+5nn0szWrocbqdGR+HV7MIkYX4
         1wb5hmTs+yu2BZ4Tmz6m2ZP+UH/cYY6/eC8TpSJTmLGOyeMxKIVWqBPAUobD0gI27eeE
         WchIp2SupST1g5136HxLHXWN28xcu31hg3QE7vL3nGVGk3fcwXuh3dMP2z5TVEgLX+lf
         Acr8xygVeCEys0rl6UDLtzIeDO5dFFUwm2LGsPsFv2IdIrN2xjLqSaQagNLwv8mNSoZA
         pZ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110967; x=1797715767;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
        b=CNpwdr72LVWCx6odFe6FYn3TeRTuVr8ZtZk3nEuOiH2TmV/QFSRCyRqsjHfRIXmExq
         j5Lq0LoXWWxbHzbUBgwRCBDRRgCQIxqSHaFDUKmA4EqrZJceNF0kpWhrHkc8bgcM778B
         bgaDVwWPwzr9UhLJHh/QQDxj6PtU37i0hbgMSrwcHjVcIihiunnWBrIZWJopuIJFTDGM
         4Ge9AuI+J/3cRAxFUPdTY9PEVTXidTP66xyd/7PnhQ9OqfepmYAGademx1JQHx9uZTzp
         hug6nUCSmtosVSTduV8I83rl/bsk/9dr6itSh2l3R9GJG1mXbbczL74IUn/0APa5j0Ie
         kNLg==
X-Forwarded-Encrypted: i=1; AL+hErFTjGnSptOJQKmCGCNN51ajhAveLRHhXkEaRV5WAxckcAB5kYjsMm2uQf8pRexvCqxio+j9czg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMh5uR+NDTm18mGZVoT1coo0RAcgaL0nrtftKCcPqwEgb1ymsD
	CCHbXSQdnYCAQxI8sIFPFxhtmjUVb+KJNX1MFoxU+31sTHI+Do/NptDfRbnBfxZmJ7FvWiK31um
	VFZSnvaQzGunFYYeSMJNq3hesymDu+cs=
X-Gm-Gg: AZFdTZfD8eXRoPf0qfUvegOpRDScr0ArV03p4IGXRGt0gHKW9LSvX/CVtiMyuQU+dWe
	SILONseMK51/Davjz+C/7dkbM2gs7BJUEQS1m7KZFchrvlE6oNvJ/5VTkx19i3ChBeot00TfeCg
	e7tUnzu4RMsdRSqLURpLTc+tYuUO4PdR6B0dwrhDaN806ayYKBZqp5emv6jF/34fnlHhFtUuE3E
	YvICvLHDvPugr5e4YsQsRlKuYc+B2887a5O+5sGsTvlU3WiWL3lcdQMnIQM9ue/jUfCpkZq8U68
	T+V2vRU+0uoztYeD3kMKr0qr0yznJwk61bMUuqyG3zzyF0u8qxg/L1R+rlsQcNMYaoP4Nec24MQ
	fh7qMncrvHv9I1hxzFrRW0oGyS+QThQ13NrSEOGrzCWaTEiF7scineVqnWzDTmPCDrv0hNMzSEi
	kyIdgLdr+Tlvl1yO1N4RbZj4uyyVl3oYgf/KrKwNGmKtFks7AMJjFP4UEGWWTEVwiuiOGaukPFg
	NsxolsZ8inmnyckyT3CeOfrCFR7f2YrYVtcvkH5
X-Received: by 2002:a17:906:c116:b0:c55:4633:c206 with SMTP id
 a640c23a62f3a-c55f39b3fb9mr123410766b.31.1797110966379; Sat, 12 Dec 2026
 13:29:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209221145.1259129-1-jarkko@kernel.org>
In-Reply-To: <20261209221145.1259129-1-jarkko@kernel.org>
From: Dmitry Safonov <0x7f454c46@gmail.com>
Date: Sat, 12 Dec 2026 21:29:14 +0000
X-Gm-Features: Aa3M54qHEkclCMtaybo7awQOeSNQhBigqTpGdlfDiNVyROXEt7DL5oe4mX2Vm7A
Message-ID: <CAJwJo6YVnuhgxevCZ9zZJOKf2vs7xkCw2Mx0Q2FMnkZ2UzQ1uA@mail.gmail.com>
Subject: Re: [PATCH RESEND] vdso/timens: Publish frozen offsets after vvar initialization
To: Jarkko Sakkinen <jarkko@kernel.org>, linux-kernel@vger.kernel.org
Cc: Andy Lutomirski <luto@kernel.org>, linux-fsdevel@vger.kernel.org, 
	Andrei Vagin <avagin@gmail.com>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 22:11, Jarkko Sakkinen <jarkko@kernel.org> wrote:
>
> Concurrent time threads can see frozen_offsets before vvar_page is
> published. Synchronize the froze_offset update with smp_load_acquire()
> and smp_store_release().
>
> Cc: Andrei Vagin <avagin@gmail.com>
> Cc: Andy Lutomirski <luto@kernel.org>
> Cc: Anna-Maria Behnsen <anna-maria@linutronix.de>
> Cc: Dmitry Safonov <0x7f454c46@gmail.com>
> Cc: Frederic Weisbecker <frederic@kernel.org>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>
> Cc: stable@vger.kernel.org # v5.10+
> Fixes: afaa7b5ac7c8 ("time: Allocate per-timens vvar page")
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

acquire/release seem optional to me as it's covered by mutex (yet nice
for static analysis, so why no).
Yet, moving frozen_offsets assignment to the end of
timens_set_vvar_page() seems of more importance to me as it in theory
prevents observing partly initialised time namespace.

Reviewed-by: Dmitry Safonov <0x7f454c46@gmail.com>

> ---
> I found this while working on multi-threaded stategraph driven randomized
> and artificial container runs for runfd's kselftests. There was no failing
> case but out of interest I recorded syscall graphs, and was skimming the
> functions around the near proximity of CLONE_INTO_RUNFD, and spotted
> this.
>
> It's alien code to me i.e., false positive risk is high. I merely
> putting this out as "just in case". Be free to nack.
>  kernel/time/namespace_vdso.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/kernel/time/namespace_vdso.c b/kernel/time/namespace_vdso.c
> index 5ac7b6a6d3a8..a61e5cb63e41 100644
> --- a/kernel/time/namespace_vdso.c
> +++ b/kernel/time/namespace_vdso.c
> @@ -93,8 +93,8 @@ static void timens_set_vvar_page(struct task_struct *task,
>         if (ns == &init_time_ns)
>                 return;
>
> -       /* Fast-path, taken by every task in namespace except the first. */
> -       if (likely(ns->frozen_offsets))
> +       /* Pairs with the release store below. */
> +       if (likely(smp_load_acquire(&ns->frozen_offsets)))
>                 return;
>
>         guard(mutex)(&timens_offset_lock);
> @@ -102,7 +102,6 @@ static void timens_set_vvar_page(struct task_struct *task,
>         if (ns->frozen_offsets)
>                 return;
>
> -       ns->frozen_offsets = true;
>         vdata = page_address(ns->vvar_page);
>         vc = vdata->clock_data;
>
> @@ -113,6 +112,9 @@ static void timens_set_vvar_page(struct task_struct *task,
>                 for (i = 0; i < ARRAY_SIZE(vdata->aux_clock_data); i++)
>                         timens_setup_vdso_clock_data(&vdata->aux_clock_data[i], ns);
>         }
> +
> +       /* Publish the initialized vvar page to fast-path readers. */
> +       smp_store_release(&ns->frozen_offsets, true);
>  }
>
>  /*
> --
> 2.47.3
>

Thanks,
             Dmitry
