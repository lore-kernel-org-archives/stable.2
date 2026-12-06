Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534569;
	b=pT1wdlh8PTMLrVpa1FPxRESvXNEyR/RtKqOEwNx+oFB0aXKvi6S25zlEYpg8PNWgSk+4
	 363heHBOSw72OhnWsmjp8Tuxb0KVTvLw6w97Pum81Z0a+duYEGcNzqOSRFIVKddI/Pa2Z
	 UYKjMPaLHr4Ak0eXSmZnS9ZKmbwYJu8UCsjaqIg9rs0+CqMoSxaNre2EZVqq/tdqRkVFd
	 P0sFHAAEcWibjrEKF9EsLHY7bn7R53e7NV75RZKQMv2t9Hu61/COL8cCZGhylTCMrJfIv
	 efi5Hpz47tNkfhIqyYYG5lWT+Lc3elnEpJHmnurVGQT2z8CVvOnJnvm9t9G4ZDM4Xbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534569;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ACTgDBo+cME89JugHg+/pE8APLwqsowQtQVc5/xbD/c=;
	b=yl1/i1k0iRbeu3gAsJHwwZs/W1msdCixr1+Cugo0CB/5nejg7hGijDtabzRK4RV+YREs
	 QOxzfORzB1teeIjK8hc+XSoxmaYN7Np8MzOAngE1rQxj5S2hv6bqLh+hoOiDzfZbpMQqJ
	 zs8Vx1AFCMqUYFVQEKbd4SRq4udwP/aBssURPAbLz9PCEvJsZ1m6goKM5MmgWlJd6hXTl
	 bYMdxp8zIjyGfqS1gyM3CAXyHF2miVm78BgpBXoZ/S4sL1FcusyRDUionTZG24svhGdqI
	 3gfdPBjkP/Ed7Mh7IqpX6iJvabUhB5iOR9mb0TM3yXUx3rxioFBXF7J8XHdhcE/IUzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=VWo3YkkT;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8362E606A31F;
	Sun,  6 Dec 2026 05:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8362E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=VWo3YkkT
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 4DA4F40E00B8;
	Sun,  6 Dec 2026 05:22:40 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id KS0wmSd9yr45; Sun,  6 Dec 2026 05:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796534557; bh=ACTgDBo+cME89JugHg+/pE8APLwqsowQtQVc5/xbD/c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=VWo3YkkTPgv6KeFfMTPeaxdT4fUWmmxF6FefFFLX3joqygOK0mst/nAhFlsYPDKhS
	 ASgnTKKUhMoAj1ojo7tYUO1JTwSdCN8ulOc18MYkf+PbEMKBAAr6xCaj6pYQCCk3Y+
	 2DwnhZ71S7Gh12NP02BjDcmEukd8Fo8EjGGVLHt614pbtjNuFzp8iYbt60rAVgQq0K
	 cKdZKEV6rhJoy1GxlTNnFo4FNReKG3KOE1ngmeN5rv3ldPUhCo/GQPK1+3rWwkyOPW
	 AV36hHkVTpbmrgVvtIY4z70mrtkWmmwX1UTg0yFHYD30Oovk8xiLnMROhfYzcHLC2f
	 5HePfjXMwV9fby/qIrsId3RWLvD7kRc4eVso0M7mhmzzvumZQj5nicG57yXyBeF88b
	 sknzPC3MkVKz+D2hLOBlwOrOMgOJ5kJ9nMJwIHUWJ46VODvyHAB44QkpFlIMfZ8dI7
	 zRtdqZLTw54U7C0yJ9uq+f22bCMOE7M8vZElUgg0WRo1HnOWUm+dnxJWdicQk3qocN
	 LYxen/oNKBBmyH3cout3AnxJUWSI/hrwbI28ccdFFjRwPHf7joeIpLxp8oWgnTcwsW
	 VmzYQOjVtv59g6Osd9yAtwIEozvE4uzSOe0r1l9Jpew6P7pd8HONLtXs4Dv1J7wusl
	 xCvIXGo/MeOBs4uwMrtWg67E=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id AD57840E0222;
	Sun,  6 Dec 2026 05:22:24 +0000 (UTC)
Date: Sat, 5 Dec 2026 21:22:21 -0800
From: Borislav Petkov <bp@alien8.de>
To: Jiaming Zhang <r772577952@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Eric Biggers <ebiggers@kernel.org>,
	"Chang S. Bae" <chang.seok.bae@intel.com>,
	Andrei Vagin <avagin@google.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] x86/fpu: Disable shadow stack when xstate support is
 missing
Message-ID: <20261206052221.GDaxTxDWpaZvC_TQlg@fat_crate.local>
References: <20261206045505.4051381-1-r772577952@gmail.com>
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
In-Reply-To: <20261206045505.4051381-1-r772577952@gmail.com>

On Sun, Dec 06, 2026 at 12:55:05PM +0800, Jiaming Zhang wrote:
> On a CPU or VM guest advertising SHSTK without XFEATURE_MASK_CET_USER
> or XSAVES

If this is a contrived qemu CPU model, we don't care.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
