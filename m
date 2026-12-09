Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813694;
	b=w38c3CHv5sHyMkZvRlqAfLuF/z9lyDiOjYqNx+QhkBlYtKbnD+T69cmyieLTp9JP64ex
	 30LpR5Y/XGRFENHAcDnwEgrc/YK27OIU6LJ1135Ai2bidCthJkK4+932DraU0qm8v62wB
	 ctNfp05b7Ufi6DDzTgqCB7QghZvQIsf60DF6DUs5KLKzk8bhOmvS7pLPicoto2oWtnBom
	 g0aCU3uJlJ9Q75ZD81bPgOzZ4GXh/sI+bXcSuu/HqvmIoqakCBE2FERwygeR040jw96jw
	 +A5DhaiCY48mJL/clqjM2QWqjgwJURiqKfUhz4Y+6nwj9/z/qpWcRlAPL3QI8O7x0ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813694;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=r8EHoU4grHPajKrVbRwK0djjtUgoIBteDT5KW1c0QJ8=;
	b=Q9+RiiQfSWEZv8Tk376XNMGoqnryzQaBeYWvg2jpnOIIIRAF6X7MMjJF9HJRrCER/2NX
	 ugB9iVVWTAUToUvzYhMk9NfJZ0fGLDlHDBCIOGRn1hxXxhLzHU9DRslWpweoQeQ8Xb3Ep
	 zruW3v/bjy2S6m3hAjab+RTl0o2oHtFR6RB5bVwNhTKy0H3RBUb8WatPG+BseFqnEwqdj
	 2dDwTsUoYfra0GVCp0keiX90+Aom/A66e8diXtZswF50l4LfF81uFrTM5CmvMq802rEZH
	 409rlX9qCU9O3v6HV+o8xVfjBo5ItgkL4vExFcT5/Y62M5+Y35Oxa6jYX/P7j4Bdo2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pCADFF06;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC97606A32D;
	Wed,  9 Dec 2026 10:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC97606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pCADFF06
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9DC104E41925;
	Wed,  9 Dec 2026 10:54:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5006E601DE;
	Wed,  9 Dec 2026 10:54:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 92E2811ED09C8;
	Wed, 09 Dec 2026 11:54:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813690; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=r8EHoU4grHPajKrVbRwK0djjtUgoIBteDT5KW1c0QJ8=;
	b=pCADFF068+aUFlKlJm2rx7fqOvk5hAV2ZbhMw3q+7yhEMn+lVXVD8Wkw+bwGCYXpzii7Mv
	J6gDtBg/nvycktiXftd9lyt6xcbBBiThLx2auyb8phg/7N6kPoosIJcvjccvIfryOjs1E5
	dEPEQycg6yE7P18O4SMCAyhEzY/fy87JgrhkkH2SY271Zry+pRFVr1IrQhdqHxltDl1JS6
	c6SYsPdvbU9TdryYsX82wyrB8CsLSccFImvcp1JaUCErGf9y6moEiGVGMHeS8XJ11Qq9tc
	UhQ3hNiI5YmoRd7LZR+QH7HZUJRG4xxyPIfvRQksMQ50f7Z77nk+L1LHcLMV6Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>,  Richard Weinberger
 <richard@nod.at>,  Vignesh Raghavendra <vigneshr@ti.com>,  Thomas Gleixner
 <tglx@kernel.org>,  Thomas Gleixner <tglx@cruncher.tec.linutronix.de>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
In-Reply-To: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
	(James Hilliard's message of "Fri, 04 Dec 2026 23:53:32 -0700")
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 11:54:46 +0100
Message-ID: <875wx24tc9.fsf@bootlin.com>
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

On 04/12/2026 at 23:53:32 -07, James Hilliard <james.hilliard1@gmail.com> w=
rote:

> A spare-only read that ends partway through its last page can copy more
> bytes than requested. Separately, OneNAND uses low bits of the main
> data address to select spare bytes, so a read or write can start at the
> wrong position within the spare area.
>
> Limit the last read to the bytes still requested. Take the spare
> offset from the OOB request and have the bad-block marker writer pass
> its offset there as well.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
>
> ---
> James Hilliard (2):
>       mtd: onenand: limit the last spare-area read to the remaining bytes
>       mtd: onenand: take the spare-area column from the OOB request
>
>  drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++----------------=
------
>  1 file changed, 40 insertions(+), 90 deletions(-)
> ---
> base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mt=
d/next
> change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc

Prerequisites are not relevant. The onenand patch set should be
independent. Please base all your series on nand/next or mtd/next, not
on your other series. Otherwise when I apply them it creates an absolute
mess and a lot of conflicts. Order and pace the submissions if needed.

Thanks,
Miqu=C3=A8l
