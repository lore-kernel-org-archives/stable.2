Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420008;
	b=kJ7KOD+RrLM1ZFEydGBfM89kmNwPF39mkhOpequk/HRcaBbfaAzxh2dA6DCm97gqiipQ
	 bo+zeKJTm2otlJHF/P212/Xv263xU5eFVu6SbUKPO0UkykkOvZcu6Kuzh+pVdd9g0Qxja
	 t1HjjFF7odBx67/SLQ05zAPLOL/YNtfKiLT9bFxF+iN3vn8kkQPdwjF9YRc+Oab8TQ44p
	 SbDzpHlU+2P4lmrsjDTX3jPorOsKQeFuz2Ez+LHNr61otZvwb/I/c49ivJ9ADC8ud8+je
	 QvxwW9daOv57v/hcVzYxeeDXbRjedaJ7PEJ4KYxpYTwny/kmZVjbd7hcyV/DZEv/V4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420008;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=WXi24WzL4V6PpHEGe2Ff3EONxkQ5o7qmUcOtMlzezrs=;
	b=vq+afC0JWhClMP/+PlDvlS8CBVUM4a5EsMvdPTh+dgPC18hgh9pqXL+9qGxuDpyGmSYM
	 t4Vf/lbtyAlgVTItt2KJ3/war+MPhylRHjzW9LWcCh6T8vTTdScnr4dFlfbo6Aqn/v/qy
	 QGFHnnYqEgyZXROA9IFl5SDBi6vXBpiO/EYNSGZ/f0Hx0YtBJb4deXsahp2AWFOBDohJV
	 J3kXwW+54pTtsHnyVD6lvJixnoB9m25t+rKIW9CbctbYjr36gkHvMdt9DVLmCe1e5ORrI
	 L5yFbKWunRoh5BaAyVgavqv8LPggsil8607Ff4R0Nvuiewa1pSgiBA9iZmro9UGoZMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tAMeNKyl;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A54606A333
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A54606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tAMeNKyl
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 647141A1938;
	Fri,  4 Dec 2026 21:33:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 39DAF603C4;
	Fri,  4 Dec 2026 21:33:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 513F211EA1940;
	Fri, 04 Dec 2026 22:33:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420001; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WXi24WzL4V6PpHEGe2Ff3EONxkQ5o7qmUcOtMlzezrs=;
	b=tAMeNKylTZqc3qB5FMqOL4ReN8tadUeK9ikqOT6JpckEfeh9OM8H4F5IktwF/wHyobJ0nv
	4tU2z/xmvMbWPF42hgXqXhDaL9k1ysf54zV4uncaB0R8o0a1jiUtuZQzGPboth9kwZuMwn
	Ojumc1NEmQitiOHSkDnb5+NXgM/zfNKQvt4TxItKs62JSkTEERI8Ew8j1uGIAaiNk4ZWHc
	3rU032pVxXc32fLaTO9vPxk8iYyQFOFZ81p8okKDaMCHJ2bhlJ3p8pwQAlXmqtgnHs09ZL
	6DJ1HvJfjK6LSOL/TcACUFTr7FOHUoH5cIJL++++BRXUtpCPrmiy7fTSI495Wg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261108-submit-macronix-otp-errors-v1-v1-1-8f64a2ad5a10@gmail.com>
References: <20261108-submit-macronix-otp-errors-v1-v1-1-8f64a2ad5a10@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: macronix: preserve OTP operation errors
Message-Id: <179641999999.1379194.902507985222096265.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:19 +0100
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

On Sun, 08 Nov 2026 15:33:04 -0700, James Hilliard wrote:
> The OTP read/write helper replaces the result of enabling OTP mode or
> transferring data with the result of disabling OTP mode. Successful cleanup
> therefore hides an earlier failure. The read wrapper can report an empty
> transfer instead of the error, while the write wrapper converts it to
> -ENOSPC because no bytes were reported.
> 
> Keep the operation result and the cleanup result separately. Return the
> original error when an operation fails, or the cleanup error when the
> operation succeeded. Still attempt to disable OTP mode after an enable
> failure, since the failed command may already have changed the device.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: macronix: preserve OTP operation errors
      commit: f378f2a1d8dac35b9f33aa2507d4875d4364dd6a

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

