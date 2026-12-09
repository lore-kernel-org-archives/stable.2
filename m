Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813827;
	b=KcaxgHEbacDIWIOA7lnnExmDf0jiAk6mgnXH6kkiRCAsEaGKK5oRqUp5P0SNZquCdan8
	 FHH6C1PfU/Mpg0pRU2VZuSxejNNRmjf6HJweK8B+15o1LZSXBVCfEUbsT2tovb2OcVd+X
	 w1kSXMK6j2cnlxtA5W8dk7pYfGBJPosfuJhK0ydWq1Nt6VF82BY83cTWtkZsMusM2H/Y8
	 TlCI7pMT4qOBl0Y7kSCayYCoTnszYV4zcz7XjisHIcDevDQ3TW84MfFKRnWlhYHXuRmzr
	 8c4/pTDTpoUKoO72/bW2/vd+0GV1Tp/nx57AWb4FzdKohiDMH0/P+56YlWwHNfxPhWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813827;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=EkJ2DOv4BIXw7c3z3c1wh1dEeR7G89qPdT8CS4R5hyc=;
	b=3XMoY1MQ9PEK4zqpXZ+uEp3cvBUegy08dLbZLXEplvcz+EeQ2S4d9vDHjI5LrLA9Kb0i
	 EgnZ2hXewHUBDHkBOh0k2PWZmHQJKtrlAfUMwI3z5Ix2fqfp5pFhF37Ysb5EmWJkPHX70
	 E2fuhOTYbxSemR0OJ4LXChLy6RwipPtQUk5ozGW8hHQglgAmluM8ryOjzas3uI51h5nST
	 KGwC4IDdG0w0KsvECWc9ZOm8ljRAX6LYgBbImRn3WnVmrcQt4FJx49r9zRUYSqQ8dZ+OU
	 gxw5ERna/kdFJSNo+wJBt5TtQNY93/ghWB3xKoQupHZ1OQBJ9Vn/3UMl+KdkurWJx+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uBJztx94;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39252606A330;
	Wed,  9 Dec 2026 10:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39252606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uBJztx94
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CADBE4E4192C;
	Wed,  9 Dec 2026 10:57:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9E7A5601DE;
	Wed,  9 Dec 2026 10:57:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5AB7511ED0A32;
	Wed, 09 Dec 2026 11:57:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813824; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=EkJ2DOv4BIXw7c3z3c1wh1dEeR7G89qPdT8CS4R5hyc=;
	b=uBJztx94oR3u34bEoIjSs5okgEyt7po1ccmeScUD443vBa6sWJaBOf12LHUduYRCRMLLWU
	shma3jPbweK84xH8i3LUKuj2YU7dztV3mw0iulqp8rD2P7MRCVQo5fOK36HEl6ehY27pLN
	dVMKA3UKowTQFM8D+TpODx/kUThG1R/jDvC2HGzI2z9Dj3Ng6uAbOyGDqDeJBiMXn+0BHn
	6fu7dPKPN4TJmbWPN/Dm5QgJeC4CP66cr2DJwksSpLGA0syWpQfnYJ30ozlSQcdFi6ScB6
	yOXybU/kZWEM9mqDw+pVO0gbp1PabfFhlINhGzJVxmHcWDw9OP6E1hCzpNPFpA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Kyle Roeschley <kyle.roeschley@ni.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
References: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
Subject: Re: [PATCH v4 0/2] mtd: rawnand: serialize OTP and BBT recovery
 operations
Message-Id: <179681382218.2410270.3990057382876710896.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:57:02 +0100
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

On Fri, 04 Dec 2026 15:28:00 -0700, James Hilliard wrote:
> Macronix OTP reads and writes switch the chip into a special mode.
> Another NAND operation can reach the chip before it leaves that mode.
> Run OTP callbacks under the same chip and controller locks as normal
> I/O, including the wait for a suspended chip to resume.
> 
> Bad-block table recovery also issues NAND commands outside the normal
> read/write wrappers. Take the same locks when writing a bad-block marker
> after a table write or erase fails.
> 
> [...]

Applied to nand/next, thanks!

[1/2] mtd: rawnand: serialize OTP operations in the core
      commit: ed66525b3be850b309c959843c0d32db31c24597
[2/2] mtd: rawnand: serialize bad-block marker writes during BBT recovery
      commit: 4d96721597b22260436cbc8f7f15df4601d478c8

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

