Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224510;
	b=MkgT4rEKcSGcFrxIAnb41jrRJYBCpOyu4OFtXmMD7QFHGMY/A31JN19ddExNQcrjM2W5
	 Pek4vQHeYGesqUhBm/fBJZKJ4vQ4Ah+epWMHJu+pdvocVHs6lOOrjlaEAOdAKRV+f7Kt6
	 oj9/wwNr1A3x/z8xXJYdJagyICFP/gPzUr+vhL0ouvFCKRoC5c59Ru+qMMQnARc4iOr8b
	 l6tHLfw1fsjFZRI2qxd4QGRZeWEvtRRsfGpIBIoK2USKttnr0488Wco5oEpvsNXVOvTaS
	 NcevCDerMy3U7BhYGbMc3Qt054ej3saKyZ5kZuUxz34oaMkZDJ7Ag4Vk2HAQm5dM53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224510;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j3fjOSHIPQPFu9LaD/0oldJ7PayH6hOKcEXU11zYlxA=;
	b=gbveG0S2D3rNax5Sn7iqZRPvjbHK2w4eELdqfxq8B07JGgGwz8WO1S8AaLmDmY3SC7z7
	 ObFd5PetFEq3K4NtWrupoTWWe16KOSK6vG7Yp0v8Qre5grnQBf2Gxn31eUJ02qGBlKmPi
	 tYi8L9LbE1yRPk5VjMKhAZqy6uREcpx+sM7yUQGSWdoF2x5Tu5DfLN8lAXl0B6bwAjhmI
	 lnE2iWklVWDrns/68A8Z8gug77c/Gmkl4U9N7C4MTw4uN2C7xzArxI+Y2mESoe9AKrsRB
	 4Hv9Grnx0Cogk0g0ksyjYSYlpp7jKfIXus61QVejbHSaZ1i5LPVy10qn7To3rBnhEPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJDJnPdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B36606A323;
	Wed,  2 Dec 2026 15:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJDJnPdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0D5F1F0089A;
	Wed,  2 Dec 2026 15:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224509;
	bh=j3fjOSHIPQPFu9LaD/0oldJ7PayH6hOKcEXU11zYlxA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DJDJnPdWU5B35pMmzgxJZhWcF4pLUoeiAbRLWzh9PN10+2ZPm3kRkPBWQ2BarXDKX
	 KR6Vk3+ZMUQuvTF7gOOYJObNazWyc21Ul+AaTfn3P6GHvHVK6IRGXDuu5Rb2qEbdwi
	 F0MKJTSKkGIsO8chGgyb8piAm+x61iIKrPeGhKKZTXO/W/0va+qd4YO7MF00qdfnEz
	 xP08GwOLrEKWQJFyBhnZEBd/+iGrCd4oA/0PlufeJZoP08O/JJo4d1Rw8GgfHYJlcX
	 L8P0WENuXZf/yoaB3hr+XrjoRMf0hOAWVrGq8uCoeOnD07I0nvLtznns8EoGHHPJQO
	 SyxViahli111Q==
Date: Wed, 2 Dec 2026 16:15:06 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Thomas Richard <thomas.richard@bootlin.com>
Cc: Lee Jones <lee@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Werner Gartner <Werner.Gartner@congatec.com>, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
	stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	Markus Haberlander <markus.haberlander@rosenberger.com>
Subject: Re: [PATCH v8 00/11] Congatec Board Controller: Add storage devices
 support
Message-ID: <axA1iEruty8uQSYr@zenone.zhora.eu>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
 <axApzd_cVguO1VWn@zenone.zhora.eu>
 <a153e246-df84-43bf-b079-b9b28df77636@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a153e246-df84-43bf-b079-b9b28df77636@bootlin.com>

On Wed, Dec 02, 2026 at 03:29:42PM +0100, Thomas Richard wrote:
> On 12/2/26 3:25 PM, Andi Shyti wrote:
> > Hi Thomas,
> > 
> >> Lee Jones (1):
> >>       i2c: cgbc: Propagate hardware errors when polling read status
> >>
> >> Markus Haberlander (1):
> >>       i2c: cgbc: Fetch the status of a write transfer
> >>
> >> Thomas Richard (congatec GmbH) (9):
> >>       mfd: cgbc: Fix use of negative error code as valid session handle
> >>       i2c: cgbc: Use real I2C bus names
> >>       mfd: cgbc: Add I2C platform data
> >>       i2c: cgbc: Use plateform data to get bus ID and adapter name
> >>       mfd: cgbc: Use PLATFORM_DEVID_AUTO for child device registration
> >>       i2c: cgbc: Add support for fixed frequency buses
> >>       mfd: cgbc: Add virtual I2C bus support
> >>       mfd: cgbc: Add virtual storage devices on the virtual I2C bus
> >>       i2c: cgbc: Register known I2C devices on the bus
> > 
> > How are we going to merge this series?
> > 
> > While we agree, can I take patch 2 and 11 through fixes? They
> > look to me independent from the rest.
> 11 is independent. But patch 5 depends on 2.
> The read_poll_timeout which is modified in patch 2 is also modified in
> patch 5.

If I take patch 2 now it would be merged in -rc6, so that you, or
whoever will take the patch, will just need to rebase on top of
mainline.

Let me know what's your preference.

Andi
