Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798665251;
	b=q/HotO90uxeoB5Uznv7HgVJsLbXStYj4Bw3f5yf27D6vRbhzWGlh1Cf9VxZ1dXfAFRwh
	 PfDJLF+L/w8kaBIvfZJGvb92kza3Lcb/pUqboVLqem65MXW2FkEpuUwKi5Dv1ghSKMdUf
	 MeDVkAQfpN8tNUyouxYb5JOcrsCpgth3ROJJb9HOxjQgwlc/SBNAgx+Le3Pf2Oz5cEU1R
	 /ZT8UycTCzJJ5BbA+AeFZxXQGl6wxRuRv60rxc4ztDg0B5yZvsgny9fiacuMubn730KfF
	 8Itm4tLeRzG7O3qXzWe3T+mV66BhUoLn/VYPKJoDmxVM0ZykXEVzDiqbmQTUhSxWHKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
	b=RneypiZhUWcZklPov/ccXCE3eGA6fF34zwsb+qVPtl5cemt0OKjhC1KC9/hYAm45MT1f
	 ZJT4CZx2anQl3xNXTxNQhRRLfsIDmfpOnOfpOFv7zXnEXAA+Paz+tJFX2CbwltmnCFC8n
	 9Kld8Ic7I+HyoBdELPMbMlJE5BD6cl2L8LMgpxrvCvJeoXtcHZeDe/2BQU7KYbj2SQ4s6
	 x8Ifk7elVgPl6iNjpefsOBckz181c8K32//I9r6OWDaH/GQ6XByrefAjIMaisKDzk2/41
	 ivC08PePCfm9qn4Bwa2ARfP3zUmPCctYQHLkeNujkGyrrt4Oila0Y2f0BykkiTBZRfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1EC606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 21:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D1EC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc751eddf25so5517391a12.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798665245; cv=none;
        d=google.com; s=arc-20260327;
        b=oN8NLZYQzhUvoM038nA08TXDWgS0Txy26cwq8+uvQpkvmYpU3w8wzzkeyFwS4Aj7Pr
         wduGMhVMmQwdliT0CwChm3KBc0UVfQ8/j1aT5t6I8iD0E7otJmzjPP1TyjKMaASMfs7N
         1+RxVy4AuKgHMxGomGPXLDFUQKji64lIhfqK8kOO6hJBZ/U6Mtq5eWI2HqgIB2cw2sIk
         jXhB4LUbS3h8BWQOMD2QOzRGvmjY5liPEBQvbaNudjSJ1ev+mhYj7p5S9nDnry+rqw14
         MAMbrRam+vSlsjQj9jFbbhDmjEcXSnPrNX00On9VxcUTImgR7f7oHpi0Qn9ESOKbsLZq
         SD5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
        fh=gs6VS4e4jMTzc2lmbPx3WtyVacUqGU38MPQcjPoGq1o=;
        b=cSak8mYHTr5Azh9vy+8x0RuKdAm/CXbdCfyotSK651oaj0Yr1/ho7d+i7hOhpHEs5+
         JSyWNk20hQOoBEvJT4g8UmlRFjHPbK5XHe760esdWNoFQR3UJ4B5eNS6WQAJvcY/jv8T
         LOV+Br7t3WJDxVwFV39Dz8MvDGgWztQgAcM8/NfjnekEOSxAfHnIrJGGH6ZwGZU/KP/t
         75MOpK3z9VnGPxju5h/wgAn8ZvB1c76R0Ctqzk+UeiWpkFvJ4h3mYBB6/nK/t4Qn4YQX
         g9UxM+LfNhec7/RiXUhaFya15Ei4ePflSMKMwGZagH0M32UzfxRFenU8wmq6DMjIPseK
         hnTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798665245; x=1799270045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
        b=eb3mbZOfdMMSUk0SNgK9JQdh0ybeqDOCiMFnilgrIDjtZ15nW+iQAF0w9Nejx/K39v
         /cjxf3GQ2yU9T5CrIbJZjPFZqI4NtoXaLzwoqSoIOLuVZyzq74zCedGStYBt8pv26MYo
         v+WKpv20mdrwYwWy5ecbwAD+erMFPseW6vNSQRidFV3o/7O0CmpX0IHjKZDhaCNx11li
         JzPGhUqZDPAE3c45UUASRzfSERAE1YoEKsOehHqreQx2Q2fp50aX7DvfSMAdiUenrVRT
         6Sk1UCQW37iHJfF+j+971prJXFweImFokLDxktAQlvmYpCK3hoacS1oW0THhItyx3fHZ
         dPKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665245; x=1799270045;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
        b=G65Ue15aTjXYzHxRn0IAnFRvW+q5ouIG2MG9KQe4KdWLeGwwEpS6+3aaMyCCCUNjsf
         39+f5yKrzxfCD9dxvZFFvTFLp0K62xzqfDgQ07Y5Bhi9xMYsExoCMGyCYqPwujUtEdLP
         V9LTdJQyv8hMnB+J8vdShddicTpVolgOuW87CuLH8SSJaVlrHkvMhtyiAQn2L36ZW2K9
         9O8vzwI179f/2sTXJQXYU33ofDWvFhDMCrtm+2BodUC3N2jkMXYpxal6L/MMTJE6P1GJ
         N3cotvKo0CwimskOyGx/QnObTmWLYCdLG9EYKwpIF5pKYGG9ODAEK8KNj7XDTBFrpPTi
         stOg==
X-Forwarded-Encrypted: i=1; AL+hErFzyYM6HmGIQQ7Qme3bWV0I3GuhJLfQr/ZMT+Lsw8zBagfwc0ZSXHvvN1w5Z6o7+HdvsAKv8VU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzZ3DKuy7tZDXMp64u9b7mYx5fed2Hhf8WU4g8rxwJ24kM/icX
	3JZGb9DLaeV4uMzTMOyPS2shE6LUg1LDn86KMzKVxE2IsCdeMfFR9ZSJHjvonpdY8DXUjNvEjSk
	w/4mB5SzSj6A02WZB/G+C08hw9G8diwqT2k48yVWS
X-Gm-Gg: AZFdTZdvuH6YmlS0B1fYfTortuYWx0GvGhVgPUgXIpyhhfwya9lGcc89rJ8UvRwIVpb
	nozCTFp2vNxPhFY3sipp7XgUspm1NUL/z8TECswwMcPT1qvgQOpMjYRP3SsN7hNdg471y9Shexe
	PKh8TFauFhHzIXse49Ns2Vi/lprXpkUFZz/TwC09/BP7HktXEssEQbnkfa6SUMDTYewwuChDFdW
	26Ir6xylvLWZDa64QNlUjw1AezIYRBz9i2koyJPWYorLe3Je2MW2sehA4qkmcIxauvFIMHe0W3L
	WYDxEqqlZn05UDrK8f/tSO8M+zA9YEnVU7c7Hw2gQD9WnxxHFnMRe4L8CtlsnKSlbM2YZH8pZnX
	1YqGv/EvjOB3Qvx6osUUmEK7FoCIaXiJvIlTqw6ODtH9vDNPFrR42ufzVXq7cI8laFnn4iEX4rT
	TYU8M0Qiq33wh9LZPA0A+8YSP7zy2pOQ/X1zLO06yCUTinSs7v
X-Received: by 2002:a05:6a21:8b07:b0:414:98ed:1100 with SMTP id
 adf61e73a8af0-430e02b1723mr25686511637.57.1798665244900; Wed, 30 Dec 2026
 13:14:04 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218071846.497170-1-xmei5@asu.edu> <20261228181028.072744b5@kernel.org>
In-Reply-To: <20261228181028.072744b5@kernel.org>
From: Xiang Mei <xmei5@asu.edu>
Date: Wed, 30 Dec 2026 14:13:53 -0700
X-Gm-Features: Aa3M54rH1Wqdq1HTLlOU_VRYXOscmYwBlXamQsx9vwngaRaUzC7AIXrN_apdjBs
Message-ID: <CAPpSM+TbbvC1Ar6y=9vMcQAqR+WDo5sp4M0feqPwkm=6O2uJGA@mail.gmail.com>
Subject: Re: [PATCH net] net: core: reject out-of-range mac_len in skb_mpls_push()
To: Jakub Kicinski <kuba@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+0c01f3aae4ccc28c@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 7:10=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Fri, 18 Dec 2026 00:18:46 -0700 Xiang Mei wrote:
> > Kyle Zeng's "net: preserve skb header offsets during headroom changes" =
[1]
> > fixes the same offset wrap, but only where an existing skb head is grow=
n;
> > skb_mpls_push() is untouched.  Here the headroom is reserved when the s=
kb
> > is first allocated, so those checks never run: with [1] applied and thi=
s
> > patch absent, the reproducer still hits the same out-of-bounds.  The tw=
o
> > are independent.
>
> IIUC we're working thru the headroom reservations and clamping them,
> so this fix is not needed. Please repost with a better explanation
> if I'm wrong.

You're right, it's not needed.

I retested with a9187d012cab ("netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM
in netlink policy") applied and my guard absent. That patch works.

Dropping this one. Thanks for the review.

Thanks,
Xiang


> --
> pw-bot: nap
