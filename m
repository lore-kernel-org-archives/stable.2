Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895899;
	b=jRij9HGf+Cf2fHuH/MohS9/5jlumSQm/CmF7anOhIs5ytaKhMd0ErQ8JaITX7Gcv2KRX
	 ql1CMv4gxkn/mX7hsSQZlai+3dqJBDJhtCKM4sZshx3n1iWJ5YAjDD4riWwm5jfD2G835
	 MD+u4vixg4r6XpXJbTFQWyj1iz+Ub3vAXyjagpwkseq/YgTLnGTHcUcqZGFBEK6vAieCd
	 AbSge+EbaK/6X1mJW1GWoN3xOr8QFQpO1vD7TJP88QblEmgNBsLYPl/tiGEogo47DGE4u
	 lDMdPwU4eIwlzwrTqJ7JC+ddnvq3tc7wX4osNQ9HE7A4DlZAqRg0GR1GtPbPVV2Y7mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OG10miulgTv2OIJo0rINR2aCxzUEsyyEKzFJfGXH4aw=;
	b=3ZpN+rFRyVqfEU7JKd53t8A4U4a1ubj7JWWOhSkl8yNhSBKjYiyWfwDIm1pPBc0vfaXu
	 tCO0ImufygUDNzhAKRqsrSrdIj5isYUx41nAMfqRu7TzB9z2sf2+p5zTIsp0caJY1Cz5c
	 j3T5ay4LCdJip9wTRz8UXFQo1h9tPLclFEc5DkXjAM/BhmBIOcnDEKIQtemTpHvgNiiVC
	 Izo+vOcohA3tvi3itVwcT0buEZ5Al2jgQsVsfAelj6sGuAVm/fe4kDAcrbg7KIbYb1qaS
	 iVSKIaGWJHxZXFtM/KKUZ3sCcZe40g6+2/XoMUyBrzhSEEuNtdTvl5xMAdAnOuypMwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tYU/Q62k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF62D606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF62D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYU/Q62k
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so272486e0c.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 01:44:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796895898; cv=none;
        d=google.com; s=arc-20260327;
        b=VuCPn7IFw281m2f5/owb1Qy+rIUef/BJy+S/7rqDmNujnF1PItQCcIXjkJHGtdhvzB
         TfuMWNihQV1P9cTvs3Cw32v5W+z3B0FEYzjcwX8fmeq5aZ893tCPT83LaP5WLTQGhos9
         HK8W4nCdixC6tOF4skp/H6QBPcn6VYZHv2hwikAyWJuNebp4UCT/jQ2SgmBNj2KkxOEU
         ImtWkfEPTZ2EiYkiu0NcAYTvODsd+5wV1cSe0hzkWfI+cG7iWjmMhTJ3l7ehtNJuFJzR
         Yr8H/X3PdRe67+spdPcKFkOwShmcLl2nteSpHwAAYFYcktKXVvo8047pxizJOU7vwWMV
         9v6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OG10miulgTv2OIJo0rINR2aCxzUEsyyEKzFJfGXH4aw=;
        fh=LE7aRyp3BhSIzn19dbiUmR9SW4EszmBOUW1YwYuszsw=;
        b=ErzJvFfCfm5qWkizGb8sBQJmrZsX68fBW9PHK3KTl6IDrLBC7YG1eA0IjdkMzntfCw
         ONHgX/2aDGbMO5m/sQjzDBGxXVdsLma0+w4GjmuYyOPloJxBSL1Y7quIjM64YqzdNgfg
         dMDHfo689ppjb3fXTeoFqI4XW0q7aHPXFrZ91Zc2qXmYI6hRmuDM8U6WkpmHHQ/wseDM
         h/mPIKXOQbEDmzvNo6Tsew8GiTSSSqI5c0w4SPraJF7LIZRvwW7TaNbO9cvxp/S+nDK3
         i1Q5x3yuZRuIdVeZIDoD7qCGkE4GEYKAwKDCvH/QU1m1KeRbOp4NpcxUNuY0ZewDqCy4
         NqZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796895898; x=1797500698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OG10miulgTv2OIJo0rINR2aCxzUEsyyEKzFJfGXH4aw=;
        b=tYU/Q62kvwfkmZmUgBy35DmycBm1ZVaNvEjM6W0BN9LTflE0XCRULu72XSZPNesen6
         ShbNM+LEF9NV6jvREEdnCKo7u+9xkavhMaCHx2U2gdWmogHTfBlaUOpeu1X4jz8a0TqR
         0gv5yoAefY9rRrbbniVeatOoDv+Un5vd1CFeTHElck8Cbil0O9sgxFG+YbBmh220yjXp
         rjwVvfL+fow4i4IIR56HrKpJJqykx+KJvBp/zWT3uGrkxhZYohadx2Cq7UacZn7EpDlM
         VrbfRYlQAHnWMaj5cUgFNgvf+J/uER29okVwrMLFLKaS5makLanorC2qR8825swyVTM8
         Fjxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895898; x=1797500698;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OG10miulgTv2OIJo0rINR2aCxzUEsyyEKzFJfGXH4aw=;
        b=biUJ8kIiN1FRj5nsG7J1W4p4t5THe3MuJiPCip7CdbWaSXjuPZvXIVnmaCQSXIF7aq
         Ebo8/wyoHJlUw1xxspPf6fa1WKt7+ohcA0tWFKS1S7UAOmWRl6cORjS5/WoRth8MzkfQ
         lNYgAT3Dz5mEfmr1lwK3iHvVCgnqmVOT/R9txp9EpcyoA6F+fKFS7+MA4JbBIKp4lgFj
         hnSF8I4v2y3+P51ZHvRCzm44vA2/fQazW/KwhYOF2b/w+91yZAORWrcleNFslFV8KWKp
         gFtcdUILaEkpW2y98vubg9OU1r6ua3Yn8IfdUPIdWSUdKf7hVubWHSodd4BHas9RzKbz
         ouLQ==
X-Forwarded-Encrypted: i=1; AL+hErFDatPnEzyr1MiCiNeZtxSu/YJkSZHvLHUHKy6/kAstLr10RmRm0PrmbezBX3WLHqkjBzcHfMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmEZ36h4gmTkcfT5K05b8tRsLgTnXaaJ+k52mtxUOWJT0SfsK2
	4XFrMvJXKAGVI75E0mp2rQZxQKhjEdhG/pw9hEHY/aj3eCVonC0ojF1ZqYqkMsrjDxq/d2a1Dkf
	MPseDZHXZ2qgmvl9Ozb53NQ8fhdBzgRs=
X-Gm-Gg: AZFdTZcBqUMmWsqKdk/9JlTkYs1kHAkYlVJrII8MdxJKRSrRsCJC7jm5jNcaiejw+wO
	s8bUBk3en31ekLULKL08eA6zlJJhZmWG8LgryRx5ugvjdO59LJp094F3G9sVwHqnSEyUUcAM4FB
	PaYmuyr1M+0Os8WBGQUcQWoAZo3FdWY07AoMecjEYJZrOVXz6m5+4S8dSdFbyHIHt5bQ8Jg4eA8
	8gdQaMLCFMEnWRkiPfhf1xnSwMag1GQ6qSEg55ejAAbxe/WMDgYRqCEnXSzTJRj+Skxs6kP9SK4
	I5dvpQUhPU+e3B9MygM1696n2/NcmOTtzUVBfuWJvVRrIrEPnrRQIc+QmmokuRbVxErSAkqBg0D
	uHBhYgRBXqLinSJtCRji90Op6SrtzXs3VQMFQd4K4TrnYKVrO7sm2rkmWO1u3XunMjaUGOfEoPJ
	nowK4v1Ew7H24lvqWZalQkQzeCG0+brfEA8AZyvAT8j99OX7GkCrZe4jY2jXS5hhdXYcWQbEbSq
	e2Yz6n5IuhL3bjZZbu9tEh7PXOCbVVV5nNRsXovCWA2c/a7h+0P
X-Received: by 2002:a05:6122:46aa:b0:5f0:46f8:57eb with SMTP id
 71dfb90a1353d-5f053018eacmr2951847e0c.0.1796895897797; Thu, 10 Dec 2026
 01:44:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com> <875wx24tc9.fsf@bootlin.com>
In-Reply-To: <875wx24tc9.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:44:47 -0700
X-Gm-Features: Aa3M54pGxRsCvTXtNkhrMJAzLQRNtI5YgELuEqD-kpyZ0V2BHUBvAkqTuYNi8pg
Message-ID: <CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Thomas Gleixner <tglx@kernel.org>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:54=E2=80=AFAM Miquel Raynal <miquel.raynal@bootlin=
.com> wrote:
>
> On 04/12/2026 at 23:53:32 -07, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > A spare-only read that ends partway through its last page can copy more
> > bytes than requested. Separately, OneNAND uses low bits of the main
> > data address to select spare bytes, so a read or write can start at the
> > wrong position within the spare area.
> >
> > Limit the last read to the bytes still requested. Take the spare
> > offset from the OOB request and have the bad-block marker writer pass
> > its offset there as well.
> >
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> >
> > ---
> > James Hilliard (2):
> >       mtd: onenand: limit the last spare-area read to the remaining byt=
es
> >       mtd: onenand: take the spare-area column from the OOB request
> >
> >  drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++--------------=
--------
> >  1 file changed, 40 insertions(+), 90 deletions(-)
> > ---
> > base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
> > base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git =
mtd/next
> > change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
>
> Prerequisites are not relevant. The onenand patch set should be
> independent. Please base all your series on nand/next or mtd/next, not
> on your other series. Otherwise when I apply them it creates an absolute
> mess and a lot of conflicts. Order and pace the submissions if needed.

I based these two OneNAND patches directly on 4e5457fcbc14, which was
the tip of mtd/next when I posted them. Neither patch depends on the
mtdchar series or any other series.

I rechecked both patches from lore. They apply cleanly, in order, to
nand/next at 91d67e9cb907 and to mtd/next at 921ae7b784ed, with no
other patches needed first.

>
> Thanks,
> Miqu=C3=A8l
