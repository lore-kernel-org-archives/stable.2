Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932554;
	b=tB7n/5BU1M0u+Vx/vVvkvR7n9n7aRN08AMli/e10I4fhOSQ0s8x7sy+HwentSkyTVePD
	 17j3kJgT7I7FzWWXhid73jkuffmjsQvKPfhZKODaCD3L62Te/EXPQ87b2h/fPrwsLUvFH
	 fRgGHshCjO7NnOQlQs674Pz03h92H/Lx1Egvxj3u+7ZrgpYDuc7jdfNtk9mjj5BcCM4dE
	 fWpn5oegH2GqevEPVu/Vq7qab9wupOzj/abwj4iJSNyiZ061DiYZEoTwvCellqhhbROYr
	 Sh7oKIrYrUs4WxwSYNF2StjfKoxV9gNjtKH/zQTtaDLxPb7zqQwHh9oah9y2X+sP8aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QmPaEJWFHJkchDvi8K269OQsB+SozOBMsEO9cfU0Zsk=;
	b=t6S9op+9pGdqlPZgbcs3bAAQKAG2rU/ye55t3oaw9m0C9BnxFxFupLzz4DZs0IA2m8lL
	 8IQVPovf2f+iTdOr1CMBK5YrTiM+s+StK+PEwcgKDHNJMe8mfPpurvF9qp9p4nIlA1BsD
	 RLYNQlJLATffBxHVC68Jmljn63cV6aLlIeXSLaq9X1LAksbGkrznNWUTCBtafJFi9+Ey1
	 UcvZH/s9mNNW3XlXzJNQ/vV1e7J9jhOqZ6cRZpaa9+i2FFPQNkTftpYLRis9H9+fmZ1T5
	 tncCX8HthPsEjWESxzEOut9S+zgL4r/mdBF8s21xGd2lhDKPOa4wCOKBJasvr6ojCtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+q3EVeh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7079B606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7079B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+q3EVeh
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f0339ec561so59286e0c.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:55:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796932552; cv=none;
        d=google.com; s=arc-20260327;
        b=TbOgWaPPmjADlwb+xdstMgxLZW3+jOeUT/6Fx6J2/uK2ED6Z6n+ozcT9eW/dWFUNe8
         dTP8djF5XvjKTeT0DVtZ6A7PguwXPwXM3SvfiKtrNBsFMLobIHI0q5OS6aidGOPLhZ49
         9dj4oZMYWYT36nEHpVfpikRF+9Y/WkWb6ugqTnCcWbrpqzAVB0xV9G3+TYyDWHoM1o01
         IaUhSSLsO4G49D7FqocNJ5X8iij/RrahqnzGcYzfsQLl/eqRDUZctTWJ9z+CQX6EpWyD
         CvlWpfPN6o3klND1blRGC7fY406uQURsacwAYdMXFcRuy51nkPRTuL4uEPhdkHxzlCEW
         2+OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QmPaEJWFHJkchDvi8K269OQsB+SozOBMsEO9cfU0Zsk=;
        fh=Ij4pyLqGB+A9lyIFbYGqVQgnZ0tCqgDyWWPhRQTgq7M=;
        b=mNGgNPOilIJV10/MP7GajggjBaKFcKSVDhotgQZ8JP3eAE8oX5Cu+paIf4SNPknVGt
         sG3qMSN6OYD4j9Jm9+C8ovlzirIypPjfvTFU5R8jLc2TAgLysGuL2kcs9ah4S6pXrcoj
         hNs1WaLTJZDzYb0zZSJ7Dln2NzIyIjgPgQjRLhEGH8pFyntZCZi7czueXLg29WCmvDtQ
         1iCOxVHVlnYAcIRLqtdj61p9POLYU/futxC1+oIQwzTWmM8+Zsw0osDeM1SXe7TCXQTI
         pcYjuPAcANpOPaLWgo4a/KOtxepPDbp15g19At65a3jtef2fkA8eyylyBHYR4dqkXqbp
         1naQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796932552; x=1797537352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QmPaEJWFHJkchDvi8K269OQsB+SozOBMsEO9cfU0Zsk=;
        b=V+q3EVeh8ZTamPafNVYtnzGeKVEq0u68ldlVjMXgr24u3nH6Xpu9ArccBM6012/VS2
         bPX12Flei9E+LIXO2ITq4q9nYEF+Bx11poAjuW2HGg0cN72+/gupZ0V9xIREy69KtexU
         Soksx7c8iQ+k6OoImzbWQkHEcgjxR9NgcI61OKLAxlSJIBVr5KetnBtR0KT3dJ9b4ttb
         DzjMSE29fyoUSITW0/sSwHvXVLCxBLRjsys/w6jfDrabUdoiZbyYozFAU/1aPgbJeSRs
         5MBGAKVR9R7pBJn56ecju5LAlRZVt+HPk/gBnhApXDzFeEe6CSRQgZ7ZL39HZxAfzHXm
         302Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932552; x=1797537352;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QmPaEJWFHJkchDvi8K269OQsB+SozOBMsEO9cfU0Zsk=;
        b=QvVIHGnJn3xpOr6VCaRR1pwZnfl3IyzNU7lvFzJjQgWLdG2AeGge2fUyW4mdMIBZzw
         MrjvULJvW/oQ+0U7LiNDWb8rXTkebLv/wfELxD+L0nHF2iOdxSxvEmLd+OCrwAndW2ZH
         4nhkekuRwu3cRwit3tUn6L9G2qTnblw2cBINxyswN8OYWxd+rDi71v38XaLAg4+QqgL/
         zw2EQ6SrYGXLwxGA3vLEd8Cwl27hO2rnQZ+cqMGXDm5/doaqUg5wHwqGuTSvIGq00MHy
         0J2IrfMvOemxF7+10hKqZ5hhGJFPADkWWuf2L+Od70LDe7u6XGsjPKHzzMqxWdX/8aB0
         PY5w==
X-Forwarded-Encrypted: i=1; AL+hErFqkUuzAfJFVOywYB6r59/3Dhqowq7NawDmaN+EO1XJi5Gh7ChfvlK47Z7kU0H7mRH09iAFHpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBHsC4Q7mPbNKUX4Cb271NDAtU43aPgQG2Q7HvBzMtTuCgwebR
	HVMvCkjxyLq/AGZgpQItRjFt00gIg/C66kB1hGBUkC5X8PZvHKaZ/mjJ3depamHYZt0DWOsxu+j
	wbA9UZR8XU11ZKsyoYMbnbEQlpyfIEyA=
X-Gm-Gg: AZFdTZdKCB7M1lqMVtBhIF+a5K4ZEawDo9N+Op4AF+MF/LoblGWITgZa+XnJcIvQ8tU
	bBMffL9dKVM6ip4Cs+zN+SCfAIaNdSOWCObcw+ymmtMK5/+4vmohj0JWNHm0pOGGmwWeetXyABW
	3N5ysSFefMrzeQefhATGBQYJDXcImUce/NUw1o63rUwbWieNIR+2r1iNGJeIWlfxeqOMEpYJysX
	TCfpYBy0ulaF4DxdsEEqzu5guSa3eyCfnhGNvxEqBtt0F9e9/KDK9tCzcpkET40K2oAr/QUFiXQ
	nnp8BfjdEC2D9r1mWJPdQCgbinSFVrWMVp1OS3FJS4a+GPksJAoO9XJUa2PYVvRFF7Jx23YmVQG
	Si0eZjpcZZSBByJKXR6EJawDDxE6rIVElrhUI++WlWKTyicoT87NKPGyp8CVKiguILV5B+H0UPq
	0J9NoSTjUeelT7CKF8Vehk0Kulzo3S5+TqGK/3Jm0hvO3QDLK6skgLUChLmD9TBCLl6m7aNY0ai
	YCcoZwwrEN0DBF5gmRjDf/m010+0os9MzhG4AdUriJCBlBHG5Ls
X-Received: by 2002:a05:6123:45:b0:5f0:48eb:e662 with SMTP id
 71dfb90a1353d-5f06769a349mr383631e0c.16.1796932552338; Thu, 10 Dec 2026
 11:55:52 -0800 (PST)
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
 <878q1x1lfe.fsf@bootlin.com> <CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
 <87o6atz7it.fsf@bootlin.com>
In-Reply-To: <87o6atz7it.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:55:41 -0700
X-Gm-Features: Aa3M54orDLZxsMsdsPCaXgzf5bV-CNnOw7t-MomNWmF0I8Ic-y1dwk_wvm_vYKI
Message-ID: <CADvTj4q0-eAqYE+DfGgmcX1iGwhHfwejv7kUHE7oCQuNS6WpTg@mail.gmail.com>
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Thomas Gleixner <tglx@kernel.org>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:42=E2=80=AFAM Miquel Raynal <miquel.raynal@bootli=
n.com> wrote:
>
> On 10/12/2026 at 03:51:33 -07, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > On Thu, Dec 10, 2026 at 3:26=E2=80=AFAM Miquel Raynal <miquel.raynal@bo=
otlin.com> wrote:
> >>
> >> On 10/12/2026 at 02:44:47 -07, James Hilliard <james.hilliard1@gmail.c=
om> wrote:
> >>
> >> > On Wed, Dec 9, 2026 at 3:54=E2=80=AFAM Miquel Raynal <miquel.raynal@=
bootlin.com> wrote:
> >> >>
> >> >> On 04/12/2026 at 23:53:32 -07, James Hilliard <james.hilliard1@gmai=
l.com> wrote:
> >> >>
> >> >> > A spare-only read that ends partway through its last page can cop=
y more
> >> >> > bytes than requested. Separately, OneNAND uses low bits of the ma=
in
> >> >> > data address to select spare bytes, so a read or write can start =
at the
> >> >> > wrong position within the spare area.
> >> >> >
> >> >> > Limit the last read to the bytes still requested. Take the spare
> >> >> > offset from the OOB request and have the bad-block marker writer =
pass
> >> >> > its offset there as well.
> >> >> >
> >> >> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> >> >> >
> >> >> > ---
> >> >> > James Hilliard (2):
> >> >> >       mtd: onenand: limit the last spare-area read to the remaini=
ng bytes
> >> >> >       mtd: onenand: take the spare-area column from the OOB reque=
st
> >> >> >
> >> >> >  drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++--------=
--------------
> >> >> >  1 file changed, 40 insertions(+), 90 deletions(-)
> >> >> > ---
> >> >> > base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
> >> >> > base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linu=
x.git mtd/next
> >> >> > change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
> >> >>
> >> >> Prerequisites are not relevant. The onenand patch set should be
> >> >> independent. Please base all your series on nand/next or mtd/next, =
not
> >> >> on your other series. Otherwise when I apply them it creates an abs=
olute
> >> >> mess and a lot of conflicts. Order and pace the submissions if need=
ed.
> >> >
> >> > I based these two OneNAND patches directly on 4e5457fcbc14, which wa=
s
> >> > the tip of mtd/next when I posted them. Neither patch depends on the
> >> > mtdchar series or any other series.
> >> >
> >> > I rechecked both patches from lore. They apply cleanly, in order, to
> >> > nand/next at 91d67e9cb907 and to mtd/next at 921ae7b784ed, with no
> >> > other patches needed first.
> >>
> >> I don't know, they pulled many of you other patches. The dependencies
> >> need fixing. You can maybe retry since I updated the tip. You probably
> >> don't need deps at all in this case actually.
> >
> > I'm confused, none of the metadata specifies any prerequisites in
> > this series at all. I double checked this applies, the metadata format
> > is slightly different here since I'm using a pre-release b4 but none
> > of what is specified here is a dependency and should work fine in
> > older b4 versions.
> >
> > When specifying a dependency in b4 you would see tags like these:
> > prerequisite-change-id
> > prerequisite-message-id
> > prerequisite-patch-id
>
> I use 0.14.3. No idea why it pulled those other patches.

I reproduced this with b4 0.14.3 using the OneNAND cover letter's
message ID. It's a b4 bug that was fixed in 0.15.0 [0].

When b4 shazam looks for a newer revision, it finds my mtdchar v4
cover letter [1], which lists OneNAND in a prerequisite-change-id
trailer. b4 0.14.3 mistakes that for mtdchar's own change-id and
treats mtdchar v4 as a newer revision of OneNAND. It then applies 16
patches: five DiskOnChip G3, two OneNAND, and nine mtdchar. The
OneNAND series itself has no prerequisites.

I checked the same message ID with b4 0.15.0 and current master.
Plain b4 shazam applied just the two OneNAND patches on both.

On 0.14.3, I verified that pinning v1 also applies just those two:

  b4 shazam -v1 20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmai=
l.com

Alternatively, b4 am skips the newer-revision lookup by default:

  b4 am -o - 20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.c=
om
| git am

[0] https://git.kernel.org/pub/scm/utils/b4/b4.git/commit/?id=3D8a652aeaaa9=
0be4c26d7c2fb5cf899840c737ebd
[1] https://lore.kernel.org/r/20261206-submit-mtdchar-page-chunking-v1-v4-0=
-5b23c7487d38@gmail.com/
