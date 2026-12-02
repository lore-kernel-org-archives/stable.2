Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796224736;
	b=N0xcNHttglElBqzJ3kHCtpWZz7z5ddKqSHIDjydNbGb9sQlHGTqbF7Z9oRpd/G+rl3+L
	 roVDAQAH4/cq9oD9uuLJSeJPBSc4hu8k4NKS/hnD3mvJ4teQcxIpVZrp2GDLGWZWLUWEJ
	 9Zth2YYARW9TBlibG6l2gJbtjs/5EZgN0I9SsHwATx3Ta4p2tFnQofV+N67/kj41/OAIh
	 wYyxSgPLl+xXLlfIrmbfiUE9i9dQKYWmCj+EdNEpQ1JCjXxXUOKvXup88s8NWxDTW2Odk
	 47YrTq5m5cYxtLbW7bpccy/ik5dri0hxyKqAJVDdauSf7BJ2CiRjfH/z3ZKya1kGQPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
	b=w7VRh4RltRO7LknkIWZQwOAqAOisTlls/2E8vKrvv+SZBT2HNHg6sw0J2GqULy9h4K+4
	 OrFJmNz/O9H1e4Nbke8PCZJ/wZJK3uBy5eh8byMUFQPP7FGKuqqze9UgA+q3ZMhPGpApZ
	 S05Fn1TLosRWooHvN5Mft1ttofFnjPsD1aWWSMcM4LZ+FrsnNNZk0fAZ+rbIiGF6TedPR
	 QSHGlkjzh4ibc7NCx9ebTHH776byEtK8wVhsQPTqZjl/S1LRMAl+uQlO2b7in2kqT0+Qp
	 FF56dE6k2p81gwVU61GqNu7G0t2kz/xv9ytdnDj7IyIn62rrgwgPqP8MXfOlBBMoylg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyN1meaF;
	arc=fail smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE00606A687
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE00606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyN1meaF
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f20b304c0so1177093285a.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796224735; cv=none;
        d=google.com; s=arc-20260327;
        b=nkVYlLvx4MG6IcYX6HJAWVKF0rVXzOZ8HkzV2LU2He2+BNxq3872EJA9yesbwTcKfD
         JXRmfRPMl3FYyipSlbrj4fCZlJiixJUvf48W434r79E3ueZxkRsEegpqp9LrXDaqDWTH
         hZlmd6SKjOf3EeQz/aiUp4anUIeLuP3/wa+8MK2r7gbebdhGz19JcQy9kuQXhkJdAyqg
         F2aAH1AuHx7fWyWU4cpWn04FUhxWpKfmp1BLtJyb3JhRDgb6sN28KuzZvtn+IvJb/B3i
         qFWZ9l9PoH49LTbIwl6CqZUS51zFMv2qIgoVJp9S3qEjqST88QvLwBkbMTUqiNYSadw2
         Hk7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        fh=+3qrz55eCRpTMYLCLlWTDTFoA1yynwZgxBiiDS427os=;
        b=ZZQQcAUW9bFjGR0j/3pTZLYqL5pgk94YLkbpGQNZw416a1kjwX7hJMGAFtuvKom9ve
         zMNmWuU+/U51VvKZy8PQEwG6Nr78ji0aRTV1eSNrpR7Dn7QYtbn30+6/QHqZftsSUITH
         r9z7ACiTq/FjiC5/AuyojB+tEDZnyhvLkSoDF6BA/hMfi1QWt31d9EnGQDQzog1+soL0
         LnQpfBaRwao9dfVKPhJBsDz5Y9q79jixEanbQKY5B3gvVXnfFjFegckpyojg5At+iPCk
         t5T1z7GY1TW71UQ/WtV8HuN7x8WPhlY1HQlEA3oXAJdLtlLaVBagy9rAFCj+ziOhB0m8
         xXvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224735; x=1796829535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        b=JyN1meaFEYdekoxCT8sUj3JLDgGdTAjn0UD4al/TqyeZfoUbpZC6qoTrRmFTQ8+/vq
         uQ7kGmVux0Qic5hf/Tcus+xknFmwwqG+YceiOc+G+yo1ElBhNCec1n+9lr7bqvTOQWaM
         /gVTefgaxZJqd96La8Em2XyBo3A7ErWy1/6dsz6z8w05Ou08fKYeT+8ySeYOwWVOmZwI
         ina1SXvBNmosrxlalTxDj8IyKadsJd+0OBDVHGwAfz+m/QV2JSCXcQlYf+QSGAsewJnH
         95xg/xLyytvNOTpA6fJ181oBUhx/aGlNq9cMT4NUALmMlcabGBTwPS/T0XWFPTDLytVt
         4ATQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224735; x=1796829535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        b=GlpBIlyb/OZYNHATq8yQzrzw7jMhh19rTdOD+TYtwafzEwegCg94LiNxPrwAkQ1mNH
         9tFG0Ol57udwCeJdZGvoqxd/CdUAjDlK3gbOs9/sgD9BsG9qp0TI94C7GdXecpvYod4s
         4uSUIzAuLirUassTItATP35AnxTh6KoeqSWNyREQH0CtWNYbR2r4yPSARxo+h0umHj9I
         6LiUuWjeNZG/rfQobXSUqZtE9rb9DxIHJg5qx6lX+Hntp6AjMihok2hNVSpuVL9fhl+g
         9amFNW37XqipKLs2xkKIJXGqx4wdayD1kfSuTv80P/F/QbxUYKR8asIfw+L18KG2Rrik
         iOCQ==
X-Forwarded-Encrypted: i=1; AL+hErGG9h1/e2P3lk337lAzbZjXeJVTQKSKvPptKr6FheDtynDlWmBnOZBBZsGshJBriF5S9ZvtUzw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8OeJULRLJSClO6hIjVvgWGg0yHL7JshDdbb4TykvJHANhpf4M
	MTq3sqPzWhhZT3vQWP3YUV0trrhvzK/a+1djCOXJvyxU3s8QjxnXiGe/y2GNPu0Qt4BhoW/RrPn
	VRkdj65OEILKtvVTKffYRhLqhASR2ZVA=
X-Gm-Gg: AZFdTZcUGkgvxzM66X9wg3kWqndyPZF58Mub7ppLgk+dTe8YtU74g92x3Mm5W0qroan
	HFl8xX7QXRiiz0ud5gM4xVkXl9orMCzcNzZefy2rRdH6UT/Nweiq2kUxwpVd1hzuNUJ4ain34Hl
	wRo5d9LEbcEKf8i8Ky189xnlokt3BT1jQMrCFpnbx5Zl65Ty4iILMyCnRQBbTlv74aODxv25HkD
	1QzI46c6CavE4s1A+hF70ocXT9CPt6EESUb7kfZ1mcpqlpVLjPeNYIkTWig1oX6N+5IiNRQveFJ
	d8qHJot0otrU16bVZmS7NmsO4+HpcpN1dNxeiOgFhX4T6NHVkwV9HN2DkKVWVP6tpLWI9QO2SHV
	TzpDQTn6oKyEJTJoFkXr7Z7OZY1s3tR1F+oB4nSOsoytFv0zMNwDrCiX8Z6rbaqtpRKs22Eo1YH
	Vb9R9JXDxjnik=
X-Received: by 2002:a05:620a:40c2:b0:949:5db7:b32a with SMTP id
 af79cd13be357-949ba9be85fmr7395258785a.43.1796224735428; Wed, 02 Dec 2026
 07:18:55 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 10:18:54 -0500
From: thanhnguyentuan2007@gmail.com
In-Reply-To: <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org>
References: <20261202041507.603-1-thanhnguyentuan2007@gmail.com> <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 10:18:54 -0500
X-Gm-Features: Aa3M54pULijQ6pC4Rbj0yt-yRP2HCr0nunv3l445GPz22V19Z4KupPAY4-gIHro
Message-ID: <CADjmwVVbxqiZg1eQcCVfhDSJ6u+df9q13TRQpMACfNYPdR3FRw@mail.gmail.com>
Subject: Re: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bart,

Thanks for pointing this out. Your patch is indeed more complete =E2=80=94 =
I
missed the dangling sbq->ws in sbitmap_queue_free() and the
init_alloc_hint() failure path. I hadn't seen your patch before
sending mine.

I'll drop my patch.

Thanks,
Thanh

On Wed, 2 Dec 2026 07:02:33 -0800, Bart Van Assche <bvanassche@acm.org> wro=
te:
> On 12/1/26 8:15 PM, Thanh Nguyen wrote:
> > diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
> > index cc7ad189c..620480e33 100644
> > --- a/include/linux/sbitmap.h
> > +++ b/include/linux/sbitmap.h
> > @@ -185,6 +185,7 @@ static inline unsigned int __map_depth(const struct=
 sbitmap *sb, int index)
> >   static inline void sbitmap_free(struct sbitmap *sb)
> >   {
> >   	free_percpu(sb->alloc_hint);
> > +	sb->alloc_hint =3D NULL;
> >   	kvfree(sb->map);
> >   	sb->map =3D NULL;
> >   }
> > diff --git a/lib/sbitmap.c b/lib/sbitmap.c
> > index 4d188d05d..59879e27d 100644
> > --- a/lib/sbitmap.c
> > +++ b/lib/sbitmap.c
> > @@ -119,6 +119,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned =
int depth, int shift,
> >
> >   	if (depth =3D=3D 0) {
> >   		sb->map =3D NULL;
> > +		sb->alloc_hint =3D NULL;
> >   		return 0;
> >   	}
> >
> > @@ -132,6 +133,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned =
int depth, int shift,
> >   	sb->map =3D kvzalloc_node(sb->map_nr * sizeof(*sb->map), flags, node=
);
> >   	if (!sb->map) {
> >   		free_percpu(sb->alloc_hint);
> > +		sb->alloc_hint =3D NULL;
> >   		return -ENOMEM;
> >   	}
> >
>
> This patch looks more complete to me:
> https://lore.kernel.org/linux-block/d8da37180d44f60c0d4345683bfa2e3a2cfb8=
335.1795999192.git.bvanassche@acm.org/
>
> Thanks,
>
> Bart.
