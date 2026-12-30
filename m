Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654586;
	b=WzJrNeFK0qe1Zf+SeeHL+dk8XzGAqcB02/T4Gnt41orPdTow3sSiL+Z3tdMdaYDvI6id
	 Q6vShFgviGcRq7PuOs1ZYGS1sT7DAeqsJ7DxvI+0itGUCo092eYIfIvOyOmMOSsOrIlqg
	 MpZaafDeoA5ybKri0XNMc8KKr46/qreSXz4yyNgH/jfB3CNjOHUMl/SZE3SeWzFN4kIkH
	 6/kVzkCahJ9g8GB/cIeZHqTfsgiJyyYHMW+8wFIQab+IHsmn68B7FcRO4unwxO1+c55+4
	 +Miz5gUnHY+uzP7Ak43cDDpqAzI0cW4w3iLijKD6bcTwYjKRXjswn8oRgSByA9iuuBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
	b=AEgFASWi926+3DSp6ucTl6Pej7M8RiHVQJ2GS7PnALHAd+TQKNbPoGp+9JTsNteS/EbP
	 gfXRRJsh1H9mT0V1Oe1+A4Aydy//iXmXqEZNaGc9L39E80CMarIkWn7aZR3LhPHCQbnPS
	 wNVoY5M+n6yfekzzWAs6wdxf+CzDmO7RRzg78BSqStnJTxsAZV45/L/DgwSo+HfIypWcY
	 bgu5xTc14PY4g6Nm3H2GiOQhWFg9lCI094bPrgCaHY6ZaKGPFuvygEAJNPYeEEcKCnQtz
	 MxYNQWJzK0pVkoY1iWRUZd3x/qL6+gYDEwQLdQPTdB7qVwV4b3MiAM/WzOleSRsxTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=OZg7LbB6;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB26A606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB26A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=OZg7LbB6
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c59fa9b695aso1069674166b.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798654584; x=1799259384; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
        b=OZg7LbB62dvVQFRHC9z1aZYQahUyX+L9ZbRLYkeAXPKZfmNnP3uhUXcErsU8pAhEIB
         ZopqlOQCYfbT5CmJ/6rWhqv2vQ1VgeVq1MJKKyLxABLV7yGyoWNiX7OJCvTMDUIRUDI6
         ilhMq0lYwT4Sq4v0bwOpZFse5OuUlBtVRULBE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654584; x=1799259384;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
        b=QLmuUe3M084Y91QdfRFnxhnK12D9qBqtI1ohYuIBuTULrQ5UD8El0c0fpdOINRPK9c
         GHdBv+R+zUh+x56jMJK2FgE2n+iS5+u+v/sY2i2R0SKqpwHKIFmH0iOVCixppJa8PyNT
         ctDU6Zx3egdsfH1gGuzX8f4QMVvIzWI6+LItk/Oi9GiKPeu0rsCreOWk2BjcOmB3703j
         lWB/wopX/msB4q89+ZpjBGwm+yLiR+Xxs5q+zzuVkO3lC2M0pUgLCRGQaoWxpyhWpdEI
         8Byx7nRwuVwFGZQlb2Q2KQcKQe1wZlRFYQpP5H8o9md1P8ocLiCo35o00AQfes3lHEMp
         /ivQ==
X-Forwarded-Encrypted: i=1; AL+hErFc8wmniiVFmotFz3Q6c0qK/QUfCRYL+7sgRzS+kSDacF5YN57eJt/J+pEDg8cs319Mmf7j4aw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRgSbENGRN9DdqGDi7Jve9MNqDxkQKI/wc2/9dMuSmpGN+T8X4
	BIn3ix7O5X9ZeCH9rM14RGlU/V1ylhn0ZHfm5FrdZbL8+459MOeeagred0tXa9jnuyqxTU2eHwJ
	WzzLXWv4=
X-Gm-Gg: AZFdTZdm80iWAwEh83l9ockqTYw5umLIbrJVBXSPH2+Eg13hjuix5tWtaNw2d0KCj4g
	Q/QiMKxGRpABuwSq/sO2vn7mwGysP7PQdJMn+708bUMe1lj2GsZLncdnyPaxsIiApTAfv84A3Vr
	9nw/HSqNdjiotyQayBkMMBfYt1TFkTPefN4sqsLhCX0A8FLxk6/aO/69Aze/8CFG0b2Xgt3kqJN
	M6cbCsBZalRlHZUcdlN8+EfECnIOXx2DjLOI2NneQM4EQZ5A/wDnApRJHR7vA+qcDlND/f3M4NS
	itnNCXIUGtVkR8XUH/SNGbqqoMp9jiSGkc2Hhd9QjWSYUPpktm1pd7bJsi7Ljg0vHJBy9IpjwOo
	oAAkjxOtjG1uYHPnwEvr8rRle/WiR8F7LhnslNdzQRhxOFglTVqKNDYse3+xoW5U6McA5q14Rrg
	nCI7S0XB/dbzBNso3OoYhQk20zHDAeYyigAPXID+GVtrNKBWcTG5Va9sbpgqScYBiAstIvQBrip
	QEtGJgSvG7BH91K+37FKkykrWn8OzwMG+AdUa6kT0kYImiogrUUbku5Y5mvYW2rSRLn3+4GMZ2V
	Gnq9mLpZsB4MkNH3LIfxeYswAK8GweFIKXLFVk7WEdQGyPjO0hxq/w2iN636yx5PVtLqrKISmWY
	W6kjHyyxe4w8xCnVsz/Es3yHd
X-Received: by 2002:a17:906:c10b:b0:c34:e9fe:82ed with SMTP id a640c23a62f3a-c59ea80ccafmr1620724466b.28.1798654584090;
        Wed, 30 Dec 2026 10:16:24 -0800 (PST)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com. [209.85.208.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm1011343666b.50.2026.12.30.10.16.23
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 10:16:23 -0800 (PST)
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso6012003a12.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:16:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFEg9sp+DeYOnfEh4iTACGPQlXO5hYS24uPJYFAEozSK42PnEIvmZfKOJXUQF8WTlFttuA651U=@vger.kernel.org
X-Received: by 2002:a17:906:7306:b0:c59:890d:92dc with SMTP id
 a640c23a62f3a-c59ea825042mr1495237266b.39.1798654156906; Wed, 30 Dec 2026
 10:09:16 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230094131-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261230094131-mutt-send-email-mst@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 30 Dec 2026 10:09:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
X-Gm-Features: Aa3M54rXRoFaaGt6sC1UnIAB0Gz6UFVjYeEF06GTc86dMWvVM0USJM-q5mkAUfs
Message-ID: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, bobbyeshleman@meta.com, 
	cuitao@kylinos.cn, flyingpenghao@gmail.com, flyingpeng@tencent.com, 
	oss.patchbox@gmail.com, physicalmtea@gmail.com, pulpannie@gmail.com, 
	stable@vger.kernel.org, stjepan.poljak@gmail.com, yangguikun19@qq.com, 
	yhlee@isslab.korea.ac.kr
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> We now correctly account the vhost kernel memory allocations to memcg,
> which is the right thing to do, but of course there's always a
> small risk of some misconfigured userspace somewhere breaking.

So this merge window I've been doing LLM checks of all the pull
requests (ok, so some of them admittedly got more checking than
others, but they all got "some" checking).

And that check actually says that this

> Tao Cui (1):
>       vhost: account the per-device kernel allocations to memcg

is misleading or incorrect.

The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
about vhost-net and vhost-vsock too.

Following the message-id in that commit, the original patch actually
*did* change those other cases, but this commit only does scsi/vdpa.

I've merged this locally, but I'll hold off on pushing it out for a
while in case you have a quick fix if it was a mistake.

                  Linus
