Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796769353;
	b=r27K0v4TZ1/TT/BPDfd8b0ws5UjXfMdKxZ0AJRhki2y0YA65ilM7Qx5yw5tECEbDMeUn
	 MJPcF2TQWi/MD0XaiG+vVz9/hg2D7x/HwKQ7tu2+YRgPSw8m6Zv3YJwXQe8eA8eMH9sOU
	 bdf6WSmwQ4cog2s17opAR6MWpkE8tRm1LZy+nBWsZ5H0HYq1c7R8g+Rhfc7VznaNWd7nS
	 OmMw8hHKee+ZaSmfJp8OBAJVdf+qhiGMmG5UUBzH6e+rwbGLXfbfj1Fll6qCxLwPThAjS
	 ZrXr0LdXKbSO6urC1tiSVJBNK3baEwoNdFwI4rbG4fguPNhqTP1cHkKyoFJY7HIQ5qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=iZBKaVN7uhtup2cQc7DmuvAJBeIItjIsVhJTuCvlnEo=;
	b=g/VTJQ1PosMZhmyWvPGUA26PTvrKsGwP1A5Gb1qHVpjOMdHEec35W8zYxyAEA23RVXN8
	 fdaD+25wbSDXBWUTXB1p/l/T44R5RVC2vJH6sPcgXdD9j+Jtbo0rkDGfd2CTaKmn3FGaD
	 FkJdiaprt3WM4DLb0kIF7mfRZ903clL8wpv0VEd3ZVNseOQQc97KjAZJpiGoQfX+uSZ8/
	 NfYp755HJKyJ+IQsXK21Hxl8OaVuI8yEuh1NX52w+tOCbK6sYcONU8wkQ0T+Y4XhbLy1B
	 Pz6RAyczMSr/fIDXKza4NdqtEKwKK+pfnBiSPbbBjdJn9C+iD5wtiynIX/O4t3TVyEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=hwRygR3v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA5C606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 22:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=hwRygR3v
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-571c36e48d4so79030b6e.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 14:35:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796769352; cv=none;
        d=google.com; s=arc-20260327;
        b=qLb4Rx+rjLBTfKl9rACaqOFFhXlgnPSpAOEWQGZduCbBnQpz7UeaaBCEsWveaEXiyy
         ifjJ2PZ4uMW4qfIjvnu2Tpcgtpyuu2LaJp/ZITponZWaHrd6dvZFJr46buRPuIh2cKFQ
         J/A2ZJc2f36NtzSHbFLQvzHtQYr4UJsaY8Y5TQ3VM4B8iXS0ck78gd8glhBnpRe7JXuW
         Uk0GnDj0xozpEJgqlxXEK5rG1gE7UBb1gAboqktSzVPFDdxQ7R6x1v3U3Sg6BoJ6rwLU
         EPRdhY8XTKQwgPYVQ1hkY/bwwJt8q9oCXCdsGRQYHXskIcfLyPLL7735S5G+2ZrXeXg1
         US1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=iZBKaVN7uhtup2cQc7DmuvAJBeIItjIsVhJTuCvlnEo=;
        fh=QP14GywswXE8JA0JqzuBqELkNjL0xg4Fjoort8Hx7Jw=;
        b=hiOKtYcTXwy14XOqDd0vo1rxidG0531f7+2PNtl2OoP748A1IKArda7MtkRHM7dfRY
         6eXYPERBZhfqOCYFlx6v41WhYL0QZkGY1cz/y/otneMYXQU+vbqVgPvLCUp56COFbmJi
         w0fcgZqAIeERZ9xIO11xVDzYcmnsvq4YXsdKxy3c3H8XBlIADqR4O3Xoenut6tCFivHC
         Qvk8pSB4DJhtFEDanzMVyeH8VRZbmSgH8ChdmS841DJdmXGcphLR5jqO1Kvg8XZzL9OC
         RBAjnJ+UFTNkFv5OZDni/BEaeNu0RjmbcM+uvlHinfRqtiKJhc4n4qtT+0j0GLk7jFeg
         IKAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796769352; x=1797374152; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZBKaVN7uhtup2cQc7DmuvAJBeIItjIsVhJTuCvlnEo=;
        b=hwRygR3vvmt7tH0KYIr4yY9WZizj4aMsirFR3MlozNz0ckBXrizqJBDM1Q2NdWG0lt
         F5BF8195UWscciMj5AqZ1TrS967/8YDbhZWlLdh8pzbg8PUEuWmY+blLz2ihHHGZuC08
         aoy2Mocgyj6lNkkGvSCR5LcnuicvDug7ZcBzjt/kRE5ykdGHdOjHWjBiS8IARP3vg+fH
         tY43B1SeM5H1j1i0hc/sHZ72b6wNpZPo4fXByzBcXQELWdB16x6IxOGyZSHsXDxyn36N
         /2QosLzbCVVBr3g1SfRQkbL5pHyQYIyI/RydXKbC9+k7DqBOCPNBPHdH0x31hKYV2Gfa
         pImA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796769352; x=1797374152;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iZBKaVN7uhtup2cQc7DmuvAJBeIItjIsVhJTuCvlnEo=;
        b=bs9IHcKeIrw/5ixVt/LzKzChlybA/7oCRTpGROYB652aFlh6AF3Rf1p8Z0Fks6k+K0
         d7++/fKoVX7OenPljSU2DfldEyANCBwVGXbTQxCKqLl4jnVgNIz4jtQ76W7avoSgO24B
         PFNkZbUcsnCE7si7z38b+IRpOfNB1lzkVmpte/UppF98ZrUpikdcP+yTdG9XUSiSWbGl
         qVsFYpDrmvjK7Ms3FBiOl2COYnwxlastgN65gLv8bAUuC5T7GKRjzLCegCvqpWBmsp3E
         4ys9MrqI6nFTnKXgADVMBzfsmwo+Mgp6IlCO/zpALSjtyRHcCAKd9/CIgtU0033AeKWx
         4fNg==
X-Forwarded-Encrypted: i=1; AL+hErH0ku8jo3fAoWtKsABQLOhpe/41apwGk2vIo0OANgxrhJmkIn/mgKHKPa5GzsLiNsrJWht2hhA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IJGHEwkpcW/n9KBMksISVPUqq3ZEq8M4nZUF9D/SMlh1CrSoO
	Y8oEqnG6MFhuoqc1jBc3JMa3b/8wd9JHHdo1y+ZKtEA1deTCikAmmmoG6unEAv8VrVLZ/JwCzza
	qa9vmfAW/jE5K1bPlghCe6CZzg7Xd+9kQG6tvxYu2933TQFMh6uxF5UgnDtY=
X-Gm-Gg: AZFdTZf0pCsbuwMmzOb70twAhgPGPWkKTBsi8ZwjRZHO9RPhvL6Szjpm1bS47vbtfXJ
	HGr2aR9mHoCcQ4WMNc9/f8nBpxWNJgQGU3G5WOZ92n4yXROZYxZH8ivWMOqFL91e4FVZf83acIk
	FmeqteOmRgeroeDYxryHG/AQiDLy+cUtX/d/fp78iNly0e/9IisP8ZPzHwYYbtJi8DQ3+WmnjQc
	Psh484LTcp/BLJooM8S2orpETn/rOw4EAK3lGgpo9UIS+mKrbtpeNNC9+SOsUDbyvvsPFZaOcNU
	JwbEFbyAWQ6H39Cp7so2/UYMEQIzbUWUV7MghVkc9J13xt+p+5UJn3oqpjnnG9Abdm3naY2B8Bw
	P7Y1FBbgNPBAVsCBmFM1djx1NbJTIyWfsauJ1eXHZ358DiWNUo/JUHRbKDeFcmN+a4PfocEUpwM
	YiuyXC2B6d9PmyPDbryRpL2OdwvONDYT/1W1xzx4H7gsVLlIQajx2AwVUYpOFgknMEDhgk+Q96K
	LhrweyU3kU+
X-Received: by 2002:a05:6808:1513:b0:4c3:7073:8c4d with SMTP id
 5614622812f47-57f93d28432mr591879b6e.20.1796769352400; Tue, 08 Dec 2026
 14:35:52 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 14:35:51 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 14:35:39 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 8 Dec 2026 14:35:30 -0800
From: ryosuke@ikotaslabs.com
In-Reply-To: <axdAAx_O3td6Syw6@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
 <axacyZjVlwiXcSE1@chamomile> <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
 <axcTvj2FjboxVP8A@chamomile> <axdAAx_O3td6Syw6@chamomile>
Date: Tue, 8 Dec 2026 14:35:51 -0800
X-Gm-Features: Aa3M54r6hULegkzBS7TYgMRrUs9KpVQE0gDbTNDPWND8lCezwpZDx2n7phoxsh0
Message-ID: <CAN2NGG5uWSPm1PmstPg2kpgtzyJyS4Ekvo4QWcS3ktsMf7FD9g@mail.gmail.com>
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
To: pablo@netfilter.org
Cc: fw@strlen.de, phil@nwl.cc, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, stable@vger.kernel.org, n.fellner@logics.de, 
	yudai@ikotaslabs.com, satoki@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Pablo,

> But where is transport header used in act_ct?

In my test act_ct only does the defrag; a later basic ematch
(cmp u16 at 2 layer transport) reads the port, in em_cmp_match().

> I'm missing what breaks with my patch here, help me see.

Plain IPv6 -> Fragment -> UDP on virtio-net clsact ingress
(CONFIG_DEBUG_NET off). On entry to gather transport_header equals
network_header; your December transport_header patch keeps them equal,
so the ematch reads the low 16 bits of the flow label: fragmented dport
9204 (flow label 0) misses, 9205 (flow label 9204) matches. Unpatched
net ends at 40 and gets both right. Your scan-limit fix does not change
this. Only tc classification differs.

With an 8-byte Destination Options header before Fragment, your patch
ends at 40, the start of that header, instead of 48 (UDP) on routed and
bridge egress (the br_netfilter reset runs before gather), so the cmp
at +2 reads the PadN type/length (0x0104). But unfragmented packets
already miss there on both kernels, and my November v3 also misses when
a forwarded packet is reassembled at PRE_ROUTING.

Would it make sense to keep skb_reset_transport_header() in
nf_ct_frag6_reasm() and restore the offset only on local delivery? In my
local candidate, nf_ct_frag6_queue() saves the transport header offset
of the offset-zero fragment, measured from the IPv6 header, in
IP6CB(skb)->frag_rx_offset, and ip6_input_finish() restores it before
ip6_protocol_deliver_rcu().

	if (unlikely(opt->flags & IP6SKB_FRAG_RX_OFFSET)) {
		unsigned int offset = skb_network_offset(skb) + opt->frag_rx_offset;

		opt->flags &= ~IP6SKB_FRAG_RX_OFFSET;
		if (offset > skb->len || !skb_set_transport_header_careful(skb, offset)) {
			reason = SKB_DROP_REASON_PKT_TOO_SMALL;
			goto drop;
		}
	}

In my tests, the plain case above got both ports right, and a valid
local Destination Options -> Fragment -> UDP packet was delivered, while
one whose option calls for discard was dropped.

I'm reading the source and RFCs with AI help and don't fully understand
the kernel networking code, so sorry if I missed a case.

Thanks,
Ryosuke
