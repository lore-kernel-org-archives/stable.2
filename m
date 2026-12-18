Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620668;
	b=iXIr8qBt1NV6VHzokvGqUjHugU6nYJ1mIG3Gt/PIq8n38ywytHYr53OjoPDBktIBit2p
	 B7xKR0jbrdyW12ThnPQq/Y+czbfUSoVrNkTMl3U+DEVpfmwUBxXZCpGDureU0N0XwZZiv
	 UL1bRsG2jrGJAI6Ws60XnJww34YLmaswJfVhD4jTv/r9w44weKvOUUGEreC64AN0X4FLM
	 7BLXtJIqx0lVbshCvYhqYlnwh/dRJRRYCfNirJdoF9LxYukEbqtWz/DzowalgJqVUW0sh
	 QFhLG45P1oqijTud7QE2OtD5MtDFwiHpVokUOw/kA8AUT9OY2orfJrMj9rHVOIcoCvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620668;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=xsEsitKp9Qm+p1T8E/A+coHgMKb20xsiDBVz9DXXTKU=;
	b=U/N0lbscZiLt71kD6TRY2OplS98TEYbwK+NqVTQp1+Is96H+NYToOSjfkAjRYwbpwO5b
	 CbJXu56qJsmSD2VQcp+HTM3JX3H87EtYZkqpOF51P8D01NMt1UHXhih6qmHC2zm+mfitK
	 W5a1IoKHKbeAFLezLA+KFW6shULuCBFPte+y1QwtMo7TYhRH6eGHUp3OxHQgnf+iiQSOC
	 PFv7ooAvSMx8q62hmhE76Rf1PEOQNNVjd/1GHcpW/L/jsOQgBS3GKf5txSgOM3Kpf9rLY
	 4IEEjl/27dF3Qrapb+1ZlETA6RvJb19x9pWELhFZgt7dCIkBnzHnyeIN4z31vpojuRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZsxpBG+Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5015606A6A2;
	Fri, 18 Dec 2026 19:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5015606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZsxpBG+Q
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5353820127E;
	Fri, 18 Dec 2026 20:04:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797620665;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xsEsitKp9Qm+p1T8E/A+coHgMKb20xsiDBVz9DXXTKU=;
	b=ZsxpBG+QdaXHcWjObLOMOp3QdXQwtd17/23BZ87WSrjiQfp2z2DXVI4/K0hNXUfFvxatw0
	QXAvGuLaYczD81VRd6QZESkfKO45u+lrOPREcgSvYQnc3E07DXjzS75Bvhc7KwYZT9cvYS
	dvSVML3uPvtK18Twrjwe7iHwkNNctUkm+X3U/vNk/LDRvXRw988xkCOSeudTkaSLqTvmL0
	cHUYCA57PqObnmmZ0Jk48CHEPLN5RhQoe0/Hi/phfH9TJDr0Uas+k+SEZYB/5en0igc0SW
	j6KwVBfAMhghtxBFSXTDXW8UMzfe37Fl25cGt0wC8qQILvRHm74DEP9BWtpQnw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797620665; a=rsa-sha256;
	cv=none;
	b=fXSDPR3Ds5y6n7mHzg9PXRLhagi21IiopSgFMhib7cxS0HLXgU5pUjfRKVn9N8ueWCixE9
	G2oWF3oxdKNJ7MGF4OltFu2XjZXThyqzBB7Kld6mdOtGy5OvDePBrTQ9HvAbN0vymUFQok
	QptkIGgIjjD5lxnN9o/DJMy1RjMKdni23hXImlKe7XtyL+4Y9kIl4fP98EOnlOKLVy6WJW
	Vch7vMwtdAxF/FzDz5YPeUTgJc+T9u3NX9YsbYr4ZXhYzQ//tWSXb9bA/xL8g/+CSd7LP2
	UllNAv3ROgJaSa1OmcQ+Ly4OwxR+8Ce9dEakWW7aWV16iZUcL1qH/r+62x4NQw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797620665;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xsEsitKp9Qm+p1T8E/A+coHgMKb20xsiDBVz9DXXTKU=;
	b=KRDdstztu+Ux8yYPU5JlqgkRk9RNU3trssEHE+LbiwMU3tWB9DUPzXYXATFcQVmHxzVInq
	WNoL0aakUb6Ccky0HIPCJqZ4qvKRGnnSJdaZswOARfqjST7ppGR/JtO+0LTQnlmcZ2zxol
	3IC7NuKZAEGnmtB6gh6OtLQXhXZa/r5OA5IrofzLt/Dnu/8W7I0WZR6NsqBdn4HIOasjHE
	9uuGd3LtJCcJqNpPhDdOIoEBnXMIjWSQabJzOBAcdXbr8lQN507Q+1xFTqGXyC/+gpCr5b
	bQSe6FlexAELfe5ZmPpYPMxXFI6o9yGCgdSiSsubFbEDEm18vuN5MKqILfQ9DQ==
Date: Fri, 18 Dec 2026 20:04:25 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net, 
	kernel@pengutronix.de, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, 
	stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH net-next 1/8] can: bittiming: register_candev(): reject
 unusable bit-timing constants
Message-ID: <20261218-hippo-of-imminent-snow-c45bea-mkl@pengutronix.de>
References: <20261218111320.787409-1-mkl@pengutronix.de>
 <20261218111320.787409-2-mkl@pengutronix.de>
 <179761102637.382735.18258776849428041243@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vo2hb4nksutsybid"
Content-Disposition: inline
In-Reply-To: <179761102637.382735.18258776849428041243@kernel.org>


--vo2hb4nksutsybid
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 1/8] can: bittiming: register_candev(): reject
 unusable bit-timing constants
MIME-Version: 1.0

On 18.12.2026 16:23:46, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

This PR is obsolete:

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--vo2hb4nksutsybid
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayWDtgAKCRDMOmT6rpmt
0j8ZAQCfbPmf3zRI70DFhP4WuKXKRaWACauNrD8WsvZYSZYvzAEA2v40WDgHLy46
DX3N1AeqMTXM1+3DfKgJO43+PPK26g0=
=LNPe
-----END PGP SIGNATURE-----

--vo2hb4nksutsybid--
