Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505384;
	b=usmNZwNmE5MnkqRAXtgaFk3d6EPVMHxFi5G/z9Eb7fsHg4+vb6KWf/914uqTTbriwDSr
	 9JCQY54UZ7ExXyfCx0ayUJZI6YKZaolJ8BeM3PpYrrlMH3Ciqyu123KDzcLF3XtCY1eCV
	 gl3/7vVV22jD8g79wfoeMEu8jhEiL+AwIZPAo3i3Leo2gp49S3C2SjIjyuYcrMl0rOnA/
	 J8WYtGGUs9QsMmB+JapBSJT/iUU6aRKNIC8OgN6TXtZsMFWJ0DA7fVN+8V+ljF40M8vmx
	 ZGK/L4iZH/6ZV+JNya3JKcPY+E4nQdYFPEihvpqpRl0GQnQlnBdfsQkOq/1DE9ILsSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505384;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=OyJUH5HhVArshGRLuwdaq/N2X8OCk+8zo7Xo+yydmKU=;
	b=EpSPDkFgvWkHpVD3XfdeAoXKjRJrEMPNQuBUEMy+LkQC0XG39mlaM0/ae30TYY/6su0g
	 2XPt7jrWIO7Iz53wiFBZzlBJofMXpEfNXjlorem5IJDe8rkqu30eep68YYi7gwC7RuZ+S
	 FrFwUEFTdvMJYgUm9x+Mxx7NreipXaAlpWp+w7YkRpFP2OJ4xVA6uwgRNrnmO7bi6OTa4
	 3h8u9ib80oJBIMn1XLnTA5DkDhRpt+A3dI3ZxPvVeP7pJVEoZfUGc+iHAT+A8DlX82cX5
	 CfpzuVHox1CC7aqMxk1AK88xqbEuH2a9VDqgge3O0l9D2UbOAJJuC+YgNfn/99RhkAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gXhhvFtB;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C06606A329;
	Thu, 17 Dec 2026 11:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C06606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gXhhvFtB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id AE15F4E419FE;
	Thu, 17 Dec 2026 11:03:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7CE5D604ED;
	Thu, 17 Dec 2026 11:03:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 28901103C1D48;
	Thu, 17 Dec 2026 12:02:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505380; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=OyJUH5HhVArshGRLuwdaq/N2X8OCk+8zo7Xo+yydmKU=;
	b=gXhhvFtBYEYWJ7oRE1ntW5z1VF2SiUaMqKfUk6gbA8M2cWfaG0yJuC6dY1cMN4VtOYO0t/
	GkZLr/2Lvk6JC+dclCzpIOaOQLZ4JZPY0iDpz/ubMAvbx5XTOOJhWZCzoeXKOEX2YU9y2r
	a3NmKSyDKGGuvt/Q3C4S57Syv8ubz4KaAnehlmkArGTSZKgLOwO8BfHzAwGKuCL1Ylw5tS
	N4nARkkCH0G11By1FxEGSIQyj9EtW3wKCX4HTSnZyrBvlpCahfUXGUX088UNhExFWN+F1a
	p5JDvg2sOsSA786Q0pM6nV28cRK1yiyU7eDWVpBC7BKZpqXujmYOIuRMsYxNzg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Fang Xieyan <fangxy@xiaopeng.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261209134748.71300-1-fangxy@xiaopeng.com>
References: <20261209134748.71300-1-fangxy@xiaopeng.com>
Subject: Re: [PATCH v3] mtd: mtdpart: use parent_size consistently in the
 bounds check
Message-Id: <179750537679.79228.12427847698328608999.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:02:56 +0100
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

On Wed, 09 Dec 2026 21:47:48 +0800, Fang Xieyan wrote:
> allocate_partition() validates a partition against parent->size, but
> the surrounding checks and the truncation itself work on parent_size
> since commit 9e3307a16953: with SLC emulation, add_mtd_device()
> shrinks mtd->size while part.size keeps the original value.  This
> leftover condition mixes the two size domains, can fire for a
> sub-partition that fits, and its u64 addition can overflow.
> 
> [...]

Applied to mtd/next, thanks!

[1/1] mtd: mtdpart: use parent_size consistently in the bounds check
      commit: 6fdaea19efc2bdfdd5d3d50bb736855fa49fed76

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

