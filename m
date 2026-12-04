Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420002;
	b=yZW8y1A+OPKoZbW2beSra5xTDdBAazdTENxV4T+MsTH2fT3WXyLzzVKUjq2wm2PTaYMN
	 nRC+SJp/BXTOYoKp4zMkzHvdf6oEmjUGqNC6iwtHGSQJDMODVZ/Rjm018ezeGqmosRLFA
	 AKCR3pEjlEnaYbMRjxmuNT3ao1++94EsOpzydcgc/MBnJzVeYQkkPgFKbL+lul8FjDtOW
	 lIJ2s8Y/Ze+qGPjkOKus7Ti5QIve2qF4Bk/eXQv+y65B3SonOWnPI1YkW/uQm6ejGQywE
	 bKpESr5EdasoEWMnhNfMYH650juxlTarXkMk5mLBMVw4XONA3R7ESiDVGnX+wOBV6xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420002;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=5BGmWWOJV0s5kNJLASr3OY8SICcSoRV4IGun15CVc/Y=;
	b=AOumpXjJ5slsbww7mGXmbiq13u/GNdyhVgVyGSNsJlTAoiM1gVBjh426fbkBna9d/uSc
	 J4xUM5GHf9nW8+0P5K8DQtS+qfNnlues8JcZHXI5cJhDDwicVw/55MpHhp9kuQeCeO/MZ
	 hcT6tcqHRrEg+6kCZj3CeDhq4D8rwJ7qvYhdLBishvFwqaPGFlHHH4c5z57WxJIvfnJw/
	 RQhq1WMsKBTBZeEyO4lqjrhNOSxVYa9YBfF/1JC3vaIX6h9+EN/UAMGUUvsEgYA5Vm8HZ
	 jf+7UJna0tI+LVs85LeYoBb4EwGiy7yIkZPTSS2IAREwUT5FHHPBPiIbdKS5aHMfEbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="pfe1/fWd";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C910E606A332;
	Fri,  4 Dec 2026 21:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C910E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pfe1/fWd
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6351FC026DD;
	Fri,  4 Dec 2026 21:33:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 62EFC603C4;
	Fri,  4 Dec 2026 21:33:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6B86311EA1870;
	Fri, 04 Dec 2026 22:33:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796419995; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=5BGmWWOJV0s5kNJLASr3OY8SICcSoRV4IGun15CVc/Y=;
	b=pfe1/fWd/VGWfDsBPVI9V5EEodLEezh0FaCUfhzyEROBij7/CTt1rnktZ9y7lvyE9VYVxo
	wkUgyPltGEEi383icGxZtzI1CHkObI58ORB97u3uyZPgAE4qeFmgGNtEXf1L85RX5yVZUQ
	8oJgOxefwISCWcHEZRgoMLXn/sbjMH2ASe26gKxi7m9o5vGJBXY+cA7+7k0R2+NaIdQeAw
	B13Yb5Z4WeLKQ/o0+f0MKO7kUVQHdQiE8EqRr2+qvInoG/3Ikv9K/5ic/CGVIb41yvQMVK
	c5HFdPLfaHLohrasxxS50rEf1szMAbQMZYfZO+WMiYc8tgLFglM4oL2K98wJ0Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Maxim Levitsky <maximlevitsky@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261108-submit-r852-card-detect-lock-v1-v3-1-ea9e5411314d@gmail.com>
References: <20261108-submit-r852-card-detect-lock-v1-v3-1-ea9e5411314d@gmail.com>
Subject: Re: [PATCH v3] mtd: rawnand: r852: preserve card changes during
 detection work
Message-Id: <179641999430.1379194.1568772302673060508.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:14 +0100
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

On Sun, 08 Nov 2026 17:22:18 -0700, James Hilliard wrote:
> r852_update_card_detect() reads and writes the card interrupt enable
> register without holding irqlock. A card interrupt can mask detection
> interrupts and mark the card unstable between those accesses, only for
> the worker to overwrite the mask with its saved value.
> 
> The worker also calls this helper before and after registering or
> unregistering a card. An interrupt between these calls starts a new
> debounce interval, but the second call clears card_unstable and enables
> interrupts again before that interval has elapsed. The interrupt can
> also change card_detected between the worker's registration checks and
> its media-property update.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: r852: preserve card changes during detection work
      commit: 167c909d97d9cc740615a78154d72839e661fbd5

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

