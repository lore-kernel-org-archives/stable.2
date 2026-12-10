Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898380;
	b=b1xXM3UhnooSUZFAE09ECFyBZLOzuU2CjxjLzoV8lhSKEaqrkU8/qptxaPSgarHQppCU
	 wyM7tdGhnF7RjdoCjNt1CHx8/p4KsilH0zchCi+UyzUNfEUEqQ3hwamWEFtUqlp3g1JQb
	 KgArddb574OpOxC6cnjDN/iHBe+DyoP56NeVUMoaiZOZrwqw+ubqErmKA8TcSRDgvn7yQ
	 qmRDqwElA8soa8/RIHmVVpKpnOobViA7+8+7oTbHwX31GRs8nUA7tUTO+0t/xhNrheZNk
	 w8dHEFR4pQ0X3P+ClKFRVlH5wJSkB5BT5DZifM4xbZyo0zd+hWE5j4ksGlJ/TZPjbyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898380;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=DDzjpOZ0sLsJdRZtCoOTTLBx8DljOztg3UEVDCdpHTs=;
	b=sfTAO4EKnRTc4fRqD+SJEXbVGVCmyfjl0vm8roZVlveui0w6kCYWziYx/qkaS75vvr1h
	 ZYMc6w7mNb5/v2HGi3h2Er2t88UR7CdPJ3FKh3wzKcQWXIhmDp51LkFUMu9VLRKyxlGNY
	 MRDBk9GveKNIBRR37bca6o6tzGgNRFgcYQY54qm7nHVkpAoL83emG34s8wi9MXFlhwlSq
	 pjJuxXphEJZuJhty6Rp8ILpnxFiTMPoem9oNhYPiq5hTSDU0zhS8ThBifa0nyhxiUuTJQ
	 gVPgn+bYQ6n/nF6DM0xw5h3KoJgiZrsT3dIj4KaixuMb3wSFfYmwObz7SbU9twqRSsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pRVoTIr3;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32E1606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pRVoTIr3
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5BF98C08CB7;
	Thu, 10 Dec 2026 10:26:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DF2F6604ED;
	Thu, 10 Dec 2026 10:26:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 23DE911ED21C7;
	Thu, 10 Dec 2026 11:26:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796898377; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=DDzjpOZ0sLsJdRZtCoOTTLBx8DljOztg3UEVDCdpHTs=;
	b=pRVoTIr30+fwfwID5/mYotn0o55Nlj1vVV4OWXatLpmDSuRCdPq0n33/jz0OMUEwLO1q1k
	72/sm5QFodMljDhe74/cceeKzUc5m7AOFjcy9PKX5X351BuoF6oedmxlIX6DMhLw9rmDNx
	nCWpx64gIdmOKxP/8F6G5tl/eZXY1R0qIxeQQzOCyGJr3OuDxC7+ezlAkzyFq1ZJtRKrO0
	u6n1gogDQz63u8Yr8wvsk30S7VjyhV/2wGKQjWllSFhGOKULmd7rH/qtzpPUHOYY0u+umy
	HQ5jN2UDwpC74J44vAvBPxYif5syuXJR6W0PcJvW4xK0cpxBSCHw1op9KSW4cA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>,  Richard Weinberger
 <richard@nod.at>,  Vignesh Raghavendra <vigneshr@ti.com>,  Thomas Gleixner
 <tglx@kernel.org>,  Thomas Gleixner <tglx@cruncher.tec.linutronix.de>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
In-Reply-To: <CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
	(James Hilliard's message of "Thu, 10 Dec 2026 02:44:47 -0700")
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
	<875wx24tc9.fsf@bootlin.com>
	<CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 11:26:13 +0100
Message-ID: <878q1x1lfe.fsf@bootlin.com>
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

On 10/12/2026 at 02:44:47 -07, James Hilliard <james.hilliard1@gmail.com> w=
rote:

> On Wed, Dec 9, 2026 at 3:54=E2=80=AFAM Miquel Raynal <miquel.raynal@bootl=
in.com> wrote:
>>
>> On 04/12/2026 at 23:53:32 -07, James Hilliard <james.hilliard1@gmail.com=
> wrote:
>>
>> > A spare-only read that ends partway through its last page can copy more
>> > bytes than requested. Separately, OneNAND uses low bits of the main
>> > data address to select spare bytes, so a read or write can start at the
>> > wrong position within the spare area.
>> >
>> > Limit the last read to the bytes still requested. Take the spare
>> > offset from the OOB request and have the bad-block marker writer pass
>> > its offset there as well.
>> >
>> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
>> >
>> > ---
>> > James Hilliard (2):
>> >       mtd: onenand: limit the last spare-area read to the remaining by=
tes
>> >       mtd: onenand: take the spare-area column from the OOB request
>> >
>> >  drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++-------------=
---------
>> >  1 file changed, 40 insertions(+), 90 deletions(-)
>> > ---
>> > base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
>> > base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git=
 mtd/next
>> > change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
>>
>> Prerequisites are not relevant. The onenand patch set should be
>> independent. Please base all your series on nand/next or mtd/next, not
>> on your other series. Otherwise when I apply them it creates an absolute
>> mess and a lot of conflicts. Order and pace the submissions if needed.
>
> I based these two OneNAND patches directly on 4e5457fcbc14, which was
> the tip of mtd/next when I posted them. Neither patch depends on the
> mtdchar series or any other series.
>
> I rechecked both patches from lore. They apply cleanly, in order, to
> nand/next at 91d67e9cb907 and to mtd/next at 921ae7b784ed, with no
> other patches needed first.

I don't know, they pulled many of you other patches. The dependencies
need fixing. You can maybe retry since I updated the tip. You probably
don't need deps at all in this case actually.

