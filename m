Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110612;
	b=sp5IXH9o8EjE81q+rSSEhOpjjHk3xYiAZbi27RH9oOOA6Z2365g/vPyhnzpqgOdNo4H1
	 XMFMicDGF0u5vn1059h3rDx1hh78+Gi+fh1qlgttAalZOmJWRDQQy6HWXSidDDB/0HJDa
	 hb815XnHXsGXeE2CP8+GGdUPm2dRgpAJW2c+kM5z0YGSYiY7QsZPW8wmk5dTrNEolRlam
	 VhOcDGcbdnjP/McG5rHZLlgu0Wb/ohfRdf7L2iGtbA/P/bSWUpLzbF0b7EK973b8Tp5AV
	 vvFZqy668797UQKjU1jzNWUhqfjqcrOfGAWQiRUsTNvVCzuHkZhFtSCs8EDNBljUKUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dqhxMpJ5XFQdyz9/TE9vRAJk2J8RyQC1rOQb9RpclL4=;
	b=dcGumuwZTI7AFRhEaMjKF451aYq1UH+b52Il58fpK9YI+NgtwXAWlLPvTjt/o6hka+nT
	 fb8HMhJmYeiI+1Tfh4sgAakbu3SjNmEwVgcyyVPueJzA9n3hXSVWE7W7114+jj9oJoR+O
	 Dh5W6X0VJqlOBEiQfIkHRmP1J1mqiV3dVtsf6xxzyTQKv3rTIk2GxBDzFqXRvr5zQ8RTZ
	 4zoPGXxCeVr4D3Kedk9NBmKrceYcruyjxzFHVQB4rje6yg7kDJznXOXox48JawXu3NVJX
	 4IEzl3bWkGBINW2Iafes9IKx0o+yJERNBWAKZRNoqFY2jxcs95IZbn1+Fa8CoPvvFBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h91Agkvi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA01606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h91Agkvi
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afa1c39cbdso59054901fa.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:36:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796110610; cv=none;
        d=google.com; s=arc-20260327;
        b=riwT1jKtCjoGS15hMUJ1GBtQBebzjMDcZCcRo94v/a9Cncm5QVSvk017gRYVmKt1Sn
         0IPRmUy4JE6OEK7wHkoJjp9sSqQ9yRcovLwSUBrII2sojqr+i2S9QjM81iI5hQ8BgAcw
         acBOAMtHIyHNGiW82sygzkx3FrFYObKameiPs8LWbGC6Qj25zWyBnkBP/fi4nrRGMsUz
         7VjxYiEpehAJVNaHxJzBJ2qiUQoHMksjA0Ik5y8nox1U+Vc4hgj3HW+x/paSXdANPCbA
         /7kMvLNwWMJ5gB+/ZvNZfGdb7+YYLwYhJtjHODxzlQfVtzQhoh2KpTrkX7PR3HMAlJgS
         9ljQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dqhxMpJ5XFQdyz9/TE9vRAJk2J8RyQC1rOQb9RpclL4=;
        fh=O24mXmrj2ZYIBPPpf8yX/ciNEBGFCNi3Hu0rFQXewLA=;
        b=KMCIpjS8kbB221+vEnh8UjrRREDfgkyn1IBZlUCDT4ft0T0JfiAJSu+Vk1P4NdKMtA
         pK5vAjke2rIR/K7uoUT1oKvR7ftPwMTRwzCec6sJ5mZDtFbM4SVd1MPXZVG4zipQGKHQ
         w5UoBmeczo3hXO7cruFL3IKcO240hLVKAE6csVsMuF/PbEfVZjnPNCosIkbORol1DNx9
         PgaEk5pI/XTZiQ59Gf0NX63Uy4inHrEP1C6frQCEdDopLjFZ9/N+BYpY96UMql3CWCKX
         BL1t0n1Z51AvhOLjoxAYhbqxVoPpFcTpPUzln2ixIG3KUse5WvV8tgcX7wJ7ze1J20VH
         SOFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110610; x=1796715410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dqhxMpJ5XFQdyz9/TE9vRAJk2J8RyQC1rOQb9RpclL4=;
        b=h91AgkvizOy4kY7RDqLDOomKtCc2PuM2bQprFE5Kmf4arBgbcZJxSTqPS2GdB2ZPRC
         KMDnP+vpx2jqF5l+87CUqtI8rBTQzC1qINE0RLtZEkjDycbAGk1fV+rAXELL6OXLdyXC
         tyfF4V2qFg5pGoDIbRJHGLi6ixhjwaaJzoMgHN74Wp7BoJZMd1NHF1NBYnyOcgdK+Ijb
         eC6k+yqG4Dg4qjL3f8piQg+RezjBvPHxWnmRfc+Bi0VUiYe7tzuZ24i5kVdOXqLEzhuG
         1itiuKw8L5HnWMiALoQYrOCMRSjofmxOE3cv1ttmZ3Vq2sfNCG9VKQ/EqckJpgX4zNWE
         zhxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110610; x=1796715410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqhxMpJ5XFQdyz9/TE9vRAJk2J8RyQC1rOQb9RpclL4=;
        b=P9CLeIyBNqWM+Wi8Wk9wpaYVe5tEPjfWl0he8TeELB1aA8x2ZKU/zy7DcsGcH4rcO6
         sbzkcJpBG5a6bUMCXsFjSa8g2ZqIWxQBYEbsibCl5eC9DHHkyFs5GGxcNlNyDHr29cKX
         SMO7dJa9VkhMfBOIuC4VJ1o/uIj32iEJwa3S7xoO6GWRZ3rhYorkNSftTVaZguOxrcXW
         48QvRLwKy/DiGbdX0tSDpZGgyFC1JMUSxoCZira74mXBeu0OE1yYj5cpqK4NA+IMyqmm
         MTH47qEgjiKSqrpkTZu87L2XvH+vwwXq6+7Z6u1aji9t2fXYxubgZC/lZxm7hNpAQxeY
         nBRw==
X-Forwarded-Encrypted: i=1; AL+hErEUN6nq2szw4k2CRzUc0z5TPxMUbRqb5x+gggI6CW0fSv55BO6kYVq7jhlQ6sb+41Aa6Z0VvDU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7f83S/SQxRijXKP65XAmejRreoo47jOHN/uesScGXSw6meMFA
	TE6Cyam14UFXc8J29weq4S4h4iamlUaK01EXOqcQPtrQlNCBAsAbdVdTZpOErmnZ9Rd/SFBG2c4
	9OVgVDuaxvSEtWF+Qv+J9HLS3Dac6EZk=
X-Gm-Gg: AZFdTZdN761IozFQ3fQVH9ev3mZITYU2ivrRpp0OXzFoHinptno4jytqpa+46PibEM5
	d0v5W+p/IGFo67bs+68RsvIS5bi8jpi3lbkW5ilZuzMorm3WOwrGvZGNdVMAp1pK2kdk+kN2qUL
	vGYwk1NtoaxPfeJbgrdhPmlwImVQubrsM3mTX0hFt7OuwTDIiT/VnfWAUWNogw9FCplRESi+SGj
	LBp4djWHs9+/wOIyGcjglrgoEEdg05739Nn5hN3Y/QPvdz/E2sIRdTPhK1kws8ROcerjDBF1hBJ
	qlhyk1xAaSUGZTWeqIYqksw48S9tCXAdfObyPSgLXQjpOyOmZgwGwda8YOHiZb/9w4MywfnclpB
	IrBKMAqQU769+d11UnU+o0ZBp6l9tPTQBd+ODFT4x2SuD40bdW1xE22+Lj2Gg/3BDvFhFSzI+NB
	45E+xPWjw7By1ADImfP+iQBSye+dbdBbn37Gp2vjYhJvMf0zgtxsQ=
X-Received: by 2002:a05:6512:3087:b0:5c1:4a42:fb17 with SMTP id
 2adb3069b0e04-5c1bc89ed7amr11211666e87.59.1796110609626; Mon, 30 Nov 2026
 23:36:49 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129111056.11124-3-kerneljasonxing@gmail.com> <179603715316.3146.17515519924922655886@kernel.org>
In-Reply-To: <179603715316.3146.17515519924922655886@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Tue, 1 Dec 2026 15:36:11 +0800
X-Gm-Features: Aa3M54qm3WrARbei_CBZPG1nVcw4SuTrVL89vo2qzgNCEhfAzsKWc2GenZMJQTU
Message-ID: <CAL+tcoAzTHJ7A_f4grUVxZGQ3tYiXjkXxDSUUMYYrJAvNDtmng@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] xsk: fill in header offsets for TX checksum offload
To: netdev-bot+sashiko@kernel.org
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:12=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] xsk_skb_csum() (net/xdp/xsk.c:1071-1076) assumes that the
>   user-supplied csum_start is the L4 header right after the outermost L3=
=E2=80=A6
> - [Low] The commit message of "xsk: fill in header offsets for TX
>   checksum offload" relies on its companion commit "net: reset the mac=E2=
=80=A6
>
> --
>
> xsk: fill in header offsets for TX checksum offload
>
> This commit changes xsk_skb_sw_csum() into xsk_skb_csum(). For
> CHECKSUM_PARTIAL skbs built from AF_XDP TX metadata, the new function
> parses the Ethernet header and any VLAN tags. It then sets skb->protocol,
> the network header and the transport header, so that the checksum
> request can be offloaded to hardware.
>
> > skb->protocol is set to the outer ethertype, as the rest of the stack d=
oes
> > for in-band VLAN tags, so skb_vlan_tagged() and vlan_features_check()
> > keep seeing the tags. can_checksum_protocol() and the drivers get the L=
3
> > type through vlan_get_protocol(). The mac header is anchored by
> > __dev_direct_xmit() in the previous patch.
>
> [Severity: Low]
> This has no runtime effect in this tree, but could the dependency be
> named explicitly? "the previous patch" seems to mean "net: reset the mac
> header in __dev_direct_xmit()". That commit has a different Fixes tag
> (35fcde7f8deb) and is also Cc stable.
>
> Before this patch, skb->protocol stayed 0 for xsk skbs, so
> skb_vlan_tagged_multi() returned early:
>
> include/linux/if_vlan.h:skb_vlan_tagged_multi() {
>     ...
>                 if (likely(!eth_type_vlan(protocol)))
>                         return false;
>                 ...
>                 veh =3D skb_vlan_eth_hdr(skb);
>     ...
> }
>
> skb->protocol is now set to ETH_P_8021Q/ETH_P_8021AD for in-band VLAN
> frames, so this dereferences skb_mac_header(). That is only valid
> because the companion patch calls skb_reset_mac_header() in
> __dev_direct_xmit() before validate_xmit_skb_list().
>
> Suppose this patch is backported to stable without the companion. Would
> a VLAN-tagged copy-mode frame that requests XDP_TXMD_FLAGS_CHECKSUM then
> read through an unset mac header?
>
> Could the companion commit be referenced by subject, or could a stable
> dependency annotation be added?
>
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 18cbd50047d80..ea94ba07db813 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
>
> [ ... ]
>
> > @@ -1026,12 +1030,51 @@ static int xsk_skb_metadata(struct sk_buff *skb=
, void *buffer,
>
> [ ... ]
>
> > +     switch (proto) {
> > +     case htons(ETH_P_IP):
> > +             l3_min =3D sizeof(struct iphdr);
> > +             break;
> > +     case htons(ETH_P_IPV6):
> > +             l3_min =3D sizeof(struct ipv6hdr);
> > +             break;
> > +     default:
> > +             return 0;
> > +     }
> > +
> > +     if (unlikely(skb_checksum_start_offset(skb) < nhoff + l3_min))
> > +             return 0;
> > +
> > +     skb->protocol =3D eth->h_proto;
> > +     skb_set_network_header(skb, nhoff);
> > +     skb_set_transport_header(skb, skb_checksum_start_offset(skb));
>
> [Severity: Medium]
> Is a lower bound on csum_start enough here? The commit message says
> "request.csum_start is already the offset of the L4 header from the
> start of the frame, so the transport header is known exactly". However,
> nothing ties csum_start to the real L3 header length or to the L4
> protocol in the IP header.
>
> Before this patch skb->protocol was 0. On IP_CSUM/IPV6_CSUM-only devices
> the sequence was:
>
>   can_checksum_protocol() fails
>   harmonize_features() strips the checksum features
>   skb_checksum_help() writes the checksum at csum_start + csum_offset
>
> Now an IPv4 frame keeps NETIF_F_IP_CSUM. In this case
> skb_csum_hwoffload_help() only looks at csum_offset:
>
> net/core/dev.c:skb_csum_hwoffload_help() {
>     ...
>         if (features & (NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM)) {
>                 if (skb_has_ipv6_extension_hdr(skb))
>                         goto sw_checksum;
>
>                 switch (skb->csum_offset) {
>                 case offsetof(struct tcphdr, check):
>                 case offsetof(struct udphdr, check):
>                         return 0;
>     ...
> }
>
> The catch for tunnels without skb->encapsulation only exists for IPv6.
>
> Drivers whose checksum engines pick the L4 type from the IP header then
> ignore csum_offset. For example, ice_tx_csum() on E810 (no ICE_F_GCS)
> and i40e_tx_enable_csum() both do:
>
>         l4_proto =3D ip.v4->protocol;
>
> and ice programs IPLEN as (l3_len / 4).
>
> Take Eth/IPv4(proto=3DUDP)/UDP/IPv4/TCP, where user space asks for the
> inner TCP checksum with csum_start=3D62 and csum_offset=3D16. The check
> above passes (62 >=3D 14 + 20), and ice programs L4T=3DUDP with IPLEN=3D4=
8/4.
>
> The NIC would then write a UDP checksum at 62 + 6 =3D 68, which is inside
> the inner TCP sequence number. The real checksum field at 78 keeps the
> pseudo-header seed.
>
> There is a separate case. ice_features_check() only rejects odd network
> header lengths:
>
>         len =3D skb_network_header_len(skb);
>         if (len > ICE_TXD_IPLEN_MAX || len & 0x1)
>                 goto out_rm_features;
>
> A length like 70 (VXLAN inner TCP, 84 - 14) is truncated to 68 in the
> dword-granular IPLEN field. The hardware L4 start then no longer matches
> csum_start.
>
> Could UDP-encapsulated IPv4 frames that used to get a correct software
> checksum now leave the NIC with a corrupted checksum?
>
> Would it be safer to leave the skb untouched unless both of these hold?
>
>   csum_start - nhoff equals the real L3 header length (IHL * 4 for IPv4,
>   40 for IPv6)
>   the L3 next protocol (TCP/UDP) matches csum_offset

In reply to your V2's review, I mistakenly thought this type of packet
would not cause any unexpected damage here. Actually, the encapsulated
packet will compute and write the csum value into the wrong position.
Prior to this, the encapsulated packet always fell back to software
checksum.

I'll add the above checks on top of the current patch then.

IIUC, AF_PACKET has the similar issue.

Thanks,
Jason
