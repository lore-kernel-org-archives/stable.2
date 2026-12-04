Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421006;
	b=0i0Gc5UiEIyHNFu1QNCor1jjol0c5ARj77qrYUBLUHVxnSFVT2bbnNTjLUIbRuOx1QRg
	 d3L6foACssVnnlyeBOrKsR7A4Z+MVob3RcHZ+i22QtsGsfqVfv/glZsbUrSnLNWeEYpk+
	 W2tx1vsY0uAuOwoRxwvDDedOEndC+He4XT6YUtsNwXhx9ginnSklPyW+HKn/6rU2arm8E
	 d1s96l5WjERKy5JtygrkY+pWyBXcAS9jS0OgJOMpcOaegtWbykvNUv+rfsMDDBaITHhho
	 hhu/WRCgGlfSsmMOXYJL5qC0Lovlww8dkyM1MLVd9ydSu1rQh1tQgdxY+dlyFhq6pVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421006;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=GPgSDrC8pSmV75FaGJqKmbpelnb2uQRNMiLy+IeNQS4=;
	b=Q5bRkuA5CzPxpGRlItGxb58ZcHkIJs2o7Oxw1pwTwUdKqS7lq5R6sUdGHYj5NqGspIph
	 bVDwDRyS44W9pTpIakvC/M6x2HKWJ+Mlyu9D548WuVR2EDh2MCSq5Ne1pfguDVr2YdoAj
	 O8REAKLHJM7DmLCBS9j4VJIxHyPmMTAfvWKqTrXifHMkK1aqz4kIOOVRBpWCMn1oACAbv
	 XqdlN/eMv0+z/ufoUcmV9mnL7Tur+TTcRJ9gdoTVfrimZbEnl/Ubc7yE6hERYh2eyioMy
	 UzUlC87TQC7nqmhcYBKYjCmOtJA5toiK9ZXvvHZQBqsTepA7WiVD3uMHq4/KZBdlMMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gclvJEff;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCE1606A322;
	Fri,  4 Dec 2026 21:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCE1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gclvJEff
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D5A8E4E418A2;
	Fri,  4 Dec 2026 21:50:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 97F59603C4;
	Fri,  4 Dec 2026 21:50:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4AB0411EA17C9;
	Fri, 04 Dec 2026 22:49:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420999; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GPgSDrC8pSmV75FaGJqKmbpelnb2uQRNMiLy+IeNQS4=;
	b=gclvJEff1tYBGI9+yl+mrsUrSSzO6RvwrfYIgGBwI2TJkcT0eggKmST2jZIgcvu9r2cZyD
	fYNyq55FLxaqrQnfHPca4vXTGOeYa3NtMZpN07F4rmnCeMBfZnYQOiSMe10719cXfNr4JV
	a6l43aV4mcnlkYZLoqBLbTu4ceB4sFyhSFeMe1W/3PvQnAssQX+NkyINFx5siUVJxM2BAj
	Q+TmWa+CRjZZvAcXh2c/fy/WkdFQ0X41qXQ1Z6iMxkAcQ13td4HoLyLWyJlE5b7cR+wjlN
	Es/mAddMe1V7eme6ygdtk2gZ/52bND1GLeawj8ao3TjSq7UF8Y0wuy7k4LJtgA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261108-submit-mtd-partition-node-reference-v1-v2-1-73e93921db68@gmail.com>
References: <20261108-submit-mtd-partition-node-reference-v1-v2-1-73e93921db68@gmail.com>
Subject: Re: [PATCH v2] mtd: retain the partition node reference across
 device registration
Message-Id: <179642099697.1389060.12234013744002786195.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:49:56 +0100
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

On Sun, 08 Nov 2026 15:48:16 -0700, James Hilliard wrote:
> mtd_check_of_node() obtains a child node reference while looking up a
> partition, stores the node in the MTD device, and drops the reference.
> add_mtd_device() only takes its own reference after the helper returns.
> A concurrent dynamic DT removal can release the node in that gap.
> 
> Return a referenced node from the lookup helper and transfer that reference
> to the MTD device. For an already supplied node, acquire the reference in
> the same helper. The existing registration unwind and device release paths
> remain responsible for putting it.
> 
> [...]

Applied to mtd/next, thanks!

[1/1] mtd: retain the partition node reference across device registration
      commit: 3b872ebc2939d5d30ef9296b1ca7c449f9b77bea

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

