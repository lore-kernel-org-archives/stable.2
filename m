Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902963;
	b=3W+EGyvDo3KAlhxQdLXGrbnzIZ0yVWZQxKUePjgPgNy8ie+cbfqnJmmGGe4KKLL1N1sq
	 lNSmjo/PocYETB/io9zc9P5o/3z80u8U0+2ifM3B7l4q+v+xV8cUWWexbfT+6k505pX//
	 pK5QySri2WRb4OherDecMW9ajBB9zzdJdPOYejo/7zirZsNnQmC/kkahADk/ZiN8qHglu
	 lXUySVOBGKKsb2QrQ8McbUReZmujdgSJnml8jCdkEZ6XDL02yUpIoHy0RwQFS7n2xpBnx
	 QFJUUyiLN2FasEfffDkRkZoZYNEiqDR7COzgiNvdYfgGRey0AW3l1k77ovO+deHmJ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902963;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=qVPSXIc1itZpEB76ZbRQBvQ0rmV6lx9blaSDW/h5XRk=;
	b=fud1G2Cdds+tjqZ8AEVJa1i5OVR+VE+n1ugZVfobTrtYX1+57HGexCA1iwvdl20j1WHf
	 Aq8ABvht6wQ7o3hSBVhIUpTwbzmHvOHbDrratzxTw9AaWQ2ajqkke+w3FB8fu9jwPhuCw
	 tsgtseHIpOpUAl+x48K1baoRh2pfSbmxTh1vWgp4twmYyUL+0+Vjiy4Kwjyo47jWmYyQF
	 rL2K8A4A9nIy/EbG9UXl3GHAubCFhyP0aOVJJriBFFYBk7Kd5kirHRzEMK9OZ5upmy5UL
	 PlnzIF5AE36GV2WJFVuqnw8HiXKtnszTZjsAnSENCf9S463soIUx5Mpe7o1M7XDwMpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="N6W/lxfm";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A78606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=N6W/lxfm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1E4504E418FB;
	Thu, 10 Dec 2026 11:42:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C219C604ED;
	Thu, 10 Dec 2026 11:42:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E992911ED07F6;
	Thu, 10 Dec 2026 12:42:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796902959; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qVPSXIc1itZpEB76ZbRQBvQ0rmV6lx9blaSDW/h5XRk=;
	b=N6W/lxfmRS6v2Bsoyqsr+EPWJnSFDNEk3FOTHV5OQ2XIKCzITZWKuL2LdtdIAxPMGCeI4R
	l0uDZLJrpArQ9W5rNJI1EUsEd/DVpH+YjK1Kxvbed5DJlC0P/Z9emdTGNcZklMxmTnniZY
	GOGYWb8UHFnCkw2gaPRD/cQdE6Mc+HwkpXR/7oPnzkpmytGytwVhblIFeC2QcdMrSEQ2vD
	XmvqnsbAYCLjUTijs0U+Rk3/vPdFu4AXuJ7c6N+OX2pJolvoRfX7n1n2YV1c19IRznxBPM
	zOr4UKrEtGCFqaB3YvzQrqRq4sRlKzDYpk3kpUD+n8pjc1MluUGUP/SpQ4GDVw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>,  Richard Weinberger
 <richard@nod.at>,  Vignesh Raghavendra <vigneshr@ti.com>,  Thomas Gleixner
 <tglx@kernel.org>,  Thomas Gleixner <tglx@cruncher.tec.linutronix.de>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
In-Reply-To: <CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
	(James Hilliard's message of "Thu, 10 Dec 2026 03:51:33 -0700")
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
	<875wx24tc9.fsf@bootlin.com>
	<CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
	<878q1x1lfe.fsf@bootlin.com>
	<CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 12:42:34 +0100
Message-ID: <87o6atz7it.fsf@bootlin.com>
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

On 10/12/2026 at 03:51:33 -07, James Hilliard <james.hilliard1@gmail.com> w=
rote:

> On Thu, Dec 10, 2026 at 3:26=E2=80=AFAM Miquel Raynal <miquel.raynal@boot=
lin.com> wrote:
>>
>> On 10/12/2026 at 02:44:47 -07, James Hilliard <james.hilliard1@gmail.com=
> wrote:
>>
>> > On Wed, Dec 9, 2026 at 3:54=E2=80=AFAM Miquel Raynal <miquel.raynal@bo=
otlin.com> wrote:
>> >>
>> >> On 04/12/2026 at 23:53:32 -07, James Hilliard <james.hilliard1@gmail.=
com> wrote:
>> >>
>> >> > A spare-only read that ends partway through its last page can copy =
more
>> >> > bytes than requested. Separately, OneNAND uses low bits of the main
>> >> > data address to select spare bytes, so a read or write can start at=
 the
>> >> > wrong position within the spare area.
>> >> >
>> >> > Limit the last read to the bytes still requested. Take the spare
>> >> > offset from the OOB request and have the bad-block marker writer pa=
ss
>> >> > its offset there as well.
>> >> >
>> >> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
>> >> >
>> >> > ---
>> >> > James Hilliard (2):
>> >> >       mtd: onenand: limit the last spare-area read to the remaining=
 bytes
>> >> >       mtd: onenand: take the spare-area column from the OOB request
>> >> >
>> >> >  drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++----------=
------------
>> >> >  1 file changed, 40 insertions(+), 90 deletions(-)
>> >> > ---
>> >> > base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
>> >> > base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.=
git mtd/next
>> >> > change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
>> >>
>> >> Prerequisites are not relevant. The onenand patch set should be
>> >> independent. Please base all your series on nand/next or mtd/next, not
>> >> on your other series. Otherwise when I apply them it creates an absol=
ute
>> >> mess and a lot of conflicts. Order and pace the submissions if needed.
>> >
>> > I based these two OneNAND patches directly on 4e5457fcbc14, which was
>> > the tip of mtd/next when I posted them. Neither patch depends on the
>> > mtdchar series or any other series.
>> >
>> > I rechecked both patches from lore. They apply cleanly, in order, to
>> > nand/next at 91d67e9cb907 and to mtd/next at 921ae7b784ed, with no
>> > other patches needed first.
>>
>> I don't know, they pulled many of you other patches. The dependencies
>> need fixing. You can maybe retry since I updated the tip. You probably
>> don't need deps at all in this case actually.
>
> I'm confused, none of the metadata specifies any prerequisites in
> this series at all. I double checked this applies, the metadata format
> is slightly different here since I'm using a pre-release b4 but none
> of what is specified here is a dependency and should work fine in
> older b4 versions.
>
> When specifying a dependency in b4 you would see tags like these:
> prerequisite-change-id
> prerequisite-message-id
> prerequisite-patch-id

I use 0.14.3. No idea why it pulled those other patches.
