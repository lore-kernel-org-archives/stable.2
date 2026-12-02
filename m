Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198560;
	b=WPOgTbK4TWwoOCzr9ljD4aGd3ULEO8sInCJoXTlJ/pzy0qGi8JhUhqp+GA4cBg19efOr
	 fOMXi4lgyZtZ5di5rAqCaEHbkhwnIpva3tF/fKMnzLdufOnQqKuAzaiURnIMMYGqkwPFX
	 LyXBMItZ6N/8pib3GuzuzEi4P9Pl6KzYeJdC5lq7Q9uoz3OwVWxhoo4EVApDRqIzm5nk3
	 rEZa4gof/DoeopBMBurkErZkyBcVDucSVje4sNZLGL4k80vr5sCac5NcFFfR+5hrsakdZ
	 7Kzg5HWTbgDYzBcH81UGfpKRflGXNOzxUJ2wwryP91okD0/Qab0R9k7FeKj1qHeLIrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=RVA0rxhpPtuUTQpGbd3QA3kIWoxQ0WzFgCUHOqg75Yg=;
	b=aT9bodP5Sw6itmnowpWTNLT+OBABEbbDP5xg/g+shqMF2k4KfGrlIaAxE0g0uyl2GKV1
	 Vx/XcFhsBU1NsfwRJNpafJYcSSTZeiGKcdWkHpRVgGHUtkD1OSZpdeJOGabgc0XTZl7WW
	 CPERGyAjLHotH3XVQm5FM/+EsT58dSMAnhUmjwAjxJtT0C9aNRmh4PhG4YSKgXd6ahRwn
	 vrIvidpAF/ZglTe2VXP0OZDj5MdyZm+lm1pelFL73uQscrUm63sGV1l8MuV/r+DH3LNB7
	 bCLZCFQN7FPf7wfyhHpCUkl/K6iC/q30HSQ6WwgO3yPx0mJY2vQmjCjrvS9KDx2Xg1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b="gyqa1k/9";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6C6606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 08:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=gyqa1k/9
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso8916488a12.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 00:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796198558; x=1796803358; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RVA0rxhpPtuUTQpGbd3QA3kIWoxQ0WzFgCUHOqg75Yg=;
        b=gyqa1k/9qLXTG0hnLZDp0uEBK4ehJ+BmbeSyTXxgciPMcn4pn+SNWBHQ8qiWCmm66G
         oQoP33OM2q4KeRowN7xfenfdNXHqvTKnuzhHkqnkKunJnlCvKj92pNoJSIHUs53VmCzK
         a9SBiPQrsm3HlwE7p4pzcj/cAuPp/ATvWugbbv5U7tzFL7iVGxsfkiIidW/e7x+6Ognw
         StfN3ER3+UOzbIi6GaPUdsEfQj6DjzyHwktv9pROcLfhZTweU/WPjCl/1imkPWeo7vPh
         Pa9uOi9k1iR3VKbO1ilzERWGLku1KzuglPGUvdwBgJgTcJ/ngnOTTb8OFO5iNdjoeMBp
         bNSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198558; x=1796803358;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVA0rxhpPtuUTQpGbd3QA3kIWoxQ0WzFgCUHOqg75Yg=;
        b=BSh6jmAcy6fMACI0H1Kfi0eEW69ztWrRmN0HgKkfUiZg0MxvJMPvr2edzTDM7Gq9Uv
         yRRV52vLcTfNQjCvrHI8h1NqZaC0nzlAQxnBsA7amhAbuBSQ1lV6vzVB8PYLoEzjAr5Q
         XlqClN1r5X4YUuX9wHWsnr0C3Zc+XOxjvKf2SkeKrCywc48AdW4tc5qaKwkCb6mZiPGm
         9VEjNY+vww9SPsWZLBDoqLtyHt+iefTE5YtXwOwngHBWdIkQDq2EDXxoGWyaG7Qp3tEw
         9xkDIm1wuwQfnNZbnHCKFPOr2ui+pPFkWc5z+xUTp5CMbHtGHPH2hGWx3Md2AwqYMgIz
         cR5g==
X-Forwarded-Encrypted: i=1; AL+hErHBxbtNRyBPKvHahWhMqnRz5/Mer1LzpXl2kQ2nxrprMpmMbWyXBuinpsCf5L/rFtJhzfX8cSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z94/isbXSyi6x3DYNtXmzhQv33RTVUxC17w2m/cmUq8o/u8DtfW
	sB4WRPedGFpXWbTYWX2KBloVoau9nWH9iFBrOUYdW+fuAdUnODEWpteUcsA0cYxREUw=
X-Gm-Gg: AZFdTZeqLfBQ1/r6xWitHPSzkbczmtR6crxwcKxEv55ye1DdRJlAuxalH0Ezx7gP/oo
	RZW/KwTcRVNjG6bTqONS+Jj4xrNx7Z8qGIEuzGpOfBBLG+N9iDE2Ly9qoZVAJ9MtzYhptyPqEOV
	r9GMMKNYcSHr/6EN5SpymOvFeQUiNtft8Z08NVMfYgJKbOPwz6tsmctEbHhCpVjSb00C4koSIgB
	y0xli/v+qLs5i+ep6e3JPyKBWO8gpGkjS+nQ0xPwco4e1TcwWAkQZ6c+WFF0uToaWtBH3rGH3Tg
	fSy1mBqUw0D/7s1XfM9VMM3O2zZD+FXlU75znh7gK8dpH+4BGKKce++6PVv3cKVgdt66M5zfJl5
	soyVMWYksByVfcE0ey5Z7OqmyfmsfQEj6gZ9rVhSlhRzyPCqcKGgrpUGY+7mSo0DZnbs7ivDLDO
	XzWRy+pbCty+6RrJEVPJ08929lgR6/pv4rZONr6vYWcN+C++LtJIoFKI/fcGixgSfxBT/xS0Aif
	rLlXYzuNbhcXLnOg2eX/NCN+2BeozXBkLfarT/BBhtRZjlLW9J4kH6Kb1rOzRhF14qsFdjFEmFr
	1iX3UB6MyQ6vlK81GW01ypoKQq/QStQUliIlMPyXd+Dz+mRLHfdizve0qKBUEhwodltRmaM0iUd
	kxTD85swJ1jbenwQ=
X-Received: by 2002:a05:6402:c521:20b0:6ba:a614:2fa6 with SMTP id 4fb4d7f45d1cf-6bb92479c87mr9209482a12.43.1796198557440;
        Wed, 02 Dec 2026 00:02:37 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm77981858f8f.31.2026.12.02.00.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:02:37 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: David Woodhouse <dwmw2@infradead.org>,
 Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org,
 Haris Iqbal <haris.iqbal@linux.dev>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Tristan Madani <tristan@talencesecurity.com>,
 syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
 Tristan Madani <tristmd@gmail.com>
Subject:
 Re: [PATCH 2/3] jffs2: clean up xattr refs in jffs2_del_ino_cache instead of
 BUG_ON
Date: Wed, 02 Dec 2026 09:02:35 +0100
Message-ID: <GgsQSotOTt670iDuv3uaEA@sigma-star.at>
In-Reply-To: <6fd8cc9d-57e7-46ee-ba38-df4e8e3132dd@linux.dev>
References:
 <20260501110246.50647-1-tristmd@gmail.com>
 <5hmscKuSR3ughce1aoesBg@sigma-star.at>
 <6fd8cc9d-57e7-46ee-ba38-df4e8e3132dd@linux.dev>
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

On Mittwoch, 2. Dezember 2026 02:18 Haris Iqbal wrote:
> I was able to reproduce the above BUG_ON hit described.
>=20
> One alternate way to solve it would be to move the free into=20
> jffs2_do_clear_inode().
>=20
> diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
> index 1caabff9dc91..9ff780e5f65f 100644
> --- a/fs/jffs2/readinode.c
> +++ b/fs/jffs2/readinode.c
> @@ -1439,8 +1439,10 @@ void jffs2_do_clear_inode(struct jffs2_sb_info=20
> *c, struct jffs2_inode_info *f)
>=20
>          if (f->inocache && f->inocache->state !=3D INO_STATE_CHECKING) {
>                  jffs2_set_inocache_state(c, f->inocache,=20
> INO_STATE_CHECKEDABSENT);
> -               if (f->inocache->nodes =3D=3D (void *)f->inocache)
> +               if (f->inocache->nodes =3D=3D (void *)f->inocache) {
> +                       jffs2_xattr_free_inode(c, f->inocache);
>                          jffs2_del_ino_cache(c, f->inocache);
> +               }

This fixes the bug with a regular JFFS2, a crafted JFFS2 image
could still hit the BUG_ON().
On the other hand, I think it's okay that a crafted image
can trigger a BUG_ON().

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


