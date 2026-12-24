Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798137972;
	b=th0iKTOxd2TSlUqJX/qzieGfMl66ylfIg340nmw5oMRE/nMWUCDSuVy3QhMFxhy5IFBH
	 svtoJyvOtIL14+ri8bXDAy85rkMB0+Zc9ZWeAeAl0iql8d0lEuUluKBBTED2sOWWMKXFD
	 Sgahr4gYydzBTb+dIjdsI9F0C0V+z5rEkvWSlejqbQVc9Ds82rlYpH5iRPEl4osKIgquf
	 xOHhBPjvaGJoo8bnBknXuQ9o3CDkbT33hiDOSWmFcoViNCDlpgiP965eCyezZKjxon4wx
	 4PwIvyFDroiMJYCw1rRjvZsRE1StU4GgGxb6vRqLR+mizDdpINaDSpFKwkPQ/KrEW7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
	b=4H39Q4BDzm4EJvlfbSHcDwXNM4vUhfyY6gWq3lPQWmxn2qzAFx3+d+WZcCAvt2nAUJXK
	 tC9GjIwyflpCv1cTOu52nEUYOZhXXuyQGOOYU6xcs/4TqAIRCRE1MOjIUDj6twi6Ldj6a
	 n632/SjU2fit7rBqqxdeevHlku7BPUhu0BXx5Rwd/vfVNYauHGfIBnXBpzfT8Hsk9phOn
	 +Byyzp2ofq4J/Lk5+kg1XrO+Yk8cFI1whYIofivI5UH7ux+msIWuP+NTle8riUdFw0ROI
	 9l5BiCzy5zKxWxrMa0fStH4vDhlNjuIIpKVJ5qbG/KghXEaIizff2rPvhZfE6PZYTwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Bqe67bbB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B626D606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B626D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Bqe67bbB
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f59c999af7so23309945ad.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:46:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798137971; cv=none;
        d=google.com; s=arc-20260327;
        b=QxY8PGtiHiyYoEm824LMErkZOQb9+FBMPyt+P193TAI5BJSfuH+4kz31bQ5rD4D9gf
         tenXKedCiF5eECJZ4x3KEXlpV9aRRHoDTmEO0cL3QjfMgqcta96Em4kzQlxLc22CSNEv
         OK+fCHiKLRkrXBM6wEXXlFG0Uf1ytiC8vLfBlQ0gpgtjtz6LJNyNqzy0UWZUjRmBvIDw
         MJzFGB8UTbUutJEsBjfbVeT+NW1yORMQzYVmfDITczWfBN5otAeAAZEbhkbAaj25Lb9o
         QAGUX3zYpuEwrUTg9b4QUxXl+eNCNqBKAxAfxIfXO/GcI/RC8tRZgYSuCgSwZ0oB7dzW
         9JKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        fh=fvJTUys7CmHoXUheAxOFagMV7Ebqj/p8B94OSY7q/BI=;
        b=FV/UEq4te8hn6bhEdcJrPnbl0P/YZn7+hsF9MKWybD4W83Z4scIxb4s6qYSlWHg8PB
         jeuqvqdg47S9hYENHsDoU7rwcTITmT9krN9yOLzcL3S+moJfe8t8WzXy3xVnhmyvYfQY
         52IvfwjSBedSo6RY6IOaIV2WigIE5ejEDRPjLa/r+RbPgqYKx4S0doOSiZNt4HRlxQPl
         tuWx2g0h1kVZ/MNM1DDiRUcddHiwSZ4qnb57SQZu0YcMhrnTYhQ/NttdWf89R1qTQ7dt
         1EmGBnN8apmNNLYgG2H4smki87DDpZKHDoi0/fJ0CluMxRMoaAatPlbHDACBauUkRM+3
         JmIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798137971; x=1798742771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        b=Bqe67bbBuCom3LOL3pzxeOBhy3gdIr+/QA92q3N4iKWibeaBkB2OArt5yiNZRk/i4T
         SQv18TdDpsntI4FPzW2oj+48XScVgnY8f+N7/m+1OSQ1Zjqt81kX/t0cgdzs2gwUqMmq
         /T/UwSdkO+pyeorXFuRcYVNYm+WLJrD2UWTevLxqsLaZG8AnTxDut+WeTOVhBaTp7KIY
         t8p8099XjU2rFV0ECycc7yFm9k4BYlU14B8xPMI9mbIu4Q971QCWiARezwuu6ihjFqxQ
         J0uYNOrDH+WRcdUp9qF6C1dFAWx7Nuaou2kly9MiN39Sq/Q24YBjFt8dbUhy9IggtrlD
         NZ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137971; x=1798742771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        b=giYvAJXe47ZFw9O9ZJAmfNtf1pTcjNz9LXHvgbe15axfoCIOZWPUBs+dRjn6JMp9LZ
         GJ9F0yYHXNPYCrhYIOiUmcb/8Q0r/lgo0/C0yoYVXp1oQQ6TL3U8JnYVPDYmMeyNRHRR
         yJ40xeM/VkbS5gvpdKg1zbwCg/Grj/X4mOE1ZIJt9zdOk5bK6YZYjE8Tnx8+izeKVWCB
         41t2u1aCXZ4FNNIn8rcCSR6OafHuumLUwZL1dqwnvU4RxGh3fNyclKXgG8q+rwtS0GEj
         nyHQiJJezD9Wa85UkDAQRPRZDayBq1119AN7cJiaUcad1q7ObEYtYRz1cxVKUzPavJxJ
         KY1w==
X-Forwarded-Encrypted: i=1; AL+hErFs2gT3uF+HeM2LfPaSUCYL3x5stCD8q6FS8+ZARqIAaeA1bCl2nIxYzssJh6m3E8vuzaIS9Wg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk2DzhJNHwqpwtMbiF5nHDn2pOuW5Qg3hcG8UJwjz8IgNPUxTY
	5VZLW2RHOA78omKKEU9k5OgG509eoeboxzqRSR88deW/BaR0ya4qFk6z9pYuVyThDsyQbeKxBZ7
	KnSf2fsbi8I7FTZ3Nd55poTnT26l07LuCnXZKMDr+
X-Gm-Gg: AZFdTZcs8Kel2sfqoR0aa+Had3wY5g9J5e1HJHTSqzcF5SOFXSypicGe67geQKxEl5H
	fyUnNlCQ0CiJvUtxU6WAZQrhAk5343fJAeDvkmpYnXl44KSjEQdRwrOkJS4lXuDo79SxAxRvj3C
	slNHQHzlaxW86sNpg3zAOs7bvobilKNX+gShZQTLawZrIf8JTk4JBN83QDKi5RC7+O8MKu9dP56
	KFv+G6+vhnj1LyI3eeSIfljAUIlEdQ+903SNnaup7XUmHs9OlnVgZ+Hgq2NX4euTjUF2cqyS4KO
	RKa3kgVsD7fBQButPJTUb5maCuv8A/Y/NdV92JMlI43oKce/kfz64yMkNaxH5Zo4qypLKBowdA4
	oFdxI6jzJ8sKfsfs9YLjjs5jVI7R1PTqa+5APE4zgG0JXh/GnnLODzPaa2qbLAgKRawoNXOcu7s
	3c4LOFrSwbKIW6
X-Received: by 2002:a17:902:dacd:b0:2ef:fcd8:df75 with SMTP id
 d9443c01a7336-2f772328222mr97456975ad.36.1798137971037; Thu, 24 Dec 2026
 10:46:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223190548.3010183-1-xmei5@asu.edu> <20261224041346-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261224041346-mutt-send-email-mst@kernel.org>
From: Xiang Mei <xmei5@asu.edu>
Date: Thu, 24 Dec 2026 11:45:59 -0700
X-Gm-Features: Aa3M54pN1IS6E2eLIgnlQj088JnKOnrXcYqsnQCYANB94CMzhcL5xmP5Hne6p7Q
Message-ID: <CAPpSM+ThfbCPiZFvXdugsHKX7H63uZA=EtYXuQN=0pPAwF8gOg@mail.gmail.com>
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in virtio_net_hdr_tnl_to_skb()
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, netdev@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	co+f9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 2:16=E2=80=AFAM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Wed, Dec 23, 2026 at 12:05:48PM -0700, Xiang Mei wrote:
> > inner_nh is never bounded against the frame directly.  It is bounded
> > through inner_th, which it must not exceed, and inner_th is csum_start,
> > which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks agains=
t
> > skb_headlen().
> >
> > That chain breaks because the two ends read csum_start in different byt=
e
> > orders: here with the caller's @little_endian, but the parsing below is
> > called with a hard-coded little_endian =3D true.  On a big-endian tun
> > device the two differ, nothing constrains inner_nh, and
> >
> >       iphdr =3D (struct iphdr *)(skb->data + inner_nh);
> >
> > reads up to ~64K past skb->data.
> >
> > The tunnel offsets beside csum_start in the same header are __le16, and
> > the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> > virtio device cannot negotiate them in the first place.  Little endian =
is
> > the only consistent reading here.
> >
> >   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/=
linux/virtio_net.h:518)
> >   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
> >   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
> >   Call Trace:
> >    dump_stack_lvl (lib/dump_stack.c:94)
> >    print_report (mm/kasan/report.c:378)
> >    kasan_report (mm/kasan/report.c:595)
> >    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
> >    tun_chr_write_iter (drivers/net/tun.c:2143)
> >    vfs_write (fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   The buggy address is located 7872 bytes to the right of
> >    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
> >
> > Cc: stable@vger.kernel.org
> > Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO t=
unneling.")
> > Reported-by: co+f9eeccae9ffdde11@bugs.sh
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
>
> Right, this was in my patchset too but then I lost it.
>
> I feel my commit log is more readable without claudisms
> such as "that chain breaks", feel free to reuse
> if you need to repost, but it's no biggie.
>
Thanks for the review, and sorry I missed your earlier patch on lore
addressing the same issue. I'll reuse your commit message if a
revision is needed.

Xiang


>
> Acked-by: Michael S. Tsirkin <mst@redhat.com>
>
> > ---
> >  include/linux/virtio_net.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> > index fc9667176f23..3135dae031a4 100644
> > --- a/include/linux/virtio_net.h
> > +++ b/include/linux/virtio_net.h
> > @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
> >       inner_l3min =3D virtio_l3min(inner_isv6);
> >       outer_l3min =3D ETH_HLEN + virtio_l3min(outer_isv6);
> >
> > -     inner_th =3D __virtio16_to_cpu(little_endian, hdr->csum_start);
> > +     inner_th =3D __virtio16_to_cpu(true, hdr->csum_start);
> >       inner_nh =3D le16_to_cpu(vhdr->inner_nh_offset);
> >       outer_th =3D le16_to_cpu(vhdr->outer_th_offset);
> >       if (outer_th < outer_l3min ||
> > --
> > 2.43.0
> >
