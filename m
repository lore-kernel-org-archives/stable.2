Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506247;
	b=TqWQTpBilzhVgXQ8PZLSM+25UVPQoCsj4Ef3ev7VgAqVTQyZCValIMZOv8AObSiqjN1u
	 iBpoKoxjL/6exg9VmJky3DkzPH6206/0K+L/ujkJ+jFpDScJGxF9VJRWG1knmcb+wCsSj
	 G4Xj6/Si2Gcr/IYu8ySIXLpwpk8KKQRGcWT0kndQjF0KG+HVl1EclzSTBpRdx+tcYT1Vy
	 EUSOw6N7hmHR58SQ1alyyW5sSC7aD6uOE1fLz+UYTcVRyJEpTJoygtWXbRX2a5uURyURj
	 f3+nlTtQ3zrDv0zD3oaqZHNxxLz9qY/AqgAFiHCUAz2eii8XvrQe0sfeEbGnQKuvHlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506247;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=7PyOz1/Xiz5b6SnlqczX795Hy16EbuVeee9rkwtPgdg=;
	b=ZP3aoPRZ1166+eXnpiJO+Ffjwu/3BhMdkK76TnZaRyGPrZ5rg+1jG19zMDbDBn+Xx4nh
	 sQ93aKO5jEk/3V/T2Xo4KEFJc4jN6btbkiplNz4EbYbMDsP2/+vxJK87ooFoXRlWhiTRU
	 /zLCkif/dn8gKzFt8d9C59XEgPJ4d1Vju7o3xAYSJHSRKz+J48dT5lqUBYaNOeQYCQXow
	 jcdv8CdLENKhopnIv8LIQ+UKeSDkfGdq9/cu6upX76ndFKr+TDZixAtuHRMT/D9a5IUa7
	 nLo8qu7EVsZnHOHgWXfxsm/FQRZOXBqiBOSkvGaYPrNBggAL7hlyTSkZsqN3y7tT9Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SK1liX6a;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF2B606A33B
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF2B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SK1liX6a
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3105EC072A0;
	Thu, 17 Dec 2026 11:17:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7FA0D604ED;
	Thu, 17 Dec 2026 11:17:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 13D51103C1F92;
	Thu, 17 Dec 2026 12:17:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506239; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=7PyOz1/Xiz5b6SnlqczX795Hy16EbuVeee9rkwtPgdg=;
	b=SK1liX6aX4bXuxMJVCizUsDtzUOq2+zfnxs0bM/ZdYCgvikPuec7Qn9zV7cz4mX7HjPwrE
	W+FBVnrpkPMtKKBPdq6Ev5OG2v2akd0AGvbctEKE7ALCmBZRYB3cTXhdoYtMdR1Wxb5QUI
	fx9ljEVv5miAKMT/4p98yYlzuXB55nAvo0DmuTVomBwENOD4z8BEGjgBZZ7ve+I/Y6Lam5
	/uv56FdLONz7hbvFxJra9qGmHobNkE9kfOBAflevxkH92Szbowjokf0juntPfY6RkLte5a
	W2tTRSYCF4XrJqIYhFnR+jG1yjIAaI8jK7lVSLmK8xXV1YfT7Oz8DgSiqQzw4g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>,  Richard Weinberger
 <richard@nod.at>,  Vignesh Raghavendra <vigneshr@ti.com>,  Thomas Gleixner
 <tglx@kernel.org>,  Thomas Gleixner <tglx@cruncher.tec.linutronix.de>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
In-Reply-To: <CADvTj4q0-eAqYE+DfGgmcX1iGwhHfwejv7kUHE7oCQuNS6WpTg@mail.gmail.com>
	(James Hilliard's message of "Thu, 10 Dec 2026 12:55:41 -0700")
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
	<875wx24tc9.fsf@bootlin.com>
	<CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
	<878q1x1lfe.fsf@bootlin.com>
	<CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
	<87o6atz7it.fsf@bootlin.com>
	<CADvTj4q0-eAqYE+DfGgmcX1iGwhHfwejv7kUHE7oCQuNS6WpTg@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:17:16 +0100
Message-ID: <87wlp8dumb.fsf@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3


>> >> >> Prerequisites are not relevant. The onenand patch set should be
>> >> >> independent. Please base all your series on nand/next or mtd/next, not
>> >> >> on your other series. Otherwise when I apply them it creates an absolute
>> >> >> mess and a lot of conflicts. Order and pace the submissions if needed.
>> >> >
>> >> > I based these two OneNAND patches directly on 4e5457fcbc14, which was
>> >> > the tip of mtd/next when I posted them. Neither patch depends on the
>> >> > mtdchar series or any other series.
>> >> >
>> >> > I rechecked both patches from lore. They apply cleanly, in order, to
>> >> > nand/next at 91d67e9cb907 and to mtd/next at 921ae7b784ed, with no
>> >> > other patches needed first.
>> >>
>> >> I don't know, they pulled many of you other patches. The dependencies
>> >> need fixing. You can maybe retry since I updated the tip. You probably
>> >> don't need deps at all in this case actually.
>> >
>> > I'm confused, none of the metadata specifies any prerequisites in
>> > this series at all. I double checked this applies, the metadata format
>> > is slightly different here since I'm using a pre-release b4 but none
>> > of what is specified here is a dependency and should work fine in
>> > older b4 versions.
>> >
>> > When specifying a dependency in b4 you would see tags like these:
>> > prerequisite-change-id
>> > prerequisite-message-id
>> > prerequisite-patch-id
>>
>> I use 0.14.3. No idea why it pulled those other patches.
>
> I reproduced this with b4 0.14.3 using the OneNAND cover letter's
> message ID. It's a b4 bug that was fixed in 0.15.0 [0].
>
> When b4 shazam looks for a newer revision, it finds my mtdchar v4
> cover letter [1], which lists OneNAND in a prerequisite-change-id
> trailer. b4 0.14.3 mistakes that for mtdchar's own change-id and
> treats mtdchar v4 as a newer revision of OneNAND. It then applies 16
> patches: five DiskOnChip G3, two OneNAND, and nine mtdchar. The
> OneNAND series itself has no prerequisites.
>
> I checked the same message ID with b4 0.15.0 and current master.
> Plain b4 shazam applied just the two OneNAND patches on both.
>
> On 0.14.3, I verified that pinning v1 also applies just those two:
>
>   b4 shazam -v1 20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com
>
> Alternatively, b4 am skips the newer-revision lookup by default:
>
>   b4 am -o - 20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com
> | git am
>
> [0] https://git.kernel.org/pub/scm/utils/b4/b4.git/commit/?id=8a652aeaaa90be4c26d7c2fb5cf899840c737ebd
> [1] https://lore.kernel.org/r/20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com/

Applied manually.
