Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506777;
	b=m8DQ/FKwP/e/aX1uyVGX+V8xJOba1vxCWrlu/7c4RUQ5ZhlrSMhkSHuN5OMF8H3MGYu4
	 hk2JrGiGN5b255aFMDmgC6Av8faW0pXP5E1JDJ14u4TzJjPSxUNLfANpOOZNlfHy2X67d
	 8fKHz4jRCWUNlv+BVd/+z8/FtTSLucjXCcTEVXw6N0fNrPu8EOLsf7TfF0NDHG6+vsoQ3
	 j6SndUJESzyITzDjPngsDG8eHdRPjRJHEO6QWUmOn5e7qqEtk1QvyNDNoTZT5d+XfHPnG
	 ESq8bIVritW0xnowTHCNCGYt250racncJGtNK6dt5aYvTnKSXIZBKYxAK6VQmFlv8tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506777;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=VN7dCgdNinzrGwBUJzQTG1qSz2t+n7cEmoeRTp38VMM=;
	b=QppFOTsNWUYHkLh0tYpRbcdkxhICTWiHu+rVyDw1kj+B02J44Bok2xhQDloFUG2xkxF4
	 nqoFw7p7JUNUB5BBrMjJ4oI24WN+jkp0GSSfdbxNTskm4ldI3c97yai7UofMnC62MR0us
	 u5NGGA7u6406OOp3vb/dGxYHGNaHQs2x8T4DMFTxnri6kDidCC6mzTPUMNLWykKSBeqr0
	 CkSLZLs1cPMA5ZxSn+ZdecN2k9EjMkTbzas05Ob9vkeZVqBykClZfS0Wx5BQESO8QkaKu
	 exrB0ZtS+dCt/N+tPQsNOpVgw5CkFgNSlZNzTZV5n73qxrEUfDO3hSRsn/yE/Lc2iLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bxympyra;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2235D60A2626
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2235D60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bxympyra
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D6DE04E419FF
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:26:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A372E604ED;
	Thu, 17 Dec 2026 11:26:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E850E103C0B34;
	Thu, 17 Dec 2026 12:26:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506774; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=VN7dCgdNinzrGwBUJzQTG1qSz2t+n7cEmoeRTp38VMM=;
	b=BxympyrawpgO9QzOavgVyiAjljyLV4Yoj5cYZRpSsn/KiZly9DUcVvlJNvqgfuKQwFzHMa
	Yb2SYNTqmL386DminvdW9VDoC2rO6hND2Mf8oRdtIaotAKCnuIsPY1u6fMydeuicx9OQhy
	OJxlCCwV6j6/P2xw3+/0tT9aDnwlYv8PR5poOzEQ1avvzMiojG4Eq05HRUlJp8M97BwsK4
	HWArg7YfrtsF4x688o29PXucgHdgSEqZuNJw3jZQNvMQb5v0GTMoi3NUnZ6pobPt6ipGlx
	aEHjaoMQ0SYUdeqsbvAeaJvmb45CCENo2IESJH2VLU5m2i3M8CCaB3PF3ip33g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
 shao.mingyin@zte.com.cn
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn>
References: <20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn>
Subject: Re: [PATCH 0/3] mtd: fix data corruption in pstore, mtdswap, and
 rawnand
Message-Id: <179750677183.120437.6214198827388922203.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:11 +0100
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

On Wed, 16 Dec 2026 18:31:42 +0800, shao.mingyin@zte.com.cn wrote:
> This series fixes three independent data-integrity issues in different
> MTD paths: pstore writeback on device removal, mtdswap discard handling,
> and the raw NAND software ECC read path.  The patches are self-contained
> and can be applied in any order; there are no dependencies between them.
> 
> Patch 1 fixes mtdpstore_flush_removed_do(), which writes each retained
> zone from the start of the cached eraseblock instead of its own offset,
> overwriting the records after the first zone and writing past the
> eraseblock for a partial tail zone.  It was tested on next-20261130
> (253f86660c1f); drivers/mtd/mtdpstore.c is unchanged in next-20261204.
> 
> [...]

Applied to nand/next, thanks!

[1/3] mtd: mtdpstore: preserve retained records when flushing removals
      (no commit info)
[2/3] mtd: mtdswap: account for the swap header page when discarding
      (no commit info)
[3/3] mtd: rawnand: propagate raw page read failures in nand_read_page_swecc()
      commit: d759c32ad7899fe66c9a371e78ed150ae3184f3a

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

