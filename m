Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.148.134.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560836;
	b=ztWiNhQqWqxyp0/OeEDBJbsrZDCPM0RMkNCvKnR/p1ucmMu8SZ9pmooPZ3ILkjlSte6E
	 1jQDYY5ZUhXsGZSLAZYRPi3LeeQeG04qmDzEwA9MWlEX4WXJxGfZKiTZGttmUEtUIgXGJ
	 sGqEdHniE5rLMoPnP8SNilEPHwM/Ij9f0VfzWG/8V1EZBYtGPAzFm4I7AclnWuvB5WMXO
	 3ZR+MjJC9elp8d+pGHoYBhBA7SaNm2AwBt3aoew0Bd9FJ5Kmow94B06tfPkuifCloFINr
	 cLD1im/G275G+32MgJg49bJuUF9+w6dkhUEPnLU1jy/K3RcnoAB/TjlYEYdKsFM6v6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560836;
	h=DMARC-Filter:Content-Type:DKIM-Signature:MIME-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:X-MS-Reactions:
	 Message-Id:References:To;
	bh=j3ywDeW1MOkIsbzFY4z6qHzL0P1Cg5GJ8CdsOdk6RlA=;
	b=f83Nqdslg/n9RAgPhkfEe1k0qWPH6HYh/9nivd4TvaL0oEgIW1s4Xc/ybseb/OKT2Xiv
	 OIxFe7g93O/SN5dcUkUbDOEFC9xAm4ukAYNFQkvvXocGQ+YtDmJZWgPdsyNzs4nN6TlT3
	 lzkXgFEX5aJ6r69S/edjJCC/PvLFHLLEYXlWxGO5pm3C0p9S3cvJ65+QqSyyVKptUzezP
	 0CV3n0FBF9wEFMrHKCq3G2F6HiHwkzWXfcXjrokGpZGrPVT40rY/48AYsJegwB7rxEf+X
	 p+O57zYzbvJGzY7McDBDD0BySQDmXWkL7SZxorxMM8zjjCxBpXunRECKFb1mtlVZSGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beerstra.org;
	spf=fail smtp.mailfrom=beerstra.org;
	dkim=pass header.d=beerstra.org header.i=@beerstra.org header.a=rsa-sha256 header.s=mail header.b=vzxwf89E;
	arc=none smtp.remote-ip=217.148.134.188
Received: from mail.beerstra.org (mail.beerstra.org [217.148.134.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAF7606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 12:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFAF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=beerstra.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beerstra.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=beerstra.org header.i=@beerstra.org header.a=rsa-sha256 header.s=mail header.b=vzxwf89E
Content-Type: text/plain;
	charset=utf-8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=beerstra.org;
	s=mail; t=1796560832;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j3ywDeW1MOkIsbzFY4z6qHzL0P1Cg5GJ8CdsOdk6RlA=;
	b=vzxwf89E63e+3Y5+H6VlmPF+Ix5M+1SBwrUQj9zpQZVaAuPddZhOdiJl9F8B9ivbWQn3C7
	K/RNGN//cL9qwK7JPXAPW806xgf/FGpBMQok0PEGnRG0Lcl6Y4rFzR6a0JWu4NjowLRfIh
	wzQpcblMqPFcbEffTRncbdXd3pQ7mcVPvrZ5iIcBU7zY5HkQbPgOX2NDkG5BeayZKVHDiW
	gllVBLibyetGQJFxZ43hLILX6zYKCpOILyoUCWGBhEs0GSX+dalwkZgpBW/QDg4k88128e
	ayJR+lLfe4MkU59Uwd2RIe0phMwogWXn6R/WRHK8kr825JC3aDm9twaavD8zdg==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [REGRESSION] Suspected amdgpu graphics regression on Ryzen 9
 7950X since 6.18.58
From: Jeroen Beerstra <jeroen@beerstra.org>
In-Reply-To: <589ace3e-5c10-400c-8273-159bf92d8b56@leemhuis.info>
Date: Sun, 6 Dec 2026 13:40:21 +0100
Cc: amd-gfx@lists.freedesktop.org,
 stable@vger.kernel.org,
 regressions@lists.linux.dev
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
Message-Id: <47B92250-6DD8-43ED-9822-DC5F514189A7@beerstra.org>
References: <729A37E1-250D-469B-B89D-E24DFA4CABE6@beerstra.org>
 <33652FC5-C83F-44F1-9339-E8DFCC417953@beerstra.org>
 <589ace3e-5c10-400c-8273-159bf92d8b56@leemhuis.info>
To: Thorsten Leemhuis <regressions@leemhuis.info>



> Op 6 dec 2026, om 11:55 heeft Thorsten Leemhuis =
<regressions@leemhuis.info> het volgende geschreven:
>=20
> hmmm, a xfs commits is a bit odd, but definitely possible. Just to be
> sure: could you first verify if latest 6.18.y is still affected and if
> reverting that commits there fixes the problem (you might need to =
revert
> later xfs changes that touch the area to do that, if there are any).
>=20
> Ciao, Thorsten

Was surprised about that one too. Will do and at the same try if I can =
find a way to provide some more info about the problem, I understand =
=E2=80=98hard lockup=E2=80=99 is not much to start with. The fact that =
there is no logging and the systeem needs a cold boot afterwards, =
pressing the reset button is not sufficient to return to a working =
state, must tell something though.

Regards,

Jeroen Beerstra

