Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063739;
	b=YLOWsGhgOT3YBkV30n5e9MpzwyJan+aER0RtjJ+XAGizOlgA/lxd7SqVMUB1UERlVuj8
	 wadsXxVabCumhmtIdgKqi9qbwMosUypUn7wcfsP2nYNCSkLX7zHHselBZYvpJo7B9992U
	 cGeLOsPajjTdzhYOy+Dxm7y50dQnFdOKO3Ui3oKbxlCl9dt4a32FcwjRRaECI/KWT922A
	 Jh4QS99uzUdxYEf0U+tAYtNGCTTdw1vEXQFh0MJfzgsupzAXNYOuASPrQS7xOGi/xtf7s
	 1+4CFBUL1tMORq/OpsHADYsj/8QvZ+Nr6OIEHP96L8ZcP+qRccHH5TSmmEfUTWwm2VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063739;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=LjQ/zcpKAquwUDghIgmPlI7597UlUjh4zcZ7Att7lfU=;
	b=BayTJgHHxnqkmHYX9PhsQp1x+027cBKVhQ1wx1kYm3QDJ3xv8KV9sgtf5ASxsmo/IgcT
	 7kpvo1+T3GkbZDWrYuHjblG8YRg89Ogd/+Y8rsJcc5wBLchsi0dS6CfK28UgEqmab+DDr
	 j2xdR1nHG2jTS/IdAyJwU+enEQNBeJZrBKLr9cDzMdnpVB11khXspebkyC+78sXBGuJ3C
	 mD7462Va0LbZ52OC5LE2Xd2AuwO6XhNa+6uwdEaEc+ZKEzcffah5PSLkC6K1amQsaS/dJ
	 VapUosxhMW3odv2+8lfrwjNO9rEVMFKU1k6PjhNbj1Eue2mp8RSI+QjQp95HrbSZ52g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HXkf0Xyx;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E137C606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 08:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E137C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HXkf0Xyx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 338CC1A1A5A;
	Sat, 12 Dec 2026 08:22:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E912760439;
	Sat, 12 Dec 2026 08:22:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AD4A811ED0D21;
	Sat, 12 Dec 2026 09:22:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797063735; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=LjQ/zcpKAquwUDghIgmPlI7597UlUjh4zcZ7Att7lfU=;
	b=HXkf0XyxbpjbBcBXrlTPlMrDaDT5PwsEheDuo0tyyVItdHQJkSvljAcoNweFCf+vlgZ9jm
	gwEy37C2T/0yDlUmasNT4cVgnORhWwLkcEoO2oYIM725GKoGP8SjckGVf+xNu6hx2uzAEA
	Jole7WD99QigBpL1cVvK5qXO6skyLB1AaekvWGkWN7AD/pgdLxdKGxZAPx/hZJO4VK/GPi
	delPTusfwTnLboQdGlv+ExKx2DADhJv108yFqAoapH/CDrA8HMpkbiUEE+QBd5p4R0bqr7
	smPScMsn0Q7dgC27R46hz657BMo/DJTDPQNUVHmSOe46K1fHQAIbpifpZxdcrA==
Message-ID: <758b0aab-b839-4851-a062-156d3b00b43c@bootlin.com>
Date: Sat, 12 Dec 2026 09:22:09 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: ucc_geth: init priv fields before
 register_netdev
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Cc: stable@vger.kernel.org, kees@kernel.org, rosenp@gmail.com,
 horms@kernel.org, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/12/26 05:18, Yuanfu Xie wrote:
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
> ug_info->bdRingLenRx[0] with ug_info == NULL:
> 
>   BUG: KASAN: null-ptr-deref in uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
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
> ---
> Tested on the shared x86 forensic kernel (Linux v7.3, KASAN + LOCKDEP).  The
> window is only a few instructions wide, so a kprobe module (included with the
> private reproducer) delays the return of register_netdev() by 1500 ms to
> widen it, and the device is a synthetic platform_device whose OF node matches
> the driver, built out-of-tree with a compat shim for the PPC big-endian
> accessors; the driver sources were byte-identical copies of v7.3
> (ucc_geth.c 4a56c99477e4..., ucc_geth_ethtool.c c69d4aa1aa83...,
> ucc_geth.h 5fe120ab851d..., each identical to master b83b037f934e).  Before
> the patch, 3 out of 3 runs hit "BUG: KASAN: null-ptr-deref in
> uec_get_ringparam [ucc_geth_driver]"; after the patch, the same trigger
> produced no crash over 10000 ETHTOOL_GRINGPARAM rounds in the same widened
> window.  A further unpatched run in which the trigger dropped to uid/gid
> 65534 immediately before the ioctl hit the same report, with UID: 65534
> in the KASAN header (the ioctl itself needs no CAP_NET_ADMIN).
> Also builds clean on PPC32 (v7.3, four builds, no new warnings).
> On current master the patch was verified with git am and checkpatch only.

I do not understand how you tested this. "the shared x86 forensic kernel" ?

This IP is found on Freescale PowerPC devices, and you have a depends_on PPC32
in the driver's Kconfig.

You added a "compat shim" to test a driver for a device you don't have on hardware
that doesn't exist on a CPU architecture that's never going to be used for this device,
and give a KASAN splat as a result, this has very little value IMO.

There's no need to go this far to prove the code is incorrect.

Frankly I don't see that as being worthy of going thought the net tree, this
should go to net-next like all the other theoretical bugs found by "a custom
static analysis tool"

Maxime

