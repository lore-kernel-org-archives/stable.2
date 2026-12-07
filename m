Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630069;
	b=FT5iC9BFoUBkTKijR5ggbRgcyBu3yylbe3UYfTtplU2OmrZEpw3bGPTDYUCr4GecI6k0
	 lXfVCmTWJsKIX53lqSLIpwGNL9oNjcdFFT/mRn2sFzsf0pOseC7xHT0hqYp32tkxQnexM
	 gIN8gyApOMc53hj8hKsVgIGde42Bmc+avgKbvZ+Ws8Qr/Dn50L6ok3gWw8F4AUdjR+BL1
	 ceFoCL+5y8pQWbj7oC4fU2+YlL1L37tCZ1faewtcpF/mGg7tqgzW+zqY1BGQCg8shND5R
	 hkWioAzFmcbX4VUqNK/cSnu+TTExIn+WmE/gnFVr5PJXyO+5yxLwdVuC5PeQNosS3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630069;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NCSQH31DnxcyxV/uoH6QmiS3gE56UlqTR/3a0xOMZIA=;
	b=1O2o0Wiu2g4k18FCDxb63qD4d2QBmR1D0R00IsPObiI3tVMEg2xSyaxSZFv+eUqgkDZo
	 LOhTAGDAAsVmvrTy3RdFSHE8h9MzdcL1bMByS1mB91mir8TEbgsavEfwAW5UZLPFaYvQG
	 K7owUEexouxgV7MhZv/T091wINnMZ9BrvDz7/+wZhqBsptsMqwQtGJlcH/OhzXrKXgr1Z
	 CjvTfynStQESgFh34LWJOTcSq16sEzRm62MswP2vZLHfOhzIIkjSEMLQxpYJjFnW9hKG9
	 1A/45WjMxevOfhvBeM9cFSoNyKuSdUKg10hVRQPSMMCiMvxAHU3G9m0CYRal/vdaFoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2nm3YMK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 179A7606A31D;
	Mon,  7 Dec 2026 07:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2nm3YMK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1F4DF1F0093B;
	Mon,  7 Dec 2026 07:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630068;
	bh=NCSQH31DnxcyxV/uoH6QmiS3gE56UlqTR/3a0xOMZIA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S2nm3YMKrUqNQEUn+JQjJI5BId+DxEVSuZdQ7by5Y54zN/xbCfuvWikfh6e0NvCV/
	 gCWY6LRkhsqu1UlJFiXATYKhqRs8R04wrBsIKobox3+8htwuQmbNajy+E4pTs4wRVU
	 38sM35dVf2NMURqGrcgLgMdesap8lbt+ivdzbQSp4Qbge7CLqFyhQQBYQsDjiAkf91
	 z6o4wBQVoh6GlspcXXbFCyrCM9dD6jIcoIHaTaa2zBj/UivoefCbOrATtdrqLAuww9
	 SRXtJkKGNA2lEjfd1uZwaw3pw7H7zZMUCvQuORt8e5NnmgJqmV1qtR2MLThw3nbyXw
	 ecDIPyBctLJrA==
Date: Mon, 7 Dec 2026 08:54:26 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Michal Wilczynski <m.wilczynski@samsung.com>, 
	Franklin-Qi <yusq77@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] rust: pwm: remove unsound Device::chip helper
Message-ID: <axZl23rMEu3edcNG@monoceros>
References: <CGME20261203104315eucas1p11120dbb54f34d4c9685d7ab8c7482a9d@eucas1p1.samsung.com>
 <20261203104241.101453-1-yusq77@gmail.com>
 <16b23dbc-f929-4e29-b7c9-0418aa0d8915@samsung.com>
 <CANiq72kvA9MMAo-Bt43Q75OKMXQQpMKHc4Uozh=SSc1hkxJypQ@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="bmeg7hksmcvp7yhf"
Content-Disposition: inline
In-Reply-To: <CANiq72kvA9MMAo-Bt43Q75OKMXQQpMKHc4Uozh=SSc1hkxJypQ@mail.gmail.com>


--bmeg7hksmcvp7yhf
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] rust: pwm: remove unsound Device::chip helper
MIME-Version: 1.0

On Sun, Dec 06, 2026 at 03:01:14PM +0100, Miguel Ojeda wrote:
> On Fri, Dec 4, 2026 at 11:19=E2=80=AFAM Michal Wilczynski
> <m.wilczynski@samsung.com> wrote:
> >
> > I don't think this needs Cc: stable, as there are no in-tree users.
>=20
> Yeah, it is not a big worry, but in general, we do our best to
> backport soundness issues where possible/reasonable:
>=20
>   https://lore.kernel.org/rust-for-linux/20261020163358.176088-1-ojeda@ke=
rnel.org/

OK, I applied the patch to

https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git pwm/for-=
next

with Michal's R-b and kept the stable tag.

Best regards
Uwe

--bmeg7hksmcvp7yhf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsWZi4ACgkQj4D7WH0S
/k4JCAf/c4ZnNe8xKB3mCt/ytvDMCpfRKNmG+FicKlwJg8xHij6tUKtua5+9rfSy
2XvD/kNjahUjH+k9SR1yedLevVHYJEYhJ1OOabP5/RYjSmpW9FdlZu5XpCr0Rzc0
nlwc/Gfm428D6fNbk9neMKBqWhjZmH//DIjKP8OB9XyAdC9LLWIEenbAtdj6IVTH
SdW8E3IKUmmN7/yclCwDlLUhmkag+VLq3s/cVa6Xu+eh6EGBH2EFfI/FqxjX3sbb
CdUkPEsaZdiUF1+jht1OLzpjw8orQdMpWKjV/hRexuP++eZu5q6X1QO2kTS+cuSt
qhjTb43khUTMU4Onkev7yvJnXcXgqw==
=MPzD
-----END PGP SIGNATURE-----

--bmeg7hksmcvp7yhf--
