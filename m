Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667254;
	b=iFJl3jfkul3PDyCbyBrHBFw7h7KqCKvkZLu22dk6/kVvzU00Refodlszz2FpbdR6pybc
	 VSdmAl9OXFHCh9obfdogsvZFFhQIwi08qFvJI9zqA8MtjHeEBDT2TG2P3T5pucjHtoqZL
	 ReYk2QEl4RtiWXETFTUa8CJ5V4LdhDg78g4jbAWwj20KxPv7CVVcAAINBAW6eahoJ9AZQ
	 II1zygBX9oWF9LTbbL6cT9Yz92Pw7w4b5Vc27HYJJr2KXyhocBRlthIXUlXy4H6OAFISc
	 s1V038dmmTStpxppKLbjZU2JghEH2Y/fVKV3bwtR61tQ9Iqr37MqTuuA/eiDlc9cKuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667254;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=odn3PVZiAV23kVZdfJxNBp20k/R/80OnB41Fi0UCrNQ=;
	b=IwUm/fk1etYzaohQxdUeJHYr8OMq8AdeNbqaJXwpMO6BgxiABKEvkySBDocfYYTTud+Q
	 NAxaP2yIU9hRxGd8xtQLAZK2GwQ6ZrQDHy2Bgm/dg0ZGkvY4p1kcDObXiygxQo9oQkvsk
	 S7rDK8WgaPqZ4jp3iGv/1HVfNc8vu9krTvTy+m9tnUamRJjnhZk3eRxVvGFEHb2idiEtd
	 Zh8Q7b5cgT6aGwD1avE713x9612ay9IxE0HsIbbSplDcre+4ynpH8HaKV/+FFWWqqR5dc
	 2ENsTIiAxZqvHXIJp8FciSYV5NsHG9z6xDycrHk7Fnm9V9vX++BOKRym0TeSiimC6ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=wsYRTveI;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5E5606A333
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 18:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5E5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=wsYRTveI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796667251; x=1796926451;
	bh=odn3PVZiAV23kVZdfJxNBp20k/R/80OnB41Fi0UCrNQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=wsYRTveI74AawF/UOX+7+19f1BgPtSkN+Vr+Q5rObu+aZMFmP9K5iuTKpirkFm/2/
	 bhkYCn95xfp6Yx9znryt2vpcCMFc0xf9uRrb052pkHQpCNcSRD6MokTSVR7cWvemKW
	 q9wf+mezQf/y7yyzxpgaoNdbYWPS9dONvjabzP58irCddWQaHqRSaSSD7Xn7hdOtks
	 pS4QIB3s8IKMok+H/xZop6Js09MuFAtdc26xKAB947YwlYYrZMbo1ZX/ihAlgj+3dC
	 gwSj1Non1B3M3S4DzlraU2y738T8itx9Hzvq+JAGYA/O045TY5fzYbis1fe7m+DwRY
	 OBhGwGHU5YzYg==
Date: Mon, 07 Dec 2026 18:14:03 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v3] crypto: drbg - don't use the jitter RNG's output buffer after a failed read
Message-ID: <20261207181338.978345-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: e23ffe1ad00da78f53dea93fdbac06f7bfe26e8f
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
previously on the stack.

jent_health_failure() (crypto/jitterentropy.c) only reports a
failure when fips_enabled, so jent_read_entropy() cannot return
nonzero at all outside FIPS mode. The only way to reach the
tolerated path is FIPS mode, during a reseed, with a transient
-EAGAIN; initial seeding bails out on any jent failure regardless of
mode. commit 8f7977284331 ("crypto: drbg - ignore jitterentropy
errors if not in FIPS mode") doesn't widen this to non-FIPS mode,
since there's no jent failure to tolerate there in the first place.

get_random_bytes() already fills the first entropylen bytes
unconditionally and meets the seeding requirement on its own, so
this doesn't appear to weaken the DRBG output. It's still reading
uninitialized stack memory as entropy.

Fixed by only doubling entropylen when the jitter RNG read actually
succeeded, and logging the single-length reseed on the
tolerated-failure path instead of staying silent.

Fixes: 97f2650e504033376e8813691cb6eccf73151676 ("crypto: drbg - always see=
ded with SP800-90B compliant noise source")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v3:
 - Corrected the description of when the tolerated path is reachable.
   jent_health_failure() only reports a failure in FIPS mode, so this
   is FIPS mode plus a transient -EAGAIN during a reseed, not
   non-FIPS mode as v2 said. Also dropped the claim that
   8f7977284331 widened this to non-FIPS failures, since there's
   none to widen to. (Sashiko's automated review, and confirmed while
   auditing jitterentropy.c further.)

v2:
 - Corrected the Fixes tag: 97f2650e5040 is what removed the original
   unconditional bailout and made the fall-through possible;
   8f7977284331 only widened which failures take it.
 - Added a pr_devel() log on the tolerated-failure path instead of
   leaving it silent.
(Both found by Sashiko's automated review.)

Verified with a standalone reproducer of drbg_seed()'s actual branch
structure, including the reseed/-EAGAIN tolerance check, under Clang
MemorySanitizer: fips_enabled=3D1, reseed=3D1, ret=3D-EAGAIN (the real
reachable case) reports a use-of-uninitialized-value in the
unpatched version and completes cleanly in the patched one. The
initial-seeding case (reseed=3D0) correctly bails out before touching
the buffer in both versions.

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

