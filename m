Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506733;
	b=WG17QpBn1GfXBYVIxYhAhbqJt+OrMgOevamP3IJCDcixhF40qteMnXLlpQXYmAFi1smo
	 5+A49v7G0FU20PJR9t75CQU2goQ9P+vnXAzqGLJQWGqJez7n1nj6BLpp0RJ3zIvQPzy8X
	 P1CnGJ9nEy2NpU/JJHeDQm+KZw6zJyMStYClPY+4lv+uBHKNdNeM+Xw2xfo0wCN33wocw
	 DFKB/AmEnA1m6kZoJmDkp2oMdCs7Ejm8uwhzQgg5leBtbKA4cekrAktH72qLcVSrQF3M6
	 Zoomp3aKv2hdWDp1hqyT8m3YIFU1WV69+vjiP778DrIzr41dJOrq4X2s7ZE3D8zgLBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506733;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=t+4u95ER84/IYjNA8cElbAPZfibFZG2cpOrwp+uG0sE=;
	b=lTqB46JK23FdY41Vkha5kTmFp0pzWOury+aoXUxKOcHGIAz0/ISK5anZI0b1z1XHT9Zs
	 J9zLMvsET4NNAhWsRkSdMcR1AljqoQl0dQ/O2ImhqSvra9odwmrn5FkCoO2fI1aWUAlda
	 St91k36O0a2+9Kd9EiSeIWnSMyZJ8aX6+aqKCA34Rylm99E2EPIolfB7fumajzI8PuTuF
	 KSyGozK2n36nS3nu4syncHZdiWG9JOGSRwAtyl3y1eKGSBZGg5qvfc32IHO7b+U39y9BG
	 ppBQN6Mo4uHu01ifffr39gQKAl2HvItkrU/LlyVjD7a2NaRjzJE3vNzglj2ZRnrDLRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ms7jomm5;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F55606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F55606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ms7jomm5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EFE431A1AF6;
	Thu, 17 Dec 2026 11:25:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BB2AF604ED;
	Thu, 17 Dec 2026 11:25:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2D6FD103C1DBC;
	Thu, 17 Dec 2026 12:25:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506726; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=t+4u95ER84/IYjNA8cElbAPZfibFZG2cpOrwp+uG0sE=;
	b=ms7jomm58YL7b9DkhkP1PkKiwQXgF1jzAuTMc9Vaj3S4et+oY5VHdf8D0Q435Rt83rij80
	KwWb1MuAvvUHex+3OHghZ58ri6eijEeEXhxFAZpaBfkhqobzqPnvHaEeaJaPt55e5G2G0W
	ZvKjQNrWmN9nx37bSCvJHSHg80Qe1gH109lg2c3gy2X9AwcRtHTzNOIt96fpm/YJFMNLe9
	uvxOvpIKoueLWa5aYdMz+h1OnTCoReBATV1tecjsBw8p1NPdi5QK+meECyTmHTCZzxnbnA
	K58ltjYK0zJtb3rJ67YJ5dtnPOsPylgPZ6P6SjgffEr7Aj24OSYghhmIrzsZ8w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-c783ab628c0d@gmail.com>
References: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-c783ab628c0d@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: match the full ID of the Toshiba
 TC58NVG1S3H
Message-Id: <179750672399.120437.7478731562428941854.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:23 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 09 Dec 2026 13:39:05 -0700, James Hilliard wrote:
> Older Toshiba 2 Gbit SLC NAND chips return the same first five ID bytes
> as the TC58NVG1S3H, and are therefore identified as one. The 43 nm chip
> on the Seagate GoFlex Home, which returns 98 da 90 15 76 14 03 00, is
> then set up with a 128-byte OOB and an 8-bit ECC requirement instead of
> the 64-byte OOB and 1-bit requirement the Toshiba extended-ID decoder
> derives for it. Data written with the previous layout can then fail to
> read back.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: match the full ID of the Toshiba TC58NVG1S3H
      commit: 66eb84b3c4722060ea9f2ceeab568ce3c199a848

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

