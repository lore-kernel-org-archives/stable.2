Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797051408;
	b=hzQuUkiDPlxkUOtKPICz/OHnuDdi182Z6cGcVZLnkM7zKNii+Xua3ItdZHupUoqcWeSx
	 8J/XG7ZlkRUhMNI9V2a2A2NCzetw6RZtpziKlJ+COsgQ1xotyLiVJ7dqzuLMALEXC6Hl3
	 Yco4mAcQCMfmndao7TMmnhQJQXH0STDKPj16ze31odq4DOvSKmjB1yPBUH6nAZtCnm6jc
	 43suY0WNJELx6fxf6gSPYAgyKBBUQVFqUne8YyG1bRA5ZnnXmFHMbHTqf8Kros4Xay0zl
	 Fx8n+Uo4VQ7ab3CbkPAC8mSoEphgfZ4BFpko1c1pKW9taYKWx6Q0la3JZNZ/+OMqzqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
	b=gaQ1j0aGiGz1rn6qTMVY07XIx1n8lomfDgQXwhSjgqZj+WtD1Nta8MMHKKCYRoYeidJA
	 vWUaPjyMaXpYn3Y1EYN9KiiVy/bvgqFAV2n2YPb9POY2GOrY/cMqQdIYl5mdoFFkUIk16
	 ZLSPm7xpJ8RKYvfYSAd81TPr9XG4ou0dVxxMR6fhCjzdmLfJacI2SESsApwpa5F4IIv2M
	 QVyWynXYUfEoS86T2RT1/PF/+NoG1ALe19eyAgV4RZSYcge1rib7r7T3mYJCmVaGx57HA
	 EtaefiL8kZGhHGAnQVvGCDlWWpL3d9sC0de1rhJRblMtC2PGOEEk4fx5uOkVLasteVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCGtcQhw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE7B606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 04:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE7B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCGtcQhw
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so2352504a12.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 20:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797051407; cv=none;
        d=google.com; s=arc-20260327;
        b=MI1UM94yU7QoG5peE19wa3asoOtCJoikBLi6qS+IXt68AuYj1rcot763Y9kluP0hP8
         iLUVXlQEvm6Pr6UKYZ13a3zGUdVteIfXVQSvx/3aUlkTshwR23JMBnXffLl2TuBzb6Uu
         y7+M+E1QYBkJmY71aYavbtLPMfpnottswni7RevcksFXcBFyVJwAaz0ILkf2k2i3y3S5
         HuKsngXh+vWNgapWkDBqrvTsZXUeqfjJpfP/bNwVAirL0CG98j9pFiIbairt1WA3VFCi
         d5jrjNwBwPnansUwIgDjDcpjgTIDf7XzRS4akFd2Rnezy6oVGDcAl0b8EOLEWZtNHCdY
         98zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        fh=iyffVV8TCsKn74hllDFowfmQ0RTVkCwaF0r1r4zHGpY=;
        b=UlRPZgU4l54kb3UzmNPAXO+q0QRWS2lvW4HSyK965c5Yj90Yc6I6tgOuXf7jxpXdtg
         FTYajbdl8WqAbmmN6B+ao1830I9xn78DaqzxuW/tyX31a6hvwlJ2fjT6rfkBFsTNqTfS
         ZP3s96LiHfx7keN30z81a3qResFRZmZ38jjry6ZD3eeB/zRCPEvzOkPl4Z6uFcRt/AOr
         rlWWwCOJvyo7ksfzsD3DsbgIHPvHGYs0AotnkoPPow+QsIKm6Eu4Piv1OIy+o3/tWSHb
         WR/nry5Tlv6S2XFrZw0gmM9JX+e7UPV3a7j1Uoz3dQ+vVPI/AVUBqrn5QLsW7qjfv1pH
         vWQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051407; x=1797656207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        b=JCGtcQhwI2TulPSbadWFEW0yxcC1lrdQ5DvYKJTZLIy5rqloS6kD2Xlqb1+KzKoU/d
         kyH4IxegYArjoWVb44/iQVL+H5mQC76h31GGe1RKagtbvtwNAnFBZSPDuwlCB4E2m7LB
         qHaGv77S4/CseEr5AmwJMOQY0hPtyY5mDqvuj+vEJa/f9VQivJQ44673p7vH4Y024sOD
         AP4cHIlZvDvzrvFygb2e8dMTh9gbFwT9BsYOSpIFIEzOF5wODZSWLWRTGH67THmG9afJ
         TFy49eQH6sQOPXz5oGaUjZTGLxdt/MPiB7v4XWvTfAvCzBPin+04jgoMLXDLGvoqoNTt
         8NzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051407; x=1797656207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        b=2XRfraD2ZW4Gp8ow9QdZFKCJ56bu+ReKSniN2Aw5nbZEW2eYRcZp7fMUN1zpNvu48+
         f5LJkT8MSbv99ISR7w413vbWtCW7dMS/+jU1DqwJuVaCuQRdtMB9HBIY14VyjLzYJGXW
         c1W4hOaFpvCSgaY3Ay17qjsineAL6i1TkFOCJta9OUcISWy5gx8tEpiPbD94ITMJ1dTr
         8EOj6VPGvZdEZOjpS2fo3wWCigLlcZP2LrCB6aF6ivBxEoh/GgNQiOETU55W/8DWbAuC
         QBLE1GMYuzXvZ1rDFXAYikQo1QR4l/Qq+02EcuiePqj6b8JlOj/RJrXCqN1aph4fcDhJ
         85Qg==
X-Forwarded-Encrypted: i=1; AL+hErHPT7bch7bdtyn0N7Xw+u7rLXcEyhAS+efTMt042TRaSD5JlkW7LceJ+fuTe8NH9dpDsP42Wac=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP6L8yDTXmCSsDVg31OZpycAduF2hDhCwHCh7QfhSKElgYv4cK
	cwxBFUNezQr3nQ9oTNiD0k2y8G/zJbqEHWnBUPK16Zy1iVOc/EkMHUPI5wMMxg7SyvnSSWVQ2fE
	wVmmK/069OlD8EMCk4tVuRkDkIQ+YRjI=
X-Gm-Gg: AZFdTZeMswmkQ3LpeaAnV0Bk5n7WmEk65Bu1u5Xx50ndRMlmAxiAhqoIr4S+VzMkViM
	5W09evox9+3f1TZfDV0vEGJgrvSO2wpzObVJ2wFlH+DTS1wZO8qgJleWK7mNVtRlZm75PWg8F2o
	P9hzp+eNrCzo+aO4Zrt8khC2hkQmRUz8TH6kRdzExZN0LmcLM0NCoxNq7bsgVsuQBfqNz/NZqJ+
	f6iLgpUL869KX1eRxiH7cTfny+lhoHGmwXAbq4UBEKr0KQv9OSKdzm9ONDhiP+1xfEF9nGOD7f0
	sERNp2spGS4aJJJPCXgyCCyLaevOQwV2eL7/pg4JT1BKkH3d4dSERRtYG11FSthmG+qtUpxU7Vx
	L/63dVCsyeNur1Z+ACSM0jOEEHc63g2XdZCDggCdPvcwN3g4UKDACI2xh3jUxIk1WBG8b+nF9fy
	wc1G8967UMdz8MjuVLsOJIbK/Ox1P2AzlurfG68P0Rx2ttKtwfdYlUcWKHhze8xGq0QR3Vtb8iC
	Qs8Qj5aPHVKG5hOj5UydH4QjaKl3fN2MLIonoKLEzZk9mbd3gR41mH31OP8HSHBsxKuu3+JVBXi
	9Dfb/ueA063UFCDbY7n+efpuzhF++3U=
X-Received: by 2002:a05:6402:4388:b0:6bc:5f9e:cf15 with SMTP id
 4fb4d7f45d1cf-6c16c7bced2mr2438238a12.32.1797051406589; Fri, 11 Dec 2026
 20:56:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
From: Rosen Penev <rosenp@gmail.com>
Date: Fri, 11 Dec 2026 20:56:35 -0800
X-Gm-Features: Aa3M54r6GDujDcDHBqe_VqUnSgwIbgzaKjFBpraGa4z1q3K--uLBLyj4kAzqcWI
Message-ID: <CAKxU2N8=etzj7qH1BpfvFTj3R7Ee+mPMMB0d+X3eVVLqxreVkQ@mail.gmail.com>
Subject: Re: [PATCH net] net: ucc_geth: init priv fields before register_netdev
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	stable@vger.kernel.org, kees@kernel.org, maxime.chevallier@bootlin.com, 
	horms@kernel.org, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:18=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.c=
n> wrote:
>
> ucc_geth_probe() publishes the netdevice with devm_register_netdev(),
> which releases RTNL before returning, and only afterwards assigns
> ugeth->ug_info, ugeth->dev, ugeth->ndev and ugeth->node.  ugeth comes
> from devm_alloc_etherdev(), whose private area is zero-initialized, so
> between the registration and the assignments ugeth->ug_info is NULL
> while the device is globally visible and usable by name.
>
> During that window an ethtool rings read (ETHTOOL_GRINGPARAM over
> SIOCETHTOOL, or ETHTOOL_MSG_RINGS_GET over netlink; neither requires
> CAP_NET_ADMIN) reaches uec_get_ringparam(), which dereferences
> ug_info->bdRingLenRx[0] with ug_info =3D=3D NULL:
>
>   BUG: KASAN: null-ptr-deref in uec_get_ringparam+0x72/0xe0 [ucc_geth_dri=
ver]
>   Read of size 2 at addr 00000000000001a8 by task trigger/77
>   CPU: 1 UID: 0 PID: 77 Comm: trigger
>   Call Trace:
>    <TASK>
>    kasan_report+0x96/0xd0
>    uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
>    dev_ethtool_locked+0x735/0x3a30
>    dev_ethtool+0x5c6/0x710
>    dev_ioctl+0x1a5/0x7a0
>    sock_do_ioctl+0x147/0x190
>    sock_ioctl+0x2f6/0x410
>    __x64_sys_ioctl+0xc6/0x110
>    do_syscall_64+0x116/0x5f0
>   </TASK>
>
> The crash happens while the trigger holds RTNL, so networking
> configuration also hangs afterwards.  The ndo_open path cannot reach
> the uninitialized fields before the MAC is written, because
> eth_validate_addr() rejects the all-zero address; after
> of_get_ethdev_address() writes the MAC only a few instructions remain
> before the assignments.
>
> Fix this by moving the four assignments before devm_register_netdev().
> All right-hand sides (ug_info, device, dev, np) are already available
> at that point, and no failure or remove path depends on the fields
> staying NULL until after registration.
>
> Found by a static analysis of probe() ordering in network drivers.
>
> Fixes: ce973b141dfa ("[PATCH] Freescale QE UCC gigabit ethernet driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Reviewed-by: Rosen Penev <rosenp@gmail.com>
> ---
> Tested on the shared x86 forensic kernel (Linux v7.3, KASAN + LOCKDEP).  =
The
> window is only a few instructions wide, so a kprobe module (included with=
 the
> private reproducer) delays the return of register_netdev() by 1500 ms to
> widen it, and the device is a synthetic platform_device whose OF node mat=
ches
> the driver, built out-of-tree with a compat shim for the PPC big-endian
> accessors; the driver sources were byte-identical copies of v7.3
> (ucc_geth.c 4a56c99477e4..., ucc_geth_ethtool.c c69d4aa1aa83...,
> ucc_geth.h 5fe120ab851d..., each identical to master b83b037f934e).  Befo=
re
> the patch, 3 out of 3 runs hit "BUG: KASAN: null-ptr-deref in
> uec_get_ringparam [ucc_geth_driver]"; after the patch, the same trigger
> produced no crash over 10000 ETHTOOL_GRINGPARAM rounds in the same widene=
d
> window.  A further unpatched run in which the trigger dropped to uid/gid
> 65534 immediately before the ioctl hit the same report, with UID: 65534
> in the KASAN header (the ioctl itself needs no CAP_NET_ADMIN).
> Also builds clean on PPC32 (v7.3, four builds, no new warnings).
> On current master the patch was verified with git am and checkpatch only.
>
> A reproducer for this issue can be provided privately on request.
>  drivers/net/ethernet/freescale/ucc_geth.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/net/ethernet/freescale/ucc_geth.c b/drivers/net/ethe=
rnet/freescale/ucc_geth.c
> index 7af4b5e3f38e..0e4427b30c95 100644
> --- a/drivers/net/ethernet/freescale/ucc_geth.c
> +++ b/drivers/net/ethernet/freescale/ucc_geth.c
> @@ -3580,6 +3580,11 @@ static int ucc_geth_probe(struct platform_device* =
ofdev)
>
>         ugeth->phylink =3D phylink;
>
> +       ugeth->ug_info =3D ug_info;
> +       ugeth->dev =3D device;
> +       ugeth->ndev =3D dev;
> +       ugeth->node =3D np;
> +
>         err =3D devm_register_netdev(&ofdev->dev, dev);
>         if (err) {
>                 if (netif_msg_probe(ugeth))
> @@ -3592,11 +3597,6 @@ static int ucc_geth_probe(struct platform_device* =
ofdev)
>         if (err =3D=3D -EPROBE_DEFER)
>                 goto err_destroy_phylink;
>
> -       ugeth->ug_info =3D ug_info;
> -       ugeth->dev =3D device;
> -       ugeth->ndev =3D dev;
> -       ugeth->node =3D np;
> -
>         return 0;
>
>  err_destroy_phylink:
> --
> 2.43.0
>
