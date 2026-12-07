Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672029;
	b=Ug0MtGcqmO5V4fT7iaH7znr2rLiAGYqpKtxYJEimBNTS2i07ksx6D7V/MwfO8qshBybo
	 kqzvmlOGjYo3Z9t7mGxGFD9A/moFjORMfGax7uh1jWZ8UG1QUIOQrO3vCLIZ6Jrp3fQPs
	 C2oiblfRJPxlE6AfewgcfSdsuFxweqDT/umki/tOYiX1a++Lm0UdYv4TDj73BrCFmPapY
	 nYne0Bqcb9pdJgb0O+mYt7cXssuvduHJae5iyB0uhA0Q/PA+aJv5cyhaghU0SNDzoMSeO
	 tLyU16y3+WKQC8KHo5+Q3RiaBbaCDB0AeetFs6gZGQRGtRSUDFy+jWyjzIl1mFP79CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=UpK+ZWDE2p1c+tHgbw+pf1VzOXaGO0D+HDmIyPzTlTA=;
	b=nnIICaUo2UK7qJFrgW8FM3q75kLvszFEV/ZUqRaDCU5+GsK7m7sc8/GuETm263Pdym+e
	 PCx6jWhq4fP0WTnWouj0SLWcD6LS5U330Kw5UvfxAYswgVuKblyDOveJnTC3lBVLKV2Ha
	 fC3Pn21kza5XEAGu/Ch2C4ECh2sHqQDF0DMjhtfB02Lt/+YmDbsWxfU7a2UsUSkciHfcr
	 JzuU7vRMTjxvNUHSGma6OjZIjRC/NaVVm/1HC2vl8nDSNaa6nwqkjMZwl+dyN6+dlXbcL
	 P9Hpo/a34uf60i+iK4tB5MnEpUduGM7Si1Rfbt9NGSmzPwoT0Luo+G95uPR/jl9pDrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EJr72IvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79086606A31C
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79086606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EJr72IvF
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57ed36fe639so1608053b6e.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 11:33:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796672028; cv=none;
        d=google.com; s=arc-20260327;
        b=jvm+imSvwMGiHyQDTIHNeZRy99v08+NZAV9Fam3Nf/qh8kOm+CD3BBhKLWQ/hvJFK7
         +2DCLNPIllhlvk0kBXZyUU3i8LsRUge8c37T2Z17jTJBHgX4tazzdaOEsHqQ9PBwy7lE
         pWR2VdlrOpEWeELpxNtv6y6GO+Yds30h0TsRd/e0XVxiutT9K7Ecj83rmotsvDZAXPzc
         2QT/F8NnDP6JDDoAtiwRieH0zv3hJGEbD9OA0ZDH5y9EPxK9Vh7T0WvXzJS/seUPOkbj
         u48vx92bKFXiKgse+IXCQegXmj5cUJsMkZXU/IXh1+ZVmGyzhWLdnv7nCv3rSy2EQEDz
         c5xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=UpK+ZWDE2p1c+tHgbw+pf1VzOXaGO0D+HDmIyPzTlTA=;
        fh=VI09FXe4l0RTalj/Wl172OkIJ7bQz0/tW9T1eMpgPNE=;
        b=YpvzRca5zzzOxlqedBt4Pb+7x7giGn9Ksf29vUyEe/PvB+UFLQvxmN8spVWum/TzbV
         31/CL/TEhL8u01j7Mul5idfpXCXCK84sZ1v/I/fcqeF2UXK3qrNml7V/a1O1vkaRLuEm
         bIzyT5i/fvhjea9gRVtuLF+T5ZDv85OT2DFdI2WCaui4VmY2FkVhiNFW1+QnOzWtECJ/
         23Jvyjd/VwkxOnrUiPz4/7uyhxTrfDSCaAKl+J15E/JIr2ISSL5nMC9+PHU4TLfhWt0p
         zmpteMnikRd7qY8ScikRsy7DWUvK4vThwcZft0+GHr+NG/WI86LXDvT5asHpA7c8tjQT
         dXOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796672028; x=1797276828; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UpK+ZWDE2p1c+tHgbw+pf1VzOXaGO0D+HDmIyPzTlTA=;
        b=EJr72IvF0/QGYibjy7CT5lW2iUVW33CX9V6jBzZ3H0JOT7CEws8bflnwn0fW953hcz
         36c+0Gt3Q8X2rQAk8VpLi7wihDKvWGOxMMA5ZVzOUOuZCBoeHq6l9bUmYBZLQJCArCKk
         TeSUC2n1JawlU7vKiQNvCeMl50LIzQsXjsOfHRvFdpcBdBvCf6pmEPBNIdUjfKb2RR4X
         bBWgTuWRZfleAVlTMEN7SdHSGYrvHLNAB4X6qwd3tqfgG5h+1kdR68of/tXL00wjnQSC
         4YNiXTwnOv8ZHq33dGrlFrg1kwWqTKw/dzRSORNPIlr35qwp315KrD+N8b36R7k8MXZJ
         P44g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672028; x=1797276828;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UpK+ZWDE2p1c+tHgbw+pf1VzOXaGO0D+HDmIyPzTlTA=;
        b=luG9QGzPTs6JpsWUAggeK0Me66/9zknuirvnWw+fIGIf9Pe9vTA6ZNjCqBcMSxQAxU
         JipQiL4gAvDnW02cR/pzh+VWES7DoLZRfJrgz83BdGrEHWymqz14Pokw5HtvFe+jmmlI
         ipVrGzYIwDKNqtykBnimX27XNTm81k05EHWR51thiF9IIaffmjCdsAqOdUFf3u333O0E
         sF4dPsJVSVediywQKuT0eFYH3OE8m4jN9lf+Z/9Zk1WRWHJTTmflo0SI0eTyn/gut7Lc
         PGYlFb+kAvozRYSCNIhLdSljHl/EUtSx58EU2+tWXecVGAhFaqxabvzE+Bk7fMOPkVRL
         casA==
X-Forwarded-Encrypted: i=1; AL+hErEp/kEBakrq8MXsYqe5QtqKGAwJ1AodNjk2iyQQmlCKYRdZ8/BVK2fRMQ/yqqYoCcx2/rnXEx4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iOou2avxQWQVr71sOpmhGII6r++DDL8laLbNBvfb+dYU6Lpqe
	Cb77RuixVzsBrp5kruulIihp1OD0kuea4+4uGPVTrslC6jHZE+770iylvuZT2IFNseRc8uA86xe
	acGxR+2jcU9JS2K+7h+cBCw3hvvyUrIYKfYc5qivZIrI=
X-Gm-Gg: AZFdTZepjtIrDwJgyzHOa152/80jOBSjs/m89H0X24RUsD3e17mo+CJTFSXq7bsxDpe
	4sDJKFeZu+pJJAAfhAL6xo6NzCReN/x4dNtGzqymLWwpvqun90mj9kiDUWbn7j2Q/11rbLEAdjf
	wQDzu1JTvV0KA/RKseOVZbo8WJivyFURawPYuObLn3w3e0y3wVzyiAY1yRbS0bduIx5uFttA+Fj
	czPsZs76k5Ch3jOdsm35N2ZR0kSINvZWmF7deY7j6zTYvi8FUDIEd0LaIDIIs1N0YA2u4RF08wz
	kzolPk+ulmn9ZtwfGqeZkO7mnmmFztKXNf6XumhRAK13m931o1XbV5Y7JvvB2bm5Y8SxsURm86x
	w4hu0vxV/a1KtRmNXL1xGFoOTsXfC9X4r2BK6IRdOmqpe8bWWnhUcMTDRlwyvrWIt36BmA0Dtu7
	8C7ccGdOHUqA1/vEbTAQ46hYy40fhMyZQcpPbTzemVq0lAGuHs/zvo
X-Received: by 2002:a05:6808:1811:b0:567:c9d6:b2b2 with SMTP id
 5614622812f47-57f20806496mr9520324b6e.47.1796672028384; Mon, 07 Dec 2026
 11:33:48 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 13:33:47 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 13:33:42 -0600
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
 Mon, 7 Dec 2026 13:33:28 -0600
From: ryosuke@ikotaslabs.com
In-Reply-To: <axacyZjVlwiXcSE1@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com> <axacyZjVlwiXcSE1@chamomile>
Date: Mon, 7 Dec 2026 13:33:47 -0600
X-Gm-Features: Aa3M54oemB05c46U3dzBH_0iegSO-ebSKmKpoAZYW4J_iO6E3CBxkaGWa8RHeRA
Message-ID: <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: fw@strlen.de, Phil Sutter <phil@nwl.cc>, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, stable@vger.kernel.org, n.fellner@logics.de, 
	yudai@ikotaslabs.com, satoki@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Pablo,

On Mon, 7 Dec 2026 12:47:21 +0100, Pablo Neira Ayuso wrote:
> Would it be possible to stop mingling with the transport offset?
>
> ie. just adjust if it is set, to remove the frag_hdr.

Not touching skb->transport_header would definitely be cleaner, so I
tried two local variants along those lines, but both ran into issues.

> if (skb_transport_header_was_set(skb))
>         skb->transport_header += sizeof(struct frag_hdr);

Always adding sizeof(struct frag_hdr) when skb_transport_header_was_set()
is true left transport_header at 48 instead of 40 for IPv6 -> Fragment ->
UDP on OVS, since memmove() only shifts bytes before the Fragment header.
OVS re-parses the packet so delivery still works, but the offset is off.

    if (!skb_transport_header_was_set(skb) ||
        skb_transport_header(skb) < (u8 *)(ipv6_hdr(skb) + 1))
            skb_reset_transport_header(skb);
    else if (skb_transport_header(skb) <= (u8 *)fhdr)
            skb->transport_header += sizeof(*fhdr);

Limiting the shift to when transport_header is at or before the Fragment
header, with a reset fallback, fixed that OVS case, but caused port-match
misses on egress tc (act_ct) for IPv6 -> Destination Options -> Fragment
-> UDP, where transport_header stayed on Destination Options instead of
UDP. I also saw port-match misses on a Linux bridge when Destination
Options or Hop-by-Hop preceded Fragment.

For the same IPv6 -> Destination Options -> Fragment -> UDP packet,
native IPv6 input needs transport_header to stay on Destination Options
after reassembly, whereas egress tc (act_ct) expects it on UDP.

Would it make sense to keep the caller distinction from v3 and
simplify the offset handling, or do you have another approach in mind?

In the v4 changelog, I'll also credit Artemii Mashanov for reporting the
v2 Destination Options regression, as his name was missing in v3.

Niko, thanks for testing v3. Since v4 will have code changes, I'll drop
your Tested-by for now, and I'd be glad to add it back if you get a
chance to test v4.

Thanks,
Ryosuke
