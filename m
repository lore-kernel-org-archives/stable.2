Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310294;
	b=N1VY1c8eZAwNU1V/VzmpPpP3EtYMpcgNHeCYJxIfbc2SiUc4d9Zcze9526/Fp0YYtQZB
	 MQtIr5qqT9bDFEEx1XdakE0ri7JA8OFhGd9SJqain19k7DdYn/mFvrp6ZHwH78CoxmxzE
	 ABrU09Lov/MHLlizWWL6D6aTOi37kmKs06e/NrmIc6YOznQn4E2ZfgIackbiHPPc5fry4
	 1Dn/yap7maPEccHwlFCqWeP6XrEHP1wx1VjcH2mvv/7PrJjyDZ2B17bWi7A8vbXDkdIOb
	 1daT5GLfwSHhEJnJa4oKS8OK/8XJmiEGo8ZBCszBYmb4HSigTTj7tL1er18afEzxflA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
	b=fkS/QD1wW9mLeBkmD/4tyVJEILRr6cJKxWYMKG3BliqMCmTQtPJakl8xakFS1B2uM5FJ
	 omY2Plc115cwHyX5GZxo+aJw3cj/PMJ/75KUecdgMB8xK1EzcTs5com0fREs13tuuUDwA
	 MPr1HcFMMG2Q4ryKQH+V5nVfF2UB2LRufO9AdHbWGCnzQSFy1AKIfwiyNjBxxJXi6i3tH
	 ja7/7HogpW6XxNyuG8iCTB4RkmIZhFBZzATZCQX90sZun8YQgCnG7DnWxg9w7b28VsNqX
	 OIzA5IHZlfohYiMKP2tm+p54Oq9rSImp4BBmSZxXtiIcB+EMpuRnwmH3ebfusIDaLXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwGkblKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8ABF606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 15:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8ABF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwGkblKd
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c14a204305so9760543e87.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 07:04:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310292; cv=none;
        d=google.com; s=arc-20260327;
        b=l0cJgbXqMS2jL45Lp9ivTSAyIvDy0oDLPhNRCpuiTF/V0whKOTVBDF21nlfn+Dtawk
         8mC2NK/Hi5JXFGaq/uo9H/+vpv+9PqebvAKYR/Cm7B589PS6bLmF2A/Q1XNssg8TENI7
         3QywRPTa9fReIWFSLwuvbSZHlnsgX1TNnnE+bWmbeJPpXfRZUhXWEBxf39FODULfSa5B
         wOjauHpIDfMKDNZ9bzQaWbk/VEO0SnKOTf729RiOx8Hs6JhZmHFk/5Dnn0KUssrLWUTK
         wKUVhbW1a03yiv4twvCPo5VNHZ1D3mZFAN4kzhzVK7Ef5kbwM8K0KNVabY+qdCa0DuOe
         1TOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
        fh=3GfrFyq2mk7/tvHIthSSUlXAAfJW+nSFTixwyR6nDyc=;
        b=hwTQIJfeMBWg5TWv4Mi0GIxg8pdf8rpVMz0bc22G46hv4gkrBiDKNC8WliA1oPeTfI
         xsZAyP442/KwNCu+rDR86wr2AT8MlJHl9z1M1Ldfsw5r/s+83S8y9ktR1I6wSAHpXZEB
         WJiuGJODp7arzjHLKd3OCHUJQqYxam4QB2m8ixmr6eFdfug0X89MTNN0/uTVe//Mm53q
         n50c4qdM9X2PRYFYSPtCgXy7fPcfgoma+XV6A6i7jlrvcruxD4+z8anqEFU827HZJJlR
         u4T0feU06D1ISOvWvCVrtMBTIxl87Xlpv1faEZ4Cs3AeGXR4a70WO/G8FcYxn1qENapY
         DfEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310292; x=1796915092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
        b=rwGkblKdohO3bbnmNEoQoDUexi5M/gM9h1nVHQlOwxS5O8MM7S8S7ya3d5UfG5NF4O
         1WKDF3O8sfo3Cg1C4SDIG5dGPKQy4dXQATm6qoMraVUIgx7ZqfXdPybXtdclWGjwJXc9
         RroTO9n5fAHi52a8YV4bxOz119ZBNLqGDD2qzsa2B/grZ3lUaq1/aGtb7wGcwD2qH9au
         0d1hGJta7GWMm0CGR2U28yjNXbCo0f3AbZ9VxNTRWD6fTuzPyYcz+XCi4kmZDYZxYLFC
         clj+lw4/cV55hYrAdvakHq1yqhNFKJMKwZYWP/GYxGcClC4RccCoSEQeGjZBd9ppa6xb
         GJ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310292; x=1796915092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
        b=b5X2EjgWQeT6p+SDDqImQ7Ag2uz8MXzSnn2chBukok/Og3B+qv099b6NSGrWeFbmUZ
         Htz+7GYmG7ULJLBVulobwUb2cbTTUZIIcY5GKLWW8Ow9iMszSbgo5gxko6kCrWQox4i1
         yza6dYmGc2HC3VE8rpTviEAQHpqK19rZBOioZHUnO60ODqCzLOMI8RchfjNk4Lsp90kD
         g7+y7n6f4+/O/KxnNmxyZkt4D9bFQXjwzLotrFkEytl60BNoQTUjPHuvul/NUvbLftie
         qT3rMEJk8D6uUaKxK8MYXx1UjYc0PgjPGbbyL7Iz7VtbtFAP7VTvUkdDgZLceiwNyRa1
         bcMw==
X-Forwarded-Encrypted: i=1; AL+hErF0nDTV9FDacc6RFOjy718JC7NMcJaodg6XxYx+ONxffKQD3TNRfjrofTkYHb+uol4vDXouIM4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8RwjuTATI56qPIeA/WGgLvzUyPtNaeJqVMQmy0KLPGWjcLVES
	dcC0Pi9VRbI7oMEcTVQuf+zOB6HXSkeqOKswQhSGFQ9f+RVj2z88RWSqADunwyIkVqPUcPXIaJk
	jPouhANA+kGCm1SirWUbBUTOfv/6pWOQ=
X-Gm-Gg: AZFdTZdxbdGEv4eWp49cJkOTW5wS84bm0y/F/AIvJlOZaMCIOVxZ6q/XDCQeiOBNF6h
	M7FsmbmM27AaZa/UdtETJS6cBM1UJh+0MHtcPIw33SE3I2BtUze0Ow5aXY2bFXqOfreR2RqFs7P
	wPe/YJ5E19YHQEm+cuuZ3SFUmFvyo2gFVfBmsvkPSHZENDrO0BQUkReNbQL1SmWUgO2tlSNY/zp
	MVQW6bxa5TNpkD1fP22YhsYUoiCidKay37ABlweyhS7RzdeR6PcGznOKfNltqb1wOIFkL4mpsjv
	ZxMu+EjnFz93+1cxVYLIxvHyqU4W6rk0MH2uaNrDJVjpxgUhexSiQNuFaC9uN86Y1+SIerleU6K
	EK8LXjWd++5AMSyt5DALfYH0Xu3mgdIU+2dAk0uP4GuuQ4gdQJcCoI5VWrKpRyY7xxt1W+A78Rp
	enF3DGONE59G8WDxvD9An90uPJPF6+7qsKVnIsIi+337a8PlFH/g==
X-Received: by 2002:a05:6512:3a81:b0:5bf:b27e:3fac with SMTP id
 2adb3069b0e04-5c1bc822487mr15397535e87.57.1796310291614; Thu, 03 Dec 2026
 07:04:51 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201075731.36746-1-kerneljasonxing@gmail.com>
 <20261201075731.36746-3-kerneljasonxing@gmail.com> <871p7y36y6.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <871p7y36y6.fsf@all.your.base.are.belong.to.us>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Thu, 3 Dec 2026 23:04:12 +0800
X-Gm-Features: Aa3M54qr3nT9FIRbsyC3lVTA3FFMG1SO6Rw8mFHuipANAEsyuyaph3sN4rRWJW4
Message-ID: <CAL+tcoCwAO7A2R0RSHhcgDp=LQPRaqc_7xY-i-jABoWcq+yD_Q@mail.gmail.com>
Subject: Re: [PATCH net v4 2/2] xsk: fill in header offsets for TX checksum offload
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:05=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> Jason Xing <kerneljasonxing@gmail.com> writes:
>
> > An XDP_TXMD_FLAGS_CHECKSUM request is turned into an skb carrying
> > CHECKSUM_PARTIAL by xsk_skb_metadata() where csum_start/csum_offset/
> > ip_summed are set.
> >
> > However skb->protocol stays 0, the offload never actually reaches
> > the hardware and checksum ends up being computed in software:
> > 1. harmonize_features() strips the checksum features on devices.
> > 2. ice_features_check() rejects the frame on NETIF_F_HW_CSUM capable ic=
e.
> >
> > The frame layout comes from user space, and request.csum_start is
> > already the offset of the L4 header from the start of the frame. It is
> > checked against the L3 header length found in the frame, and the L4
> > protocol has to be TCP or UDP with a matching csum_offset, so the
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
> > type through vlan_get_protocol(). The mac header is anchored by the
> > previous commit ("net: reset the mac header in __dev_direct_xmit()").
> >
> > A frame whose L2 header cannot be parsed, whose L3 type is not IPv4 or
> > IPv6, whose csum_start does not match the L3 header length, or whose L4
> > protocol and csum_offset disagree is left untouched, so
> > validate_xmit_skb() keeps deciding between hardware offload and softwar=
e
> > checksum as before.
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
> > Cc: stable@vger.kernel.org # depends on "net: reset the mac header in _=
_dev_direct_xmit()"
> > Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> > Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
>
> Thanks, Jason! The skb path is... tricky. :-)
>
> Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

Thanks for the review :)
