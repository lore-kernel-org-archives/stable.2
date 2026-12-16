Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421542;
	b=eI3mI8CHdjDq3S3Ki2FBd2xAKYHQ/bk+/vReEKcfWpakQPxsdQ47g4LwvCRF1ciAY/vK
	 76o7cPc8RUFEcU4HW8CrGcX/qBBPbLXO+alUaR7wlqPETXMdcJn99ushTBDHu9x8qlQ1g
	 GAFUy0JF0cJFCLwuvo/GTg4StQIwy1k0xJkujYd9JIXHcXS3BrK1Gtm0sSE0zG8U8xd7y
	 hFRIjofEoz9RV8x/zMvzfNL+tYfWUkTU+mp5SNT5sD6s2y8cvOKivlBwxmMgqtp/5IJnF
	 Ua9jaDzoGj8x8p09uta8IFq7jGiSSiSRt2euw5JMPCioTmFsgvr+xa+akbk6aN8KntQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=6hAy/VuHvMar5yonYCfkQXYYmrvrPeEgfNgL60R4ZFY=;
	b=JrsxRlIorAjtBlIYbwGEcYO4VKZR8nA2DWPL8xX1MqRWzxAHvKtTiFuHdVEDTif8mZPZ
	 GyGI/AH3rNwuazoAlF2BZ8jExdhyKI6K1IgJ5k89v8IJX7L/c7xZB8qXJt0+nFrcy88+L
	 dtBbN2ddOX8YJB67Qir0RR2mAlOyP4PE/FOeG0pUAXFlyFb3FnFXdgmCpW2Vby8ViSgG0
	 Z4RC7vXuLZWPaIIMRO+M39+YmATuTMox1why1ys+sr07hVmOiquYbNz/x5lUM5NDUqTdV
	 Z0T8bXuo8COy0gwIhxB/7wRczZMKgo//rEVQwqf0hF/eotwvoY24HTDxpiXZfo4QufQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TjlFQhC+;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4B9606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4B9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TjlFQhC+
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e47347279so1340746f8f.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797421540; x=1798026340; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6hAy/VuHvMar5yonYCfkQXYYmrvrPeEgfNgL60R4ZFY=;
        b=TjlFQhC+Ifshf5jYX4RYHsxnfnaC15YKlD9OXEZ4QULEALd/TFEYGZu/hvIMS+VO7v
         6Xk9KowVk5Y6QJuJq7m74PqI852/7HLARQ8VFYL7XLbbCwkREpCl9ahHCgud3H91V0Sa
         S0qN27DckOZSgW55uQYc4Y+Fqx3xATpsWHou5LWPrMwleYFevGVen/ZX+1PFXTozw799
         e07SoAaaXTWqtSJttIKfquWhw0vDqD9PJQJXF2j3iRYBBm8U+IT1uW0+IeyWAYxzaLiL
         flFJtbsHtTYaenR5LfiMLTK2tZxX1hNGTC5JnG75PNxDYKmUSas7Y91aEf4IVg3uvcG6
         FF6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421540; x=1798026340;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6hAy/VuHvMar5yonYCfkQXYYmrvrPeEgfNgL60R4ZFY=;
        b=GRSfNQC5K8LHbiBRRqVzIIRZcJ1LlK31fWFmNf6c/eYwlHNcAwaeOchG3pBd8fXNW+
         bQ5UgP5Gdf6fP64mod+jTPoOZuvlGVNUEtW7OvZbHbK0a721dbM8O1jXt0W2D8aSAou6
         maAq3z4s11Wk/oL0JeKfjmkWMOznDFou9xEmHy5AuZ56Xr6gM5qPBrdTc3VG5FKEKUF8
         3drELcgBTDRS3kryYVkhu1HFAVO5uYjsiO9GM5FR9JQpsXDBlfUJevVtM1HGiAXCe1tk
         5eMUFq23QGoDzLWUuQmfDsAiIirXKtm0jnL3Ia+6XI7YOZnxAFr9tpDc9Xh1ag0zrhM0
         sNlg==
X-Forwarded-Encrypted: i=1; AL+hErHbiJGnDD2oQ+Et+VXf7Z5qyY3IUbPjcAkgP+0Lj2xOQnPrvaePv7XI/9Bkxzh6VkUAG6uzLhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuW7QNWrS3T9NMpc+ShyuRFEXxozZa+bCCsBiamP9xSNL9//Yv
	S7MvAqBY46SMrhZ5CCgP3Dvtl4mAtTueTrxvwNZx5dUq5eUIXGQwstntDNyKsDRGfLv8
X-Gm-Gg: AZFdTZesBk3s3sEoYIvxHQqDumaA+9AEdcD/eW0GzsUHAnAr4qgOfbIB1zf9Cy/O80c
	3NEJkXXyzqPP+5gTrOmZZo/KiJ1M3hIL9ntGl7wZYcIE1lGaQdWJBjDFMpDsB0oLCzhN+yyISGC
	q+3TRiUe+jm599Vf/PmSu9laRK0ghrf7oQ2ou2cbE52a6njAkLb9AdmMe0eFMg31Um3v4Ofl/Aq
	F144uPvhdlU9O0f+86IzxDvVNxrleVPvOlCSdq761TCIGfAZCX9GS32MR4uWCpyRCq8b0wCwW+i
	M+z2kMHnGH1FnKm1CMCB8wnJQo+vlC/P1AGbqg0qnI2f5KOLjRXJxsT7XZVXfXzEiMlpyZRnx7c
	OWhKkCVWddEZ4TA41Lmq5XlL+rV9zg+GxR46qJqVIJfqRoLV0xE1VVh7k3b9xBLG8T/dAZwB+/A
	eLIxyy26oDhtalS2z2adJ0cHAlkYTv7QuhkiYOSijtc7k5f2PCBItmpVSdAR4RUq1Rky/sH2AIG
	AQ1hSZGJouSCsXCsLJKtp/nbk76Lx1NMTcjThx8ZbxZ+VrmYJ1sB6NZEigxxeGMQN7y2+ENVh0I
	Dhl9Ef4vaikPqoVM0/MVLzapb4HNtuk1cBDJAprTZW5xp7HKeTnR2oVcmOk2ws31V4rjHwP7YjJ
	0o8hKofSy
X-Received: by 2002:a05:6000:38f:b0:4ea:ee80:7fb1 with SMTP id ffacd0b85a97d-4eaee808109mr2529301f8f.44.1797421537122;
        Wed, 16 Dec 2026 03:45:37 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm5375998f8f.59.2026.12.16.03.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:45:36 -0800 (PST)
Message-ID: <32bdbc6d0c4b199359326124160dab8fe310d320.camel@amutable.com>
Subject: Re: [PATCH RFC v5 1/9] xattr: retry inserting simple xattrs while
 the hashtable is resized
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
 Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, Alexander Viro
	 <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
	stable@vger.kernel.org
Date: Wed, 16 Dec 2026 12:45:34 +0100
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-1-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
	 <20261207-work-pidfs-inode-owner-v5-1-0ed934e3fd23@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 15:36 +0100, Christian Brauner wrote:
> Setting user.* xattrs on sockets fails with EBUSY when enough
> processes
> do it at the same time. With 16 processes each setting and removing
> an
> xattr on its own socket for 10 seconds fsetxattr() failed in 11 of
> them:
>=20
> =C2=A0 task 14 iteration 101445: fsetxattr: Device or resource busy
> =C2=A0 task 5 iteration 463913: fsetxattr: Device or resource busy
>=20
> Since commit 1e7cd8a53b72 ("simpe_xattr: use per-sb cache") all
> simple
> xattrs of a superblock live in a single hashtable. For sockfs that's
> one
> table for all sockets on the system. rhashtable_insert_fast() fails
> with
> -EBUSY if it races with a resize of the table. When the table it
> inserts
> into is above 100% load it wants to grow it. But if a concurrent
> removal
> has brought the table back below 75% by then and another resize is
> still in progress it gives up. Before the switch to a shared table
> writers to a table were serialized so the number of elements couldn't
> change underneath an insertion. Now any user can make other users'
> setxattr() calls fail. Automatic shrinking makes it a lot more likely
> as
> constant insertions and removals keep the table resizing.
>=20
> The failure is transient. Retry the insertion just like
> lib/test_rhashtable.c does. All callers can sleep as they allocate
> the
> xattr with GFP_KERNEL.
>=20
> Fixes: 1e7cd8a53b72 ("simpe_xattr: use per-sb cache")
> Cc: stable@vger.kernel.org=C2=A0# v7.2+
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

> ---
> =C2=A0fs/xattr.c | 22 ++++++++++++++++++----
> =C2=A01 file changed, 18 insertions(+), 4 deletions(-)
>=20
> diff --git a/fs/xattr.c b/fs/xattr.c
> index 0705801a62cc..9e55a1a0bc8b 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c
> @@ -1313,6 +1313,22 @@ static const struct rhashtable_params
> simple_xattr_params =3D {
> =C2=A0	.automatic_shrinking =3D true,
> =C2=A0};
> =C2=A0
> +/*
> + * rhashtable_insert_fast() fails with -EBUSY if it races with a
> resize of
> + * the table. That's transient so just try again.
> + */
> +static int simple_xattr_insert(struct rhashtable *ht, struct
> simple_xattr *xattr)
> +{
> +	int err;
> +
> +	for (;;) {
> +		err =3D rhashtable_insert_fast(ht, &xattr->hash_node,
> simple_xattr_params);
> +		if (err !=3D -EBUSY)
> +			return err;
> +		cond_resched();
> +	}
> +}
> +
> =C2=A0/**
> =C2=A0 * simple_xattr_get - get an xattr object
> =C2=A0 * @cache: anchor for the hash table
> @@ -1485,9 +1501,7 @@ struct simple_xattr *simple_xattr_set(struct
> simple_xattr_cache *cache, struct l
> =C2=A0		 * new value simply insert it.
> =C2=A0		 */
> =C2=A0		if (new_xattr) {
> -			err =3D rhashtable_insert_fast(ht,
> -						=C2=A0=C2=A0=C2=A0=C2=A0 &new_xattr-
> >hash_node,
> -						=C2=A0=C2=A0=C2=A0=C2=A0
> simple_xattr_params);
> +			err =3D simple_xattr_insert(ht, new_xattr);
> =C2=A0			if (err)
> =C2=A0				return ERR_PTR(err);
> =C2=A0
> @@ -1673,7 +1687,7 @@ int simple_xattr_add(struct simple_xattr_cache
> *cache, struct list_head *xattrs,
> =C2=A0		return PTR_ERR(ht);
> =C2=A0
> =C2=A0	new_xattr->parent =3D xattrs;
> -	err =3D rhashtable_insert_fast(ht, &new_xattr->hash_node,
> simple_xattr_params);
> +	err =3D simple_xattr_insert(ht, new_xattr);
> =C2=A0	if (err)
> =C2=A0		return err;
> =C2=A0
