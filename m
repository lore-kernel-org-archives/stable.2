Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796503391;
	b=UVjRIj4GVa9C3bpdBv959YgMonwsjr5nXudXCWu78zIgtgra0nw3z5S64bsvRl75WRmy
	 kx+MjZ4HrUONhFKqVx2y44PGhHgUZKmCOb6QrhkhhSprE/1lHlP6nhLiUe75fNLRl/zJ5
	 J6EwxIt1/KGT8AqkLqsjAE72m89Ym7p/omcC2xvcAhsV26ekV0NyI0EpleM/qW7KsSdCK
	 Ek70gBseR31lbrKN2XpykGN+YYyizKpsdynteZabZtu7UuA60RkbVNllLf+FdYx02w2ao
	 ejiVJEHYGwpRhJRKLroTXRJROE1YZGYdUGCYRQhbc1ew9qTY50PHNk9AlydavSkZuUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503391;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JTCYXABDImmKqyCA2brtJzimkq8kvjvPcysR3jcIlcc=;
	b=L0SFszxeEJcRtdMANJyc+KxE0nPXnuC9rmiO+74SGhcnAxTwS6NUQdnAyMIrDQ7umjeJ
	 4V2csI1HbisEcY4b9JZGBTv3bvGefQ/p38fLwBOTdoKHoniDrpuT3zuiykEWr6BnlhQta
	 13ZSllInxgfTrDdSdb66zxLzZfSX9sj9p+yeWCwqxtU9pLvOGOzfeWflElDt1drudUfZy
	 g8feUs/uAlSp2zR+8s+u8plL5j8GAZoCOq65L2Bui+MHSoBiHLaGfusBvdgOdOTXj6tqb
	 v5DJIZkYFYoi2rdiIGnXymC12UtjPCDqJmAdI1Q4UgKfQwowpf38jK0tg9IK+9YzT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cCWom88F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C6D606A681;
	Sat,  5 Dec 2026 20:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cCWom88F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921E81F00A11;
	Sat,  5 Dec 2026 20:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796503391;
	bh=JTCYXABDImmKqyCA2brtJzimkq8kvjvPcysR3jcIlcc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cCWom88FBLG4P9O8ZVZ2ok2bpmSKQDN99VZUm5DTpEz7RY00GLOOu1u4vRdYk1tb6
	 uj3nrc+w2Xyje+Dd0j2dzrS6fNxQAMDNsk3ygLcFFpFY1bFwJ6L5Z9HOpibWLHgAoo
	 I4Z6oV90Duuo0yl+bWGaxdzPDkOPuVqg5WD+Nybo=
Date: Sat, 5 Dec 2026 21:23:19 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Joe Finzel <joe@sudmix.de>
Cc: Alexander Usyskin <alexander.usyskin@intel.com>,
	Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org,
	Menachem Adin <menachem.adin@intel.com>, stable@vger.kernel.org
Subject: Re: [PATCH char-misc v2] mei: me: Revert "mei: me: add adler lake
 point LP DID"
Message-ID: <2026120502-nativity-sensation-5e41@gregkh>
References: <20261011-remove_adl_lp-v2-1-3da6f6f671e6@intel.com>
 <c66f4c14-ff30-418c-b8d3-537d505d9839@sudmix.de>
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
In-Reply-To: <c66f4c14-ff30-418c-b8d3-537d505d9839@sudmix.de>

On Sat, Dec 05, 2026 at 12:42:05PM +0100, Joe Finzel wrote:
> Hi Alexander, Greg,
> 
> gentle ping: I can't find this revert in char-misc or mainline yet
> (checked today). Is anything still missing for it?

I see no context here to know what you are referring to, sorry...
