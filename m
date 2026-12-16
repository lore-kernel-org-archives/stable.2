Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423516;
	b=kkCCNESbzCbp+GDsvfcmsafVr6NGmwK13EZTkbFu277BCmnh9JZY6ddbua6FmF8Me7yp
	 3rzanghaiV3iQePswFiWSVbY5fJ9sNW+QFrbs9iSCA19l6NajeLwwbo/UWvDqaIVyFH1Z
	 Vk6jGLgIKigOlvdc46/08TllLF/BM5RovGHmM8q1csVsY+irNRHSytOncPCdAXnp8pXSV
	 GdmZmx4woN/NnUMLKxZPxl84w1cVUfJiMy0o4StuD0JQCvmMCgSY1DupXgwAY3Z46vsGB
	 5EfQOuF4oDp3dTZOo3FCcNBufDQPJsbUsN5eW9JJygNMeoU2ucMHPTc5ejZy6h/L3dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423516;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=sjB/7Rc7mx+qmonMNQPQm4AMJsUupJ/5OkJSx7j/w3s=;
	b=UF9i1rL+TMWy2qTyZqM0OMWOGMN7JS/upvWN+jhW7GP88hNOUgSpslzMmzzvy/KBKBB+
	 ZPS/Z2NZzKjP9n6ezpRXk1ypeVRdWRtYFXLEm/BqgXpwsAckv709+x8q5jjYxSzt9E//l
	 9+fsL2P6lIbzOJycWI2hPMd8slE8krJ5YGXeaJ0jMzWMAGpFHq7fLPn5MZ2X84E0AyBvC
	 TyMQi/zJk5WdwSeYy5zuoCpqE7uP+o0RoeNSfTS2YuM0mW1fuFzn58JakM6fYmOPiB8XJ
	 JjNPO/YI2fP0UIodtzg92T5o8BTOGRN19GSDeNOwk8lY6iBtN4xpce+4VJ0ddfbAkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8l++OEi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8989606A322;
	Wed, 16 Dec 2026 12:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8l++OEi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBCFE1F01562;
	Wed, 16 Dec 2026 12:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423516;
	bh=sjB/7Rc7mx+qmonMNQPQm4AMJsUupJ/5OkJSx7j/w3s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L8l++OEiLy3JZtW/fqAMT0nXyclirPImgK0mnrXj6r8J2zmazAhkycJXpMZh+zAzU
	 AN8Vm0Nx8KlZw7E0PaFNml/B43i4yGXY4cNiC/sc3lZLGg4FCSZ9uKUCsk9vXKdYEW
	 hbztdXzvGrnwlvKIUOCEY/MhnHWjmaKhKk1SFujkYmFh9G4XwLctKot3A8P5DgIocR
	 yy/XltPFxWXLsB2224eFIazmX2hhvNMqkY7nwnzTI0NlzEzISP81RUfmsUdrVqNs0+
	 MlKL2Wq0tiXYpevzTQ3qNiGOW3EU1DAc7bIhni/ZuxNcElPmHlt4LkpsHd/meaYWC8
	 yYkFqPRAZVzlQ==
Date: Wed, 16 Dec 2026 12:18:32 +0000
From: Mark Brown <broonie@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] arm64/fpsimd: signal: Require ZA context when
 restoring ZT context
Message-ID: <7b414def-2b30-422d-9e22-8bbd9de3fabd@sirena.org.uk>
References: <20261110221836.3265929-1-bradley.morgan@linux.dev>
 <20261110221836.3265929-2-bradley.morgan@linux.dev>
 <ee1998f2-69dc-419a-b388-dd4e08cc68d6@sirena.org.uk>
 <ayJ_5Rllw2va3CUw@J2N7QTR9R3.cambridge.arm.com>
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
	protocol="application/pgp-signature"; boundary="PwviX1nrYW7vrvJD"
Content-Disposition: inline
In-Reply-To: <ayJ_5Rllw2va3CUw@J2N7QTR9R3.cambridge.arm.com>
X-Cookie: Auction:


--PwviX1nrYW7vrvJD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:11:17PM +0000, Mark Rutland wrote:
> On Mon, Nov 16, 2026 at 10:48:26PM +0000, Mark Brown wrote:

> > I supposed there's an argument that the signal handler might've intended
> > this but still, this does feel more sensible:

> > though as the Sashiko report identifies we still leave ZA untouched if
> > both ZA and ZT are omitted from the signal frame.=20

> For the benefit of others, I don't think there is any real problem here.

Yeah, I don't think it's a particular issue either way.

> Given all that, I don't think any code needs to change. The
> documentation is simply wrong.

I agree that documenting the current behaviour works just well.

--PwviX1nrYW7vrvJD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsigZcACgkQJNaLcl1U
h9D2wwf+O5Z7oxSKcNYU5KJEvJWktab26kyE9+9xRh1PX5Nd7Od6V0seqk6bkdmt
5B0WeyF5EhG8tljPIpBoddlvbxcN1nSaemtoqePrcZaL/laiN/8EVU79lPV6phVe
EVXTijMit8jQroD4Zw3mQE9mAeeAJUWWhQVX/NliGRb3LvQHCbfjs/zphvfDBsPf
kxLaRwxKfoWAI4VTaUPbM6u7f3BOXQhqMmG5Oo2PyT8OM09JMolJ3KeKp+UDO5a0
lYtVvRCQWSNYOu9q3ibGhpnphvqMphr7clMLTFE8/vetn7mOoUstGm5SZVrTkAJ2
8MAiHtyRStp5e4wE1bDKY/RTdQ2Huw==
=bOF7
-----END PGP SIGNATURE-----

--PwviX1nrYW7vrvJD--
