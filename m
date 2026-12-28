Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798500294;
	b=A35Z0gUyVsYF+8wInarmeH7dmCYBAQ0F4gxmFmfajjN8xkJ4F9HNfnSra2ore+59cg2m
	 Z6hK6WTPWb/DnrA2jDgCplKH1U83ug6X4VrsMvrY3jqaEwgrXYyHXmJbqdRmB39T56x4p
	 I8I4I9f/x9lgfk0BDrTHDYjunYX0r0HUmbudtKFPH7CMYM7YyglsDtQGEYDeN2lNaPvXq
	 WQxbCgs+Kl23Vl7s1hwtjhZe1vcfkNOuTUuAMWGCpFu2IQHpcCcVK1pRIrWpFIPWRRFBV
	 zemc1n/YUjhG1zLFzx0S6yHGgmMzCiu1Ql6aDPx2bbmbkHxQho6JwYDXskE5WxTYEhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=q+4Xo8+uhU7IY+IzyyIcnHs38kYkT2rTg8V5HckJYZk=;
	b=AKqX+dQSnc8qo1PCTixO0uNCcs7PoF1Oo7/0R0wMZmDrYSllql2iUtjoJJWybK8xCwic
	 B8H91yLWvcA9Bs4oc0yCFuzVWqxUGsntqJthQhpfNhsk4Jxh0PUQ5yjVy4lkUOwNo9E6D
	 Bk5ICALXDgKim3I/yzqpHPsWtT62prgGpge0aY/VYe7MdjncBCvrIbz3ZRn0WL2BggMVd
	 BJ39cJyGU0D4XJ4UXGzEapEyD0j7ZPy9gtcxugi8IUxF5aHRP8uQ2NKrHVb90UKTFV19X
	 f8nk84eLEC+B9QruzUpZvDanGCwBScuYZmKMv4tOB8tdVmqDEhkJNx/kGbrArgr3yKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXd59G3X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95C8606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXd59G3X
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7dd7535c137so1454687137.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 15:24:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798500293; cv=none;
        d=google.com; s=arc-20260327;
        b=koDwhgPbeOl/oNvfZthBKS0H5JO3NmgtxNvhNTy0R4SmiYJibsr2wZdDFuTGjjI8ym
         jK7Fpb4HOKgGkV1ISObmk2exKv5+82pU2eiQUO2dg6Oca94hEj3qYBXT2KfXqm3NP64O
         DlscW8Q6gfuzmu6tmnlfHARcZiy43DennKAE7z0/aaHEOwHHic3MYJx6WSjeTegIR/fO
         51cV2r6GtXd3Q+uI2scGhNRneH2RAlsBIKp1SE2t6AeMs60FhKTc6G83w/9+IDNDg973
         OOuXidSab1beYU4RHiI6LmEtb8KDCNsnoV1fOCE/k5vhPE2PHQL//YwFZ5fCsZsz55gs
         riTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=q+4Xo8+uhU7IY+IzyyIcnHs38kYkT2rTg8V5HckJYZk=;
        fh=DzFeesvrJ/CC8+3T/6hKtw+2ijYxW7hNXz27GxKilNY=;
        b=djswur91kafVEOXeawE5CakmVH99Uvxu/+iK6y32aWAVRY/H5ZQDhtrPU16sfT4gj7
         QsdxcRbESPP/th/FfuhoK854w4htWBfwNzqNh8nLKbK1SeLP2spQOT7UL/7VTtn9D2S4
         /30MhjM1naeN5aqMAnyUXkCrDlbeIURz9Z+2K/IAwZZuHTkCxS9AAJLRDgwtI6KUifUI
         1rARPmVLTVmDrOwDvJGM1Aiy6B1+5e/n2/5t2SbKBD91LWgTeAImhgLZCmaHqQoOUvYT
         L6NzqxRDzFduB8/2gmuIKFuLWzUN6E8pinLRzlDqNOrn2ARnNjGeixgn1i+Esn7kh7pS
         YuWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798500293; x=1799105093; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+4Xo8+uhU7IY+IzyyIcnHs38kYkT2rTg8V5HckJYZk=;
        b=iXd59G3XDOt27jPiji1tisjH8lP8ORLOBE8S1206/0aT+QTat8SHurc35PSiC9Y4Y8
         jOV2Tt5NztC6KgKNJsawljKL6XhuLwri91J2JAmcnfjEOo4zIsaaGA+UKCYNL3H78ban
         OSzgI0XJ8ulWEM2SBuHHEBTZj0OIy63S73Bulccr3pVNDpzThFsXiIZde6XhJu2OI6L/
         bIvPgCDmNpaIns6V5RIh2svIE+ExzWZTUabHKv38teWWqAFiQsNe9fkmk/BKC+tomsyc
         dH7cq9W+PL0imNtm9OcFZGCW2avA4XpXZKmL1Fg+xqRryCYjTvnjUVZRO1SXQ+L11j1f
         UhzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500293; x=1799105093;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q+4Xo8+uhU7IY+IzyyIcnHs38kYkT2rTg8V5HckJYZk=;
        b=SOr2P7T14jjZgDGpFtCxXlXmOP/x55hGiexqxuguxVc2HRY2UrOk/I8KrRkwcZQrMn
         cUpMK1qw/8Ot2uW11IB6KzBLggZwvJuLbERar57nncA0tuW0yPZy9Wr5ULtk/zi5pBey
         BpK2ECgUNAw7/xj7wyEltxmsmG2vUieuXMTSLEODGVNhfJhzNVLY/Vr+eR+xcbU6KjaD
         ssvUYFsSafhszGFrVVZpsUx3z3Zxcf331nKPRBTeMILHmPpYPxZVqnP7vCoFYL3K3l2M
         rRrZG9HgBrqxJdccX16FbRnQ9tVpjJApcQVD+QjFqylxNKfgFRgPcx78LPCw+uGRYAtE
         llqw==
X-Forwarded-Encrypted: i=1; AL+hErGhimERLw95cFO3Ji2yUVK7jHwZnwUFPdzO7FCFiZg6JtZjnOd8GGboeOLIzmmwKSFwtzb2BRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF3V3m4N95CYDYgwfBsZ1urr68YHd6iI1R8ZYfvoPEqqLvwXFn
	hQePczHHvfvOAhyrAVoBHIfejaLjBCVqF5MapmmFdLcyaIXyoaopExbxYFlFKZAhiNqC6GVpFOA
	QCZ2Fg7/hzorxB4XdLT/gHloLi0VAw0w=
X-Gm-Gg: AZFdTZdp47PsvAWoKpzhqbEA9jAgzwWlbaN546ohw7ZxA1pZ4kMKiDzuGblu7hlaGoP
	3FC0piIBhPDA2u5898Qw0KAAIzGit+MRAtCx/y0L0HrjF/V+NmKsLVFIF7kMUBdVbNtE4xUDEE3
	Abfls7ZYyHbm8DKDgwINPeqweLBvOXzJMehRjtkToMU2BtrwZYAp0fWAm6oHeZ5CARGkWf4+x1p
	Ta/1TedRSZse/ScdeNgLDbow0D7cuu1YHwl9E1Y/33QQjiZa59yfJChBrkEgTBpV72rHJoaNeYL
	d+bmD6fY4z7NnolYEXjHWnNkUaQlvl6rNDqws/RGZV8nO+qJ8RCUKd60ujHPI7q7i2Q9M/PI4ai
	RZ7jZOAgd/2h05pKgKa1voNru+TIjQ4tcsA+++SsvhOk/CXh4LSH+4DVHEisEMGbgD0cMYuFLl8
	y2FKW7pa5+C5zaN/XJloh5tNk+zO5uj58TGQWKEijbCHOGR/NYstOU+w==
X-Received: by 2002:a05:6102:3f0c:b0:7cc:a3a4:2a04 with SMTP id
 ada2fe7eead31-7ddbfe5c9f8mr5096041137.3.1798500292585; Mon, 28 Dec 2026
 15:24:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228224747.1196706-1-zack.rusin@broadcom.com> <20261228224747.1196706-2-zack.rusin@broadcom.com>
In-Reply-To: <20261228224747.1196706-2-zack.rusin@broadcom.com>
From: Martin Minkus <martin.minkus@gmail.com>
Date: Mon, 28 Dec 2026 15:24:16 -0800
X-Gm-Features: Aa3M54r6yzQj5AbLBwcWm7ha5REAh63Qss8fidsItM_THubOvJnUhZjNHFWlmVM
Message-ID: <CAE4EYqPkRpjei0XBQcBdRnevFBpUKOwcDTNXuZKveNq2wVu1ZA@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/vmwgfx: Reset the device on probe if it is still configured
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: dri-devel@lists.freedesktop.org, bcm-kernel-feedback-list@broadcom.com, 
	linux-kernel@vger.kernel.org, Martin Minkus <martin.minkus@sonic.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Zack,

Tested with an unpatched old kernel (AlmaLinux 10.3, 6.12) and this
patch only in the next kernel (7.4.0). The old screen target table page
stays intact. Without the patch it is overwritten. Details are in my
reply to patch 3.

The page was filled with the test pattern before vmwgfx was loaded, so
for that page the result also covers the time between pci_set_master()
and the reset, which the review bot asked about.

Tested-by: Martin Minkus <martin.minkus@sonic.com>

Thanks,
Martin


On Mon, 28 Dec 2026 at 14:47, Zack Rusin <zack.rusin@broadcom.com> wrote:
>
> kexec doesn't reset the SVGA device, so the next kernel's vmwgfx finds
> it still using the previous kernel's object tables, in memory that the
> new kernel now owns. Setting up new object tables can make the device
> write cached resources back through the old ones, and unhiding the
> display while the old screen target table is still defined makes it
> reset that table, which overwrites a page of the new kernel's memory.
>
> If the device is still configured at probe, write 0 to
> SVGA_REG_CONFIG_DONE first, which makes it drop its object tables and
> guest-backed objects.
>
> Fixes: 3530bdc35e99 ("drm/vmwgfx: Add MOB management")
> Reported-by: Martin Minkus <martin.minkus@sonic.com>
> Closes: https://lore.kernel.org/r/20261222222511.3490860-1-martin.minkus@gmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
> ---
>  drivers/gpu/drm/vmwgfx/vmwgfx_drv.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> index 0f101aedb49a..78fa6a59a24d 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> @@ -995,6 +995,15 @@ static int vmw_driver_load(struct vmw_private *dev_priv, u32 pci_id)
>                 goto out_err0;
>         }
>
> +       /*
> +        * After a kexec the device can still use the previous kernel's object
> +        * tables, which are in memory that now belongs to this kernel. Clear
> +        * CONFIG_DONE before changing display visibility so the device drops
> +        * them.
> +        */
> +       if (vmw_read(dev_priv, SVGA_REG_CONFIG_DONE))
> +               vmw_write(dev_priv, SVGA_REG_CONFIG_DONE, 0);
> +
>         dev_priv->tdev = ttm_object_device_init(&vmw_prime_dmabuf_ops);
>
>         if (unlikely(dev_priv->tdev == NULL)) {
> --
> 2.53.0
>
