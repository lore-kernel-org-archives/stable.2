Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469558;
	b=LKER4mqymgNfrCvVx2w1UYexP1w12LbeOdVhZwAnr+FlcZVukUFb65BQ60+Rj9kZdkzn
	 da7tFDkZWxoBpzbvn3nj0J2ylGkCDSNt76QdoTLCwGrCJ7ld0i2FXGy04u8GnJ03IJwhP
	 SEoaMsp9Rln2V7CzD1bTt1hIqDoup9fqSjYeXS2xEwAzzR3YQq0NyfiGqpIpfmhDOS9n9
	 63UH9jX1YchLv890mayt4tVn3o2HMC2L4HXqUCi17my9bLHBGixH9GqLzIQnBYovFxlqx
	 UYVBysliW7Ac3KcVg/7+3xhYkhjnXtPjXiMcKY855c1AdLMrPBoBDTEBVqUvrnEV1NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469558;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=QQPSNNx6jR4Izbx8mrKKRW0u7IYgs2Ttf762Q3VKllY=;
	b=G2gqZEUKd6yWVcr+QwdYcGizyXDy39qYjU5uuiqNQEUuJSmAe/Gc0B96eI5MNtZrSqVN
	 EcFrxOLkYVjV7wGsEOvsYKKV5N2huh0AJ88Zmo79Kk4GsmmJNxpxvEhBWh6SjnLRr+UBa
	 PO9GvwffTEdLruNiYPcGL/uzVSgiRNZ6rdaZLScmNAskb37waugaqD3bssQ3ytyE+MMCk
	 oxRggvuE5dlNinGWQiUvHniiWgUQkXze96/QyABFwQrnsbHlKyhCbIjHGi0yCTivk/k7d
	 fslSeQOWJsWgzm/tutYoTQNPSL0Kt7gW2fqY2nDJC9ZyD8FEhHC0fc69Holl7yrO/7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVUWSt6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4149606A31F;
	Mon, 28 Dec 2026 14:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVUWSt6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6E91F000D9;
	Mon, 28 Dec 2026 14:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469558;
	bh=QQPSNNx6jR4Izbx8mrKKRW0u7IYgs2Ttf762Q3VKllY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IVUWSt6PddBd6mgFe5aydGmyle29py38SNYTk5fD6bXe+q1yaJLe1GCgydgCvIfTs
	 Li47MmiC61fkUiSWi9gkJKsAVLeBP2M0VpA6NUcAhd+fy5aibIWpUs4mXIFZEpj7C8
	 USKQ+24yShaVYeD0vpX6E2HfYJ4A7DkyxaZAc/5HZQd+VCIBbC892KYpV5C/1c7w5u
	 r9PFtDKCRc23mUNPTObItLpnG3pvwIk3Cf5vSdD0JUhWdvi77MRPl4R1ZMM0aQUCjt
	 foF25ml23ZjNp40WwzJeyZofyrSZ6g8ISx5WLxXhB5XXabBAGT1vXRw/0XbmqPqUsC
	 Tum6Trahh/RjA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 644634293FF6; Mon, 28 Dec 2026 14:52:34 +0000 (GMT)
Date: Mon, 28 Dec 2026 14:52:34 +0000
From: Mark Brown <broonie@kernel.org>
To: River Zhou <riverzhou2000@163.com>
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev, srini@kernel.org,
	david.rhodes@cirrus.com, rf@opensource.cirrus.com,
	lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, i@seaslug.moe,
	j@metarealtyinc.ca, gregkh@linuxfoundation.org, arpith99@gmail.com,
	hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/4] ASoC: qcom and codec fixes for SM8250/Y700
Message-ID: <c2402c69-b31b-4c07-ba7c-af0bc60f1956@sirena.org.uk>
References: <river-03-audio-cover-20261228@163.com>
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
	protocol="application/pgp-signature"; boundary="4jZu5NfLCSJNtdwF"
Content-Disposition: inline
In-Reply-To: <river-03-audio-cover-20261228@163.com>
X-Cookie: Phasers locked on target, Captain.


--4jZu5NfLCSJNtdwF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 28, 2026 at 08:49:11PM +0800, River Zhou wrote:
> This is a corrected series containing only patches authored by River Zhou.
> The earlier mixed-author series was withdrawn.

This doesn't apply against current code, please check and resend.

--4jZu5NfLCSJNtdwF
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazJ3sgAKCRAv73Ows9A4
iQKQAQDWsUqCFR6uKcUchoBisjhWnes6siSTL+0UQC0ewKeUzwEA/CEPLGXSmB2b
Ak5rRSg5hwFGi2s7JF5N9PW8kjGEzQM=
=6q6A
-----END PGP SIGNATURE-----

--4jZu5NfLCSJNtdwF--
