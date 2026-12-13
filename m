Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797138856;
	b=XvL1M8s13YvY7DTDD0sWTTxnwOwAU8vJjyPu9trE//aLGdvKVoDx/CvFXmHOCkDM2HOB
	 r76Y4A1kMgaLeqZRKJdB7cepPR1AlNzJpWpdfHLbm/s6xirPATNbCSoAwWpCYsJr7ZtOi
	 4367EWgbhuPrWnP+nNUsaBHfm0zDk0s0ZUIJ2DvdscUN9l1A+UyDYB1cZjAab8/aUwUY5
	 yJXLToDNluwhpaIAUBmu4IFY3xKoIK8b6O9W8MnlUZkAf1dvJCbWiALO2HHXl/ETN1ib1
	 xZJnfQfCw6wiLKaSH9hMDmCpRfXgNdT3KEOnywPKPztdWAunu/qfnnNjcTQLbNKt7Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
	b=HooIE0U2VzfUPmDwFdsZE+BGMJYT+JYmVVwNIZiCpnIWZ4GfpMU4HeTZwp8jL3yaRkNa
	 amksWmWph8B/kcIL0rnqXxPEbjFXMCsjvjzppmAS2DLFqX42DtIdUIP6+aLKY5CHNQRMP
	 S1uw8d4woKMKASDUO59loUYWsWizWcss82EBkp/aVsnvyCDKsRUbuRb+q2AvUJ7/M/r5e
	 RWQ1DK8f4l39XCl3V8IdNWC8Mw/GUJeHrLYeFgEB1e/Wshlp4VbssSXEwFfbUMNcE8WDk
	 OAraOlYrmffNEn3Nlxljbly8EB8CXoRk8M01303jehRySYmuFOd6QCnFGeuRjdQp/4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMw6zuwl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B76E606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 05:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B76E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMw6zuwl
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso2810088a12.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 21:14:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797138853; cv=none;
        d=google.com; s=arc-20260327;
        b=fdJFND3OXi0Nw0a2dQPD23WzrmuTL1HXbo+w0M0BNgvR4DdEFaGS7DFDsfYiw2bU+q
         +8CWsSmAEhbX3zGjE/X9b9DZeohBPijVUczMmRfOvkcZcFo4Xut5pKcCPeGDcjAIFoEv
         xnFt6mgpXYiInAD8RWA4atCvfxljjpKVTqPmG3uacVeI9Xj6EM3t509hUA3MqqRZzU7g
         Ne2xZxTO+eZHFcA8P4ICOI3XujCfbf3rFWJT8KftTd4F8vB5hQdVx7KbkPd0+VjItuzx
         rFtXZ3dJTHIgdU55aN5SQPyvVgtiD68A0zgzQjimvz52HEDKdMHpy6bMJBam10KW/n/9
         iLcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
        fh=JqwV/RdwivdFGtLnH4BUetIEaW5utgjb3tTzsJbVdwQ=;
        b=i9IqCUqyaY5UpkpVT4uYzFsAUE9TqjVl3dCa9Y53NgJ4QIQErGhRk1bKaKj0rP4qqe
         oMYfNcATH2KM4I/yuqLwt+vKD6e+PYd8a0Nhm0P/Jpf4klH+7z3r83Wyu+6H6CCu53jq
         /Yihf2i2EI+nK1cEv7UDAfJPtASjR4o66V2JYPfXmKl1h6EgCv1E+8aolGflrfhx/Pit
         pjtfNjgZz5lapGmBZ4TQQG/p5q4iGiSHFUbJ1RxXkXXujXYiRoeV2/Fsnf3Ev/dV8FyC
         xy6HFp7bmmF9MHyh7bjhHWj81yydc3h5EeTh4/j+mhlh3Oo71FUDMwCDxgq7JeNnZ5LU
         FV2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138853; x=1797743653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
        b=hMw6zuwlyBlJ1CLmvEO3WeJERLWPakwOZebWVhrdvdD6Fuv2qXLbYmWTYzpjW8N/CI
         mYmvFVDdL3m0dKuvrXFsWAGT/TEiBru4ZOST+htyAIu0Hvz34GghdHOXZ9GTFRaiw7bn
         y0QqFxSJJPcxOPYuM3DsMdmn7UdsJbz9SQdH96SnwNqx9IbLW4MB8efO4Nh3Ds0DWWbQ
         L9hfRWRF/ElSy9VJeyTajNIG6no8mDIbkozFab6xtey6O66mQmm8ABU867Pqm5tqpnd+
         G8VFlHRWEvf7Rg/z4aVJD2Bj4Q28H5EUcdpylctyW7vjZBnOZC5O/yRKotj3KTe69Nzu
         pXYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138853; x=1797743653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
        b=mhC8e6pZQ3mGlHKOyHM4QclkBZQXZRB0WVtX3WhnYEaSUclSc98SpKxRVPp7jwxIjm
         HFUuVQbxgw/KTpuZ7wjWgu0P8fIdiYlV4rntKxMhn4JzWIt75BkO5s+qRP73FWsVbtm0
         10l8O34XHGxyslWHoGkYhEj+X6aZlvn89CAawEtIU2LVFiY6MhciyAm3pHhwBr0/y70J
         o6+qYeTZJRx4g4MxlbB9leerVXijAPTyLnPUeiQ8aKiTBGMJwJ+xe9/SHJEhE86Yna0X
         AK4t6u5Sn3nedUae2JYAaLP/EZS1w9UcR1cvRi0qdBxZDFktAwbVppo16EncpP7Gl8V1
         /jow==
X-Forwarded-Encrypted: i=1; AL+hErFNgb+Co9C2VEyG9yELe6cCGwZPaUnNpom0QMcsXPlFQNDwitBEXDZVvFJD3yVRirUlcL80mmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9/B2gX7dsrcUWHAezwHtnzs54NS/WdXaFsyxJN0xGJP5NKzm0
	ZgeypXNX+9IODsJTkFhvynJFsDOH4VLrrng48/5a10GpbB4loT4OBMq2pGJ0boPaqhmfgCc41iY
	Rt5wXri91pf06RR8mPSj9jfqfLBUBgg4=
X-Gm-Gg: AZFdTZd/0fhXR7ldZdnE0Mc0ryewtvvU01OmiCexRc5QoZrVc43kU0r1L7pOy7rd6fg
	mTfsN41gRgCVNDlxurmBJNaWoDLAXW70nOw9oYysSagYeivShJq9xyDbnxLzXOVZgTfczEil48X
	Teunu3Uwk4AzrOcMiyrSts0Up2GrHtwj88Arfx5hfaa7HzhSUAWNi0Ik0Z7XIyxXAIdJ6V1CnID
	okZpSbak/t3pCXJxQkRySuiZl8dZhp6RPHWkQbOW9Xdmk10JcPd5GQmndFypJfINtFNU7lZkjBB
	TckcTnyfAf3RZbhjiuuKHkhKiy4etZtGpVNsRgk0FKbTXhAVEEjExzzSe1QQseGXZk5pX078SJo
	M0iSNxfPIblXxIn9+NgYj+orSOFheIirlNgmhRteLgW+4XDexFa/ASXrNISpQKXXgP9SrzfpfLD
	4bQ5MVRpF7u2rmQr0tngtD9rrToxgyti2rLuIvwPNztv76RLUEHD4HBr9MCPSn2Dig/9mMVjFBs
	6JjJWcCtcB12yk3wc4xh3glQRJ8nnal6PGQ+ZoV0J6t0dxcLh/a2XYM1SGZA/eumvf8S6AicRQC
	4RwPahOr0ozCTGvd8WZ6Y984Zo9hc3pIz9YiMP8UJoiOzoCufaDp
X-Received: by 2002:a05:6402:5512:b0:6ba:c8f5:180d with SMTP id
 4fb4d7f45d1cf-6c3c649a372mr1262191a12.19.1797138853368; Sat, 12 Dec 2026
 21:14:13 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn> <179713561197.3136.7415583933669808796@kernel.org>
In-Reply-To: <179713561197.3136.7415583933669808796@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Sat, 12 Dec 2026 21:14:02 -0800
X-Gm-Features: Aa3M54p_6uJL4fwsGPCJPUHAgEHbkQxa9dGza6NU10Q3NYpdeKIVPaYcmlLoRSo
Message-ID: <CAKxU2N8+mrDJ=mXxdknDrRXyBmDOvmrUrGUKWtjL9xH-=6NAQw@mail.gmail.com>
Subject: Re: [PATCH net] net: ucc_geth: init priv fields before register_netdev
To: netdev-bot+sashiko@kernel.org
Cc: yuanfuxie@stu.pku.edu.cn, netdev@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	stable@vger.kernel.org, kees@kernel.org, maxime.chevallier@bootlin.com, 
	horms@kernel.org, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 8:20=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (2) =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch moves the private-field assignments ahead of
>   devm_register_netdev(), but ucc_geth_probe() still initializes netdev=
=E2=80=A6
>
> Pre-existing issues:
> - [High] ucc_geth registers its netdev with devm_register_netdev(), so
>   unregister_netdev() runs only from devres_release_all(), after probe=E2=
=80=A6
> - [High] uec_get_regs() in
>   drivers/net/ethernet/freescale/ucc_geth_ethtool.c reads ugeth->ug_regs=
=E2=80=A6
>
> --
>
> net: ucc_geth: init priv fields before register_netdev
>
> This patch moves the ugeth->ug_info, ugeth->dev, ugeth->ndev and
> ugeth->node assignments in ucc_geth_probe() to before
> devm_register_netdev(). The goal is to stop ethtool callbacks such as
> uec_get_ringparam() from seeing a NULL ug_info once the netdev is
> visible.
>
> > diff --git a/drivers/net/ethernet/freescale/ucc_geth.c b/drivers/net/et=
hernet/freescale/ucc_geth.c
> > index 7af4b5e3f38ea..0e4427b30c95f 100644
> > --- a/drivers/net/ethernet/freescale/ucc_geth.c
> > +++ b/drivers/net/ethernet/freescale/ucc_geth.c
> > @@ -3580,6 +3580,11 @@ static int ucc_geth_probe(struct platform_device=
* ofdev)
> >
> >       ugeth->phylink =3D phylink;
> >
> > +     ugeth->ug_info =3D ug_info;
> > +     ugeth->dev =3D device;
> > +     ugeth->ndev =3D dev;
> > +     ugeth->node =3D np;
> > +
> >       err =3D devm_register_netdev(&ofdev->dev, dev);
>
> [Severity: Medium]
> With the assignments moved, ucc_geth_probe() still initializes netdev sta=
te
> after the device is published. of_get_ethdev_address() runs after
> devm_register_netdev() has returned:
>
> ucc_geth_probe()
>     devm_register_netdev(&ofdev->dev, dev);
>     ...
>     of_get_ethdev_address(np, dev);
>         eth_hw_addr_set()
>             dev_addr_mod()
>                 rb_erase(&ha->node, &dev->dev_addrs.tree);
>                 memcpy(&ha->addr[offset], addr, len);
>                 memcpy(&dev->dev_addr_shadow[offset], addr, len);
>                 __hw_addr_insert(&dev->dev_addrs, ha, dev->addr_len);
>
> This runs without RTNL or dev_addr_sem held.
>
> A concurrent SIOCSIFHWADDR or RTM_SETLINK IFLA_ADDRESS takes both locks a=
nd
> goes through ucc_geth_set_mac_addr()->eth_hw_addr_set()->dev_addr_mod() o=
n
> the same dev_addrs tree.
>
> Can these two updates interleave and trigger the WARN in dev_addr_check()
> or __hw_addr_insert(), or corrupt dev->dev_addrs.tree?
>
> The commit message also says:
>
>   The ndo_open path cannot reach the uninitialized fields before the MAC
>   is written, because eth_validate_addr() rejects the all-zero address
>
> Does this still hold once userspace has set a valid MAC in this window?
> With this patch ucc_geth_open() can succeed there, because ugeth->dev is
> now set and this call no longer faults:
>
>     err =3D phylink_of_phy_connect(ugeth->phylink, ugeth->dev->of_node, 0=
);
>
> ucc_geth_init_mac() would then program MACSTNADDR1/2 from the user's
> address. After that, probe overwrites dev->dev_addr with the DT/nvmem MAC=
,
> without going through ndo_set_mac_address and without NETDEV_CHANGEADDR.
>
> Wouldn't the hardware then keep filtering on the old address while the
> kernel reports the new one?
>
> The RTM_NEWLINK and uevent sent at registration also advertise
> 00:00:00:00:00:00, and nothing is sent after the MAC is written.
>
> Could of_get_ethdev_address() and its -EPROBE_DEFER check move before
> devm_register_netdev() as well, so that registration is the last step of
> probe that can fail? That would also remove the phylink_destroy() unwind
> that currently runs after registration.
>
> >       if (err) {
> >               if (netif_msg_probe(ugeth))
> > @@ -3592,11 +3597,6 @@ static int ucc_geth_probe(struct platform_device=
* ofdev)
> >       if (err =3D=3D -EPROBE_DEFER)
> >               goto err_destroy_phylink;
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but it
> sits right next to the reordered lines. The netdev is registered with
> devm_register_netdev(), so unregister_netdev() only runs from devres. Tha=
t
> happens after probe fails or after ucc_geth_remove() returns.
>
> If of_get_ethdev_address() returns -EPROBE_DEFER (for example passed on
> from the nvmem MAC provider), this goto runs:
>
> err_destroy_phylink:
>         phylink_destroy(phylink);
> err_put_tbi:
>         of_node_put(ug_info->tbi_node);
>
> while the netdev is still registered. ugeth->phylink is left pointing at
> the memory that phylink_destroy() freed with kfree(pl) until devres
> unregisters the device.
>
> In that window, can unprivileged ethtool getters pass the freed phylink t=
o
> phylink_ethtool_*()? Examples are ETHTOOL_GLINKSETTINGS
> (uec_get_ksettings()), ETHTOOL_GPAUSEPARAM (uec_get_pauseparam()) and
> get_wol.
>
> The remove path seems to have the same ordering problem:
>
> static void ucc_geth_remove(struct platform_device* ofdev)
> {
>         ...
>         ucc_geth_memclean(ugeth);
>         phylink_destroy(ugeth->phylink);
>         of_node_put(ugeth->ug_info->tbi_node);
> }
>
> ucc_geth_memclean() frees the TX/RX rings and skbs and the MURAM. It
> ucc_fast_free()s uccf and sets it to NULL, and it iounmaps ug_regs. If th=
e
> interface is up, TX, NAPI and the IRQ handler can keep running against th=
e
> freed rings until devres runs.
>
> Devres then does:
>
> unregister_netdev()
>   dev_close()
>     ucc_geth_close()
>       ucc_geth_stop()
>         phylink_stop(ugeth->phylink)      <- phylink already freed
>         ugeth_disable()
>           uccf->enabled_tx                <- uccf is NULL
>       phylink_disconnect_phy(ugeth->phylink)
>
> Does unbind or rmmod of an interface that is up end in a use-after-free
> followed by a NULL pointer dereference here?
>
> This ordering appears to come from the devm_register_netdev conversion
> (85d05befbbfc) and the phylink conversion (53036aa8d031).
>
> Moving of_get_ethdev_address() and its -EPROBE_DEFER check before
> devm_register_netdev() would address the probe side. Unregistering the
> netdev before teardown in ucc_geth_remove() would address the remove side=
.
I agree with this.  of_get_ethdev_address should move as well.
>
> [ ... ]
>
> [Severity: High]
> This isn't a bug introduced by this patch, but uec_get_regs() in
> drivers/net/ethernet/freescale/ucc_geth_ethtool.c reads through
> ugeth->ug_regs without checking it for NULL:
>
>         u32 __iomem *ug_regs =3D (u32 __iomem *)ugeth->ug_regs;
>         u32 *buff =3D p;
>
>         for (i =3D 0; i < sizeof(struct ucc_geth) / sizeof(u32); i++)
>                 buff[i] =3D in_be32(&ug_regs[i]);
>
> ug_regs is only mapped in ucc_struct_init(). That is reached from
> ucc_geth_init_mac() via ucc_geth_open(), ucc_geth_resume() and
> ucc_geth_timeout_work(), never from probe. ucc_geth_memclean() unmaps it
> and sets it back to NULL on every stop.
>
> Can ethtool -d (ETHTOOL_GREGS) on an interface that is registered but not
> open oops here while RTNL is held? ethtool_get_regs() calls
> ops->get_regs() without checking netif_running(). This covers both the
> time between probe and the first open and any time after an ifdown.
>
> uec_get_ethtool_stats() in the same file already handles a NULL ug_regs:
>
>         if (ugeth->ug_regs)
>                 base =3D (u32 __iomem *)&ugeth->ug_regs->tx64;
>         else
>                 base =3D NULL;
>
> Should uec_get_regs() have a similar check?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261212041819.2913099-1-yuanfuxie%40stu.pku.edu.cn
