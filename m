Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899905;
	b=R3yz6g+ToYqJR/NeaPpxWqQY5+79OFo3FVUrerxLuKwNa9W7LTMxIpH1Hvx3/UWf+Rpu
	 GIRup6fQAyee851FDU1p+noV8bdjGgIzuLXMdifRS9C9JiHP9pHTLZ98dKH6nAzxmS0dc
	 aLxcFFAjnZAB/kV368eilyiOf8TqnSnfS+QeH3hy0ku3P0JZmHZlNSZdj978xYmadLX0g
	 lNDXjjf1A5BSJ9/Wrj/LSt0iaa8tqNn0obKV7uPt3XNG+zvuL3opqECpNvU2u/ZtOqonK
	 /NHSDrsCNSde4cGcth3Fih1yh5mhbYrQ0LTbLiXegID+dZ857Uk/nYVzgbLbsCe3hdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ir/M0oEgiGKPQ2EITYWsWFPwAoDDVZP02ZUU3hdEPQw=;
	b=pDAf4a9JmpJArWVeV8DwlXFVIxKxg8Ru3uEWzxmZot6CSt5PyPGLLu5hPEtK7GTKTKLg
	 Fu+cGiF8gaxWOXjxynI6gBb/Hjw1oO3ivO6fJppZjyQMJtQ01D82zV13uXCrsjvnN0BbZ
	 oTOf2zUU2BuGajFakOUzJ3ci634vgOjEkq19r+HGeYUdzuRJLVnVBtldYL+nMbuKqEkE/
	 Xz8QRtVZRX38h0r7RuEkltWoiz2Zy2UofVYq3rijTU6ehgnEEfs2taQc0YRjdQUCRAWWR
	 YBh+hInsIEtFWjSanoZOxoPyk3DSowvyw3CUV086uRA21wsFbRTV3piE8T5pGDFDcmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3+0mo03;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AAD606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06AAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3+0mo03
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7dad1e3e649so604540137.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:51:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796899904; cv=none;
        d=google.com; s=arc-20260327;
        b=TxqjsrD9eaPmoLNyVIHM+a1nLwt5/IsDExTL0ox1vHwGdqAJhKF5HcrkowsuTK3CFo
         ZbTe7JpyDKVMQvdhntuJesZ4sxOHXBbyWfj6DGgz6eiJqotabYoUYCNVTshNeamuvU1I
         bv+FDhidAMFT8vAq/LgDPTpGyHuH/JsIPDXPEU+aDJdgOkLftQyF+2adQDw5KnRC2yZK
         PlBEJer6wLshPqNS5XiLLfjV6oXXcrwomHymsuCwrTGPBN62GSLLTfQv3NsNTW6dRWpD
         M28WIzw6YdhxLhes4qco5L2bsf9JawEVjDX7q6k0eBfr4mcRWPASCvmzaxUFOrlkExoV
         fW0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ir/M0oEgiGKPQ2EITYWsWFPwAoDDVZP02ZUU3hdEPQw=;
        fh=aRmInACxH/a7nbU7kkJTUZZwX47QdORrxZMsuRuUDFE=;
        b=Z0jy0jyYY1FBzePITowA3kLkWx4I6r/tYi2S5Vyfb5m9i2J9NfMvyVaGZBVpgIpWi9
         LNudinBQJQ+DOhB4r+8UmdBgNVOS+KdykrY+UsCaduz3aEiSN/IXg9RJ7yqM6s4dkwlY
         2ULagstRBetfLkQgZNxQ39hvFWzieGGz+JO/UExTvgoveveHGs++n9b2H2+/QXXs1xxM
         zA+6nBB7iToS6dGY2Pgqk+IYnZtThPe5B4ddlYiA7oEZCDX1wU12qc8d+EOow5e83/7C
         RNENLcBVNW5gWTl1qrU+ujC6J+k3e2COhZ13qroO/6BCRPIiUFloQ6Xn5S2VUHF9nHNc
         9AcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899904; x=1797504704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ir/M0oEgiGKPQ2EITYWsWFPwAoDDVZP02ZUU3hdEPQw=;
        b=q3+0mo03VfxqygWN9DoIwnDwJ/DZ7/fCAFNBb/bjdWLRcJlk/Gs38yDECTr6zeu0OJ
         P/O8fS/A3TO4QcNhoD/ME6F5VzAMkyg+aN98cVKdyKmDstlkjD6veVP5MW+9FpZJaWZj
         PnUuugKZBlQWnLd29EtiwFHpKUI5QWDQVokSf+iD6OUgPh8haragy4Gt1kw2aMCipD86
         Wcak8DhW7E8+s+kt0axlOqJBBSkf3e1QC0g9nRHzlIGdmRT+5Jm0wZ+4z/22hxTwB1Ip
         6YNHzJoT/+C60khzNXkAs2CaWKIF+Wu0cG5Tvo6q03QcLjlwZWLgf1X4XmJh1nz9mtO9
         w9nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899904; x=1797504704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ir/M0oEgiGKPQ2EITYWsWFPwAoDDVZP02ZUU3hdEPQw=;
        b=xafxB1PWctq6XnO4de+4gq9nmpGmamxTJdibrQQn3LqVT83mibLhtJPdsPW40vqpUS
         Tq42flzJRX5BH0q0Sk6rjOqFgB3H/IO5sEO01jtdsMC5ZzBziFt3bLD0nxUCrbix7n02
         Z37y+I2TNwm3/Vx5UXSRgE3PKtYE74X8U4+GnTgAsB8+Z1KebdGm9Ynwa3p6dwKtj4Hx
         /ZHOrJQEgqt0MZgg2jJHQ35dI9zQGBjR0uqRWI7Ku2gLd1uDs2YvZnyYQshZPnJjhol9
         xG992WRroX58GcCvas7E9wtHKMCQ8pJqG561HFddtx4E3u7sW6zPk4e4zPaW6R2raZB9
         3VYQ==
X-Forwarded-Encrypted: i=1; AL+hErE3/KrhjtsHexNN5gYMVxa24evDmA3A4IcYoSaRBKn/49DbjB6q+xI3b1pmwzbeeUDQMYiOAGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5YZIBtqaRhouh6zh/4YZLPotsnH4kmNX8nVCo/Lqn71FVo+TF
	Z+pFzWjQ0slyC3faAOwixRZwkn2XxKXd74XDB/XgOpQPq236fX82+f82+dpiHBfHCmNs4eIM6XX
	yG+8qzOsDItzaHaiRUn8g3UTBVqM80anjnmUYdxU=
X-Gm-Gg: AZFdTZfj/HFBOFQHlUPFdqnT513bG8OlZNZSSdsxy1qNnwNbsOhGEzkbFo0079kLZ55
	icfHJ608VsfIQZTCAtqE/6E+Tzedt2HgLIpiAWMla0YKEKOXP15mEe8H+pentE+/+Crs714u8Uo
	3JFj544QTIoLH8kfJrkdMa9RczxzyEhFMcBsHchUBz4YBZbPYuetC8Kbxvq2CjSybf5ZyzQV2pQ
	7mcPsA7IW+Y3wsMUZFmvR1QBwgQEZ4sHnG39KPwxmOLtNcQ2SiWE71QXi3oZ1ZE8+gN0cM7RvU4
	CNx+eaLMNdlwsdD4VlvXPKw73AKxHctbO0huXyn2CrbrovIo3KRA6SgU/BhZ3BTbDV69gE1LseN
	Jcziyq1JveYs6A6t+InzppwFa7wu5K8m44sHSeSk1NwB4dXPk8B0yRWqjPO39WGuIpDAFUHDCVj
	+P/5xgyXudzniGTNTPoKA79nbkjcCxpz+0ch4QZQXFp8z0A1y7GszjI54xH4JDQ43n6DFATv11W
	6HHzZD2CsO96LwfLSNxjuoX8brz7LdJHDbRmPq8a4SfhoBRW5HD
X-Received: by 2002:a05:6102:149a:b0:7db:153e:1a13 with SMTP id
 ada2fe7eead31-7db48879377mr3351982137.0.1796899903949; Thu, 10 Dec 2026
 02:51:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
 <875wx24tc9.fsf@bootlin.com> <CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
 <878q1x1lfe.fsf@bootlin.com>
In-Reply-To: <878q1x1lfe.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:51:33 -0700
X-Gm-Features: Aa3M54pSDPsLTvuTzVPTSNBYUtQOYAdvIYYecUt6YjlMeMtPvMPomDDDY6ETWiE
Message-ID: <CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Thomas Gleixner <tglx@kernel.org>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:26=E2=80=AFAM Miquel Raynal <miquel.raynal@bootli=
n.com> wrote:
>
> On 10/12/2026 at 02:44:47 -07, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > On Wed, Dec 9, 2026 at 3:54=E2=80=AFAM Miquel Raynal <miquel.raynal@boo=
tlin.com> wrote:
> >>
> >> On 04/12/2026 at 23:53:32 -07, James Hilliard <james.hilliard1@gmail.c=
om> wrote:
> >>
> >> > A spare-only read that ends partway through its last page can copy m=
ore
> >> > bytes than requested. Separately, OneNAND uses low bits of the main
> >> > data address to select spare bytes, so a read or write can start at =
the
> >> > wrong position within the spare area.
> >> >
> >> > Limit the last read to the bytes still requested. Take the spare
> >> > offset from the OOB request and have the bad-block marker writer pas=
s
> >> > its offset there as well.
> >> >
> >> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> >> >
> >> > ---
> >> > James Hilliard (2):
> >> >       mtd: onenand: limit the last spare-area read to the remaining =
bytes
> >> >       mtd: onenand: take the spare-area column from the OOB request
> >> >
> >> >  drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++-----------=
-----------
> >> >  1 file changed, 40 insertions(+), 90 deletions(-)
> >> > ---
> >> > base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
> >> > base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.g=
it mtd/next
> >> > change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
> >>
> >> Prerequisites are not relevant. The onenand patch set should be
> >> independent. Please base all your series on nand/next or mtd/next, not
> >> on your other series. Otherwise when I apply them it creates an absolu=
te
> >> mess and a lot of conflicts. Order and pace the submissions if needed.
> >
> > I based these two OneNAND patches directly on 4e5457fcbc14, which was
> > the tip of mtd/next when I posted them. Neither patch depends on the
> > mtdchar series or any other series.
> >
> > I rechecked both patches from lore. They apply cleanly, in order, to
> > nand/next at 91d67e9cb907 and to mtd/next at 921ae7b784ed, with no
> > other patches needed first.
>
> I don't know, they pulled many of you other patches. The dependencies
> need fixing. You can maybe retry since I updated the tip. You probably
> don't need deps at all in this case actually.

I'm confused, none of the metadata specifies any prerequisites in
this series at all. I double checked this applies, the metadata format
is slightly different here since I'm using a pre-release b4 but none
of what is specified here is a dependency and should work fine in
older b4 versions.

When specifying a dependency in b4 you would see tags like these:
prerequisite-change-id
prerequisite-message-id
prerequisite-patch-id

>
