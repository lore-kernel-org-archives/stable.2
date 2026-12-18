Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593017;
	b=u24tnO2KC6l8+3jsncTF4zJHrIPyfWd6YfcJr0qtBNOKBO4WUChUa7dwaCOD9+Lk0vKu
	 SNRrWseIsWYO2jF784gXOyvvwQ/BwLu9o9obuLYsGsv9Z9kTJdJ3KAzdPNpE2ePXjnGVG
	 HtI3vdzLrfxe3VmX/fh7AjyuwoEXh1O12eomqlV/OnP6TNJ937M+oD7VX+UYLYpTknB2c
	 bVlDR9pL5ic6GtkxlD3BJhKCOosQXute9ZrNvY76cZMmE17t3XfNNodBIBOcu21P82gz6
	 dA/EeHyxOzO3m08t7pkzjE5dA91UilQXXi9nrw4GiKvQFZ/r1owVd+94ZXts3qrlIAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593017;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=BT2D4mANCuEezWwXqN/TtOQMCPYcXcZtt5Ki9P1ZENg=;
	b=3RtVa9zrosbCbLVKWlGg9Y0QdEMEUtD6vOkhQbE/VGI2E5L/+el96QdNR3Gd0+sb041o
	 Rj/pPWx+xBUAxVxgfM8u0nosMzkZ8XR6kOYtFEiMn6YyRutYwzkSvfrh+i9Vasxja0Sl3
	 BIggB9qvTorYYddX6qCySkPqRwccw8bwrWZB1KJ0fFtvJ/70FVvq/Bl/K/bUsUm/woW/u
	 8rRsUf3VLQ5q/gA+CAaiYxeZinEa/kr2a9zi84HUMCLjvG7F8Gk+YumFR7jLlwYIKUuAw
	 8T9o+l+vRo/knpdcI2aNdfIqvIqwT2nuyVdGNbxWt0YbPLS0IdeFfHpbsd0J/f+w2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwXQq7oC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896A1606A32D;
	Fri, 18 Dec 2026 11:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwXQq7oC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C285F1F000D9;
	Fri, 18 Dec 2026 11:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593017;
	bh=BT2D4mANCuEezWwXqN/TtOQMCPYcXcZtt5Ki9P1ZENg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DwXQq7oC6fqjJiywvUqIz3di8SQpTwabZtqq7jWezLZH3oK4rpKmJCZXI6Jg9wuhR
	 vY/aXls7dg/M4he8A17+B6iva3In2T039Ou0UlNWWTeml2WiOLwnLE8CD3YrfoQR38
	 cH4lCD+XDYNtZIaVhymHAoGwotBVCgHx7DfZx+okftWXUpt5x35lz0MJp1tjzsEh8T
	 OL5Q70tIKaMhU9aU8Q/hO7FRbkpoDPb+Ktq4L6yHNdhi+UuJ87igwdhZUAykwARUJb
	 wVF8n5vUFAkUhJ8OFbdpPVWJsTpongkygh+oCXbOruFovhPW73FaCgOJsKexPFerR3
	 dJxCeCAm/m4Ow==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 2C3F439345DC; Fri, 18 Dec 2026 11:22:50 +0000 (GMT)
Date: Fri, 18 Dec 2026 11:22:50 +0000
From: Mark Brown <broonie@kernel.org>
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work
 outside mbhc->lock
Message-ID: <ce1477a2-9ef0-40e8-8911-dc51047aae36@sirena.org.uk>
References: <20261218055228.47195-1-xyangxi5@gmail.com>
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
	protocol="application/pgp-signature"; boundary="rmhi2o/FVfSuxFSx"
Content-Disposition: inline
In-Reply-To: <20261218055228.47195-1-xyangxi5@gmail.com>
X-Cookie: Phasers locked on target, Captain.


--rmhi2o/FVfSuxFSx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 18, 2026 at 01:52:28PM +0800, Yangxi Xiang wrote:
> wcd_mbhc_deinit() holds mbhc->lock across
> cancel_work_sync(&mbhc->mbhc_plug_detect_work), while the work callback
> mbhc_plug_detect_fn() unconditionally acquires mbhc->lock, causing a
> deadlock whenever plug-detection work is running during teardown.

This doesn't apply against current code, please check and resend.

--rmhi2o/FVfSuxFSx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayUXigAKCRAv73Ows9A4
iYjJAP4zJo56gYxREnrsmzWivztPjgDpm8FMo4upJ52kFgBCiwD+JH/k7Zo87X2k
Ba7q4goM2h0eJhQQqBIcfUtLbVWCHQw=
=1n6P
-----END PGP SIGNATURE-----

--rmhi2o/FVfSuxFSx--
