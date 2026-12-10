Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.161
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933913;
	b=g2DVa4XYJbl+ArCQSmtkP2aElqQ1gyzivfifzFdFLPBVXlMITEqP2b/QxXoRwafzNIYe
	 R7rAaUaUPtoNN8ZgrXPgkb3kuYAXirIm4XhwekLsUv0bNyMbJ4/+8cFfYaHVmcExSykhP
	 r4xjLIXYaQOEDP2lYa0Z94dkLrDACJMgfSadptp/P9I9+uYAuyiZ/mzN3hX8lLX2Psm78
	 jZrbT1xGtWkefy73Ei1dmcm3IwDuBMsGjXyLAUQicsDwIS4lvTbksajLEEwU0oE7fr/4A
	 dqR2VyoGk1KPhoCYqXWCSPLo1DPYnel0wAqSl3OPmZRs+BSH1icGInmZQfy+IHsvX3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933913;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=IUiT7OfVzWUhrz6/aUM3BDHwnxXhobh0JNTCvI5lFKw=;
	b=MttgAeyot5p6OCT+ig5zqzTDVt4O+uMxfeUU3zanAwyPXj5DFe1sOT4Ny5qRXDEeh9Ab
	 EobZgHqDQd3gdgd8v7+Q0gozgKDknncyDOyHsPpFfVkF8EWomHeFSuAHgAZNyjEv77N7M
	 8vW+zFcY2zQoie25Ghl2pgPOodUBX03og9h/6UojeuLpCN8jQeahgCNFm/YyobWOZXumF
	 nqiB6KCl5702IS1zCQ1UKu9doh3lVV3LhWGVhIu/S5d7HbpFFsE7qO2Jqjelr7yrCa+fX
	 rtJ0yDscNSZJ4vG58gzq62sy1O3x/4oXvhAD228n9FJ00wpol8hYmbtzi7hcMi6T1Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=ZAXFxD59;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.161
Received: from mail-200161.simplelogin.co (mail-200161.simplelogin.co [176.119.200.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E1F606A331
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 20:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E1F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=ZAXFxD59
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796933905;
	cv=none; b=awc/tzWUS3huU1gXf0wiWuTmelrppErDk+Q7knIVvB0lEQ9MwseMnq334IzzSBfG3vc9puBfwuPO2mlAW20IltkeQljThOTGaizMGFc+/09pLlve0id38KcoV+rjysI7HQxr3u3XVt6bCiyDyfnoSy9eYpCiQwSKoG6uedYcEhpTvbEmq/VrrdTd9UGTCF1m62D6b311yKCjgfy9CuaCbBkUymv2QeaM7vXEcU1BkxJj1NCaAqYjA8lUyGKHj/xeA94eWN3EOJMBGcuKnFknve0sxx/1Nl26Of2DoxtBFCsyRmrTXQQblIbuZNjlcs0VlCk5mRCKyyyR8AbMquWFNg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796933905; c=relaxed/simple;
	bh=IUiT7OfVzWUhrz6/aUM3BDHwnxXhobh0JNTCvI5lFKw=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=Dhim/Q1afj9X3DSSeJHA7kWeXsF08EvKj3x0sDVN/m6rgyyVvICyi6YngxPq/dTJ3RkauvaDvLEI+ZR/9UjRLOYHZD79fSSWFxO68Vc7f80pMeh+Hp4sltT7ZnxpNO5jZkPT8KEZWcbfzQ9omYiTUkZfw5Nb5wp0KPCDOvHaWFzUCzWGXkjwBa0paJ+ySjDQcYKbhem/WSxbG5pP5WRlMxhopGWStRY/LPoKixMMODPmAQbD1oNAXK32kKVKwrUGPKWs7PxZTE/yFXPzaY7vW73xdNl7tAbWxMzRFv5nOg5sblbOWMXBqTC87bX1XwCrcJy6A74inIFJVY7QhcPNjw==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1796933905;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IUiT7OfVzWUhrz6/aUM3BDHwnxXhobh0JNTCvI5lFKw=;
	b=ZAXFxD59IJtMAYZYDhSEUJxFgeBR3MVMbP2zui8Jvhb0iwRxZd/4YRDEgpyhKhG5HL6B16
	kHE8ogXvGzZjrezWq3DAgnEZPiSWWHXFNgcuqAFX7mWJtNi7pybElbpHHfsz/tRoBR8ZJL
	0Rs9AGJ26YErfUzTaZHfUOF8jycY3To=
Date: Thu, 10 Dec 2026 20:18:18 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <2026-12-10-1-daily-reply-0010@kernel.org>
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
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: Sasha Levin <sashal@kernel.org>,stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179693390501.7.3488757405834672446.1850839084@8alias.com>
References: <179685226611.7.829265824136840032.1847888462@8alias.com>
 <2026-12-10-1-daily-reply-0010@kernel.org>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1850839085
X-SimpleLogin-Want-Signing: yes

> Greg declined v1 over the @8alias.com sign-off, and this resend
> carries the same one.

I thought the problem was potential impersonation, that's why I
provided proof of my GitHub account which has a 7 year history. But if
the problem is the alias itself, I could send a v2 with the only change
being the email address.

But my email is private and you won't find it anywhere, so I'm not sure
what difference would that make. Plus I already use this alias for my
GitHub commits, so it's already out there.

Greg didn't reply to my question in the old thread, but he probably has
a lot of things to deal with, so I understand.

Also, this is my first time contributing, so I apologize for any
procedural mistakes!

Thanks,
Radek


