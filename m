Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235166;
	b=2T+qQVLx93ebGtEqNsskWP02f99IF5GDTOKQ7AV3ms2orVkwFvbQeI7LutRs4R76fHlZ
	 ENPzT924J7r1aKjbEVJ6yngVCtN+ybS9eI2Ur1pDi48V5vnw7jwxnXqashy2/EXXNGTeN
	 YuVTA1NDby+aJtP5aYe9/lU6UKJFFPDdGZmLBIag6w+TV/Ya6T0iFrPOUeOslWq8QmN83
	 nCAwuhXRkFSgxhM14DjFii9dwa+USLA3p3HYpBsTHBFP5Zfak9tMW/+9Mqs395P2dSHIq
	 O6N+sKnOZG9eb/XaJa0FNen2l7+nhw1wkLiI4g9WPMVggg1evUwOs+dLH7RJPzTc8bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235166;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=N022y/8yJJr2VkMmmRJA/m9VoH/Mzs3CobUwLuxv4ZI=;
	b=pcEazLYveeNJAy0PsDece439BmERGj6nnMR6YAL5Sy4HVMS90RhfPpTx2pe+C+wVq2At
	 OyCO0Z118a5cw+qmtsZ6ub0ll9wuPc0dY68Ast+gED/YSrliLklJLRM03BgO6DNPPBx/A
	 JZtI1+NvcQdCJ9s4Ozo0A5846IMbRkVqnbcEIKEn9d5IC0/O7YUdecAZXpnD0eNWa1CAJ
	 KqyVuzSK6yGD4XHYN3hJYDoSMMF6Y/pA7SyyIX38n55w1Na7gNppngvVOb/G8iGeMdmWI
	 DMSor7gbSXYpGVwUBkdUbLt8yURfPo7vI2ouT8Uh+Iyhbhi5Frlywmqc545SvPE9f5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=RQQKALAX;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934F6606A322;
	Wed,  2 Dec 2026 18:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 934F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=RQQKALAX
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 45DEA10D0B7;
	Wed, 02 Dec 2026 19:12:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796235153;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=N022y/8yJJr2VkMmmRJA/m9VoH/Mzs3CobUwLuxv4ZI=;
	b=RQQKALAXL9H/tBetThHE2a5eXlLdVBj7wtYXFkoIcrk2cCsSPrLOAtvg+Q7GWa+1C7ITZm
	rah9r9laPxxDFk8kpZPObbOMPsRELRaJZ44QEZXq3C9yzx/M02Xl6HPTzKmipdDoHeJGA5
	6bLOUwmT3yRIDA0o17TqUfBt+YhDpBQsJ3Ay7Uj4L7TxV3bOSxs0G4f25MYdcJ1Fv9S2Nb
	aoNTmdayP0uiLap02idsPBSci+1+GU9bjTi1PLWfBUs5cfR+t+14qB4MBl/+hB0jZ9aRXz
	V3If/2Uzh733kBnVLHaf2nxhNMy4I97+axpbj0NuWXvq0l9l2j0SuKcFLFMFQw==
Date: Wed, 2 Dec 2026 19:12:30 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	torvalds@linux-foundation.org, stable@vger.kernel.org, lwn@lwn.net,
	jslaby@suse.cz
Subject: Re: Linux 5.10.276
Message-ID: <axBfjlhZsL8gkbsq@duo.ucw.cz>
References: <2026120143-straw-chef-ed1e@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="eP3s0nx6P62h3ny2"
Content-Disposition: inline
In-Reply-To: <2026120143-straw-chef-ed1e@gregkh>
X-Last-TLS-Session-Version: TLSv1.3


--eP3s0nx6P62h3ny2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> Note, this is the LAST 5.10.y kernel release.  The 5.10.y kernel tree is now
> end-of-life.  Please move to a newer kernel tree at this point in
> time.

CIP project will maintain 5.10.276-cipXX kernel for few more
years. Note that our scope is limited compared to 5.10-stable. More
information is at

https://wiki.linuxfoundation.org/civilinfrastructureplatform/start

Best regards,
								Pavel

--eP3s0nx6P62h3ny2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxBfjgAKCRAw5/Bqldv6
8vQ4AJ9sS0bkSWKLqGbDvBB6pBh4Qu7RUACfeFQOI9mqgMWOV36wkBQURLsn+3U=
=phno
-----END PGP SIGNATURE-----

--eP3s0nx6P62h3ny2--
