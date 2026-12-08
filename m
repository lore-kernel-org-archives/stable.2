Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725019;
	b=vxk3C68cPrO6BIS4qeMs9YDUG0oFwzVIN32q6cFRHeGorOiEV3FtzTDBtgzkYZpAVsFC
	 4nsmt70o1y74iwcIAMFcKJ1tbOn69LH2dvcfsRCEF1QSKTn4PRsjzvu0GUwdcp9iovU6m
	 NN5q8b+uS7mo5IJHUJe24oRIQew3HJ7/+y5AqNOR31djlmTMMOdAX9JTz501rqr4BUzgt
	 E4K2sKDbGp0o6lJk+rakl0+EbvGJ0TRkWuCt/bEQ/uxg8tw4CTmV+Va5+Gg1zM+V+jAib
	 gDNVRYyGlMzVy3SWkWUjW7BrDmMRur/XKi+Axeout9z7ezzsOWmVxBzDvNpjVySdQZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725019;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=dYS0NBTdG3v8kM1eDOaRfLVwtJJySUCnOKE1ia/YmSw=;
	b=PAUVX/JDqWmqGj6PUi+ARl1mELrIEvpiaApYv4bqT0VdElR2jdMDFW+9q3HLILshsU7O
	 yVIy/HLxWaK4HCBjSnjuv19D2ZB7ClFmDhldcVVWWepbqx8Ty82LPP0+LZ+GUrfzA40mI
	 ipjOoPOeefutUzNHumdCBigMzxTOmbv3+0gxA0JZmA53ZUwUdjoyJUyBhxyz0T0qXCmTM
	 jfUFKKCHesDjksD19ZtUHZNMwkfEGZ7zCptwBnlxhT4REIFUeY7N43TBJ1lIvFIdpXvhM
	 aiKHtNH2afDtEQMo3qY2xXwbfna9cIdV6aHT3KaVU3RY03eW2poQGb++8IwF5f7q2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z8Ht4Rvj;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352A7606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 10:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z8Ht4Rvj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 723A24E41908;
	Tue,  8 Dec 2026 10:16:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4513660259;
	Tue,  8 Dec 2026 10:16:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3F01A11EA0BDD;
	Tue, 08 Dec 2026 11:16:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796725016; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dYS0NBTdG3v8kM1eDOaRfLVwtJJySUCnOKE1ia/YmSw=;
	b=z8Ht4RvjLfT6LaV9CgzKlGjNfJAlNz5kjeanoFiDsGJjYQ/azU4IrXSRRV9ffq/ZhAn2tI
	WgjmQvkaTNF1E7JJfII2ym+9Fq0YxhTzDm/+TBxMWJjhKobhZgt+lxB6BEwJzsPAq/z37c
	2DG75YJSahEAaOM6oDPYASuuKAXthQGgd1FZqbEWtw7njC7iOREDF3oriiYSsFcT8h+fZK
	giMfKytfARhPO4w1J275PInNxXrhiTuVcCEK4JNAwyKU7tNVk5UBzA7+sdwjufdOF2beah
	76fDFwJFY6176tjCWH+v33ZMw0Tw8IEa6bxGFbMmPcYFVq0iwEV82AV40QYeYg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  Kees Cook <kees+treewide@kernel.org>,  Hui-Ping
 Chen <hpchen0nvt@gmail.com>,  linux-mtd@lists.infradead.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 10/10] mtd: rawnand: nuvoton: Store subpage buffer per
 NAND chip
In-Reply-To: <20261207133948.3527519-11-lee@kernel.org> (Lee Jones's message
	of "Mon, 7 Dec 2026 13:39:03 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<20261207133948.3527519-11-lee@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:16:51 +0100
Message-ID: <87a4mg84bw.fsf@bootlin.com>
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

Hi Lee,

On 07/12/2026 at 13:39:03 GMT, Lee Jones <lee@kernel.org> wrote:

> ma35_nand_hwecc_init() allocates a page buffer sized for each chip's
> mtd->writesize and stores it in the single controller-wide nand->buffer
> pointer.  When multiple chips with different page sizes are attached,
> the later allocation overwrites nand->buffer, causing subpage writes on
> a larger-page chip to overflow the smaller buffer.
>
> Move the buffer pointer from struct ma35_nand_info to struct
> ma35_nand_chip so each attached chip owns its own writesize buffer.
>
> Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvot=
on MA35 SoC")
> Closes: https://sashiko.dev/#/bug/linux-b893bc37-348b-47ad-9a7e-400a372c6=
968
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

May I suggest keeping a single driver buffer (because only one can be
used at a time) and reallocating it during ->attach() if the chip
geometry is bigger? This would save a few kiB of RAM.

Thanks,
Miqu=C3=A8l
