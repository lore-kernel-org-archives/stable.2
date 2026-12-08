Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738746;
	b=sb6Gcx0v/ec7pyVHsdLOlqTnGG2wQvje55Vrxtem701BWI8TljfSxNSDvXNU1rw4ZZlb
	 SUQZhYs+7NIWUnKV3uG3jm4VWJlfKaSOrIN54ODLEYAm7S8Bs7dBpTj1xJFFlMDDXkLvb
	 EAlNnE4lvXi2r3dVg7Q/9wC8AeE/dpTRlAmg6rc+9MLzaPA0s7Xl8PG+JwYME1CBHHU8m
	 IrX/XR/msa/H67s+gqj2eQ/NXcu9QdnBq4EWycOIIRUmGpDWOPSSYHGNJY8uQSAChz/cC
	 ju7pg8gag0lu+Syb8BW/iZzNybfY7jgD2jBupxeZE4bZ+Bc4fKqM7FN0DtNN546Xohw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738746;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kXqgeVc0Mn+DzOoFlRj42dA6CTqnPfAophhWVSmzRpE=;
	b=l7NKPv1YeF7bwTcI7fJMRFvKStuIF+//tGpeSP62+CfUP8YxY7ZtkdLyNVFXocMPjNf/
	 6t80AR1aRNJMEATKc0cAJP5HO+wMr9yft8MS/DmXbRfY0ux4p+mtmaRwv1IZWJcjl5fRN
	 +RBB/d/B3aXuffCjjMQzvAQzz2qLg2kj6wtwXRUzs766UU8excQH545LgZ3vStAE0y1yy
	 QqaS71ofdHXWRu3mATvW69oQkXSrj3j15cPZtE9JOAyBik8xRzNHeK7mG5q0Va4Okwvns
	 ZVzbZ9qn3OoUm8XQl9mSsw5UQZ+jjy2N9dObDceDlVUs6y/R/7OTn+FdxiR2NJY3NlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiOznXrC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E84606A690;
	Tue,  8 Dec 2026 14:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiOznXrC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59D3A1F0092B;
	Tue,  8 Dec 2026 14:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738746;
	bh=kXqgeVc0Mn+DzOoFlRj42dA6CTqnPfAophhWVSmzRpE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QiOznXrCjk87qLmMgBSj3fw6n8JnLkuM/zuC8oiPly/1REytJ3U3rkUyb4CItgW75
	 iqc/swMplMFvqEX0NHrY3LIV8XqtECxqI4C/Ang6yeYI15YCawSManzwGJd8REpICu
	 81YYn+d3moAz0P0/L8OMutku225KkQLjEBEynK5WAafddR/x+/oylD00f+lNRdeLaA
	 67hT7rXyIZQG25tSOcO59ApWvMRV6WL9P5VP2WpZ+2Rc6/Svzp8rP7UUhylWJoiAZ6
	 7rDUmw/my4LAplOMtMVu71EMn4L7FWCM3v0pfyFsrDVrwSoj4EQ4+7LE592kXJd2i0
	 S4S6cLTp96bAQ==
Date: Tue, 8 Dec 2026 14:05:41 +0000
From: Lee Jones <lee@kernel.org>
To: Paul Cercueil <paul@crapouillou.net>
Cc: Harvey Hunt <harveyhuntnexus@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register
 offset in jz4725b_correct()
Message-ID: <20261208140541.GV12361@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
 <20261207133948.3527519-2-lee@kernel.org>
 <b83e68eb65e18e29afa80fc69d964ecbd3dcdd35.camel@crapouillou.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b83e68eb65e18e29afa80fc69d964ecbd3dcdd35.camel@crapouillou.net>

On Tue, 08 Dec 2026, Paul Cercueil wrote:

> Hi Lee,
> 
> Le lundi 07 décembre 2026 à 13:38 +0000, Lee Jones a écrit :
> > Each 32-bit BCH_BHERRn register holds two 13-bit bitflip indices, so
> > the even-iteration branch in jz4725b_correct() reads one register per
> > two errors.  Using BCH_BHERR0 + (i * 4) advances by 8 bytes per
> > register
> > instead of 4, reading the wrong BCH_BHERRn and adjacent interrupt
> > registers for i >= 2 and corrupting NAND data.
> > 
> > Index the error register at BCH_BHERR0 + (i / 2) * 4.
> > 
> > Fixes: 3e6ac2ad90b3 ("mtd: rawnand: ingenic: Add support for the
> > JZ4725B")
> > Closes:
> > https://sashiko.dev/#/bug/linux-b26b7ca0-2e90-4e2c-8a1d-90642d1ffb85
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> 
> I just checked with the manual and that's a valid fix.
> 
> Reviewed-by: Paul Cercueil <paul@crapouillou.net>

Thank you for the effort, Paul.  Much appreciated.

-- 
Lee Jones
