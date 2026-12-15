Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333354;
	b=cFVKfqGMlj8a95dSSOXGf/oNRBAJamxHppTvnoHSG5Oco62TGM6B1aPGZn61u5EGlT4q
	 O314FgtFCIuytG0Bhr7paFkapSfYjtPfsqmgH4PmuOdSbhped1RicoZcbDj4buXZpRLg7
	 n03agz0qvjrEsv0OEP7+3/rUSH7SY3qJuZNY8ySdpwYzYWfF442XC3jkTy+mtrx5NArQP
	 BiQXIQWWa0hhKqkY4fKf3e48JhFxFc4jci5ScqwnbQoC1G8Ig1dT57s5P4WwKP3wNR4TT
	 Vg9AT1iPRHQldGia6KpyfQGNjIjydMu62x5rZRA0JpZAFwMtlkJ+AJhdBG7TCWc4ZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333354;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=/qCkATb0gahNGUoatg4NbeN0vm91Avp5dnbijM4t+g4=;
	b=tKqfSXSiIfhtcsHxDLHX/jlcYLonb2p5SPXmFuH5fqrZCLCsZohaJ0GJxMlv9l+bv8ZL
	 sRveGyqGo6A9vIvUlHpGd3Hwm+qwJFJELrdnyPEehavTOK45vI08doaR8ZriLDcLP9xjq
	 R+yOphKGjzyIGUsqCMLq3Z2fzvCtrEAGprccPXzPDfsLOMk0MznAL6qkX/A4MO1bEtokr
	 +bkknEBa6J/6+fofHcpXOoMsCOqtt8YkEIFYf/8SpEl9YNTacKBzYHeNndlxN+BWPqJd4
	 zOo0S8Qa8ehRS7bXrnjY2HTumwNLVPClTyfGua/7VBrFli2BE+HW3H1LGK3QeBsRX+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JN1Lhjzf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD609606A31D;
	Tue, 15 Dec 2026 11:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JN1Lhjzf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7940B1F00936;
	Tue, 15 Dec 2026 11:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333354;
	bh=/qCkATb0gahNGUoatg4NbeN0vm91Avp5dnbijM4t+g4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JN1LhjzfgEtEJY4XPSv27lvH9r+9J9LmqAQN44nrxrs73tKaQ7rDCQFggv0wM4Oaf
	 kXfjtCMfiI/lzyjiEPrsGF+f3mctrmpH7DrVVxNSi0g23bBJzdupAROAE0k3sB/nI1
	 +NiiSHmbpDRjWEyDV5lvNL7PtoghlKVtoaSdVa9QWz/CRsArwU8zGA9/IokfioEBLk
	 y5llhynSfskFv4sDiYWW7Mf6OdGngvlbdOFJMClTge3uf22MzENLl1NFfo7//Oq+Q4
	 aBo6elgPgUZSltzMZFeTqXDeCWI2Us+tZuhQakc3Biyi5kJB4EH7BRIF2HSk0sPu7F
	 ALc46tksfnQdQ==
Date: Tue, 15 Dec 2026 11:15:49 +0000
From: Mark Brown <broonie@kernel.org>
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v2] ASoC: amd: yc: free the parent IRQ before removing
 children
Message-ID: <343a1c15-10cc-4cef-8fe8-21b40822f8fa@sirena.org.uk>
References: <179727106616.34690.17902930593799479153.b4-review@b4>
 <tencent_D78047358EF06709B2112C4E8744540AFB05@qq.com>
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
	protocol="application/pgp-signature"; boundary="bUOg6wKrLoeLUSPl"
Content-Disposition: inline
In-Reply-To: <tencent_D78047358EF06709B2112C4E8744540AFB05@qq.com>
X-Cookie: Slow day.  Practice crawling.


--bUOg6wKrLoeLUSPl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 15, 2026 at 07:54:27AM +0000, Lingfei Cheng wrote:
> snd_acp6x_remove() unregisters the PDM child devices before
> acp6x_deinit() disables the interrupt sources, and the managed IRQ is
> released only later by devres_release_all(). An IRQ in that window
> reaches acp6x_irq_handler(), which reads the child drvdata through
> adata->pdev[0] as the teardown frees the data and clears the drvdata.

Please don't send new patches in reply to old patches or serieses, this
makes it harder for both people and tools to understand what is going
on - it can bury things in mailboxes and make it difficult to keep track
of what current patches are, both for the new patches and the old ones.

--bUOg6wKrLoeLUSPl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshIWUACgkQJNaLcl1U
h9CkQQf/bM4OcUVy8LmYUesroTzlAKgSGny6hIH08e/Iu+1SivQyew8ZT17hAiEI
ueAawzEQbH3TJmH1UeDoSrvvwLiG7Lcx3zpqwWey8cT3l1qxF98vhimKYANtA0FV
GO/xQh8xj1xifuf9c00nos++0HVxONFjc16LLrE1jjgN6siHRoaS17cRrCopbbwr
o/bEHWSQlzyMiMGowlstpegoQQrhD5nvdiEHlK5PmfIlG87EvQqwy/vEYJCUHHOq
rT55b7U+IEmwfnRPGxPIQikjltyqN4rJVXJBi/kokb+z9wb0Hz3I3UToybs/KQaq
ZXu4ktzE/iPNz4fkIZHS8GMqmyELpw==
=kxor
-----END PGP SIGNATURE-----

--bUOg6wKrLoeLUSPl--
