Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796071630;
	b=P3hutvcnMGY50ge10Rpd1GGf1oC+dx5IdjeNZ9eF4x13lrARbtT3pvDf4jW4gZYEJqA8
	 4axD0unYYa7o/z0WiO7kr/A4y2F3KLEpH84ivNjMo6G+DSQBRXmxgR1RyiNYDyFp7r0jZ
	 BJgM3w4ZUC/81CfXXKyK1wpTKhNrNdel7gDacOkVKxJrp8HCSmDwa5Own8fDGQng8dOK5
	 8DM2gVsO2p08DRBslYuWbOWz1RVE7lUStUVITXzSyDiT5MPOeBoDFGNIt4tHbRzQgk8AN
	 zQcfBxhEFo74oK8yJm8kY0jgcTq5Jm+AHmsdrLbCkg0yO3CDBZaPYTXdagKnEt5rCow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
	b=Q1IFG6p23EhCBxaVuagKzPOnzEmUeKgPItyc2lplQyG64t71gcu8fMQQ4eRtOjStAM3K
	 i32B+eNd/zSSrgJYnNwSe26DeV4xw2uauX47JwQq4uvD6LNHShMTfalV3BVo3ZXkoY49D
	 rysTiB15SlsZT/igKsvOIRcx+01T44TFd3cQcqYizOpabaIptqERdaRgYtTu+HODhgoPm
	 JSuKRH/0i2VdGa/TKHZFDPzsyEEd4wOzOuz6mGkVuiw21jTu7SfNm+abuCRHpzO6Szt9U
	 icK/BaA/xHHGqj/+9t2agy40wWJMUzLAF083wxBjDQx3kugLoNdRJ1r8aCpDU6GSupg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nccV8tjt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B74606A336
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 20:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B74606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nccV8tjt
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1708002b3a.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:47:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796071629; cv=none;
        d=google.com; s=arc-20260327;
        b=CvXPn150CopVhkfjYhts5lkJOmf1fVQP+e5tdTa9CzZoJQVUufmBgdeTGcXsgUgtWo
         n855zPVeuY3/2c+YZ4AdKqDkFpsFsFCO3KKHfFbz2hTWuy/k6S7gGWfusiFLQhvN3nJ2
         HuANb0n2eFS5n+c7gEtyT9/5HlF7SgMC1mMwLINxH/4IXi95YSgh9KFLUjivtr1YAIde
         06/QMZlZPbPEHe145QHvQN9lNKkDJENvywzAmvHrOMj0DVc2JNmfJPzmbS4ocgYbb0jh
         vZB0XNcoIzb2p6DsFTZ7pe3FJm7C+/tcTYOfBQH25xRCUseEoXDrOoiUUS68SQ21+Ein
         +cGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
        fh=aGGTrcYv+x2ywookFIOnE8Zb1pX4FQkpdL+jW5W617w=;
        b=B86tTPQexFJQij3Q3Ri4nqsxBERxSpkGq9sJvesOIp8+bfYXm9OkVnbgGVAO5pajRO
         ZlFN3OsrPP8w7bwHcUC2perg7dF1wIs6/Q2m+NHECNtAIalYWHPDf1cmhCbuRHV5xrHd
         lEshvKIbk7O6XqBO3Zu8NqnSkib4hW1RgnxG9bjTSUz8XIj5xPddFTfxut4gGE176BHY
         W/7HBQvQrLR3xM6HLOp0OW3hz2OO8RfUOTpN7wv9NwJj0Ohd9KQSfPU80fOz0xTbWOeS
         fw9NogOb8J1yxRoHotXtbDASsf0gFiQ4RjhykpzC3Pt6gBEi8HP0Lk1YHFSIjnqSemCr
         kLbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796071629; x=1796676429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
        b=nccV8tjtGmt+p7+8cEy1SnoFYp+kQdq1AoPivACIPYchM5Y/nrcE5rMpsODivQSxed
         Kv/UJBL1TOGVQ65cVOnduT4vpnTHOl0v46dEep6Pi9NldcSL0xuStXT3nBQexAuxdyPr
         /l1+P2fWv5P82Bx10asYOXOC8mEX/sR3Q5P3fbPxYwLWgzWZi/28rV4eqp6hd7ZEbGtN
         wbmUvmnGoa7Yad+fFqI/OhQTlFO6HR7xGsbz7a2cbQOZyuxh96HeGrfvhh/QjLDTnTsA
         t+mA1+l4EHN91wnDfvlDQT7AtG8RQn7hRfkWzizqzqzrjhTaKXlz5KEQDN0eoH355M4t
         MHEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071629; x=1796676429;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
        b=xD6KNMQ7rIOFA2WBW1CPIHzuSXGBqmQhEUqyGVJc5Qg9zy0mGRYr+QheOyoJTNjxXJ
         Y9QJ5zKLXP0trOV+W5TyPlEGnqu5FBEt9otTCDVaVHkA/k1xNV1OHnpLxGoN9hJ1xDIp
         7ea3waplpNBtRWYFzijBNUPvoY706T/v3lJ0UAKB2hOQO4PR4oW4OfP/OU4NQY2t9T1v
         DovKdU7klZUKoa7F3sWuv6Wy2/bj6tM3NpvQP5iDFQdxKWVYbWrxS2+6BR2i7aPIzj+C
         mw2B1uyokYMLQi4CJDn5/GRZ5Du+mztrUSmeStc5k2w8TM1ISsPrBRJ7RYi5HXlpjLuE
         Hx3Q==
X-Forwarded-Encrypted: i=1; AL+hErH7tfwf71WqmLBQ/Sr8gX3fxvKcRhEYE9qq2eAr2AlLbB3nzQh4+29fUyKSCPfmg18HQDr2is4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zrNIjz++RdI6SlyDHBf6Np+Zaoq35XdOIav7gHFx5m9RpvDWG
	LD6m/KD48VhKdYH//UVqMb/DTxML/V16IiGayjLFVD4TsFnMUIMLggiNAP1SsDuL/lQJ9OPpCOo
	9DY+9TI8jclOvSIfLAGKnjortikbWf9styEAcUV6H
X-Gm-Gg: AZFdTZdxX191QXeiJeb2JYnEEJm9A6o9vsavc3j3vOiZZQdyke2cGWfggqOAB5qd2pn
	zzbfQQRLVuqT4NN8anst+dhBCIi5tSZ++wKQ/i2sdhcuBxzwPx/gvTjQrdGnU0rlF9vgfGfJEql
	OXWJp51A1T5aVswhz98ua4u+Ap53Nzo9jefu+Szb9MjnzAiv3FDyLeo55HliYoGi4WnNzr+Q1Lk
	T9r1QO2rpU/MjTbtNGjo8jx9vKX5Sj7OY03iEtQpLWF3Ws93UwbDLF6nhnJoTUFHCXADpKTtAZ1
	IbVSGyNeaTkZqJV0blHG/+jtNjZxIew9g692Dba9pdnl+J/FMOY/+/1l/g9NEeQ6ixM/JSkz2mP
	i9zQDak1pg7cTjyqfQ82pnTRPVtsl1rLX/+D8FNx4PXVPhDGunXSvIKqnr18cUw83w8Fo
X-Received: by 2002:a05:6a21:48f:b0:3fd:16e3:5868 with SMTP id
 adf61e73a8af0-4014db57f2emr35867948637.31.1796071629263; Mon, 30 Nov 2026
 12:47:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130204412.632027-1-xmei5@asu.edu>
In-Reply-To: <20261130204412.632027-1-xmei5@asu.edu>
From: Xiang Mei <xmei5@asu.edu>
Date: Mon, 30 Nov 2026 13:46:58 -0700
X-Gm-Features: Aa3M54q3MFF_I-8zdmIivhYohXxNuVcDE_Tox4eTQLUR-ipeLvjyeDqQB9xgumw
Message-ID: <CAPpSM+RR2CobHuRXuXhE4ozF780jB45RTU2bXoE2jeiCmeEucA@mail.gmail.com>
Subject: Re: [PATCH net v2] vrf: pull the full IPv4 header on xmit
To: David Ahern <dsahern@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, nicolas.dichtel@6wind.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, co+bfd69dd4e073f1e9@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

CC: Nicolas

Thanks for your review at
https://lore.kernel.org/netdev/32381389-f6ae-4a1e-b3ed-bcc445430a5a@6wind.c=
om/
V2 is attached to this thread with your suggestions.

Xiang

On Mon, Nov 30, 2026 at 1:44=E2=80=AFPM Xiang Mei <xmei5@asu.edu> wrote:
>
> A frame sent on a VRF device with AF_PACKET carries an IPv4 header
> written by the user.  vrf_process_v4_outbound() makes sure the first 20
> bytes are there, but never checks that the packet is as long as the
> header says it is (ihl * 4).
>
> With a transport-mode ESP SA, xfrm4_transport_output() strips ihl * 4
> bytes from the front of the packet.  If the packet is shorter than that,
> skb->len wraps around to ~4G and ESP walks off the end of the
> scatterlist.  An unprivileged user can do this inside a user + net
> namespace:
>
>   Oops: general protection fault, probably for non-canonical address ...
>   KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
>   RIP: 0010:scatterwalk_ffwd (crypto/scatterwalk.c:191)
>   Call Trace:
>    crypto_authenc_encrypt (crypto/authenc.c:201)
>    crypto_aead_encrypt (crypto/aead.c:91)
>    esp_output_tail (net/ipv4/esp4.c:600)
>    esp_output (net/ipv4/esp4.c:675)
>    xfrm_output_resume (net/xfrm/xfrm_output.c:562 net/xfrm/xfrm_output.c:=
597)
>    xfrm_output (net/xfrm/xfrm_output.c:656 net/xfrm/xfrm_output.c:837)
>    __xfrm4_output (net/ipv4/xfrm4_output.c:28)
>    xfrm4_output (./include/linux/netfilter.h:314 net/ipv4/xfrm4_output.c:=
33)
>    vrf_ip_local_out (./include/net/dst.h:471 drivers/net/vrf.c:485)
>    vrf_xmit (drivers/net/vrf.c:537 ... drivers/net/vrf.c:568)
>    dev_hard_start_xmit (net/core/dev.c:4084)
>    __dev_queue_xmit (net/core/dev.c:5101)
>    packet_xmit (net/packet/af_packet.c:274)
>    packet_sendmsg (net/packet/af_packet.c:3209)
>    __sock_sendmsg (net/socket.c:818)
>    __sys_sendto (net/socket.c:2283)
>    __x64_sys_sendto (net/socket.c:2286)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
>   Kernel panic - not syncing: Fatal exception in interrupt
>
> Drop the frame if ihl < 5 or not all ihl * 4 header bytes are present,
> the same checks ip_rcv_core() does for received packets.
>
> Cc: stable@vger.kernel.org
> Fixes: 193125dbd8eb ("net: Introduce VRF device driver")
> Reported-by: co+bfd69dd4e073f1e9@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>
> ---
>  drivers/net/vrf.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
> index 79d433f49f80..d90b7e8fb158 100644
> --- a/drivers/net/vrf.c
> +++ b/drivers/net/vrf.c
> @@ -499,6 +499,10 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk=
_buff *skb,
>         if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
>                 goto err;
>
> +       if (ip_hdr(skb)->ihl < 5 ||
> +           !pskb_may_pull(skb, ETH_HLEN + ip_hdr(skb)->ihl * 4))
> +               goto err;
> +
>         ip4h =3D ip_hdr(skb);
>
>         memset(&fl4, 0, sizeof(fl4));
> --
> 2.43.0
>
