Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653892;
	b=Sl30R8oZE5NJmQ/IcFGhlfz50NYj9heIk3nDQ/sD+JOau5uf/8DCD0JwvBqsD6fUOTQg
	 Mztfcw7b+/5bCbI1q2xCZ9NBjZH2ir8DVUy4qSU80FNbAM8zOlkf+FsPELE+R8/imN43c
	 2S32ft+FsGDt+Ing0pYImS+AEuE9R7wS34Do/VNk1sGXFDu22cE8WqNgG6xxfznsYx6Az
	 8/i21DVnOJ9rYEzes2IUeNy9QKx9mxRatGGr8DUU9+RF8rwjrPsFNPEvRlFbpB449VR5k
	 VhO5G55gZv/n+RKUDcoV5TUb1ojS6VtoYQsVuaooJRgeVFKgIIM6iB9h4D1jtrRbR9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653892;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RAbQpWS5uCIdPII77I5WMFRyp8z0fRzmEsqk1/fQxF8=;
	b=xb4C8vGeaW1NFr+KP0E0ilgIsViGHUkxzkRagYs+eves3hcPSfyfO8I4oDCgxpz++HRs
	 K9994AokfhNrbhCQIb7f53/VBJA3uhY7UbX0cae5Rf6NDxvoB2CGdBpHoJaXohMuhV2qJ
	 S6foHFKA0m9lXxc83sCQ25GFNrgmff72mebQDA255k02h8PV/BERR091q5dr2bhkCJVGo
	 P7BJ2IJJ7fFeNTHurC7n6wql4SmCOPqjIeyqAt3P6hbn5wKKnTKVZDhsMxC52mOvp7bMy
	 gNPtREQBLwDkYf3Vi+/XruM8yUbM9/Cr0pWvUXPUYBKoZTTIF4M1BSrLVp5zV43Iolg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=sS0dWHRI;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2621606A322
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 14:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2621606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=sS0dWHRI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796653879; x=1796913079;
	bh=RAbQpWS5uCIdPII77I5WMFRyp8z0fRzmEsqk1/fQxF8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=sS0dWHRIilJCJq0CpwJ5O1qM34E0O72YohPRs1uZQvVq2IPHFzI4xCrR/75xKu72C
	 3xbAC8oKJQthnh5l4jWWgV9i+UMfGTD2qoZlLkQGsr9MCGBAa2Iyi6ccg99WdnHwKo
	 5zhTdZaBvcpnSUi+SPjZdLX5xxgI+pKxTAAovU1S5Yr9iOE/w7hVKnYRTMhNEOx8q3
	 1gdTibiNOPcDcEaiy45HdHTxZxjcza0dPCKl+JuwhiUYenNREXAkh2nmhCBBw/No7s
	 W32vn1/qSo/E9jWM0RJl/o/EXxw793vmJ+RqIGWvRtMz21yZJq9RuojycwfhactcQD
	 NXe0nZyjGOFUw==
Date: Mon, 07 Dec 2026 14:31:10 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v2] crypto: drbg - don't use the jitter RNG's output buffer after a failed read
Message-ID: <20261207143047.957998-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: ee130c0f73768752d08a2f5bcb69e015dd947390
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

drbg_seed() asks the jitter RNG for entropylen bytes into the second
half of entropy_buf. commit 97f2650e5040 ("crypto: drbg - always
seeded with SP800-90B compliant noise source") replaced the previous
unconditional bailout on a jent failure with a tolerated-failure
path, but left the following entropylen *=3D 2 unconditional.
crypto_rng_get_bytes() never wrote anything into that second half on
the tolerated path, since jent_read_entropy() returns early on a
health-test failure before copying any bytes. The code still fed the
full, doubled range into drbg_hmac_update(), mixing in whatever was
previously on the stack. commit 8f7977284331 ("crypto: drbg - ignore
jitterentropy errors if not in FIPS mode") later widened which
failures take this path to any non-FIPS failure, without touching
this.

get_random_bytes() already fills the first entropylen bytes
unconditionally and meets the seeding requirement on its own, so this
doesn't appear to weaken the DRBG output. It's still reading
uninitialized stack memory as entropy.

Fixed by only doubling entropylen when the jitter RNG read actually
succeeded, and logging the single-length reseed on the
tolerated-failure path instead of staying silent.

Fixes: 97f2650e504033376e8813691cb6eccf73151676 ("crypto: drbg - always see=
ded with SP800-90B compliant noise source")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v2:
 - Corrected the Fixes tag: 97f2650e5040 is what removed the original
   unconditional bailout and made the fall-through possible;
   8f7977284331 only widened which failures take it.
 - Added a pr_devel() log on the tolerated-failure path instead of
   leaving it silent.
(Both found by Sashiko's automated review.)

Verified with a standalone reproducer of this control flow under
Clang MemorySanitizer. The unpatched version reports a
use-of-uninitialized-value when the jitter RNG read fails in
non-FIPS mode; the patched version does not.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the issue, the fix, and the
test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 crypto/drbg.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/crypto/drbg.c b/crypto/drbg.c
index d66c7211d6bb..959e87d605f0 100644
--- a/crypto/drbg.c
+++ b/crypto/drbg.c
@@ -296,9 +296,14 @@ static int drbg_seed(struct drbg_state *drbg, const u8=
 *pers, size_t pers_len,
 =09=09=09=09=09goto out;
 =09=09=09}
=20
-=09=09=09entropylen *=3D 2;
-=09=09=09pr_devel("DRBG: (re)seeding with %zu bytes of entropy\n",
-=09=09=09=09 entropylen);
+=09=09=09if (!ret) {
+=09=09=09=09entropylen *=3D 2;
+=09=09=09=09pr_devel("DRBG: (re)seeding with %zu bytes of entropy\n",
+=09=09=09=09=09 entropylen);
+=09=09=09} else {
+=09=09=09=09pr_devel("DRBG: (re)seeding with %zu bytes of entropy, jitter =
RNG unavailable\n",
+=09=09=09=09=09 entropylen);
+=09=09=09}
 =09=09}
 =09}
=20
--=20
2.51.2

