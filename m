Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505386;
	b=FU/ZwpuvguEUR7ZlOdGjqkzSpf1ZV1FpTOulCYF4Job3M7xCuURm8gC9Y/3vxaq7K7M3
	 XXV+MH3un4w+j9FjDqJyA+JLVznELLI+Dp56ry5KSLgROCDDg27x0gXnawWL63kuHxG5G
	 AE0WYgDnDOyq1afoB4AfqVswFVRUiKaFyZcxT28OV1W2PejWxKmcslCsGa3d+Y1Bo3Gzn
	 zskW8ay+brJNgrpp3XyvgPZECqZOzYSiEBaDEkpyEJuM5C/JdGkSh8kDfqwn1VPnc6CXv
	 sKZxV4vi91b4zdwGRPrTb5Ks/UIcYBsONeGL+LluDmq1TvPVz33wIRH6J7os0msnN1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505386;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=PRQkHdJZuGIN9LnI1z3qiW9oYJ1MPpZd8Wv4xlvqdno=;
	b=Rdbb9GtuFwN47tlwme0CQ+txc37lNHB84kUa14eKbkHoIzyDvT0uRDfAX9AY8YWFgVtn
	 khGUP3BiOoYFJNgcEVLG/c9Fzz5z3qQSRZqngNq+DXoLkaBJc4uNVH9wGVJLXkKXhkk6F
	 Dv7paPBAH9Wwx6V+TvdNND4oKV6PyNKddbauJ0ciFqgUe36Gw2bxY9L8HTZphRcCLs7ne
	 AUNVJHRT++FTUZQVWJ2U/R56VITI13xq7lgsBRd6pnd5jnVZqnke6nTV52Et+oDsZh1Ns
	 rBGJb34fk4niQn7DvIde5XuArlVfoYyigm6vfjnRLwhofkBLK0aW7H2kiEhScwbGcew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pr2jZ9n9;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AE3606A339;
	Thu, 17 Dec 2026 11:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14AE3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pr2jZ9n9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 68F2E4E419FF;
	Thu, 17 Dec 2026 11:03:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3692B604ED;
	Thu, 17 Dec 2026 11:03:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E69D4103C1F89;
	Thu, 17 Dec 2026 12:03:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505383; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PRQkHdJZuGIN9LnI1z3qiW9oYJ1MPpZd8Wv4xlvqdno=;
	b=pr2jZ9n9XWza4uyGSy4zLwSrwoUYi8wIg3e46lMrYPrfeLDu5ygA/G5fpy+EA4fZev7o/8
	TAW1Vfiho/bR2/X1Oinln4dJtacy/XGXhA9Tytp03GPJNnJo6hj1kjxTVyIIAK1yZGZJPG
	6jzLHaCYBEcvjZtUkz1aBzymRmE2qa9WYHtrGe1Uka//HvUnZdGa7fgmKrO5VcGSsEkA56
	hEPtKxzzCe8u0iF2c86xp199i14XCfOfIC32Qb+Ke+W4COYlbE6tnmYpSbBQfXgrAqWsOP
	isHpmrZUKgaPLxcSj4RgeTejQwnZW5N1kxE3zeKPqGUiVqVF3JRIUZ3tQ7CDBg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
Subject: Re: [PATCH v7 0/5] mtd: keep data and OOB aligned across ioctl
 chunks
Message-Id: <179750538084.79228.16239084665986072141.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:03:00 +0100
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

On Wed, 09 Dec 2026 17:29:03 -0700, James Hilliard wrote:
> MEMREAD and MEMWRITE transfer the data and spare bytes of a request in
> chunks. This series fixes the places where the spare bytes can end up
> on the wrong pages, be returned twice or be rejected, in mtdchar and in
> concatenated devices.
> 
> Patches 1-2 make a concatenated device pass each member only the spare
> bytes of its own pages when a request continues on the next member, and
> keep the ECC statistics of every member it reads.
> 
> [...]

Applied to mtd/next, thanks!

[1/5] mtd: concat: pass each member only the spare bytes of its own pages
      commit: 829106a7a9585a16121e01d006a0a8236c534817
[2/5] mtd: concat: keep the ECC statistics of every member read
      commit: 6cfaefecf6ba2084afc35f7a27e0e3d513bd091a
[3/5] mtdchar: reject OOB requests that run past the end of the device
      commit: 79a6f4985fca7c16078226c218b968b7663cba54
[4/5] mtdchar: bound OOB reads to the data in intermediate chunks
      commit: 94368ec805123a0ed9901fea3ef5bac4dbf1aba0
[5/5] mtdchar: advance OOB-only requests past the pages they transfer
      commit: 5dfd4014b0cc214e9e2658526c5b691c3bbcdfe5

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

