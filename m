Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767432;
	b=d2HFWvv5l17AePoF+VZVuklW7ScQ9DjbXUMus89CO7dTkt/OTYMoBRdqa1p/yR/4aH/T
	 Gm7e/ZOnTb2unVbrsJT8e3Zp7+amOMrfGhsWntY0tHZnyLSMByyBNckjIkAb5BqvmTPiB
	 9FUdT7rydHnyjRL+5C/DDjUkO/BdYgkALfJwFPtMt0YlZeehBQUsoyZXM1dIv/XvhoPFY
	 1/bRxmUtgU5sEDKGAullrs4Q4Y4RAn2Yck5e+jgXZn0T0qmslW758sXrOx5VUVuTwhOXw
	 EQLO403dmL26M1a0ZMiq9uIgzdHMJbAdujMl4CKnmfpOP396gvDc7ekZqkECzqVfEfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767432;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=ID5kmdfF+2UA2P/xi+urB1rrKN6+Mg+QB+r+cyxF/2c=;
	b=I5EsKHE/H5oFd1PJo3JeHbMe0v97cQJ19wsygQAqW+ddmu2J2z5LQi+sexUB6zYmI+MT
	 Wz4VNnF4VZXS1fRViPtiieIylQPYNFF3luU79O1bdcR/FyihSZXChkblUYtRuH/g6I6PG
	 7SUn0Nuu9Y9Oq7UqZWDKx6RhOCS/TDlN+6JXs/u4aJvMGnXohEyziuRprNJXIE2ZF6Sug
	 gGCG0s/HYCGzU+3UY9z3pVjXuYr2FDlwoClgneoAkZZwtxDBTXe4Ydkhd0Ha2M1b2Wh0j
	 Dmd0Et1IHjPYoZyFgFyU+Qo6/Q34lvdyqnvg7OAqFKr6WMd9OjqVCWNbdq9VMw9w4nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zp79n6xt;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B72606A31D;
	Tue,  8 Dec 2026 22:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zp79n6xt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CA6ABC08C98;
	Tue,  8 Dec 2026 22:04:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DA15660259;
	Tue,  8 Dec 2026 22:03:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 053C611ED0139;
	Tue, 08 Dec 2026 23:03:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796767423; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ID5kmdfF+2UA2P/xi+urB1rrKN6+Mg+QB+r+cyxF/2c=;
	b=Zp79n6xtmeZ8thCft9nEEuZfHiUKrSs6Dt4jzTJH9McNAQ8mlMvx05LQnu4XK9lIr75Aek
	Ud7hAkZXBmx5Gj8w4nXSWQvAtk96IhU8QMCdX+ogh2OGVtgyvXRdQeteqEYNiK+/XbOSHm
	CrgqYYsxTc3CtRdk6mUNEM1Il5ikwSucqBijBX0rHUVzzT+NixiwDxf17qvMmMLqV4+UT7
	Y//JAHp1/aPM49ckfxJcLEkAuC99iaGX+aUYWOBgrEMtpfwwgl7s2iWgeS1fF6B16Rrc8o
	8pJRNQNBL+Scp8Uk9bLiiXuPDV7ZgvTKVjHCbYnUDzlaqu4+sLvGeN9vMj+vsQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH v3] mtd: serialize dynamic partition registration with
 removal
In-Reply-To: <20261129-submit-mtd-partition-publication-v1-v3-1-add0dd55fbc8@gmail.com>
	(James Hilliard's message of "Sun, 29 Nov 2026 10:22:54 -0700")
References: <20261129-submit-mtd-partition-publication-v1-v3-1-add0dd55fbc8@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 23:03:39 +0100
Message-ID: <875wx377lw.fsf@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 29/11/2026 at 10:22:54 -07, James Hilliard <james.hilliard1@gmail.com> w=
rote:

> If a flash driver is unbound during BLKPG_ADD_PARTITION, removal can
> find a new partition before its device is registered or while the ioctl

I am so tired of those endless stupidly fuzzed situations.

> is creating its sysfs files. An open master can also accept a new
> partition after teardown. With CONFIG_MTD_PARTITIONED_MASTER, the same
> race is possible if partition parsing fails after the master is visible.
>
> Allow dynamic partition updates only after registration succeeds. Use
> the master's ioctl mutex to finish any active update and close admission
> before teardown, without holding the partition-list mutex across the
> bad-block scan or add notifiers. Both native and compat BLKPG already
> hold the ioctl mutex; direct callers take it in the exported helpers.
>

...

> --- a/drivers/mtd/mtdcore.c
> +++ b/drivers/mtd/mtdcore.c
> @@ -692,7 +692,7 @@ static void mtd_check_of_node(struct mtd_info *mtd)
>  }
>=20=20
>  /**
> - *	add_mtd_device - register an MTD device
> + *	__add_mtd_device - register an MTD device

We already have add_mtd_device, mtd_device_add and yet another version,
I don't think I can survive another so badly named helper. Please don't
use __ as a prefix.
=20
>   *	@mtd: pointer to new MTD device info structure
>   *
>   *	Add a device to the list of MTD devices present in the system, and
> @@ -700,7 +700,7 @@ static void mtd_check_of_node(struct mtd_info *mtd)
>   *	zero on success or non-zero on failure.
>   */
>=20=20
> -int add_mtd_device(struct mtd_info *mtd)
> +static int __add_mtd_device(struct mtd_info *mtd)
>  {
>  	struct device_node *np =3D mtd_get_of_node(mtd);
>  	struct mtd_info *master =3D mtd_get_master(mtd);
> @@ -866,7 +866,7 @@ int add_mtd_device(struct mtd_info *mtd)
>  }
>=20=20
>  /**
> - *	del_mtd_device - unregister an MTD device
> + *	__del_mtd_device - unregister an MTD device
>   *	@mtd: pointer to MTD device info structure
>   *
>   *	Remove a device from the list of MTD devices present in the system,
> @@ -875,7 +875,7 @@ int add_mtd_device(struct mtd_info *mtd)
>   *	if the requested device does not appear to be present in the list.
>   */
>=20=20
> -int del_mtd_device(struct mtd_info *mtd)
> +static int __del_mtd_device(struct mtd_info *mtd)
>  {
>  	int ret;
>  	struct mtd_notifier *not;
> @@ -914,10 +914,64 @@ static void mtd_set_dev_defaults(struct mtd_info *m=
td)
>  	} else {
>  		pr_debug("mtd device won't show a device symlink in sysfs\n");
>  	}
> +}
> +
> +static void mtd_set_partition_updates(struct mtd_info *master, bool allo=
wed)
> +{
> +	guard(mutex)(&master->master.chrdev_lock);
> +	master->master.partition_updates_allowed =3D allowed;
> +}
> +
> +static void mtd_init_partition_updates(struct mtd_info *master)
> +{
> +	if (!master->master.partitions_initialized) {
> +		INIT_LIST_HEAD(&master->partitions);
> +		mutex_init(&master->master.partitions_lock);
> +		mutex_init(&master->master.chrdev_lock);
> +		master->master.partitions_initialized =3D true;
> +	}
> +	mtd_set_partition_updates(master, false);
> +}
> +
> +/* A directly registered master has no partition parser to wait for. */
> +int add_mtd_device(struct mtd_info *mtd)
> +{
> +	int ret;
> +
> +	if (mtd_is_partition(mtd))
> +		return __add_mtd_device(mtd);
> +	if (device_is_registered(&mtd->dev))
> +		return -EEXIST;
> +
> +	mtd_init_partition_updates(mtd);
> +	ret =3D __add_mtd_device(mtd);
> +	if (!ret)
> +		mtd_set_partition_updates(mtd, true);
> +
> +	return ret;
> +}
> +
> +static int mtd_del_master(struct mtd_info *master)
> +{
> +	int ret;
> +
> +	ret =3D del_mtd_partitions(master);
> +	if (ret || !device_is_registered(&master->dev))
> +		return ret;
> +
> +	return __del_mtd_device(master);
> +}

Maybe you can split this into smaller chunks because it's hard to
review. I probably makes sense like that, but I would like to separate
the code refactoring from the fixes. Fine to have the fixes in a second
or third patch only.

Thanks,
Miqu=C3=A8l
