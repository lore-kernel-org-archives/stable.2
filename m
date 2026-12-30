Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.201.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635131;
	b=hLg03tQOg2o23F/rkdKfQ9E8HBScATufemNJLd02Vcf6IhRmX8cLMCJ8uxbINY1SgHd9
	 C8CS0Yv0FMzNUVKzamSb99wh9csF/LM6wAFLX/1A4wSqFXN5CJXj4pZ3Wjjds8aAAvlXM
	 od8lR+7sQwjrg9qHW/dSbWOFaFX+eAGxj7Q6pvEWiDgTbV846hwTk7Qk6L4ouG3J+QfZA
	 NL+xaXNuyacRovJdr58yXdibCsi0JAZWRfYk/TsyvfspfW+8LbfQwAoslF2rz5SJfZnQY
	 sAuTEex8QLqyHez2dmKuD7MS5uUXJPLvCPfUYwA0ws6UGOIsDPfyGFCkwi9H9AZ/X5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635131;
	h=DMARC-Filter:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=7ZjxHwmGH5rSEfpOHT/KU9/Tc/H0Lpm74z7OZRCaHRw=;
	b=p2UOyzWHoyffdfGG6ijVHa3lmetCY/w54x19wk3ErVaeLWz0yrGOaCcCpnAm+aofK3mT
	 766dDm19P1pfvIaEdneIbCOpvQwXxsil+b/bgqxoApmfMbX1potBq1RQImvbUquU8LvdT
	 Nx6m15WbIDO34EqEpIZVjhioy2vpFuLw+mifradUPbdrIEmAyvMeZhrwELnTLMNYSlo5Q
	 nFgqcXKq3HVfUm/5+9PNpKnOULOYJ/Zg4szR+azaynt6o24mzfHuffjfz/LPUPJ0J0cQz
	 vJzh/LWjUezplVq1dddU4rhtdzGQsw1b5pJM5DjAfIwF2O6tnZCgNxGXFZAbNWnZKOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=walle.cc;
	arc=none smtp.remote-ip=159.69.201.130
Received: from 0001.3ffe.de (0001.3ffe.de [159.69.201.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AB9606A31F;
	Wed, 30 Dec 2026 12:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8AB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=walle.cc
Received: from localhost (unknown [IPv6:2a02:810b:4320:1000:4685:ff:fe12:5967])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.3ffe.de (Postfix) with ESMTPSA id 0BC572D5;
	Wed, 30 Dec 2026 13:52:01 +0100 (CET)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 13:52:00 +0100
Message-Id: <DNY2XRI6M0YX.1LUJZW21W9QAF@kernel.org>
Subject: Re: [PATCH] mtd: spi-nor: do not read the status register on resume
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Miquel Raynal"
 <miquel.raynal@bootlin.com>, "Pratyush Yadav" <pratyush@kernel.org>,
 "Richard Weinberger" <richard@nod.at>, "Vignesh Raghavendra"
 <vigneshr@ti.com>, <linux-mtd@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <regressions@lists.linux.dev>,
 <stable@vger.kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: <krokosik@pm.me>, "Mika Westerberg" <westeri@kernel.org>
X-Mailer: aerc 0.20.0
References: <20261229-spi-nor-resume-sr-v1-1-0811129592c8@pm.me>
In-Reply-To: <20261229-spi-nor-resume-sr-v1-1-0811129592c8@pm.me>

On Tue Dec 29, 2026 at 11:48 AM CET, Wiktor Krokosz via B4 Relay wrote:
> From: Wiktor Krokosz <krokosik@pm.me>
>
> Commit b7b63475903c ("mtd: spi-nor: Create a local SR cache") added a
> read of the status register to spi_nor_init(). The value goes into a
> cache that is used only by debugfs. The commit message says that the
> cache is initialized once during early init. However, spi_nor_resume()
> also calls spi_nor_init(), so the flash is now read on every resume.

Please not that this is not the only access to the flash in that
code path depending on configuration and flash. So I'm not sure
about this patch being correct in all cases.

> On a Surface Pro 8 (Tiger Lake, intel-spi 8086:a0a4, Winbond w25q256jw),
> this read can delay resume by 5 seconds. If a UEFI variable is written
> while the system is running, the SPI controller stays busy until the
> next reboot. The read then waits for the full INTEL_SPI_TIMEOUT, and
> user space stays frozen during that time.


There is a related issue [1]. I wonder if they have the same root
cause.

[1] https://lore.kernel.org/r/CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=3DCMfs-=
M-x9ZvDw@mail.gmail.com/

-michael

> These are the times with pm_print_times enabled.
>
> Before a UEFI variable is written:
>   mtd mtd0: PM: mtd_cls_resume [mtd] returned 0 after 42 usecs
>
> On each resume after it is written:
>   mtd mtd0: PM: mtd_cls_resume [mtd] returned 0 after 5000068 usecs
>
> To reproduce the problem:
>
>   efibootmgr --bootnext XXXX && efibootmgr --delete-bootnext
>   systemctl suspend
>
> It is probably a firmware bug that the controller stays busy. Even so,
> the kernel does not need to read this register on resume. Fill the cache
> in spi_nor_scan() instead, so that the read happens only at probe. The
> cache is still updated when the locking bits are changed.
>
> Claude Code was used to find the cause and to write this patch.
>
> Fixes: b7b63475903c ("mtd: spi-nor: Create a local SR cache")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wiktor Krokosz <krokosik@pm.me>
> ---
> I found this on 7.3.1 with the linux-surface patches, which do not
> change anything in drivers/mtd. I tested the fix on the same kernel.
> After a UEFI variable was written, mtd_cls_resume took 1 usec in both of
> the resumes that I tested, and the screen responded immediately.
>
> The controller was still busy during that test. Reading 4 KiB from
> /dev/mtd0ro took 3 ms before the variable was written. After the two
> resumes, the same read failed with ETIMEDOUT after 5 seconds.
>
> This version is rebased on spi-nor/next. I compiled it there with W=3D1
> but have not run it.
>
> I have not bisected this. In 6.19.8, the resume code does not read the
> status register of this flash chip.
>
> I used Claude Code to track down the cause from the system logs and the
> kernel source, and to write the patch and this text. I ran the tests on
> the laptop myself.
> ---
>  drivers/mtd/spi-nor/core.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
> index 91e140f47..0a7015a50 100644
> --- a/drivers/mtd/spi-nor/core.c
> +++ b/drivers/mtd/spi-nor/core.c
> @@ -3169,7 +3169,6 @@ static int spi_nor_init(struct spi_nor *nor)
>  	 * protection bits are volatile. The latter is indicated by
>  	 * SNOR_F_SWP_IS_VOLATILE.
>  	 */
> -	spi_nor_cache_sr_lock_bits(nor, NULL);
>  	if (IS_ENABLED(CONFIG_MTD_SPI_NOR_SWP_DISABLE) ||
>  	    (IS_ENABLED(CONFIG_MTD_SPI_NOR_SWP_DISABLE_ON_VOLATILE) &&
>  	     params->flags & SNOR_F_SWP_IS_VOLATILE)) {
> @@ -3532,6 +3531,12 @@ int spi_nor_scan(struct spi_nor *nor, const char *=
name,
>  	if (ret)
>  		return ret;
> =20
> +	/*
> +	 * Only debugfs uses this cache, so fill it once here. spi_nor_init() a=
lso
> +	 * runs on resume, where a busy controller stalls the read for 5 second=
s.
> +	 */
> +	spi_nor_cache_sr_lock_bits(nor, NULL);
> +
>  	/* Send all the required SPI flash commands to initialize device */
>  	ret =3D spi_nor_init(nor);
>  	if (ret)
>
> ---
> base-commit: ded8be76c0fa9ec26ffa03e8da27c0f60f0c8c1a
> change-id: 20261229-spi-nor-resume-sr-40441f2e9661
>
> Best regards,
> -- =20
> Wiktor Krokosz <krokosik@pm.me>

