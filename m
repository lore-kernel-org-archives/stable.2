Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813395;
	b=5tSur2fcxpMgMvG6OB6Qd4H3QazvQfcwtz9mp0tH4/JmGgzACvNuHUOg+35Q3Z27vWlj
	 SZvNB9k7oCJ0rVDMgOXzz4h67YX0oPJ66tgmi3b6ddA8fqCAgj2WEMxBSEuPI4wR4ya0+
	 /dE2l0Y9kRMhv5qAy+HrLVDiNzvsHgp5Vhko9Mn77ql/aF5qFceqFXxZhmsn596QqNRAR
	 on8DG0H77ZNdE8tsaW2fd2GgSucMPAjEmbpl3LaW5JH4NNdaIMuUhjSmw3CXNa2ED224f
	 cSdE2pMsfOIUccmdCHW1b0VBlD7o8IWFh2WOLlPC/TvhJ4aRanHwngFrbFzMhsy/M+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813395;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=L+25TNrw83AO3wQYuOhji5vGWjtuBx9/dIyu2myDh8Y=;
	b=ALVQ2RLOevuhk7S56H/jaJQXM0kJ7MACrVJeEl/yRIDOEDpqDbdQ56jsUJmlQiJ+i3f2
	 Rw+QxGDL6X3AcACkaM4iaOS9b4TuCRhf+1uea9D2QjYcSYHovqMBCSAV4w+cyCbxy4WT8
	 c8Nc26fGvpVcwz9WiCFjavzYZiEUckCKTEjbaNY3XjvJ5paRjaJ31Kq0EGhD3Kd0thzfD
	 UqAtHBNbiqhcOAjilBNUZAU2UUD8sTRVbib/a3yuCsPtbsi7YlqidUuENdMqhcObRiFU8
	 2/IoyLc9UR1fhZsuOSfCXyHQFZsi10vfOgzPcfjxQa/H7HRuU1v1IANJAB5r27zDx4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tvywrCr3;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35EAE606A31D;
	Wed,  9 Dec 2026 10:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35EAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tvywrCr3
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E20461A19E2;
	Wed,  9 Dec 2026 10:49:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B09E9601DE;
	Wed,  9 Dec 2026 10:49:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6DEFE11ED0930;
	Wed, 09 Dec 2026 11:49:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813392; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=L+25TNrw83AO3wQYuOhji5vGWjtuBx9/dIyu2myDh8Y=;
	b=tvywrCr3ZTOhOepVok2NrWv+zz+ZzpJJMMgOOtlxixUfDVIhgud0lcaq9ArcNs/SRM/4or
	VBOWk34YbCEq4CBPsgogZDZt3vu3l+8td1cDSDVUdG3rq6lFQsKtp+0ZXCyuJLAQLLL5Y6
	Ad/ErAXGqusunGSl7WqPvM26Q/CYlQoTVOrGDAcOiD57BMjVGOym8A0m8NZTghEmpwvH0T
	OdTVOoz1ry2nqGzEsWZOCUI2GN3swGey9h9WuMIw0ormFlUmYfD49nQnx7pQVnLX7y9pPC
	sCNa8LY3o4kSzP3Zh6MuBSt8Gq3thlec5LCEB8cQ9S6NvT25K//l16KMxuDSlA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
 shao.mingyin@zte.com.cn
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, linusw@kernel.org, 
 pengpeng@iscas.ac.cn, fthain@linux-m68k.org
In-Reply-To: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
Subject: Re: [PATCH 0/4] mtd: fix SSFDC probing and AFS/RedBoot partition
 parsing
Message-Id: <179681338729.2394714.4501832442389901547.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:47 +0100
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

On Mon, 07 Dec 2026 22:32:58 +0800, shao.mingyin@zte.com.cn wrote:
> This series fixes four independent issues in the MTD card-probing and
> partition-parsing code.  Each change is self-contained and can be
> applied in any order; there are no dependencies between the patches.
> 
> Patch 1 restores the bad-block check in the SSFDC CIS probe.  The
> negation was lost when the direct block_isbad callback was replaced by
> the mtd_block_isbad() wrapper, so the CIS was only read from blocks
> reported bad and a healthy card never attached.
> 
> [...]

Applied to mtd/next, thanks!

[1/4] mtd: ssfdc: fix inverted bad block check when probing the CIS
      commit: 26a1baa611d20b7f0d6e697ebcad9e42bd8ca111
[2/4] mtd: afs: reject unterminated v1 image names
      commit: 4ddb721a0837bb20922f484eb91d22cc8987c95e
[3/4] mtd: afs: don't count hidden SIB entries as partitions
      commit: 571ccf65369c56aed94e35d810afa6dae23c70fe
[4/4] mtd: parsers: redboot: avoid NULL dereference for an empty FIS table
      commit: a843ac3277bedd53d5e210e9e335f058ebb6d995

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

