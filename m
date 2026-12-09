Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822393;
	b=fMPAeIWmB5l5UZ/LLu1zD2FORRyMssHMgGktR3jgE/Q01V9kkRoxbz5a6qzts+NlY1mA
	 ZTf44aQZvUQqNnOuCrrerSGJlNj5kRU+8gNQiNkgKpM4epNaX32xtC3zW6FOAjhfcnLko
	 w62aVnHO8DrGWeeAUKRB4oZTVnsVikTPJeWqVO1Q3ceKpgZr45f5oweFtkTjXmGsy6b49
	 TZ4EajKpOHMT9qPtfB8oNAzAU5Ml4NlpKVBrc21VqGMFrIzTFuDi7I/484OhjjKdHcSe3
	 yWHh4j8ZNmQ1i7xwhpa0PPNCU8IagaDke6FHH9CxiY/7FOKIrVUt/G0+n9CHBOK/uXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822393;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SDd8Wfu7RcHWqCQkzGvG35zW5znzIJLFuZIV9xmP20k=;
	b=2FLNrWqhF85AWo7EVEq0EaDuiYmNcmri0/qhPOL6IbaDCRom2sPDMK6ki3gF03rNvA90
	 O9+m2BEhHhB13GYi6NUSn3LoTjuW9RuId3N8PP07qhSp0HNhpbPiDr/uJ8hEmH7ecavyY
	 Z9w8R8adsFlIccAMyoyRBn1k4874r7NuVU01H7tkbbYmNkG+xHuhx9piY3t0qoDQo4twI
	 xLNWnEt9njaIx+pby2DKVNQnaIG3rlsRCGUqgH65htiTykej0IuTs1UUN4nZfPlcK30uv
	 MU/RDONdAyA6CrdSpBpAHV12antHLfgKHNX/Xptcaxycv6Ltq2/n5R9aFiQl+5UN1ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0632606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0632606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso187035137.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:19:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822392; x=1797427192;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SDd8Wfu7RcHWqCQkzGvG35zW5znzIJLFuZIV9xmP20k=;
        b=fjn/PcH6nCOTIGh7JTI7wMlrDgEsLHjDbA4VCQwR7ZbZMI78EQzLxAspAeIAXAkEC0
         qiGODf+G8ut6Bh1LKh2WirV5fSoRvbFu0zulwZFUVkn5MRNjc40koznfyOk9ABJ283QO
         /Juv6lj35InzMpsCj87u1anHpO6TkhOXrurXVVIbKUHObBk2CH97Dcn+YkFAGaDBkkJY
         A3JckRMMjomPN6zNk1bOlKvIo8q6/u38pRatOabuNnpM0i5tNMhGW5B4RnmNESAaGbd2
         HRO75vQUi1KoKkCeOobyDICbagOhJIiVCVGBzed0Es60ZHt1ersWWfd/KTQLAX+pJ+9H
         1pYw==
X-Forwarded-Encrypted: i=1; AL+hErG3LibXrD4Ze53U6GGwa/ZXSlApIjTVClHrhFW08toVuAFZbEFgQI/ob2QqTKqAxr/qmigswhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIhs3Exmk7bQBFBCDb90TdA9mkdPiXRbJpVlbAQ+QHIdVe5WE4
	BGKxuDLN76QnV2taoULv0bzMFu8nqI6l2mpekIkdWK/MkP8/wzQabnxGSyxB+xR1
X-Gm-Gg: AZFdTZcSEfjzfDjEbba3t7sebIWK1ke4rXKJsJNDpIv3fQ785pXISxpTxAFQGP9wyv5
	d9xB6Y/y1Z31SWLE17B19DyLOQl+tsho3DSdGa9cYGn8o6CmCK4eGt748BuERPSsVKm5xDsGVQt
	N6LOXeR3aWL7j4iZIuvXmmRQ4rDg/Qhx5ua3AYLq0vVxOoEA22/YVLR/jjQJb5R1zQFYeHueGZj
	IO8NLvindpBC4lspLU+QtgMUEz+gaKE/QPMQAJ0hpeW9o9AyHAF+d/mJFJ01w8UJmLuzoJLPyOh
	PbupFodXkVxXJrGr1sKZD2+dYxZ+gvUUGDsaE23wGs+2rFYVCNDHf6KZLxRygQ5x7PfUR5LzrNV
	Ejz86QWYTPL/qVdCdLx3wR20NX3BRWAS8eMoeLKnumsnyvglsV5t6yovDuN2skx7LSC7JS7dMV0
	ajb0r1GqSj2qndecXTmWe9zuC0I2IosuM53s0A61D70ewAuUbbTJ5RvOSgp3br5a2bxv/t8npU3
	484F43M1feNWMw52t+kh9IItIiQWjsnpvTPDLBDX6K3yLPB4vSHuC32f5NAnBBQrKYiojW4edyh
	RngvB0ft4c3N7oDdhP7JZuOrvyLOBkwMMnamdEXQyZxj5oYZIet0DmisybRGqGV8Ug8=
X-Received: by 2002:a67:f9cd:0:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7db48f402b8mr756405137.9.1796822391780;
        Wed, 09 Dec 2026 05:19:51 -0800 (PST)
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com. [209.85.217.54])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db48523556sm955501137.8.2026.12.09.05.19.51
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:19:51 -0800 (PST)
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so255052137.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:19:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFQzkvlaiRCuKm06cjiLul29bKjmKhVRIgdB/6awxfDyLPPyuj/hiSRLT2ZTy/61HlsLDx7vBM=@vger.kernel.org
X-Received: by 2002:a05:6102:5106:b0:7d0:3ed0:c61d with SMTP id
 ada2fe7eead31-7db48adecd4mr864926137.2.1796822391235; Wed, 09 Dec 2026
 05:19:51 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205063914.2524991-1-praneethb2002@gmail.com>
In-Reply-To: <20261205063914.2524991-1-praneethb2002@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 9 Dec 2026 14:19:39 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW+fjozYc6kNogmjNDd2AKJu8zaKQ30iEAjc3Rm=ra45Q@mail.gmail.com>
X-Gm-Features: Aa3M54rPDfDUKi4Ypdeqdv1cxwaoHJ3ZOx9v0RXDNyq7HxkzzbFvABhtUOMjVeE
Message-ID: <CAMuHMdW+fjozYc6kNogmjNDd2AKJu8zaKQ30iEAjc3Rm=ra45Q@mail.gmail.com>
Subject: Re: [PATCH] ata: pata_parport: fix FIFO drain to read 4 bytes at a time
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, stable@vger.kernel.org, 
	linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Praneeth,

On Sat, 5 Dec 2026 at 07:39, Praneeth Balasubramanian
<praneethb2002@gmail.com> wrote:
> pata_parport_drain_fifo() flushes incoming data on the error recovery
> path by calling the protocol driver's read_block() with count = 2. The
> kbic driver requires count to be a multiple of 4. Modes 1 and 5 of
> kbic_read_block() loop count / 4 times. With count = 2 the loops do
> nothing and no data moves. DRQ never clears and the drain loop runs to
> its 64K limit. It reports 65536 bytes drained even though nothing was
> read.
>
> frpw.c and epat.c are worse. Their mode 5 handlers write to
> buf[count - 4]. With count = 2 that is two bytes before the two-byte
> junk buffer on the stack. Each drain call underwrites the stack below
> that buffer.
>
> Read 4 bytes per iteration into a u32 and advance count by 4. All
> protocol drivers treat count as a byte count. The value 4 is a valid
> multiple for the byte, 16-bit and 32-bit transfer modes. The drain now
> moves data in every mode and the reported byte count matches what was
> read. In frpw.c and epat.c the write lands inside the 4-byte buffer.
>
> This was found by an LLM-based audit that checks code against the rules
> stated in kernel comments.
>
> Fixes: 246a1c4c6b7f ("ata: pata_parport: add driver (PARIDE replacement)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>

Thanks for your patch, which is now commit d931ef03ae50ff7f
("ata: pata_parport: fix FIFO drain to read 4 bytes at a time")
in libata/for-next.

> --- a/drivers/ata/pata_parport/pata_parport.c
> +++ b/drivers/ata/pata_parport/pata_parport.c
> @@ -300,7 +300,7 @@ static void pata_parport_drain_fifo(struct ata_queued_cmd *qc)
>         int count;
>         struct ata_port *ap;
>         struct pi_adapter *pi;
> -       char junk[2];
> +       u32 junk;

Yeah, kbic_read_block() may access buf using 32-bit accesses,
requiring 32-bit alignment.

>
>         /* We only need to flush incoming data when a command was running */
>         if (qc == NULL || qc->dma_dir == DMA_TO_DEVICE)
> @@ -308,10 +308,14 @@ static void pata_parport_drain_fifo(struct ata_queued_cmd *qc)
>
>         ap = qc->ap;
>         pi = ap->host->private_data;
> -       /* Drain up to 64K of data before we give up this recovery method */
> +       /*
> +        * Drain up to 64K of data before we give up this recovery method.
> +        * Read 4 bytes at a time: some protocol drivers (kbic) require
> +        * count to be a multiple of 4.
> +        */
>         for (count = 0; (pata_parport_check_status(ap) & ATA_DRQ)
> -                                               && count < 65536; count += 2) {
> -               pi->proto->read_block(pi, junk, 2);
> +                                               && count < 65536; count += 4) {

+= sizeof(junk)

> +               pi->proto->read_block(pi, (char *)&junk, 4);

sizeof(junk)

>         }
>
>         if (count)

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
