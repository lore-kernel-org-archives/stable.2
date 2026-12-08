Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729729;
	b=iiN9pjGaSl140YiPDeriu9BSk+45c3YN58bGA/QbyC6nvvhx4AkbdEQ+bYf7UXkL+ZhA
	 tclZNOMJy7KJmNv4HSR315P7VgSluIoyWnvCi6KkYli+Yf8j4pK8ActpBtlgZIoNA/e2Z
	 BZtMsGS4bqIGm7C1wOsdL0bVcOqfgvLA7eOGUypLFHWi7YVJxBdQXdDnhFilUJBwz9wr6
	 zFM/2sonYk1yXo8BGDd7Lgnx4lYad8FBIm7SA1S3vqhXL+UQxJEoIvn8D0iE5+O6q0CpN
	 mPGexc64HsKdRSNgg716rHLBxyO2mcXlwYUrCm9ZfVNxuvoYIsxKqwvrvzZReqca39g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=XaYhR7DtJg0V6V+8hUhf3Kts2SD6LUT0xuFBvxbzROg=;
	b=Y5Bk40C/ewJQq2j+2NCD3pbY5+5ZDx8EMWA27CTr+SzNN+fwzCuVWy+UJTQAOoPM3Fob
	 xTh3mWg+d0BWbWe9C80s0yLrQir38ujKYq7rZG2EWLTNS9/Vjl4+xN0p8REnFD+yhDQAq
	 NCHOU+U9Bi0oMJB3ADFR3vnfPEWedGUb5hUpCKYDVhY8OLOrfLk7ecpDPqjg2W7Ew3Mql
	 9Doh775tKO0uDqYViSKVkRHOK/8X4f/AJlFGvBCLM0P0pzwXx41ICseyCQ1d17ZKemH+V
	 HbSIaHYsTNHAYnrOw8QH9ut4vj8sXREGNMjkIeHdzo5UrWrthOmSobQHqC9L1q117Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VRKHC0me;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C8B606A334
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 11:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C8B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VRKHC0me
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so31540905e9.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 03:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796729727; x=1797334527; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XaYhR7DtJg0V6V+8hUhf3Kts2SD6LUT0xuFBvxbzROg=;
        b=VRKHC0me662lKlJSKOczsTg9Ybc7QCaL9TrCbD+8+9IlJXvxQPlE7m7iE79HtOD6IF
         2l4M/txdjGLGE4o7ZM8D1DPQ8IiwIdBwPB0MdDzIoXs+tQ4fc/JPVueXtSA+rdfuvIxs
         Aj1g+pjQ46KlNOIQoBM1om8RwJ20weetXEILOvxrmAPcU0eS57aE0RK1mtbumJ6lHH1c
         6yhA7Cn9cmhK5Y02AGRoVKhzJeKHX8tbO0DtXeuMy1vm5FzYqYI6z3D/eT6R99ze4Yme
         xzqqGEMpiA+HJP1PKoAEtgqE3GOWro24voTK6dXN0T19c5nna/NKRXeEVsxFxkqOh3ux
         LpaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729727; x=1797334527;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XaYhR7DtJg0V6V+8hUhf3Kts2SD6LUT0xuFBvxbzROg=;
        b=OsgqR4SCE18iTw7y+XafUtkxrEqL1guYuybPyBT0+1cXaKPuuH+xDDwkSk9a2h47Jn
         RyTP1QfZymku1yJ0H9TxnagsiBtSs18natPMQexUqIxA1eyE01eCmgMmiCgtpmhdFro/
         RUk40s0RoPYE+94DiKs/UXWc2COVX9d9vPEQkcOWtXpZJj86Iovxq0XMbTCFZLfVNmJD
         lZV0nnoGaLTWjAWwBwGpmGgMtxf0VCoRSosCt4EOV0rl+//SKcNDsmEfdZbaeImfNdfr
         tBkwAkWblaLkkvXNqlFsdZqZMKnbpR1lcnU3d/8hINoqGjOw7M5iWE58XSPCAtqEgwbz
         LHQw==
X-Forwarded-Encrypted: i=1; AL+hErHhtTObHksQZlMKm7+owdkJ2H+XavsgTTdWftcABNSOvH7hJsxwJeuTw0iphbSB59HG0otz6hM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0ObZrSBKVejq3M54Jj2yaoRds/O/JK7aWna0a8was6c6MJRZt
	OTWWIkpZulR5qgsBdF8mkDc4hMiocBtjYe630t6qqmYuIpUtUZ8TTL6Y5mSPpggjOmp9
X-Gm-Gg: AZFdTZdyZ1ifselZh7iWpJT+XJaKY7wNCQjao3PQYgGPogiD9y3Jq2447T2o/MZVIwd
	VPjBOyWopce2CnJUpkMZw/SeX78X3fAqcPrLAceD0vbTKHkNLhZ6tNaGn7Dgjs9Hraq8YataGnv
	alIBz+eZGHmpjeU3nLiJd8WwWfTSJ2M1OSyVvcIMufxuAjs0CJFTLaBq1XW8IAO476gW1wp/dZC
	Dc4wgGKa4CPxBckywoa1c75O/B7HIu17nZg9//YUj3vnUOwdKq7WsczYlabOzFQtA0vbCWSLfWx
	VmOfUO8L5yZZQuAV+0Zs6I7dzd8idDW8xGzLlNmPkrR17iJ3RQgTMEeGlKTGWHtOV19MIrigw/m
	vkPjEGao23oRpI9Ts8Tj8UKR7m27IbA6orJTSiMj50TVh13qPyJY6SF2ifua+ZI+PFuImfMiFzQ
	s/2NqPx/dcJTY0myqUjkKoT0+OwgGLdX4o0GO/O9x490qVLWBuEdIrSuN3YqJOfodB2BBmtfpoj
	G6W3ze9HwbR8z0dWDhMGGERxOlpaghzh7Vo/9esHnmu/zjyFAMJrhQ5kXsHC7011S2MRDQa6GyX
	SriIBuNdPJ3VfkCucMl1RVUlm47qTy6cQtGe8rRcEhD6OdIF8oIq0WLSv2dwfxuSjyig+f5BLRI
	Fy7ZT/DXbqyzuyH0KNiqKcVNBzu3oj8HCX9vL/JLaEGLiBbShYg2qf3d9
X-Received: by 2002:a05:600c:314:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0aa231damr15268975e9.3.1796729727012;
        Tue, 08 Dec 2026 03:35:27 -0800 (PST)
Received: from ?IPv6:2003:cf:572c:2800:5a3f:82d4:2be8:561d? (p200300cf572c28005a3f82d42be8561d.dip0.t-ipconnect.de. [2003:cf:572c:2800:5a3f:82d4:2be8:561d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c55014sm46433265e9.2.2026.12.08.03.35.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:35:26 -0800 (PST)
Message-ID: <1ff67cb4b6cb49a4b3f988a8ae44bc8a25b62147.camel@amutable.com>
Subject: Re: [PATCH 1/2] ovl: compare lower idmaps by their mappings
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Amir Goldstein <amir73il@gmail.com>, Christian Brauner
 <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Giuseppe Scrivano
	 <giuseppe@scrivano.org>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, =?ISO-8859-1?Q?J=E9r=E9my?= Jean
	 <Jeremy.Jean@oss.cyber.gouv.fr>, stable@vger.kernel.org
Date: Tue, 08 Dec 2026 12:35:24 +0100
In-Reply-To: <20261208100808.1221072-2-amir73il@gmail.com>
References: <20261208100808.1221072-1-amir73il@gmail.com>
	 <20261208100808.1221072-2-amir73il@gmail.com>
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

On Tue, 2026-12-08 at 11:08 +0100, Amir Goldstein wrote:
> With index=3Don or nfs_export=3Don, overlayfs fails the mount if two
> lower
> layers on the same filesystem have different idmaps.=C2=A0 It compares th=
e
> idmap objects, but every mount_setattr(MOUNT_ATTR_IDMAP) call
> allocates
> a new idmap object, even for the same user namespace.=C2=A0 Container
> runtimes, such as podman with --userns=3Dauto, idmap each lower layer
> with its own mount_setattr() call, using the same user namespace, so
> their mount now fails, although all the layers map the same ids.
>=20
> Add mnt_idmap_equal(), which compares the uid and gid mappings of two
> idmaps, and use it to compare the lower idmaps.
>=20
> Fixes: 720f40c05b27 ("ovl: reject different lower idmaps on the same
> fs")
> Closes: https://github.com/podman-container-tools/podman/issues/30442
> Cc: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>
> Cc: stable@vger.kernel.org
> Signed-off-by: Amir Goldstein <amir73il@gmail.com>

Hi Amir,

LGTM, please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/mnt_idmapping.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 | 37
> +++++++++++++++++++++++++++++++++++
> =C2=A0fs/overlayfs/super.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 2 +-
> =C2=A0include/linux/mnt_idmapping.h |=C2=A0 1 +
> =C2=A03 files changed, 39 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
> index bed57094cef00..70c3ff74933f7 100644
> --- a/fs/mnt_idmapping.c
> +++ b/fs/mnt_idmapping.c
> @@ -340,6 +340,43 @@ void mnt_idmap_put(const struct mnt_idmap
> *idmap)
> =C2=A0}
> =C2=A0EXPORT_SYMBOL_GPL(mnt_idmap_put);
> =C2=A0
> +static bool uid_gid_map_equal(const struct uid_gid_map *a,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const struct uid_gid_map *b)
> +{
> +	u32 nr_extents =3D a->nr_extents;
> +
> +	if (nr_extents !=3D b->nr_extents)
> +		return false;
> +	if (nr_extents <=3D UID_GID_MAP_MAX_BASE_EXTENTS)
> +		return !memcmp(a->extent, b->extent,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 nr_extents * sizeof(a->extent[0]=
));
> +	return !memcmp(a->forward, b->forward,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 nr_extents * sizeof(a->forward[0]=
));
> +}
> +
> +/**
> + * mnt_idmap_equal - check whether two idmappings map the same ids
> + * @a: the first idmapping
> + * @b: the second idmapping
> + *
> + * Each idmapped mount created by mount_setattr() gets its own copy
> of the
> + * idmapping, so two mounts idmapped with the same user namespace
> have
> + * different idmapping objects.=C2=A0 Compare the mappings themselves.
> + *
> + * Return: true if @a and @b map the same ids, false otherwise.
> + */
> +bool mnt_idmap_equal(const struct mnt_idmap *a, const struct
> mnt_idmap *b)
> +{
> +	if (a =3D=3D b)
> +		return true;
> +	/* The nop and invalid idmappings have empty maps */
> +	if (!is_valid_mnt_idmap(a) || !is_valid_mnt_idmap(b))
> +		return false;
> +	return uid_gid_map_equal(&a->uid_map, &b->uid_map) &&
> +	=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 uid_gid_map_equal(&a->gid_map, &b-=
>gid_map);
> +}
> +EXPORT_SYMBOL_GPL(mnt_idmap_equal);
> +
> =C2=A0int statmount_mnt_idmap(const struct mnt_idmap *idmap, struct
> seq_file *seq, bool uid_map)
> =C2=A0{
> =C2=A0	const struct uid_gid_map *map;
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index e61aab1999d36..36a9d7e1372b9 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -1157,7 +1157,7 @@ static int ovl_get_layers(struct super_block
> *sb, struct ovl_fs *ofs,
> =C2=A0
> =C2=A0			if (!fs->lower_idmap) {
> =C2=A0				fs->lower_idmap =3D idmap;
> -			} else if (fs->lower_idmap !=3D idmap) {
> +			} else if (!mnt_idmap_equal(fs->lower_idmap,
> idmap)) {
> =C2=A0				pr_err("lower layer '%pd2' conflicts
> with idmap of another lower layer on the same fs, mount with '-o
> index=3Doff,nfs_export=3Doff' to override.\n",
> =C2=A0				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 l->path.dentry);
> =C2=A0				iput(trap);
> diff --git a/include/linux/mnt_idmapping.h
> b/include/linux/mnt_idmapping.h
> index 78eeef4c29965..79f159ae20e34 100644
> --- a/include/linux/mnt_idmapping.h
> +++ b/include/linux/mnt_idmapping.h
> @@ -123,6 +123,7 @@ int vfsgid_in_group_p(vfsgid_t vfsgid);
> =C2=A0
> =C2=A0const struct mnt_idmap *mnt_idmap_get(const struct mnt_idmap
> *idmap);
> =C2=A0void mnt_idmap_put(const struct mnt_idmap *idmap);
> +bool mnt_idmap_equal(const struct mnt_idmap *a, const struct
> mnt_idmap *b);
> =C2=A0
> =C2=A0vfsuid_t make_vfsuid(const struct mnt_idmap *idmap,
> =C2=A0		=C2=A0=C2=A0=C2=A0=C2=A0 struct user_namespace *fs_userns, kuid_t=
 kuid);
