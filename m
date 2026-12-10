Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905733;
	b=efZ5So6nF5qDcFWM1XSW2Gqhc2CAOUN5h5m7nYDDkR2GiGTRyOf0uNqaAyMxKOXdoy6A
	 Ykn0psnUuFjXSoXpzV0xsEAzRgVbhvjJti2pSah2AVOywW7SgO7b24R+495za3iUNPplp
	 VV/yEN3vdqtq+DhTkqBFGDqVA3fbBrPJv7fX7hxIF4h3mLl0xkKj58SGelv1hC2zfIezx
	 13pERh9XKe2mpHNtCiQtkZ2u0qd2cmycTEa7wivFZadIfCYmAZY5yjzeTq5S+tfveR0NN
	 h4VNZPrT3FEavefYAUFicue8s7T72tIJXmGpcCTCXy5DuPAFy1RxCrAjwgTUBrGXNtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905733;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I9YzzugNG8oLZUqrfWWE9djOFMKDhufbaPKCVbSgis8=;
	b=b5q6GpWLXL/HclNuVzFRBpZuxld64PkQ/oIswLee/q0wJ3mnHVMFmheu901nNMCyrWkX
	 jDh6U2JEPsjcOPZGs0UTI3AXkpCxkoToS7PTriBQQSwl+bjF/cEskHz6HwEgWvbEg0+8l
	 IQZ2rZ5uMICXOymTa6LzYnNOxE2l6zz86CsRHxCVw7uxJbUc+XzCxYV2DaUolbafBXulF
	 VD8aVl5QDItwlwiec0ywPPTxS16JANBXUW0Dj5putaeuloWbtNsSdv5QVnvThkvqxiE69
	 ag7+ajXM4g0HZeXR0y1MC76tKq6ndXf1lI7cfDH+hIIN3fle7cTbd8zR2xPSyr1Fd0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jn5OqtI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C749C606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jn5OqtI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5A661F00936
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905733;
	bh=I9YzzugNG8oLZUqrfWWE9djOFMKDhufbaPKCVbSgis8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jn5OqtI+3z8r/E7X2SdzaTuzqaLXTL7oH7xFwdmyxeb4BN4Ld2RS7ATgBDTH4/S4p
	 xe3HOR/lNxrbmpK+yQaRmlwruia+VwxeLy9JU+xM9ilMFszeR/5WLLXDF2ntz27PBy
	 fSy0EnbSXjX8806IZ75Auy+5Yi5FlaXD9auYm0CzByLq0aoNjrbl5neB/WG2QcFWKb
	 p048rySx4HNx8pTFNq0zqKvX9H0s2tyxqk/8ldW4AzaMrYlEKW0bS3Ze40IWy3F1Bk
	 r53IMhs1mtC0WIhHE4eECI2pHI8AkxJF6EX8nZfH3EuejUJKdbrlZ1qmTMeR9gqa1l
	 qbb+pFoNI9m0w==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso353235e87.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:28:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErETtYBrXuiXcg42+v0AYFu3tJviUauTRUGDXLHlPzsRYOwStFWjJ8lh9mZrfPBssJARD9Id1kA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG+avsy+w5k+IX94cwkXYufRdyZNHKL5GNxkKCyUjY32dB78W0
	NhxdTbuy7NjNQINtqgCFGIZbhmreOiNVsoyml5bwLzSYfVhfVDoHmbe0iGu6ilIg+f4XD0fhoZN
	wN3aJOEm2QWvHe8FtGhU+0CrYbvZdKSg=
X-Received: by 2002:a05:6512:3416:b0:5c3:3dfd:c4cd with SMTP id
 2adb3069b0e04-5c3b4b7220dmr1472476e87.44.1796905732480; Thu, 10 Dec 2026
 04:28:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210083159.82775-1-ebiggers@kernel.org>
In-Reply-To: <20261210083159.82775-1-ebiggers@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:28:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLnBX4-YdHq_aiHwW03zU=Y4HymDDxMLY8c0Pkd1GsuyWQ@mail.gmail.com>
X-Gm-Features: Aa3M54r6tp6jeHljUzb3wiahgAVvO5fu8mKj_MlCTJCPamzppGJxIPctqLoggZs
Message-ID: <CAD++jLnBX4-YdHq_aiHwW03zU=Y4HymDDxMLY8c0Pkd1GsuyWQ@mail.gmail.com>
Subject: Re: [PATCH] hwrng: ixp4xx - Remove driver providing no entropy
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>, 
	Olivia Mackall <olivia@selenic.com>, Imre Kaloz <kaloz@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:33=E2=80=AFAM Eric Biggers <ebiggers@kernel.org> =
wrote:

> Per the "Intel IXP45X and Intel IXP46X Product Line of Network
> Processors Developer's Manual"
> (https://www.intel.com/content/dam/www/public/us/en/documents/manuals/ixp=
45x-ixp46x-developers-manual.pdf),
> the IXP45x/46x RNG is a purely digital PRNG with no physical entropy
> source (Sections 2.1.19 and 24.1).
>
> It uses a 128-bit linear feedback shift register fed by a second
> deterministic 42-bit shift register, described as a PN (pseudo-noise)
> sequence generator with maximal period 2^42 - 1, shifting into a
> 16-word (64-byte) FIFO (Section 2.1.19).
>
> On power-on reset, the FIFO pointers and all internal flip-flops outside
> the FIFO are initialized, and after reset clears the unit initializes
> itself and begins filling the FIFO (Section 24.4).  The hardware exposes
> only a single read-only FIFO register with no control, seeding, status,
> or health-check registers (Sections 24.1 and 24.2).
>
> Consequently, as documented, it provides no true entropy at all.  After
> power-on reset, it deterministically fills its 64-byte FIFO with the
> same sequence on every cold boot and every chip.
>
> Because ixp4xx_rng_ops left quality at 0, hwrng_register() defaulted it
> to 1024, crediting full entropy to the kernel CSPRNG from a
> deterministic PRNG.  Lowering quality is not a fix: any non-zero quality
> would still allow hwrng_fillfn() to credit 256 bits of fake entropy and
> prematurely initialize the CSPRNG, quality cannot be set to 0 to disable
> crediting, and /dev/hwrng should not expose a deterministic PRNG.
>
> Remove the driver, its Kconfig and Makefile entries, and its
> MAINTAINERS entry.
>
> Fixes: d7174bcb919c ("[PATCH] Add ixp4xx HW RNG driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>

That's hard facts and can't be reasoned with so:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
