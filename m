Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943489;
	b=qZQATsN/QrGM1N2a8ScVKlp/F07BWecxd1GncPWb/lBLqzOo+RpFVY2eoBHKMwctle6V
	 9lPz68q8dQ5YNsl+iWQ0RiSSi45Am3tl5WtIuf4qX3BzbYXY7T3jY9lMaCN5M8aPIWPcT
	 OKLifkdlPD7FHSabt+mOpGxTisdHDIlVpYZDk2CXvoGvO6AuIVOjBCSydOmXN00tQWWRA
	 FwFaQWOGFUXY1X3wBm5IJFTzXGH9DYa6AUaQMTgX15BGumKGUmvD3oN7LXo4HAKe0NQyG
	 U8/Dw4W/IBUTTy8LH91yiMmSXJvb7yQ7boRFTEH+sU71prSs8r725srUvlN7+91X7mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
	b=J6mCHEzJ50spa+cPXPn7isJxbrPwS7thtdiN0NsAzxcQbmoydzF4l0jehJPUrfjzBmSO
	 V0IEH6RV2//TFkIPFyo+fxekxZX0lamATTp7X0p/wQ/D95ky5d5YMgbfAUhvc6p/fF4HC
	 39P1yCf9j3/t1HcVO7fbTDr0N0xL+S3mpTxhSnftaxWrP8Wv65uGLNvOuK2fWfuGgyDPi
	 ncSafDqQ3SpS7VZY5R5bC8UrGqTlJGCzXA3NJDMirYkbpkSyozScUMeHxfV77iOzmhy0q
	 k4qeCeoR4hEMDLFrBSfvNZZ/qHppUIcbN8Q+lE9nIjegbhpFxFkfCkNjR1nFcJG+4ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl1EISzV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9C4606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 09:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B9C4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl1EISzV
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ad5529ae64so74206031fa.2
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 01:11:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943486; cv=none;
        d=google.com; s=arc-20260327;
        b=Zi4CVj5xVx1IqrL/I4E1h+ZmYBhQWTaLlA//8MMRYEI/twezhFMDW+ZExMN+kSwl6Z
         xJKK9BfVg2y9ZmynwGx6iZ9HYBOWQZXWFBlzzs8X/hVd785v8n+EIgyDsmZxGBqo+d+r
         VThaXJD0iXjVLxPfcKHY+DCE+qxdlhdqeJlmxMHMaq89DBiKkfCIY5ddGHiwjFbSPipq
         1p7QeRhJhD+bHfnOSE0fq9b9OWC0HkZ8D0cYV7tlaQj2Jnpcsoq4aLbphJcrMyPYi//9
         eqZp2f60yGc1Xzx3V9r3fN7f1jgdaVFqrzAeLTJ8TXnrCcLdBTxUrAdVlqGYTxv6rBp6
         jk5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
        fh=j3eKcSFl5++AtEoVDW8WUSiEFrU6xXOe6sH41sZ38z0=;
        b=YUCeaFcSKkfv63i8SqViUsAmX1HHou5MM9jAgFfcFYdw1SCODecKaNl9aEH5CV357y
         ++dTxGoy/o+rslwjqhbWxezh4/gnwv1o8A9orqmX7bHE+mb7dhxQhxpjFc2+Hclu82WB
         m47aRq5yR5G4qy4wTJja1/owkxdhPwJO0HtgsZpV3n17MmKlqvdHmfk9+N9TAs5uVrwz
         nXJeiq3eiJwrMsGmOK9LUZiv6Bca9Rkk22nd5kpiz0fcCXWGXMwas1nucxgSjfa0KbcK
         izcs8x8r7P/O1bDDKnl02LeHcRaFo/0xvsahIl+l1yZ2/iNeFbgaN9qxrS9mHv3zvK4Q
         rV5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943486; x=1796548286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
        b=xl1EISzVsXJC2jjeoPEEG1kP68xMhbcxap7o3i3zi508RUcqfhBrkHbYgwlWhy2Lhq
         gt5hJgIrQSXQWu+/RAcZnX7NsPB1Hc6AgqnJmYYbddpTkPtBtQp5xQpDsP5JW2STfSeX
         7sYf/pxGLZmeMTLTH/8QpTE1e0ef783m1C69GULMto1Hu2Sfg8RGHBxjy8DSlAseVkke
         j6jYWNWNI5+8mqoWSEFZt4F19YtxbETHyHktVXYtgnS/6/pTRV2AqpQupJkP+PHFQGcQ
         FOp/I73DfyjvZ88EE9OkLzr3xpKpi62d8uhOgKl7Gm6DOkCZWULeWBurx6sUXVBSzsPz
         wZKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943486; x=1796548286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
        b=TGx4fTPNtmUxA05du1E2ByZOuy6FRm03favx1oyy6rJbEONPaa84l8pYCNzc4k+QGA
         CdCTHih9Q2Y3lKtZp8gdl1RkqQmsyyAeSnlLrUHstKZOrD0HtIEpOt+IaSByNRb2cheE
         dCTgbO3BOUU6K5Cfzw+uG3sztEgDbhlxQe1+mA8IDSvRBQbQtRQJb1Zo46LNQb8uCqoP
         mV7NjUO5EWrtoYPHze9nJxiUSPMhyildtDtzxBkWU4YIlxgCMClp2yHT3PJuh/wFczGM
         edLsWilagcbNC7uxsi1SoHataZ5+ZQ+fSQE0eHlAMol/FUkSHQepFWUndEZtvwd6QHCG
         +Uww==
X-Forwarded-Encrypted: i=1; AL+hErFYpousmOeGVyJOhjo0L8J6dKZAMHGH9q5lhy8RD44ZOyuq4tJxEH5/8tMsFMCXnBhO+WbZo08=@vger.kernel.org
X-Gm-Message-State: APuU4Z9r6NPShaptvohKHJnUav3yYbwqN6zdWdb1OcQhsqdJs3YLYf3e
	kK0UYgkChwYramWdNdO/h4kQnkG6PCB6oO4cv9mLOVBsPoa/2D+8oUbI9PjO65rk3LJDSH/g5KH
	iM9gkn3XWnduvfLgZ4BaznZEKTN1tXJY=
X-Gm-Gg: AZFdTZeeUUyv8VfUZlA8KSFFMZ8Wkopx8rVFT+uNa2pX35uBga19t3s0/KhA1dbN78E
	Z6qoaxHbDvbdFmKoz3nWftzZ/GBPR6HoBKwwjAOq3aIsOMGcyG6rixVPp7BkVIwL3Mmwck0WRGk
	xHHTBdO0UNAUMikheordllfoCUOI67GaoYaxnDizi3NNa+GkhTX0E0GH9LaVVoXHjAuH1uLtZpT
	xlfKhjb6vDxj6uqK3+tip3cdaExQMFMfov4zVEwF84Fcq9LBUEmn2ySHm7lzF5TEmqFEfSlSv/u
	EFycaMcWqLcoRPWKYo+Dcqgh2h8LD8PgUH9YZqxCdC1S/ePo5kqscb/Zv0kA+AWKqaVVZc5+7ex
	RdpJGmtxCIf8yhqKZtj+xP7osZTqRX/fbh1SQP/k6+D2VExDyt+Ldzxic692TK58lN5BhD3k1eC
	GVwZ6lRlg5paM1h7bwsE400nyxV+eDlAlBTguQwKz2quy3q/aj+rdg6Mpud8YGPprZqCKtsaU8
X-Received: by 2002:a05:6512:23aa:b0:5be:5199:1c11 with SMTP id
 2adb3069b0e04-5c1bc843931mr8821966e87.60.1795943486170; Sun, 29 Nov 2026
 01:11:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127105347.72997-1-kerneljasonxing@gmail.com>
 <20261127105347.72997-3-kerneljasonxing@gmail.com> <87y0aefcsb.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87y0aefcsb.fsf@all.your.base.are.belong.to.us>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 17:10:48 +0800
X-Gm-Features: Aa3M54peiTi3HCAPcNp7NVFMcd-p7bIyf_QBRyhuI9eJNkXsShlyEWD77FGdnd8
Message-ID: <CAL+tcoCdz7m=CYDez9OJ_UHgiUch4tQvN-=vJR6DkY2GDswVow@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] xsk: fill in header offsets for TX checksum offload
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 12:40=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kerne=
l.org> wrote:
>
> Jason Xing <kerneljasonxing@gmail.com> writes:
>
> > An XDP_TXMD_FLAGS_CHECKSUM request is turned into an skb carrying
> > CHECKSUM_PARTIAL by xsk_skb_metadata() where csum_start/csum_offset/
> > ip_summed are set.
> >
> > However skb->protocol stays 0, the offload never actually reaches
> > the hardware and checksum ends up being computed in software every time
> > (please see skb_checksum_help() in xsk path):
> > 1. harmonize_features() strips the checksum features on devices.
> > 2. ice_features_check() rejects the frame on NETIF_F_HW_CSUM capable ic=
e.
> >
> > The frame layout comes from user space, and request.csum_start is
> > already the offset of the L4 header from the start of the frame, so the
> > transport header is known exactly.
> >
> > Only the L2 length has to be found, by parsing the Ethernet header and,
> > when present, the VLAN tag stack. skb_header_pointer() is used for that=
,
> > so it works for frames whose data is not in the linear part of the skb.
> >
> > skb->protocol is set to the outer ethertype, as the rest of the stack d=
oes
> > for in-band VLAN tags, so skb_vlan_tagged() and vlan_features_check()
> > keep seeing the tags. can_checksum_protocol() and the drivers get the L=
3
> > type through vlan_get_protocol(). The mac header is anchored by
> > __dev_direct_xmit() in the previous patch.
> >
> > A frame whose L2 header cannot be parsed, whose L3 type is not IPv4 or
> > IPv6, or whose csum_start does not leave room for an L3 header cannot b=
e
> > described to the hardware, so it keeps being checksummed in software
> > exactly as before.
> >
> > The patch is based on Maciej suggestion: 1) do not rely on mac header t=
hat
> > probe in AF_PACKET uses, 2) use skb_header_pointer and walk vlan tags t=
o
> > inspect the accurate location of each field that existing drivers
> > possibly use.
> >
> > [1]: https://lore.kernel.org/all/arKm5gCaERk6MaGA@boxer/
> >
> > Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload sup=
port")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> > Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
> > ---
> >  net/xdp/xsk.c | 47 +++++++++++++++++++++++++++++++++++++++++++++--
> >  1 file changed, 45 insertions(+), 2 deletions(-)
> >
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 52d538160e0a..8f566996a6dd 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
> > @@ -11,8 +11,12 @@
> >
> >  #define pr_fmt(fmt) "AF_XDP: %s: " fmt, __func__
> >
> > +#include <linux/if_arp.h>
> > +#include <linux/if_vlan.h>
> >  #include <linux/if_xdp.h>
> >  #include <linux/init.h>
> > +#include <linux/ip.h>
> > +#include <linux/ipv6.h>
> >  #include <linux/sched/mm.h>
> >  #include <linux/sched/signal.h>
> >  #include <linux/sched/task.h>
> > @@ -1027,9 +1031,48 @@ static int xsk_skb_metadata(struct sk_buff *skb,=
 void *buffer,
> >
> >  static int xsk_skb_sw_csum(struct sk_buff *skb, struct xsk_buff_pool *=
pool)
>
> nit: Name! Now this helper has a second job; parse the Ethernet/VLAN
> headers and set up the skb for hardware offload, even though the
> application didn't ask to force software.

Thanks for the review.

Right, I will accordingly rename it.

>
> >  {
> > -     if (unlikely(pool->tx_sw_csum &&
> > -                  skb->ip_summed =3D=3D CHECKSUM_PARTIAL))
> > +     struct ethhdr eth_buf, *eth;
> > +     int nhoff =3D ETH_HLEN;
> > +     unsigned int l3_min;
> > +     __be16 proto;
> > +
> > +     if (unlikely(skb->ip_summed !=3D CHECKSUM_PARTIAL))
> > +             return 0;
> > +
> > +     if (unlikely(pool->tx_sw_csum))
> > +             return skb_checksum_help(skb);
> > +
> > +     if (unlikely(skb->dev->type !=3D ARPHRD_ETHER))
> > +             return 0;
> > +
> > +     eth =3D skb_header_pointer(skb, 0, sizeof(*eth), &eth_buf);
> > +     if (unlikely(!eth))
> > +             return skb_checksum_help(skb);
> > +
> > +     proto =3D eth->h_proto;
> > +     if (eth_type_vlan(proto)) {
> > +             proto =3D __vlan_get_protocol(skb, proto, &nhoff);
> > +             if (unlikely(!proto))
> > +                     return skb_checksum_help(skb);
> > +     }
> > +
> > +     switch (proto) {
> > +     case htons(ETH_P_IP):
> > +             l3_min =3D sizeof(struct iphdr);
> > +             break;
> > +     case htons(ETH_P_IPV6):
> > +             l3_min =3D sizeof(struct ipv6hdr);
> > +             break;
> > +     default:
> >               return skb_checksum_help(skb);
> > +     }
> > +
> > +     if (unlikely(skb_checksum_start_offset(skb) < nhoff + l3_min))
> > +             return skb_checksum_help(skb);
> > +
>
> Forcing software csum when parsing fails seems wrong. Can we return 0
> and leave the skb unchanged instead?
>
> Take Ethernet/MPLS/IPv4/UDP with one MPLS label. UDP starts at byte 38
> and its checksum field is at byte 44. The parser stops at MPLS, but with
> TX checksum offload enabled, virtio can still pass csum_start=3D38 and
> csum_offset=3D6 to the backend.
>
> skb_checksum_help() can sum bytes in fragments, but it requires the
> checksum start and the result field to be in the linear head. Virtio
> sets IFF_TX_SKB_NO_LINEAR, so AF_XDP puts all packet bytes in fragments.
> The helper returns -EINVAL and AF_XDP drops the packet.
>
> Returning 0 leaves CHECKSUM_PARTIAL and both offsets intact, so the
> normal TX path can handle the request as before. The old
> XDP_UMEM_TX_SW_CSUM should case is ok!

Point taken. Thanks.

I also noticed there are three places that break the previous behavior
as Sashiko pointed out.

Thanks,
Jason
