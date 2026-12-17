Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524033;
	b=3Cfl5yThMtJDylmNY4YoB7KQMTLtc9vZiDtvS4HkESzqwY2NLkZqKKS1WxIv058Cvqyl
	 VyuojPClwwoRG6Uw4rqJ95bO6nXNQaGB+S6TW2QIruUk2TmLePdGMj/cUCXsiSUZ1LB4w
	 geCr+AIVz2HJbG+nI/Es100k3xnBSl2XUx5sKjIKNE44OD7JjtIF7KnVxJL72AuU283nW
	 Wnju0TGzIUUsweKqxIn6ePAWRzbO+nmLA2sviyT/nN51iobabxQlCJh9lpIVc6dHb2A8X
	 rRhO3bhnZLmafiCwRIaO+kxNlNbVHy5Ahkuuwz0QdyYoK97qHukFdN+bf/p+uB8JsQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
	b=sClVkVl2N/vUIDVGpKLqjIqDhB5jg1DteixAy6jPHl+1gLwxE3z95ZFEdTjz8CsdBztm
	 ShUMgp3oNgah0J97sGmqFOO9pTPbWKsa2dCvkBRXABrWCLmTSDfGE+tnATq2idXpYWBWZ
	 Jm/FRHPe36tfAiInF7ujxDPQGrj3qalaKOCjUt8/+0PDrmaxcxOeOa5Mrl+fIb4xQFeQ0
	 VjnyddgnVqyyziqv1W2LjBrV+bXDe3PScd6KUfvL8l+Mcudu+kwpkBRr3/qIMj0gbXAFe
	 MHNCb7mQwSZoTeb3pdqsZt604h9Cr7yzIwKKGdsO45oDVGCUENaCmGJ5Ded1nNgQ/2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b="NfHGI/Rm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD53260A2604
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD53260A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=NfHGI/Rm
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-451a49abd8aso540313fac.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:13:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524032; cv=none;
        d=google.com; s=arc-20260327;
        b=R+rldkY5VxlqMxHuVb/mOjSUCRFIaV8xbY5KjBO2pKxpNGeVaZSlSEfppmDacsFMfb
         /sqkzg+0a06M1MXGcfQBmAg6uf4FB6Lz+yXszXzFxrqiH7elPzobuV0J1h8VUQaljTgT
         gJYLs1PsDKraV06ISLRiadzrouOv6cophpc6DjZNCAAaL78dlNyD4s1g7jkY8R0yUZbo
         s3kSFL0LhaOn5eoo2RqtR7rMC5rZj5l1hfYEJt3JY2Rx9Tvu2PNFz35pWzciUOJ+yraU
         ulOmQWaqDYz47H1/IP7x6Uu31IxbiYac/sbW8ZbaEmjh3YMkeEbl2YiprK0RU1Tgh+FN
         b/lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        fh=NbrrFtyBWqIQnc/KpLZ0qzQvmha51lccjEkhLf68Fq0=;
        b=eSDS3XN0j3JzdJPiRdrlMebUdP7ePWPT3xgjPYmEMe2s1gvIPbmi/SUCFSsIk/1z2b
         8ee3TuzHeqctG/1ny3t8Otp0BDFPBL5NuxBixkNTIq/CfYIEqSv333SlsDRZVhBWqvKA
         dP8O6/8AGwbj/o4qd1xTo2UUyFvkki3/n4e5LbfhI+n/1pz0sA+7H+2NibN2Xmwv2Gvy
         4kWTOmhezmOCUa9DKX2nCGMhCAtgp92xl4WaBwKE/U69WI3oAasIEh1Vh3fRRTmB4qzj
         6Qn+eDNNZBCQglB6bxrml6z9gKXvND6C5neuOHJnKsAwQCvKEp/KY5Vxcq/pPinULgYI
         3eVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797524032; x=1798128832; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        b=NfHGI/Rmm9998W1fYZBGFzd1MWKv6hrWrX6xPOGGa6rYGTboKCRe8nxM67s7F2EEub
         Q4afEJUGSU/PN4aAcfp1KNlGxIDaRUFhrCi4aL7lpplbXErW5xzaiI6m1e/oke6qSD7k
         XwjwKM2mgEnJfSEF/BgN31XDTpuXhm4Ju6wJjCM2ppZMyK5DuzXcGJHqaUoB/VjGIzKy
         nu7ltqd5X9FXhIqqcc5zTw8ouAl1Akd+9rHURFmyfIDH14H7NBVnlNbboxIO/NhSyH1C
         5KcoG8YborfTtgd6Kxfyu0eV6l898ioZfSezob9yEeYWcQ2vsPDZPjArO7sRlZOhbf91
         xrEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524032; x=1798128832;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        b=KBjkW5aIjzjeXAN7CYg9ytHnQgVcBPUqHjImUnnCvua+6Cp6f7B1tQiX1c7A4cNOX/
         kNdX1SPpnkNRIA8EK3GJKkKF9AOpshr2YulCD5DneoWTXMh/pyOAy/enHjY62xNs1Hln
         6aJaKUywiNIZh3hsIXmmdkGgoov9R+amAAStc7xQe32cFyO7xg445zP7ZwDDVeUpd6rd
         n1cvcZ1qcJLXrDzSHoutnV93zua8CFZDILv6O9T5yl23MZkpM/dq00Z+85gPl8CCQjLm
         Bt4W86BEZmlorhpoz8m7PsFMUJqnjNLMgq625LHsWYoaPXbGtQ1JrMtq5JQ+zDgZzho/
         8ufQ==
X-Forwarded-Encrypted: i=1; AL+hErGmTlxaoQu6sR8NDYAdCRlxGNo4CvKKNxkyWVu5XvdvWw0Ald/oLFiYvvyLwVkIznePAizjDmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVVu4KFQGNLWMJ9vBm0iNxytPhGYj3299fI33lJtebV8mYOa4F
	1Acp4wJ/7TaLBJ2xK9hAjtzlYX1hTga1ET+Y7xiG8qEVOy2NeNRwQL1ncC7NE6tqZ9caPMbNeuP
	BnF14Ent858MFDKCn7w3m9V8fLJimRdb1xj4HHQ7RQQ==
X-Gm-Gg: AZFdTZdT73Xo9x8aGeFwy8YkogNzIMwGNbh3efLtnTxVdx9Gwd8Tcn+RClFtgVD5JyZ
	f7SVuU4n22oeLMzR651x5VjLWylYIvRGPbSXFjyOaFZi4Ete8kb77CrODWmYKTxx92vdm3+LNql
	MCSw9bTA+yYe8kmZR6X+G0jAVrR1+5Me7IExoWjDGpbKcTAWwoAjhJJuJqEC+AMiNUejPbajx2L
	YKd8baI4mGOq/G9KTkk6kBJAtlSId58tFE/RaXLhj4ZsRMqYXvcwrp0Jqxq3U2tPMwM+nXwLWaX
	CuF4E+4Vjv+/m45oU4fpPfz1TkCqQQeiXHpnart5DkMCxq/yXoVQn3pa79BHpxagM9C9g9Z6/Zo
	Pg3SFDq6a23sxlgDd1z5VGo5MHu7/R3xwnEPXiBpwalhRoLDA+NpPD+WFbzNZcX8YY2xXQVVnIF
	PLxnqSDvw4WQdHAChPDsVJFywajswE5AGbW3Q8yT1xKknpMEWoZXRnVI32ULLgkfIogkCAk8yqE
	4A=
X-Received: by 2002:a05:6870:b3e3:b0:4a6:a925:e13 with SMTP id
 586e51a60fabf-50c8c1a8f3emr1864545fac.14.1797524031697; Thu, 17 Dec 2026
 08:13:51 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214171834.68328-1-0xbeac@gmail.com>
In-Reply-To: <20261214171834.68328-1-0xbeac@gmail.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Thu, 17 Dec 2026 16:13:35 +0000
X-Gm-Features: Aa3M54prDSuFJ_EJJ8TEIC7fbU-ssOUt_gCudnnLIVa-wE9iDrJlJWadmrns8OM
Message-ID: <CAPY8ntCxu_O4XfTt8nv6bC3zD8-axsLG8o0uE2MPPaZO63=TrQ@mail.gmail.com>
Subject: Re: [PATCH] media: bcm2835-unicam: Fix refcount underflow and double
 DMA free
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, Dawei Feng <dawei.feng@seu.edu.cn>, 
	bcm-kernel-feedback-list@broadcom.com, linux-media@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yuansheng

On Mon, 14 Dec 2026 at 17:18, Yuansheng Yang <0xbeac@gmail.com> wrote:
>
> unicam_async_complete() does not take a reference on struct unicam_device,
> yet its unregister error path calls unicam_put(unicam) after
> unicam_unregister_nodes(). Dropping the baseline reference acquired in
> unicam_probe() frees unicam prematurely while the async notifier and
> platform device remain active, causing immediate use-after-free accesses
> in async unbind and unicam_remove():
>
>   BUG: KASAN: slab-use-after-free in __v4l2_async_register_subdev
>   Read of size 8
>   Call Trace:
>    __v4l2_async_register_subdev
>    v4l2_async_nf_try_complete

Agreed should "unicam_register_node(unicam, UNICAM_IMAGE_NODE);" fail,
but not if "unicam_register_node(unicam, UNICAM_METADATA_NODE);"
fails, which uses the same "unregister:" label.

Based on a relatively quick reading, the unicam_put should be in the
"if (node->registered)" conditional of unicam_unregister_nodes. That
then balances the unicam_get in unicam_register_node succeeding.

> In addition, both unicam_register_node() on video registration failure and
> unicam_unregister_nodes() call dma_free_coherent() on
> node->dummy_buf_cpu_addr without clearing it to NULL, leading to a second
> free when unicam_unregister_nodes() or unicam_remove() runs:
>
>   DMA-API: device driver tries to free DMA memory it has not allocated
>   Call Trace:
>    check_unmap
>    debug_dma_free_coherent
>    unicam_unregister_nodes
>    unicam_async_complete

Separate patch please.

> Remove the unbalanced unicam_put(unicam) from unicam_async_complete() and
> reset node->dummy_buf_cpu_addr to NULL whenever it is freed.

There's no need to describe the patch changes seeing as they are
inherently linked with the commit text.

> An earlier unmerged patch addressed only the dummy buffer double-free;
> this patch retains that fix and also removes the extra unicam_put() on
> the unicam_async_complete() error path.

This is irrelevant for the commit text. Drop, or put after the ---.

Thanks
  Dave

> Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
> Link: https://lore.kernel.org/all/20260515152529.1007540-1-dawei.feng@seu.edu.cn/
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> ---
> Notes:
>   Compile-tested with `make W=1 drivers/media/platform/broadcom/bcm2835-unicam.o`
>   (0 warnings). Reproduced the DMA-API double free and KASAN UAF in
>   QEMU/KASAN using a DT overlay and kprobe failure on unicam-embedded,
>   and verified 10/10 iterations pass cleanly with this fix.
>  drivers/media/platform/broadcom/bcm2835-unicam.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
> index e7c708cdd7f..2832fce0ff5 100644
> --- a/drivers/media/platform/broadcom/bcm2835-unicam.c
> +++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
> @@ -2362,6 +2362,7 @@ static int unicam_register_node(struct unicam_device *unicam,
>         dma_free_coherent(unicam->dev, node->dummy_buf.size,
>                           node->dummy_buf_cpu_addr,
>                           node->dummy_buf.dma_addr);
> +       node->dummy_buf_cpu_addr = NULL;
>  err_entity_cleanup:
>         media_entity_cleanup(&vdev->entity);
>  err_unicam_put:
> @@ -2381,10 +2382,12 @@ static void unicam_unregister_nodes(struct unicam_device *unicam)
>                         node->registered = false;
>                 }
>
> -               if (node->dummy_buf_cpu_addr)
> +               if (node->dummy_buf_cpu_addr) {
>                         dma_free_coherent(unicam->dev, node->dummy_buf.size,
>                                           node->dummy_buf_cpu_addr,
>                                           node->dummy_buf.dma_addr);
> +                       node->dummy_buf_cpu_addr = NULL;
> +               }
>         }
>  }
>
> @@ -2510,7 +2513,6 @@ static int unicam_async_complete(struct v4l2_async_notifier *notifier)
>
>  unregister:
>         unicam_unregister_nodes(unicam);
> -       unicam_put(unicam);
>
>         return ret;
>  }
> --
> 2.53.0
>
