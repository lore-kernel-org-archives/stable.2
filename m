Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239341;
	b=LJoN+nmSCj5vsanQPcfx4oA+0ufzNdm0ERDb00lHmiui2qKfeACqodyvygkFQcA69vT2
	 hgMvEtp5tTXqDt/5URtzS8UyAXAyauPeOIwmeZweUmiCzQDE0yjmC7iZsccwMMfrJ/4Q4
	 NyzsUOLDkrGfWvhoylPDS2DZaN6Id+xzaNtnNRmXt5QQIr6T9ehvxmZn5wR53wYyagOv2
	 dc7P8MyZVMMnn10qviHDJDO57lEZtvWil6qltITSY0QY/HnvKBHJMpWo12hSjaRjmkx2+
	 o5wCCEyLK4nqddv6tW/nLP6PO/bB0z31kXtv9zriVJt2IruqOmZ8G+wf951Fh/wbv0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
	b=QHCaE71p1D0mbcHYDN4JxnoH+O73ZQpcVdvvYLTqKPXAor8SRqHM+sA1LvMkmDBqzGOY
	 o6NESjCGqRwa48YxxNFdHdIraIVFf9ji05i7eJyXW/PUGk8b+U+pWhCsZbYxKsz2ETLWf
	 5Km+kvRtBHhP50jjBPQMWyhHGmKykd65Z0x5g+H9cNNWTpjWDF3sKFzYdleWryDpTcBuZ
	 BSc8xrTseo8+qQF7ZGhypFUf26RVQm7c4av0nzyunJ7lzBVTTqfiuGEH7TOqQekcMkrn9
	 g5HmDurXLngoGvG3vHRKK3K4r4ZlL2SEsBJ4OwAzFHhot2c9qrsp4lDmWNHkgChmn2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVDEr50D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744F6606DDB7
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744F6606DDB7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVDEr50D
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5365d26ccbdso34164731cf.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 01:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797239340; cv=none;
        d=google.com; s=arc-20260327;
        b=YKHN/RyKpVaur4QEzH0aVTdy/TGd5jC+QLPC7e+7GzMK78OMfoa8Wj5GOhcGOBmR1g
         NZ66QWhTokR/rslAp3ytxEHXoWYnIHAY9hdzNUHvCzZ/YLVbfPwMU6GHxHrocrb3blLO
         38gg6cfTh/i4mxnWuWCwrIjNFJT95oMaSw1RJHMV37tIpc6081LzOykBwJg7v8HOX+8+
         K+SmLN4p0OTWh3dHzr/Gl8GKu+dVM6tIjrZkURsW3EhFX4HChR9so0m/yx3BzHE5hAt9
         SMkzOD8d7LHKIom7j+KkzE4MlHC5KIN9F4OWVFXB9ZHfJW77IkY7kxNQZmkC/PxZvN4/
         WZzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        fh=duhzAUVerGAIJhJAz6cFhAXdzRnpBsWsBCWfpuHsU0o=;
        b=jm8CeuziMbhu/ZrdP2X4JTSifHfxIuECKwJzW5LNtj6bVQFtQ79SP9Kv/UOxv92B+7
         bYs7eBcb5zEYfVNMJL1ld1yRAHTRmS++7YzGoBhpmEOmRAVB+9RDdIR4r1nHB3hFlvwR
         Ws9u7kOaudmCSfkWBXk+mN7hCARXFDA79BZUA0mr5gyj9YQfpMzjSUmNdRLnXh/YHyOz
         RMSjRyOYUUgYxb/p7PLNIBtJJ7hecYkLU5kmgvxLdW1ED1T0NcJV82By7UvzKriVjy0Z
         HKKNCICS6soLlDYZw6oi6JtE5TPrt4/z6K24Lc+7bv/1VjOzR7pugWZTlRq5munE4ppl
         pnrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239340; x=1797844140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        b=uVDEr50DIpF+vikn+0gj+DLUMsy954q1FPcJQm5E2iADAooryZGzMqAANesmMlN8Dj
         zE+ywnzTPg8Hue0bJ2y3xk2Vg7sYluUKKhLxFCFsRrhw/3v4HpY3ZPVESE0WBAB7I9QY
         x5R9mIq3f01HQB7J04p8C4Hg70h931f+MHZUsX/vKN5y6PIspaRcmBNqnw+grtn1ceoF
         S2MxYax+5wlpf3kuoSj4FQxsCz0GGo2HvQPyK1mC1/L0FZQqttZAkfzlovIweqq50D+9
         XVm1kfNFEfWlB9PcXzoPjVwnRsssFIxk2I/bg0G12/FZ8d2kxpeGykH5NM+s4Dacflri
         m7Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239340; x=1797844140;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        b=GeNJLwxIg9fVFKw1cyxu/t86rWHDvvug4md/C9Aqtu77B0BrcGbVnZ6o+W1v8onOlA
         fiQjwQOzkMmyz9YCZRGhnESXcvXx4/CtbmKbO/O04tW1II+KnLImpuhuCX/I5PohGc4d
         GRcazJqFuyQFwNQP6OEKz8CQDW38E4/eA+XpQyUwrOGyOXsIaVoHro60JSb/Tv9M/FbP
         0/c+XBhrbMYH0d4ABoDEYbmyR9GlD8Kgv4npTnpkcRsOSCpv6NHb162fgYfjXfiDy273
         hCO163MNi38Xk0ude1sH9MEPqgzmS0htEmn/8DiZA5gmj+mTLr1neGEAQz73i5WPyN+q
         4DKg==
X-Forwarded-Encrypted: i=1; AL+hErFvkPUB29rybagFgGSYZXNNWoem2ncco0rHTfdGnBXuQJXmSJNjSBMLRGPTu8pCmMmm9L4QJC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZnuAUKg0tHb0qQa2QXW5e99faZz8gtU6TYildY36S8BHlx/FH
	cHnj8BMxyYIhPy4BqotCb9VP/6DV+I56vv8YRUvjdA+1GqASGtCjhob3r7QF/HDNNwEw88Qyw2E
	KIBIWOaUZK3owUJzpJwpd17uuk1AII9Y=
X-Gm-Gg: AZFdTZfY93TUcqVpkupLhWITdg97h828gw5PRyYr/Pf0No4fJEPqkDhWMqcfANkrpRj
	zAU1TPIjaX9DMkMXhh17CBqn4My9Ipz1qvBinnv2COU279V5+lI8fE4YQ8ce8Y28N8JYoqwd+nu
	Pf9bw5Uuebg9A9q7iLY/J/vI/mO2WYw4/xglE+kQjYr2luFKoLZd78MLkBih2MDg3/0uP1CBeLC
	ZwBZsQAJYJArKLvPq4raqqLA3q7/XnutpjIoeXrvW3bBUFotS7KnkloyvrMzn/hmPJCAPIfOxTM
	gqvJyEc4hJskM5P/6Qb1FSlxe4e5PF1SHQ/Dm5kgtLTdaNyGWJicf0JJEh+fY9u/bkOCHt3Vx3A
	bo2HQRGGreIlYyZTjf1O+tFfNpxjU3QFcQbaJkuiTiJexkOWC4BnVIasW8WJqZXSaJKH/P9ExPn
	GuY6ahNmGiFZwSJIg=
X-Received: by 2002:ac8:5d09:0:b0:536:252a:dbf8 with SMTP id
 d75a77b69052e-55ea9d7232amr119410121cf.14.1797239340468; Mon, 14 Dec 2026
 01:09:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
From: Alexey Charkov <alchark@gmail.com>
Date: Mon, 14 Dec 2026 13:08:51 +0400
X-Gm-Features: Aa3M54p3bqtkp2wOmTSJ8ktTcpjOg_l2VN-CLE-ilt3ryQRlEE1VckqOGH5UYsY
Message-ID: <CABjd4Ywq7D3vNeEw1P6x1hpff7KLNaUmzEfWtEn9z3o4FA3tTg@mail.gmail.com>
Subject: Re: [PATCH] fbdev: vt8500lcdfb: init waitqueue before requesting the IRQ
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Helge Deller <deller@gmx.de>, linux-fbdev@vger.kernel.org, 
	Thomas Fourier <fourier.thomas@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:29=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.=
cn> wrote:
>
> vt8500lcd_probe() requests the LCD interrupt with request_irq() before
> init_waitqueue_head() initializes fbi->wait, and probe never masks or
> clears the LCDC interrupt status, so an interrupt left pending by the
> bootloader reaches vt8500lcd_handle_irq() while the wait queue is
> still zeroed.  wake_up_interruptible() then treats head.next =3D=3D NULL
> as a list entry and crashes in hard IRQ context even when no task is
> waiting.
>
> Initialize the wait queue before the IRQ is requested; it is embedded
> and has nothing to release, so the later error paths need no changes.
>
> Fixes: d6ff7d0fe22c ("ARM: Add support for the display controllers in VT8=
500 and WM8505")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>
> Compile-tested with the ARM cross toolchain (gcc 13,
> vt8500_v6_v7_defconfig with fbdev enabled) in default and W=3D1
> configurations; the patched object builds without warnings, and the
> patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
> VT8500 hardware was not possible.  checkpatch --strict is clean.
>
>  drivers/video/fbdev/vt8500lcdfb.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/video/fbdev/vt8500lcdfb.c b/drivers/video/fbdev/vt85=
00lcdfb.c
> index 85c7a99a7d64..d83f85504ef8 100644
> --- a/drivers/video/fbdev/vt8500lcdfb.c
> +++ b/drivers/video/fbdev/vt8500lcdfb.c
> @@ -378,6 +378,8 @@ static int vt8500lcd_probe(struct platform_device *pd=
ev)
>                 goto failed_free_palette;
>         }
>
> +       init_waitqueue_head(&fbi->wait);
> +
>         ret =3D request_irq(irq, vt8500lcd_handle_irq, 0, "LCD", fbi);
>         if (ret) {
>                 dev_err(&pdev->dev, "request_irq failed: %d\n", ret);
> @@ -385,8 +387,6 @@ static int vt8500lcd_probe(struct platform_device *pd=
ev)
>                 goto failed_free_palette;
>         }
>
> -       init_waitqueue_head(&fbi->wait);
> -
>         if (fb_alloc_cmap(&fbi->fb.cmap, 256, 0) < 0) {
>                 dev_err(&pdev->dev, "Failed to allocate color map\n");
>                 ret =3D -ENOMEM;

The fix looks correct to me, but it can't be triggered as described in
the commit message. At power-on reset only the bus error interrupt is
unmasked (because it always is), and the vendor's bootloader (which is
the only one this SoC ever had) never unmasks anything. So I'd rather
drop the Fixes: and Cc: stable here to reduce churn, and adjust the
commit message accordingly.

With that,

Reviewed-by: Alexey Charkov <alchark@gmail.com>

Best regards,
Alexey
