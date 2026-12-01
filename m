Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110512;
	b=PYK/BnvF2rqFIoN4oGuVsKVu9MZUUS2iGvmMVDd+gnWp85+oVi8vTkrg64UTwHGA78Vv
	 RBJrzUvEF5XAmX0huIOV4V/uPYyaB85eFadwEOB1Z3d06Q1Yl2ugP7ic1o8utH5erYZSt
	 aD/05el4QMZJbMZIhfFRDH6O83/xl75J3sOryw0Zln8KOYLb/nCNsr7PH5BOUg1bvhUsk
	 D+WtVaTNqXYLTqJo89/R8Zcs7uxdpVvOfAjGG1kJM22FLoiWRG0VzZB8ySq/kp+4CBgRk
	 l2NLCYBKdowkJ0IeG21rmuXCgrY5Ppl7cDZ7MYGh8R2Q5VOjvmV0d5V/REbKcCwjK9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
	b=4JjBfENxo9fMmTSWuEVypJLaL00d4k35Pz+eJLuVktZtuPMGeZkKA4dhQ+As8NJIKX9t
	 dj1gQwJqxEheMlElM5PHTl/9zSGokdjcX9BRIxvV8zL7cnRjKEZVvttIzqwZBd7hE2CFw
	 1fob+qLS/K3ZKJzkkPbzSpFEkKnuAg2AKIq2TjjvEydltbDIp8FIVhT06SZKMc+WBpuV+
	 wP9OZZx+3E3/6TOLEv8AKzVQAqN/HRvB3J5VPLREnLsWoGyQvDEKojB5sjbYxzb96vnho
	 OoA/qRrEKfps/303PsRPxNju21sZAHsyZvkwfvBdzT+Dijq0JkEKxrxmiIa4IXU/J4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsIWmpJR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.74
Received: from mail-lr2-f10.google.com (mail-lr2-f10.google.com [74.125.230.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EBF606A690
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6EBF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsIWmpJR
Received: by mail-lr2-f10.google.com with SMTP id 38308e7fff4ca-3acdab5afe2so53513131fa.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:35:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796110510; cv=none;
        d=google.com; s=arc-20260327;
        b=pJqP0EbRmSqoqgW9Gp/Lwl03I0M3ogQ5SENruveE09Ri0aCW+J4UaULTqeZhL09q42
         hoxtp8bG/s9k0Iyy1QGK1xbjyJn/cpxfp+xg+heIvDklytp5vykhkftNxW21pd/VCvhf
         QO21Cc2gAyJAND8kjFMfjfHQ1NMJRFb5VbOiAZCVAdn/6LDfZAh8Hj3YWz6xEWs6LFrc
         xkObMuqRsGqmbPUhN2Oxc6fJiYjWZ2PlVs0+N8pdkM+bsGs4hquRG6/nlyTFvrpxFePF
         PqknnLLJCL8T9duT3jLKG9yEcZ6OFOcJhrq8UlUkv7xhiO8gE7Irq7eYCDuXK3Ca10RN
         pX5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
        fh=IMfEPi23LyCCXEyvQl6UJOMOf6w8FGxT5hKOIUJKqcw=;
        b=h17gw/MFhT3fOmS5DcFIGO5AfzEhSis18t2nxud/0nra3pOTt1aRmgJaGsdbDjH/Au
         frWPO1+llm5uSJHBEWYUXScB936xcY2OmTiVqiZ9LooF4+BmYuEHyVcz+LMCJWYZRKpR
         ou60VNaLRglytlRccsRvQf+w+VJJYiOyLPa7MzL2YuKJuzTopfwWejUTE4fGuCBYWPFC
         pmM7KWx1HwlbbSAKvSi5vSZeTjWElntbP6LnSpH+ZUkBaTwcqlsREptCs6Oojl/E1AY2
         1L4VZy1ZgutzlBVOMsjXMD+d2YkBNRXxT7zNyQSxJXA/8WCzKK8EnATsdgOgrIKfAl/s
         02pQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110510; x=1796715310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
        b=DsIWmpJRkMK96skEJK2rzXGbMFyaJte97fb4oJWbVs3YrnkZevIYmVcP4XD7yQnAQ6
         aSitn675+xvoWhViCt5YKBqCFQIOt3eM3gkrNkqfyFcx/unOkIIvS4ZK0IVGqsxVQJt6
         Y//ojxCtk5/tV0vxxdM/dHyiEZ4vqnhYVxLHuYmD4QaN26ybHCcvGgckyVskGf3d8uHn
         3F4d/EyHupL0x4jP3v/CmkIRXahtC0HtmeqHlNgRWxi49VmS/32/q0OSpWIMHVyAkWyM
         WUeKa05KLyvLm4yDAMnl2/UwtTR7XbGsR9NBsA3ZZp1pe/RzhDRvnSC0MfX2BgBOhtHd
         jFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110510; x=1796715310;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
        b=mcAKhdbA9cQoEes4JoPn7vvt5eGZfzX6DVOpERpDjZQJLS0n8uKS/6lmzgXpNXLXBg
         akqKvMx8FwlHPN/2nW5zComxMXn+OJhWUsdOamyj6K1V56hBY4AOs5QG/Ip45SbqMW/p
         ah4W1UbUrljSKJg9/Sc8gQYKny+Icie80djlinNtvuD3KMuGgAPWsi1GSb8GYa8ZtOgW
         GBeuYaYMRB93hofrwsD9qjOSoS5v7MdGjFMCAiOmpm4qxc3P3QuBJL1VXRmOPXKkVjks
         kW7fYk0n/wNaU/YclOz/A8MakctDSgKV8AVkdQexzahEeD08c6WNQ5vTbWfUthavNFdS
         Mm1g==
X-Forwarded-Encrypted: i=1; AL+hErEjcjkX92EgAlhE8Y+4fCDJNKhU2D/PldO0IrWIx+nHdTTQd4ZAZ5S9PpPAWkzceTNOvck5BQs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0/tgdl34fngcEKQCBJ3XBPTi6QoDuTYFrVRrEdscXp0ivSxK7
	pfyTl0rwm+Psg6NE54aDrpD3H6+B5azNRIsHRadhXAWg3B62UsIWXRA72nVQgMXhtLHjvTiHErm
	88D6H5sy84o4GNf5BMIb5nrFwpYHpvns=
X-Gm-Gg: AZFdTZe4KX1Dr9HtRapjx2wpMJV+IEFTk5tJIDrmKWdF1Z2lfjxmhz0TSj/O1wTzih1
	JyHXX5BuksQI+ZDJQjqHeV3KBbuvVwwqynicKYHJg9gjHA0jJj2gBa2xDRpQlQgQF7fsS+0bcQE
	yG2aNWn7JrwQpxpHteHswAcuFu4iHf1np5PolHAa1X8k5KXVrQbfnBeY49jyavLJWQFgc3yCUqi
	/v8sZQRmlQXSzgQnkE/+VfXXggtzWAA6zG/g4acYEgA61cFBGVYBOiUnR9s7rOHv13VcEaIXBOB
	uyovzlcLDD6Tjbtnc93n2HfyLHF9eedYIDESHoOAkqEeIOmYyc5VipUIVEuG49OPVcnR+guv9Mp
	ANd47kRnas0gC+H8FYqu8h06tfpn/4YL0v0z2G/Q=
X-Received: by 2002:a05:6512:1282:b0:5c3:3e1f:54a4 with SMTP id
 2adb3069b0e04-5c33e1f5582mr5517569e87.27.1796110509843; Mon, 30 Nov 2026
 23:35:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128143710.811389-1-bsdhenrymartin@gmail.com>
 <CAEnQdOpWPRRjNepc4zoL56hQqPFr32UoUbuaGmHKj8TPRkADjg@mail.gmail.com> <awtP0lW3xmefK1Ol@chamomile>
In-Reply-To: <awtP0lW3xmefK1Ol@chamomile>
From: henry martin <bsdhenrymartin@gmail.com>
Date: Tue, 1 Dec 2026 15:34:58 +0800
X-Gm-Features: Aa3M54qRhnKyD7F-rWxmWImDvrDg6txzMlUMBIFcHG3Hg_tvLVrePI2xdeJG9I8
Message-ID: <CAEnQdOrbc=hkgtq=Xg9_wfZof+yba-nciuemnKV0hPc9NLfVJg@mail.gmail.com>
Subject: Re: [PATCH net] netfilter: ipv6: fix out-of-bounds write in fragment reassembly
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Florian Westphal <fw@strlen.de>, 
	Phil Sutter <phil@nwl.cc>, Peter Oskolkov <posk@google.com>, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Pablo Neira Ayuso <pablo@netfilter.org> =E4=BA=8E2026=E5=B9=B411=E6=9C=8829=
=E6=97=A5=E5=91=A8=E6=97=A5 06:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Nov 29, 2026 at 01:04:26AM +0800, henry martin wrote:
> > Sorry for the noise - this posting is a duplicate of
> >
> >     https://lore.kernel.org/netdev/20261128144437.819730-1-bsdhenrymart=
in@gmail.com/
> >
> >  Please disregard this copy and follow up in the other thread instead.
> >  The patch content is identical in both postings.
>
> Yes.
>
> We're now see a flood of duplicated reports from "security AI folks"
> that do not follow the mailing list.

Agreed on the noise. Would you mind taking a look at the bug itself when
you get a chance =E2=80=94 that one-byte controlled OOB write looks like it=
 might
be usable for privilege escalation.

Thanks,
Henry
