Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165118;
	b=VSSAqNOZKXji1yMap0KZcUF/9AgDYQ6bWqg8gKGtjjNtykMe2pS2sHuxY4crLpUXMnB5
	 Op2Aofgp8a5Hx5rSFDNtSYTjtGKBPQbvJRJE3buo1i1DjwzhnqSZfeBblvKATeQSKiNiK
	 uth2GbySWwtZ5kQ8YUSf9hZ5crkXFN2l6TJP+trGB29yC/eTqy2smqy5Ta7g1eSw/a9Y2
	 W59UJKJQ36fT6CehdnxW0cQitNLQPyzNBzYznqg17T2DLTXNNGrc//pGaraX+4yr2tQlp
	 vWQCUsM218iL1lbnhc1y5iPorvrTiFTjMenQ06tT7CJ156jDA4xizYTlAVkuU03JM7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=fZvP5btlcHZCTMkidjnltUANqRWVA9IZT+VfFpzajBs=;
	b=HAfUa4ax2YF9qt1IJnt83S+gmXyHiFy47zxPpaumHw4YHrg+0mf7y78/1/r1qs/LziFE
	 F8p7ss+jffyi008GWrXLXNql3uUntg+blg8mrqxvMjPnvz+cuwkgZoMvpTnUXonjWfbpC
	 4MnT43YKzzJ6vGx2AlIPHMRSuGVi9rRVF78p7Zj125cKY0qXsWiOx/H8MN/F0XrKKjhNU
	 aNSTT/8UwU3Fg5NW3gZ/jFOI+C8+p8kvFfzgs+aXVVokvFlcnZdlQKmKRyJDkt3k3mO4h
	 RtPcsdR6srwr+L89fULe4sNCl0nviJ8U45SEqKhmvAWi4n8IiVWUtMiUljk9vvFsL3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=ntJ2vrzH;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B83606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 22:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B83606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=ntJ2vrzH
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso114157385e9.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 14:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796165116; x=1796769916; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fZvP5btlcHZCTMkidjnltUANqRWVA9IZT+VfFpzajBs=;
        b=ntJ2vrzHb12eomE8TweoBPvz73f210r7aewzQBFmUl+TV0T6SXFE14Z6pe9wOI2rL8
         DjUuRBYpITUBu6liDTVWD7Z62M8JcE9hLH+wXIxPlpjNZpphEqPQGHschreoebn1qCar
         lwxHXIKDqzRrWmAewYIMEYDRoXKa4DfZjm58rolRXnFdvssgWB03DQJSEu0dCl6lE0cA
         kTqT10jZXGaKHyDWeO/z46amPaGvNs0dCD3jOxa1p5dYn+F7YutWm2qKQTBsyBL1kXkg
         6Y+paHihKpAJSAoO0U+h7CqCGOXLzmY1Zg+tFADAHwIi0uTF8T46KSMwHZJdw5EA4HdZ
         fhYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165116; x=1796769916;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZvP5btlcHZCTMkidjnltUANqRWVA9IZT+VfFpzajBs=;
        b=D2J5iz8jk0kAis/mZypFpjLMAGq4vsVp2D7OGmOS1d6Oxpr8+ipiZOkHwlXYluMBJX
         S9i6C8gn+CrD5iThb/uB75lJvkfPfZQRQozE1FhGOxFBinBGLwOJJkAIEeE9kfE1a6r7
         w/TdDd8z0s14BeUKNgSpC2JBZrPRkAj4fRJ/5HaFlvol56Mt13ZzQoygm86QG0uldn/L
         gkvjrAi4ro86NIFkG6uY4DB0RQ1ho83WUGv3WgNMMHHATC+C2bOkw/N3K1NlxGOHDh8Z
         sbDfwQuUeh1o1SXXP8iFS7NMQz6xw3jV+Eb1z5wyPOACdUzxIW0SbGEbNzDistRMoDu/
         0Shw==
X-Forwarded-Encrypted: i=1; AL+hErH4wAhcHn9ZFp6wwSuw9iEL6qrSUFhahMmdgm3gkDqQQQJRk8rHz4pVXnocEHZICJlQUyw7Bmc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qz9n1LiPOdY1nrpmmrR3SnR14cf4DwcC1S4Fzb5yYk3uZry8Y
	lOBi9dUcjahJXd9qAGtktO6VSRY988b6k5EPOhzXFsicZN+q580r/+z0nHO5r4AI3cI=
X-Gm-Gg: AZFdTZcTFEFcStAHeRH7dagiOykRi3bDVitGRYO2foTwwzNN4egX7NhUgnSuTSjf5fW
	CRO5k2ZPLwK5HPflnej5+Rdsm1K0pDRr0NEl4B56FnfKB2L9pZ0tyzpqcrzR6dvNGV4c4uIU9WS
	+SmIvTys7eq3IjbBrkWDmuDfJlQ/asQXqLq6U1f71YQ1u1AHXG+3t/ZtlL/7O9YVGYTV6mOkbMM
	0vvABqQRZO8YfqyK+EZZyDy0He/rgcJRHWcg7WpZch68kplO3X73aN4Z0hzUlrx5OsEZNjl/952
	UZBhv4VCyGJ81kXTPDAK0ACkXy7RFNo1VGLNZy2K+OmoDMwZBlwwVX2LiqntmHvWjKABn3xm/Zr
	apEtHNayBcgMYEJlBAO1iCMaEj+KXVSyorskW2KmuGD8Tpc6NBZI6y/VSpex0veXqzMKb5yQ2lT
	sKgXc8MZGrL7FH8xVChugMoVMyBstm/AK/1CqCC8RjAPBRI1N/Uygo1x6F1mwJ4lWreH2icAa8O
	o4DWP+HzE+2+ZEhZDCej1FfF637US4EkMv193O/r4vVYR3R8Rb7FSWWJXtlKbvFBGDg4JIIWewa
	9be4F4LsTTr/Odm52tXKxdXoYL3pbBJFuUuMD1Lx/p9y7D9h5ia+eZoFyB9/mOcVIqQIVg==
X-Received: by 2002:a05:600c:64c8:b0:4bb:6848:d433 with SMTP id 5b1f17b1804b1-4bb8881d141mr725564475e9.26.1796165113221;
        Tue, 01 Dec 2026 14:45:13 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b2c5sm1014413825e9.5.2026.12.01.14.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:45:13 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: David Woodhouse <dwmw2@infradead.org>,
 Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>,
 syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
 Tristan Madani <tristmd@gmail.com>
Subject:
 Re: [PATCH 2/3] jffs2: clean up xattr refs in jffs2_del_ino_cache instead of
 BUG_ON
Date: Tue, 01 Dec 2026 23:45:00 +0100
Message-ID: <5hmscKuSR3ughce1aoesBg@sigma-star.at>
In-Reply-To: <20260501110246.50647-2-tristmd@gmail.com>
References:
 <20260501110246.50647-1-tristmd@gmail.com>
 <20260501110246.50647-2-tristmd@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Freitag, 1. Mai 2026 13:02 Tristan Madani wrote:
> From: Tristan Madani <tristan@talencesecurity.com>
>=20
> jffs2_del_ino_cache() triggers BUG_ON(old->xref) when an inode cache
> entry still has xattr references.  This can happen during unmount:
> generic_shutdown_super() calls evict_inodes() before put_super(), but
> jffs2_evict_inode -> jffs2_do_clear_inode -> jffs2_xattr_delete_inode
> only clears xrefs when pino_nlink =3D=3D 0.  For inodes with nlink > 0
> at unmount time, xrefs survive past eviction, and the subsequent
> jffs2_del_ino_cache() hits the BUG_ON.
>=20
> Replace the BUG_ON with a call to jffs2_xattr_free_inode(), which
> walks the xref list and frees each entry without writing delete markers
> to flash.  This is appropriate during unmount since the flash state
> will be reconstructed by the next mount scan anyway.
>=20
> jffs2_xattr_free_inode() already exists for this purpose and is used
> by jffs2_clear_xattr_subsystem() in the put_super path, but that
> runs too late -- after jffs2_del_ino_cache has already been called
> from evict_inode.
>=20
> Reported-by: syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D44664704c1494ad5f7a0
> Fixes: aa98d7cf59b5 ("[JFFS2][XATTR] XATTR support on JFFS2 (version 5)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---
>  fs/jffs2/nodelist.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/jffs2/nodelist.c b/fs/jffs2/nodelist.c
> index b86c78d178c60..9af269b78b241 100644
> --- a/fs/jffs2/nodelist.c
> +++ b/fs/jffs2/nodelist.c
> @@ -459,7 +459,8 @@ void jffs2_del_ino_cache(struct jffs2_sb_info *c, str=
uct jffs2_inode_cache *old)
>  	struct jffs2_inode_cache **prev;
> =20
>  #ifdef CONFIG_JFFS2_FS_XATTR
> -	BUG_ON(old->xref);
> +	if (old->xref)
> +		jffs2_xattr_free_inode(c, old);

jffs2_del_ino_cache() can get called under a spinlock, but jffs2_xattr_free=
_inode() down's a semaphore.

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


