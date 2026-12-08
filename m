Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768534;
	b=wrD7dcSE+lLSpZJka/P89diCRp8uEhHxqYx89Fg4WoUDerr02VWw0RkZJ9r8V5Wp0mPt
	 cq0/DgvkTLdsbieI6AuwDJqssRtxzhSjdCKo1wB+P6LTxy6u/TBrR8cE8aqy2kIUSYxf5
	 ioBEh/9777kuTwIJSp05sOrOOWNA3FYyJGCdRad1X3/m7ebVwAswx/cDwhcoMZl/3TQe0
	 bvXh3Qwprwtm++Slo4nTUrNLcV/AVbXvSEIGMnc5iRUM2nUU2IUZk5jHwLVJYUs9UeNx2
	 IMtXvg6VOqPV3OxRzORpHbx4OC4ctEN1X+BvHplF5evw4PYAYuTFXVJHmECNgYDuyow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768534;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=/YfU3AEWPktvLvbPnUqXvh2UHzdjFA+CLJA5vCKAvbE=;
	b=NaxtUczv+JN2NzidbVjytvR7iDNP/ElVgTIP528ndcfTKxCj9onItNQdJdSRZOnbSCnp
	 0XBPesZKe5xdQ3Dv78SFXOLbuzj/LRBQzWcduWOed+aMkA0ZWHGqqPUotTku5ax1wwV3C
	 mAbpNXr9t7RWqyAjfXyPTSd86y1a0/XBbkDqDDXFoiKjT55S1AQ536Clydsc3onzSfbgX
	 X7PuS7Hlq89ZkOao0Qi7sI5SQzLvzw9nUppjLL6vJ6IVuEU3MUmbGgpFQiuXlB+KM41TB
	 U4WT8pGYXuY61N1yMcZhYP9+tyH1pACnEeF6g0sShF85gLfSEKICNbhhc5+RoBSGWJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wRx24c6R;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0B4606A31D;
	Tue,  8 Dec 2026 22:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wRx24c6R
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 30A2A1A1924;
	Tue,  8 Dec 2026 22:22:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E0C8F60259;
	Tue,  8 Dec 2026 22:22:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D15D311ED017E;
	Tue, 08 Dec 2026 23:22:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796768527; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=/YfU3AEWPktvLvbPnUqXvh2UHzdjFA+CLJA5vCKAvbE=;
	b=wRx24c6RCPQbwGc4ez6GyzzDCjnKBls56JTw4AvcoLQetFQkp+CMHJ/BAx8HvIGcZn0Fmm
	G7xDDf5MjoJRwGoO7ZPg6D9Eqv8nCaZwOR19fZpKI4CkyyeEWr+TnXfiJZzaVoAV5gM82y
	/pcbTdtXIeoyDuYKL5QhkoU2HuV6WJvSSkpzEREFxNuUvT66hTyiUHYmhnphu2PUX4x9WM
	Ova+f9BwJuJEx1XXTFmHQ7aZ+ZynvgV11uP8IL+Mx+kR5sjfoL2UDZ+PDnqraYHPHZbbJH
	abNKiJLKDAu+R0lYX5VAhHYnhuc7jpIfrNkchG+DeIt9j97Y3aFBcbUT8FjUMg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  =?utf-8?B?TWljaGHFgiBLxJlwaWXFhA==?=
 <kernel@kempniu.pl>,  Thomas Gleixner
 <tglx@cruncher.tec.linutronix.de>,  Robert Jarzmik
 <robert.jarzmik@free.fr>,  Kyungmin Park <kyungmin.park@samsung.com>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH v4 6/9] mtdchar: keep MEMWRITE data and OOB on their
 backing pages
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-6-5b23c7487d38@gmail.com>
	(James Hilliard's message of "Sun, 06 Dec 2026 02:58:51 -0700")
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
	<20261206-submit-mtdchar-page-chunking-v1-v4-6-5b23c7487d38@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 23:22:02 +0100
Message-ID: <87tskn5s6t.fsf@bootlin.com>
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

On 06/12/2026 at 02:58:51 -07, James Hilliard <james.hilliard1@gmail.com> wrote:

> A combined MEMWRITE can report success after programming only the spare
> bytes that fit alongside the data. An OOB-only request can also repeat
> pages because the flash offset advances only by main-data bytes.
>
> Bound each write by the current backing member and use its page column
> even after the last spare byte. With an unaligned concat boundary, using
> the virtual column for a data-only continuation can turn a valid NAND
> subpage write into a misaligned one after the prefix was programmed.

Maybe this should be prevented instead?
