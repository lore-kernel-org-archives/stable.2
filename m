Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432059;
	b=fDQwllnnPDhjBWAsuxn2uaIL6SNJ707dzJ/3H4MMTnivTSE9uu3OOccjsjXYk4LZC+dK
	 +pNUaWO5rROYzTDA+u75FJwXMc7v72yGNSkMOvZFWE/G9blZXTZjrskdH0n/8R8eFc18B
	 3rKcSgh1LhVr7z0tqhdp2BitgnmNHS/Yl5APGdYENYWcp4lgOnid6t2cVKLtG5MwJGYM5
	 jU8aPnr9vWdKYlpFAuLi3XW3LkqhCQeKSvaVY0HzHVNlIFl0MeoOTM6k99VYjTLRVqt4g
	 y9jDeC3N5g0b/CD5KR2g529wbHE5UIugGele6gvpPVdslXANtfWosVA/B3G0DRBLiTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=DE7HYcs5UDt6m11fhYzT7B2JIe0fO2vqCmFWWhZ+xWE=;
	b=d3iC7UcZeYNlt63W1x4HhgrLFTu3CzQoIYeRBtQKqeZB8ppMo5nNmfqvUFTBF+c0JLVR
	 nCpYL+FGMJzRDbcIF4F/c9m6xsK8bcHOfpmKDdY7bGJkrJH/pb5Rtw/MsbsJMXSv/6a7G
	 gvG1ng7DkiGSmyHfeAd5va2WDTkdskzx9tm4cS2Qrb9ttnKWw1YWF8x/Ya04AUS8Ih6as
	 b8s7muuiCUHLSPHROIqXB6ZK2YDX+dekpg/rVzcqBm0fMvJKlVh943wjZtdap75k5HDNw
	 tG6/n3nc7X8Kti1kCC1giaEqW/Dv7xDrkNsblXYo4oNmo2xHNY69RSTLTZ8prdcZhgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enzUT3tt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3630C606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3630C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enzUT3tt
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-680b1c496b6so306027d50.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:40:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432058; cv=none;
        d=google.com; s=arc-20260327;
        b=XN4bW3CeO63nrN68KhJ78RRo4t8vBmkuJ5NT9Sc3SWfZa1ubRyU/sz//nwVKPpyLB4
         2RWUFfOmZnmFd6hivkUWmfhmbir8O2fBjEX3rpYh02Ma1wXhIF1PNuqqYwItJ1+TKcIM
         vHFGjZbBpMA7siGk2Tt7QvkYFDlF412dVPD928FhIBdxz3JILZ/puoCNFrKHHnDF0AVb
         sTukOQYg2CiiBs9jAPzAo+UPT/vttJF9n4JbB9hiHRfTwkWTE/eczJypWLxG/cu6+/XB
         TSAFuxeIgNEv9Vr5trQmMcKUZPaROIzVEJElLZges+J7OfUi6l8eS16xtKlTJfIsBdWi
         7SVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DE7HYcs5UDt6m11fhYzT7B2JIe0fO2vqCmFWWhZ+xWE=;
        fh=zAigYRP5JqnJk7y3bNZ3/U132OlPrJoNWqmUpg2542s=;
        b=LFZ2HZlHaqTgVffI1FwfvnMBKcTD4QnGAteoY8O6O/Xfgs8uJqR7FIK/RGbYTQGgUn
         ZqPQsOQd1yUYDodhkFAqgTnPL8i4E/Mj5keQdPfsgxNyjpQ8PKrCfNfdRD/9JhmTiTtZ
         tii45VH35oQqRGYsE263bQGT9dN1+Y9DRkog9exzGlwWah7MYE3944EtdX67WJvJEZl7
         /jWaIrv63xiFJ2oDOXwKPvLFiv9ujvGVB8i8n8/828qrLhXNUzTgaOBs1mFz+aNg2RPV
         I3s4OYIlfO3lx7K6/7SQCr3WZm8TX/O1Ll04WdLZ1sRZ1DJI6bPPjRdiqkbv12PtOzvR
         ipeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432058; x=1798036858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DE7HYcs5UDt6m11fhYzT7B2JIe0fO2vqCmFWWhZ+xWE=;
        b=enzUT3ttYx48wGgGsluBiaraHZUD/5pD2bI3zfdqX++SJVTHXGXb9AEl/everbe65L
         irsBQNyh2uM6+EPF8R9lpzVJt2DfL3MzJlNd969WwlN95qHYMsh4GZEkruu44ftLgMik
         ugbw0DKrr5fdVBjjHdLX4iIRV5BIXnj140jMvi9vKV0gR1poslXT/DjZOTgPVweuanvW
         anGG66T0gubLtv+INxV9qD86aVphWoYLrEPdHqULmjFZH00pyOyI+GnNy5LJEkNY16lK
         gkPQwKQWK+J3TGQAHVOjvbpIufiHnwoe0jfgvOBjueBuUMcoAD/SeZAyj9tXUWpN1iEK
         IDOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432058; x=1798036858;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DE7HYcs5UDt6m11fhYzT7B2JIe0fO2vqCmFWWhZ+xWE=;
        b=hYgKceNeNLgTaRi4eyi25uy9Oa2Jsy8s9IMvSwOVPgKjH2a30qoOCe0ti1wOCFDSsF
         MGj3tNrww1HGNJG8z0S6LP4oLtPUKu7Yfxk03NQJHe52HyXx6ef+LkKF5sIFRjxS7Vkx
         VvAxl6YnV0yt8OYIpnl6fyM/Bi/1sFEP7e6hqbXtiWzQad/Oh7qT+hagGZgqYruqIJFn
         D++LMvLHNOJ0jA7s9LtXLN9AAkjYKa3R/RMEYdETPZfkzitZDzqwpzfI5VYSRTxNboxl
         2XugRVVl+vhrAqFuawYCm6BjyN56RTUqLtyAYRHei8qj4sY58TCDxMQ0CDv6dSwJD6QA
         8hpQ==
X-Gm-Message-State: AB4q+uGr0kiv4WknnOlZN/BISjklUPOhm5V57BndpEXkHW6/rj/5F2uo
	75MoNHW3Kyeh2iPgyMx1e6CbCiJHd37HZZGAjizASJBSuqKknV8eFmjx810ck+JWc6ZbUxjLZmV
	BbhhEqo32Aq70I/8sCV5fNbxmNCXd0mKAnA==
X-Gm-Gg: AZFdTZfXXyc7mEDUHDOVZMkEYU5Fw7jjaK0AdxLFlMMOo5iRPYT58+mFBVCnugPY0BD
	odWRkOjpD5I07EBCHA5hB711OWJdD8AHkNG59FK0O/cJJ4NlvuO0gHBh8WqTzYnskdjSA/fc5wx
	buTJiAj31And89WanW1BdOFu2XHm/1ez4qtTO2PeNZwX/MTkypuLj9bQcKuPifHvMt13tPdwIAG
	Q4YD42Rr0xRxn47vlCiliSpTsI6zTla3DSEfmPJbdxrHtLbkU7pWvakQitLJKrJJ5JKzpt4Oy+C
	M+tzpi9Ss2s17UGySCiCvdJVKZDwlaT26D7USILzJFC1/a69OjEaBObVOO+zWo7Sb4n/2q3ACdq
	oNWuoT31Jj+EjUDcqQAYWLgUtq0yLec1PaZFOr9sxCyI8Huq+EFgmQKvm0yiMl7AenbJ9z3KxJP
	mCc8gVisKaZ0mwqQ==
X-Received: by 2002:a53:be51:0:b0:679:c6ba:920f with SMTP id
 956f58d0204a3-680a59ffad8mr709405d50.18.1797432058224; Wed, 16 Dec 2026
 06:40:58 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121538-fantastic-secluding-0082@gregkh> <20261216143105.3618921-1-amaan.cheval@gmail.com>
In-Reply-To: <20261216143105.3618921-1-amaan.cheval@gmail.com>
From: Amaan Cheval <amaan.cheval@gmail.com>
Date: Wed, 16 Dec 2026 20:10:46 +0530
X-Gm-Features: Aa3M54ry4luW7VlH7Uk-JtKZQiLVI7RtBzYlPiszz5pg3BnLEqCkxzQCC-zHN4w
Message-ID: <CAG+wEg3-=g-GhaSpfV4ER2Unm=_Q0TYVyD1aisyit1b03Omy-w@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] gve: do not verify the XDP configuration on
 program or pool removal
To: stable@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Oops, I just noticed Sasha's backports, sorry about the repost.
Thank you, everyone :)

On Wed, Dec 16, 2026 at 8:01=E2=80=AFPM Amaan Cheval <amaan.cheval@gmail.co=
m> wrote:
>
> commit e6df06398b2c6f5ceff6c825bcf3b79794575af7 upstream.
>
> gve_xdp() runs gve_verify_xdp_configuration() before it looks at the
> command, so the check also applies when a program is removed or an
> AF_XDP zero-copy pool is disabled. gve has no ndo_change_mtu, so the
> MTU can be raised past the XDP limit while a program is attached. From
> then on every removal fails with -EOPNOTSUPP.
>
> The core does not expect a removal to fail. With a netlink attach the
> program cannot be removed until the MTU is lowered again:
>
>   # ethtool -L eth0 rx 1 tx 1
>   # ip link set dev eth0 mtu 1460
>   # ip link set dev eth0 xdp obj xdp_pass.o sec xdp
>   # ip link set dev eth0 mtu 4000
>   # ip link set dev eth0 xdp off
>   Error: gve: XDP is not supported for mtu 4000.
>
> With a bpf_link the release path ignores the error. The core warns and
> drops its reference while the driver keeps running the program:
>
>   WARNING: net/core/dev.c:10824 at bpf_xdp_link_release+0x194/0x1a0, CPU#=
0: xdp-hold/1293
>
> After that no program is listed on the device, but the driver still
> runs it on received packets and it stays loaded.
>
> Only run the check when a program is installed or a pool is enabled.
> Installing at an unsupported MTU is still refused.
>
> Reproduced on gVNIC in GQI-QPL mode (GCE n2-standard-4) on net at
> commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4
> segments on IPv6 listeners") with reproduce.sh at the Link below, on an
> unmodified kernel and without error injection; the output above is from
> that kernel. The script runs the equivalent of the commands above with
> its own XDP program, and the bpf_link case with a small loader. On the
> patched kernel both removals succeed, there is no warning, the program
> stops processing packets, and a new attach at MTU 4000 is still refused.
> gve_xdp() and the check are shared by the two queue formats that support
> XDP. On DQO-RDA (c3-standard-4, HW-GRO off, 2K RX buffers) the
> unmodified kernel fails in the same way and the patched kernel does not.
> Unloading gve there with the program attached at MTU 4000 hits the
> WARN_ON() in dev_xdp_uninstall() on the unmodified kernel and gives no
> warning on the patched kernel.
>
> drivers/net/queues.py passes on the patched kernel; drivers/net/xdp.py
> was not run, it needs a second host.
>
> The AF_XDP pool disable path was tested on a second n2-standard-4 VM
> (GQI-QPL, network MTU 3000), because gve only enables a zero-copy
> pool when one UMEM frame holds the device's maximum MTU. A zero-copy
> socket was bound at MTU 1460 with no program attached, the MTU raised
> to 3000 and the socket closed. The unmodified kernel logs:
>
>   Failed to disable zero-copy!
>   WARNING: net/xdp/xsk_buff_pool.c:160 at xp_disable_drv_zc+0xa7/0xd0, CP=
U#3: kworker/3:1/64
>
> After the warning the core frees the pool anyway, while gve still has
> it DMA-mapped and, if a program is attached, its queues still point at
> it. That last case was found by reading the code and not reproduced.
>
> On the patched kernel the pool is disabled and there is no warning.
> The same warning appears at an unchanged MTU when the queue counts are
> raised while the pool is bound, which gve allows when no program is
> attached; on the patched kernel it does not.
>
> This bug was found and fixed with the help of an AI coding assistant
> over an interactive session; it read the driver and the XDP core, and
> ran the tests above.
>
> Link: https://github.com/AmaanC/sticky-xdp
> Fixes: 75eaae158b1b ("gve: Add XDP DROP and TX support for GQI-QPL format=
")
> Fixes: fd8e40321a12 ("gve: Add AF_XDP zero-copy support for GQI-QPL forma=
t")
> Cc: stable@vger.kernel.org
> Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
> Link: https://patch.msgid.link/20261204062857.730993-2-amaan.cheval@gmail=
.com
> Signed-off-by: Willem de Bruijn <willemb@google.com>
> [ Amaan: Backport to 6.12.y: this tree does not have
>   commit 091a3b6ff2b9 ("gve: Use extack to log xdp config verification
>   errors"), so the check is still verify_xdp_configuration(dev) and takes
>   no extack. The two added calls use that. ]
> Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
> ---
>  drivers/net/ethernet/google/gve/gve_main.c | 22 ++++++++++++++++------
>  1 file changed, 16 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/eth=
ernet/google/gve/gve_main.c
> index 892bed5000a29..defa5942200f0 100644
> --- a/drivers/net/ethernet/google/gve/gve_main.c
> +++ b/drivers/net/ethernet/google/gve/gve_main.c
> @@ -1833,17 +1833,27 @@ static int gve_xdp(struct net_device *dev, struct=
 netdev_bpf *xdp)
>         struct gve_priv *priv =3D netdev_priv(dev);
>         int err;
>
> -       err =3D verify_xdp_configuration(dev);
> -       if (err)
> -               return err;
>         switch (xdp->command) {
>         case XDP_SETUP_PROG:
> +               /* Removing a program must not depend on the configuratio=
n
> +                * still being valid for XDP: the core does not expect an
> +                * uninstall to fail.
> +                */
> +               if (xdp->prog) {
> +                       err =3D verify_xdp_configuration(dev);
> +                       if (err)
> +                               return err;
> +               }
>                 return gve_set_xdp(priv, xdp->prog, xdp->extack);
>         case XDP_SETUP_XSK_POOL:
> -               if (xdp->xsk.pool)
> -                       return gve_xsk_pool_enable(dev, xdp->xsk.pool, xd=
p->xsk.queue_id);
> -               else
> +               if (!xdp->xsk.pool)
>                         return gve_xsk_pool_disable(dev, xdp->xsk.queue_i=
d);
> +
> +               err =3D verify_xdp_configuration(dev);
> +               if (err)
> +                       return err;
> +               return gve_xsk_pool_enable(dev, xdp->xsk.pool,
> +                                          xdp->xsk.queue_id);
>         default:
>                 return -EINVAL;
>         }
> --
> 2.47.3
>
