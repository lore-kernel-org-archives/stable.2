Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510178;
	b=SKcOiiylF5fUR2+FgeolIJPMaK76b7GSoH2VJtLrQ64oeX1DKvQC292+56e5Jz9qmM5e
	 jsWl9voNvzMYw9Ee7RW/JWcgOCb2S5x/BMfwA8n/62IsCjlLJ0mhQzxrCdWI/qRPW3Xv3
	 JabNd3TT09dKdX/iSu+xV1cTeG5LVJPKf5ccQUbWHcKFC9aBpcGelL8XOUP/fZCjDpvWF
	 8LkiH0fV3grK9f1VXbGTD8skqgKhjM/uug81sw0q4nE2E53+wEGcg26MWcQtF3ZsSd0Y6
	 um1L/qp8m9Yu5APzrkyYOpRhKYfCvcOsh01MhrVhChjqccmPvgKbP9oGOB/ofcQpHug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510178;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=KduXJM8eLYUteTBzsaxTf/sqMCZk2r5PuFv9n8naSSY=;
	b=NeOfIPOly+LDmyTYEWDQ9w9A0JpdyM8vGwzRFajyCoHc5chfDcBpfFTnSt0PC0TbHrq4
	 0jlR8xPR5oeeduvABGfnIGmFYX1A+eHwvAr/ZbsVQAnvR3+D9gv85puONAZs7CgKmZ/Pn
	 h753uQPuhqolcbuZgAATNkN8XT0WdhXR3C9kA/OrG2vGj9LITMLQ7q+rW/CA9Vfrpm7z5
	 33ylhuNxP19JDMseSq+AR6CYpKvFICYgBDdLO943o7KmGDV6K3vVW2/2MMx80/rc20Vnm
	 SBZHOsLwbF1gRTwOA/Rhs/Eg9J1+4QPQVKQrnDds6M7Q+JDTv6/ViyheK2jUevIK4gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOhpTbKf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D8F606A31D;
	Thu, 17 Dec 2026 12:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOhpTbKf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCAB81F00936;
	Thu, 17 Dec 2026 12:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510177;
	bh=KduXJM8eLYUteTBzsaxTf/sqMCZk2r5PuFv9n8naSSY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TOhpTbKflxQImNJt/rmu77Y7om9KEHIFo+rxQUDVYoz6Xj7g3bN0aiNIOhVpeAzjN
	 owp+6w+ZW0e96hXaXVvo48tj03r4n9stNLudLBGDHKCJkatxFtCkZMxGyzmCpbPgsq
	 sv7bQrGq5sxz0Imw9MhXXtQPoQw3V196RGquF9GyUvjlRmRBSknDe39Us6dcXlMujO
	 U878st1ijJOE/J0Uye9YoM5RjdBc9nbO1qvCUO0d/pkyaUlCmL4raIq/hcEGkmjlTs
	 N6jXYQowc4Smkfx/rajDdatvlyKx3sRckgj4FSDVafBXa3JNtk2BUmmGfcvYvScfRz
	 f5M0qt82doenA==
Date: Thu, 17 Dec 2026 12:22:52 +0000
From: Lee Jones <lee@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>,
	Piotr Sroka <piotrs@cadence.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel test robot <lkp@intel.com>,
	Dan Carpenter <error27@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v5 0/5] mtd: rawnand: cadence/nuvoton: Misc fixes
Message-ID: <20261217122252.GX87716@kernel.org>
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
 <179750676730.120437.1951807613057850477.b4-ty@bootlin.com>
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
In-Reply-To: <179750676730.120437.1951807613057850477.b4-ty@bootlin.com>

On Thu, 17 Dec 2026, Miquel Raynal wrote:

> On Wed, 16 Dec 2026 10:58:25 +0100, Miquel Raynal wrote:
> > Small series fixing a report dating from September on the Cadence
> > controller.
> > 
> > 
> 
> Applied to nand/next, thanks!
> 
> [1/5] mtd: rawnand: cadence: Fix DMA device dereference when DMA is disabled
>       commit: 968644bc0520f724aab50d5b4a2acd394b7bf96e
> [2/5] mtd: rawnand: cadence: Only copy the delivered OOB bytes
>       commit: 7cdb978f3428be125f7c4e741a639c552979fa28
> [3/5] mtd: rawnand: cadence: Size the bounce buffer correctly
>       commit: 8c9e6137b84870fcc29a7f702a68d7385ec5c5b8
> [4/5] mtd: rawnand: cadence: Scan all chips before registering them
>       commit: 2a30ff479d028e26037459efcde28b236b662d6f
> [5/5] mtd: rawnand: nuvoton: Scan all chips before registering them
>       commit: bb971b043c8107ec2c31b1881616195ec520a01c
> 
> Patche(s) should be available on mtd/linux.git and will be
> part of the next PR (provided that no robot complains by then).

Thank you, Miquèl.  Much appreciated.

-- 
Lee Jones
