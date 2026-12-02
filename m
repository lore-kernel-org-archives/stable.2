Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200320;
	b=kYBwKr87p26H+june5+4WRWyEZF1KRqz+s/EkvawlV/lje4HKCRs2CmV61L3wC9hwhdB
	 eGM9otar50lvftHmU7ZYD4f/fnWqj09hE0fwZ8E9HiyRc0KY8r3fiaqlnvgmJJm2DCsIE
	 aioq22kZt5I7V2GqsiuI8n7J2V1yANXlhn6T+kF7dG6cNsxXlMKI7ZXcdxuYr/8wY02uD
	 5IDtmCr+/68+YIaoDjCb23e/+BbFmIqBpNVa/e0/f3ZH77os0fZ2kq6ALVKK8o23tJT1c
	 BdZwse8eJZVJW1rdWxmFKPJnGRQ617/3xtIDzSp351Kb4a19fHiW8Dav0qoEjZzSATg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200320;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=XAS5g8j4ZqkaKQy+XdiVxpH8hPQSBBPMFemKi/jRjFk=;
	b=Tnx2mwYoZhDdFokJZlqenQuSUZLu1k8L0wy6lp6fx352afyK47gJNpuqYGL3zj8m4xf2
	 0VFd3sApFpTMa2kZBYcPC608RCYMbL5T0vD9xPefALX/OLtmT7t530lSXDoXnIuVgVY/+
	 Us7fXxo5NzPTwJ9idqNS8KNeAMks7Ux2e8NBSa/vop8WRIsLTHMmGjkHhSVLP/gec2oD8
	 SsfyGigSEcybrr8dCDoV9Ge+Ltymj79eJZUVC7T8L568+W03wTRbLyabg3NX6/sr97nBx
	 MwtvtseHDjVP+5/48NKGB3rtF4Hajlo44v1IHmzuHrZCsl/zk5eobQt+DH/MEMVRDfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gT7ReSZ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 737FC606A31A;
	Wed,  2 Dec 2026 08:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gT7ReSZ9
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 898131F000C1;
	Wed,  2 Dec 2026 08:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200320;
	bh=XAS5g8j4ZqkaKQy+XdiVxpH8hPQSBBPMFemKi/jRjFk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gT7ReSZ9AhfPWaTO/Mgon7cc4yu4YVRxuWacp/tot270sxftHFi4lx/cZNDuh0tq4
	 YFlQ4TkxAOfCFL44x7gKeVJZUS0nJTIX9ycSyGdIueK2ZMUWnK0PpcLA6H+havnoST
	 dw8X797wGdiKevOlMTiv+rwMbwAmkEFNuLW8no/jE3yH/xanfxWTOpAJthwt6FLtVE
	 ZRfQT7WikhdFP52P9xYfg7ndHmxmW8x7xud2u5wKdvVNVBzkrdTiqMx8H5ZXxYjhV5
	 WYBdpQhE96lNvDSqspNDbo+i0cL2vX+D9xMVgV+Uks+tefQYEqSJWSx3LvKQ/PFTk0
	 wzTQP4uNTQPBg==
Date: Wed, 2 Dec 2026 09:31:51 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Lin Tzu Yang <rongh7426@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: virtuser: fix one-byte overflow in lookup entry
 key show
Message-ID: <5xeemdsqdvgung2nkjnhdciumwgxcgacoczshlvfou7sd56avm@inwosodccfml>
References: <20261201024151.872725-1-rongh7426@gmail.com>
 <CAD++jLnVDDdvEYbV_Uh3RJ33VZzZrik35viTA42+in93b3NAxw@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLnVDDdvEYbV_Uh3RJ33VZzZrik35viTA42+in93b3NAxw@mail.gmail.com>

On Tue, Dec 01, 2026 at 10:14:51PM +0100, Linus Walleij wrote:
> Hi Lin Tzu,
> 
> On Tue, Dec 1, 2026 at 3:42 AM Lin Tzu Yang <rongh7426@gmail.com> wrote:
> 
> > The key attribute of a lookup entry is a configfs simple attribute, so
> > its store callback accepts up to 4095 bytes and keeps them in
> > entry->key. The show callback then prints it with
> >
> >         sprintf(page, "%s\n", entry->key ?: "");
> >
> > With a 4095-byte key this writes 4095 characters, the newline and the
> > terminating NUL, 4097 bytes in total, into the 4096-byte page buffer.
> > KASAN reports it as a slab-out-of-bounds write in vsnprintf() when the
> > attribute is read back.
> >
> > Use sysfs_emit(), which is bounded by PAGE_SIZE. A key of that length
> > is truncated in the output instead of overflowing the buffer.
> >
> > Tested in an arm64 QEMU/KVM guest with KASAN: before this change,
> > writing a 4095-byte key and reading it back triggers the KASAN report;
> > with it, the read returns 4095 bytes and there is no report. Normal
> > keys and the other entry attributes read back unchanged.
> >
> > Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the GPIO API")
> > Cc: stable@vger.kernel.org
> 
> Oh come on, a small bug in testing code does not need to
> go into stable!
>

FWIW it would probably been picked up by Sasha's automated system
anyway, at least this is my experience with anything containing Fixes:.

Bart
