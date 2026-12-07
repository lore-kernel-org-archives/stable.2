Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796631999;
	b=FZOomihpDzmwE9goa99Y3h5dIt3lB5GGZQljbXbOcl4Rmxe1heL9XZGFBd0IgbtQx6/1
	 HbtaEx187N3530T1t6syI55WfA+KMM7+IPGyN9s/DiR1M1rAD2lzq044heLJe29MpOcxP
	 xQ9TJKAYD/P5/46yAcLvkL8HkJEK0RMHaTl7a5zO6XwVjMysNAexH9jQb4y6Xok17ErHo
	 nyICnvpJG/44/82tiRRJCMY+qR7rRm1pIje+hmU2ugmjiiLX/e6/xtsPMoxdePTdSM8ca
	 sHwwU2gh64ln+fyDcUquCxpKv0wpaHpEtcPNOv9cR75WUfXpn8uIKDI20uueJKR1IrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=En9lftB87gVagcDuLYvgKlwaPD3dvcpsOib9BUeFhOM=;
	b=bU39hvgpc5o8+pipC7FazDMg2yjudPl2nlShBMKFrraE/4b/SVu8h0GrE+cOfMEO+T0F
	 QIh8x5fhSoutXPT5CgW/+GrVxgZG8R5HqrIQ/LrmApBA9wAp1tRx7u9UEsa9+BTAGPYEY
	 56AZd0mNJH6JQ/WclPGw9meF3rmm3MnQuqMPuFLKca4StJIyiJkOFQnXwlmTXU8wpdCws
	 CnEJZ2uuOiNg3cecGKTiPl7NNebuqTb6mSUNYw2vngzcQkQS4gBqs7wjjNJizVaT2gTX5
	 J4paH+7edvxeuacvkWTCEC1daO8srnaJdgNWTiE5/lsklKVM7+ykJ2Wo37nbuSQOBrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChHExibH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336D8606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChHExibH
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so4058112a12.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 00:26:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796631998; cv=none;
        d=google.com; s=arc-20260327;
        b=JY1HkQFUHR6Y9Tu2FR6+hcGlCI7qCZnkymI6E5KW3YWUROytDixw66vNIq/7FOikcC
         O/7GY9yqA4oEy/b3X4VARuFPaNaX+wOTd0TAJYFFMKxIthUfO8AkFziSOVt1w21CNJCg
         T2Vpb3DVoJ+XxD8dLJxMuvGX2UngYcnSirF40F/p2I3hsZQagZSxHuZd/x+bsPQlxERl
         3ZMwRSoi//P62AjB77xDcGWuUWUag6Erf5MSJm95/dtJgz9yiFVVdlmYJNIkz6WDFNaw
         ztPwV4eghaeHxkOuqgsqlPPVxrYrva8C5F9QrrSZCYDMmx7F5EwF6f8o8Y2+XZZGz6g3
         KfQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=En9lftB87gVagcDuLYvgKlwaPD3dvcpsOib9BUeFhOM=;
        fh=KlNSAa8PHdAYBp5R05W3/AHG/NBSB+X517fGG/yYskI=;
        b=W2X53g37z20xGQDHJGiHZNlLqV+r3oxn1sTCymEAK5FmEnBhzB5gZEnCaWjGOdO3aU
         TPKJqNyU+QPxu1b+U+K7u54xIlKdnPbCYU21QpOCXdyAbKt5x5osbH2/ANjz0P4Sb8Hb
         XPVnQu3sJOJ6OfsomHmyosGMeEIVH2x8Bi5NgDVq1ofUcm7Vmn8XMk8kJYhhmCKNUecA
         IAGjsc33MrYJxa8nMNb0GlzzWaVN3ITCdD5bHA/ipVGTh1MCkiCbV5RPqgrxcGOKvfQ7
         DbRlJtS704l0NDBpzzGLTLuOb6FIBg6bPXuZ6pBb6Rj4wFaS7T8QfugJEXd1UqRgFbqA
         anQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631998; x=1797236798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=En9lftB87gVagcDuLYvgKlwaPD3dvcpsOib9BUeFhOM=;
        b=ChHExibHtba+ZIcXuW5DwqwW5QTR9ErXfDduHdQcGlv6GMjw1Hd4c7ccLp4EEJeR1T
         w8TJw/lZZBM6N9CAaN/FfNNrY2S3fs+PWRVMzurS6NhtzQ5udEnMYQ77dcUE/koRcI53
         OzDPIBI+klaKSsYiV9AYqPqSmNPFPQ1Qmv0z7ueXf3M2nnUY+ImUTgpQ+D8O7BqRDjAJ
         q5chtN1dPjaqmQTORggn8DnpICLCudnrhEJwKmiXE9DfH8Z2uRJnH46g4gqT/r8rsrhN
         p+Vy+NsRhnOpuRPwQGyVyUAJSxiXOZrDjIIaXgweyfksZ5Qw8buGTOOMeaB7KsclIcUk
         74NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631998; x=1797236798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=En9lftB87gVagcDuLYvgKlwaPD3dvcpsOib9BUeFhOM=;
        b=yJLOPJQl4x8EMcQWsEQpH91S+5FoQW7cDDSE6PQABHuYJRz9C251XST5kQsQwWRAsq
         vyKkJfhQekTBr1qsbiNzmhTut7M6cYMC8YVPgnGcK5Ypl+Vg2QK+1hLd1kTPx9wX7ovo
         bsVfvhKqfnpzHOvU5P9q6q2GXvofQg69sH2dTCdu/IXVzEsaU6coNfI7n1EY8yYB0lUL
         SMs9c7tSwuceyFvLTci+jDqgta9yFpmXci3DokCoaEtHRCmdDVlnJOAm83tYQ9uZCcBI
         NX8/Y3E12xF+OAEu1vTPoLixqhyXiFZw6gh38CsK4K4r5xXbhsXN7cld+Y7i1bWnVxew
         on4Q==
X-Forwarded-Encrypted: i=1; AL+hErH8cMSwvVBb+pZpM9ZW5RMKuxA5uslUPGZ7id9qaSe/wJOLZ+mIR0OuRceLCI2Hycm6Qmikg6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcyqjw+oTsAjVQ1n5/+WW1aIMrEIcUlyC2pRGhTHPL9XJFweqA
	rJZWF5UisN3/WwsPbD24gKp9t0Fr/v67L6LZZf1WBWGUy5RDK64Rg6DSUef6Pbv7Qe7QsIp71CT
	Ke9NOkmTVmGR2tbnQeL7j2NRklH0mUK8=
X-Gm-Gg: AZFdTZd4/vNwHNInc3xzD2P2dbsEzE+/zjgd36BGzQ9SOHMJS1nmE/YBIeSW/OlAynJ
	V1WrRGkLbRuJ57qQTvIoJmKY98nlmz38Wwxx/CZHkFR/fAWj4fNuJOqjpiJSWCsPf5G4XaHQpgI
	UBe4CHfuFUA5zP36EN1uYJRS/YHRl3DcgwkkNcU0I2CL+LZpTm9S0/LuX3AAWrLl6JKMPFJMM3m
	ghymbG0T3UlQPPt0WU5fgJuk4yodhrffJnNheZ1GdjFz+OEgvim0bWM/GfDEvJ52XrcTVBK3BqV
	ehPriQBiVeHEOI76kVxU8LxA0cBhE6jcHb2qUZFGoAIHXRyYFRyPEBzvlSTxNcEDsjcc9LfTNIL
	Z/zzEFd0FO9dwJmyStb5Fa1nZk+WQtqa9+vIp9BP7kB8YY5aufWw2Zw0FYf0sbEWSpl0f
X-Received: by 2002:a05:6402:510e:b0:6bc:91a2:2d24 with SMTP id
 4fb4d7f45d1cf-6bcc1643a4cmr7350501a12.11.1796631997334; Mon, 07 Dec 2026
 00:26:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203141140.1480089-2-cassel@kernel.org> <b1a52a13-02d0-415f-9964-63445431f896@kernel.org>
In-Reply-To: <b1a52a13-02d0-415f-9964-63445431f896@kernel.org>
From: keyborad hero <xiaoshifeng521@gmail.com>
Date: Mon, 7 Dec 2026 16:26:23 +0800
X-Gm-Features: Aa3M54qkic7jSMio4z3NV5cIBnlXXjtmqjNh_vgZ6hPZJlvzJx2RURlbTRnXGgE
Message-ID: <CA+Yw5VLfBjfM=XMg90uJzKJSDXd_yJiXeCsXGbh8TGmuuO0x6Q@mail.gmail.com>
Subject: Re: [PATCH] ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>, John Garry <john.garry@linux.dev>, 
	Johannes Thumshirn <johannes.thumshirn@wdc.com>, "Martin K. Petersen" <mkp@kernel.org>, 
	Hannes Reinecke <hare@suse.de>, stable@vger.kernel.org, Jens Axboe <axboe@kernel.dk>, 
	linux-ide@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

> - { "INTEL SSDSC2KG480G8", "XCV10120", 8191 },
> + { "INTEL SSDSC2K[BG]480G8", "XCV10120", 8191 },

Looks good -- the glob is the right call, the -KB part is the same drive
with a different form factor.

I can't give you a Tested-by for this one: this is the boot disk of a
production box under change control, and I can't boot a self-built kernel
on it. What I can confirm on the running kernel is the boundary: 4096 KiB
reads time out (Emask 0x4, hard resetting link), 2047 KiB is clean over
long runs, no throughput cost (383 vs 388 MB/s).

One thing you may not know: 6.17.13 only has maxsec128/1024/lba48, so this
isn't expressible there -- it needs the generic table. So I'd expect to
retest this on a 6.18/7.0 based kernel rather than 6.17.

Don't hold it on my account; I'll follow up with a Tested-by when it
reaches a kernel I can actually run.

Thanks,
XZY

Damien Le Moal <dlemoal@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=884=E6=
=97=A5=E5=91=A8=E4=BA=94 15:44=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/3/26 23:11, Niklas Cassel wrote:
> > Commit 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP") increas=
ed
> > the default max_sectors_kb from 1280 KiB to 4096 KiB.
> >
> > INTEL SSDSC2KB480G8 with FW rev XCV10120 times out when sending I/Os of
> > size 4096 KiB:
> >
> >   ata1.00: exception Emask 0x0 SAct 0x7fdcf806 SErr 0x0 action 0x6 froz=
en
> >   ata1.00: failed command: READ FPDMA QUEUED
> >   ata1.00: cmd 60/00:08:00:70:5c/20:00:01:00:00/40 tag 1 ncq dma 419430=
4 in
> >            res ... Emask 0x4 (timeout)
> >   ata1: hard resetting link
> >
> > INTEL SSDSC2KG480G8 with the same FW rev has the same problem, and is
> > already quirked with ATA_QUIRK_MAX_SEC, with value 8191 (sectors).
> >
> > Instead of adding new entries, extend the existing SSDSC2KG480G8 entrie=
s
> > to also match the SSDSC2KB480G8. The SSDSC2KB480G8 keeps
> > ATA_QUIRK_ZERO_AFTER_TRIM, which it previously got from the "INTEL*SSD*=
"
> > entry.
> >
> > Reported-by: keyborad hero <xiaoshifeng521@gmail.com>
> > Closes: https://lore.kernel.org/linux-ide/CA+Yw5V+C-Ok0OHWV-9AfbSf+EejH=
54Z=3D0aSQgmmcGKjie5KM6w@mail.gmail.com/
> > Fixes: 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Niklas Cassel <cassel@kernel.org>
>
> Looks OK to me.
>
> Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
>
> --
> Damien Le Moal
> Western Digital Research
