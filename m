Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900235;
	b=jaPR/0e93+r64i83a8LCK1W26jHowuODyRSpRhsUGqdmR2t7I5tl2z8fQVZa1AIn5Wcz
	 QfBE2s0DfMu6gX7ilDj7Ep4RmY04M7VsRg5mr+xmIUjZ2lJ1YbP0NH2Q8Ge1Ccy0ViFdW
	 0VxsZjFSPaNw6jgGnHnHMJGHlcBm/oJyJTbvbJ9Nr72GvkQSOEEf66Soxr2gCWhnRBy4i
	 cbAT5RkQ02TDQxE26cSrLeehY0/ixMnXWeCLjhpL0QqsdnbsSSCuSWfBH5fCnn8xR0QsE
	 V/fl5WccGBsCRjLHJ48KHdStAWCigWV+VbMBaslCKdJWQO9m9T8kUpEeuPL66sjTmgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900235;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sm9P8+gVIdxzlW1YTV4dNM1OZVOXjA2GKKxTMi5ybEQ=;
	b=4V6cSZiAm1gZNavblI46tiW1nfHWB4I1uqylZdvvezrCQKWY0/1FdcaWP+I2Tfkn7yQV
	 KCMuU9N+ONedKkDU0LxCr1YuIA2IxlR1dSZRQ+Et0+QzATgzGpzbaljOL8axBJEyFNm8g
	 h6AY1eke2zS5u1Up3ZeS2erG2ORf1zOGFHg9No2bCcFGD29R9RXsw30tM0trNHyf/EDh5
	 z3rQ2vo4h1ZhcB39L3JzEH8bfD+c9u7fInW20id/1+ovzrvuSirClhKbiXB97mnIRRq+M
	 s8ta5U+V74dkHvYQ8uiaHs8yTTJ9DOFFCSO7tqMb67shAc3bgglCBse7+BN1MBFjwKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=GWy2wQml;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21921606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21921606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=GWy2wQml
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798900233; x=1799159433;
	bh=Sm9P8+gVIdxzlW1YTV4dNM1OZVOXjA2GKKxTMi5ybEQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=GWy2wQmlUlY47cxj4j5ypIum41Vqid/5KgdnvG6cBEIYItuwwQCtCjeXENLWhPs2I
	 Lf2yAgEmbcoqdsggazmx5ie1UK3zyhIgne+Fk8OIlAAYurtVicz03zZRDiZv+OwlCo
	 SWtGa4uJjPuzLyCxx2Bbq5x7y7/Z6bbsnLenq9yDyzjOnwuDhlN5hD6+6y3b7lcEcX
	 0JmivwvCkON6OCB+GYUtQxs3ebyhUHjJ9vkE/xt/Xgzd15RggE8k3p1Kc27YOVlXLb
	 opUbL+gdOCqrj3XwhQlEzGZqn9Gm/NwM54+4KQXjZNNO4rW7qt4H5w9/rpZJTW7Ucq
	 j+HArnDRiM7Tg==
Date: Sat, 02 Jan 2027 14:30:27 +0000
To: Mikulas Patocka <mpatocka@redhat.com>, Mike Snitzer <snitzer@kernel.org>, dm-devel@lists.linux.dev
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, Alasdair Kergon <agk@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, Milan Broz <gmazyland@gmail.com>, Ingo Franzki <ifranzki@linux.ibm.com>, stable@vger.kernel.org
Subject: [PATCH] dm-crypt: fix dmsetup table reload failures with all ten feature args
Message-ID: <20270102143002.426719-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: a63bf6997e62fb3c527685f7146cf83d73c486ff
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

crypt_ctr_optional() accepts ten different feature arguments
(allow_discards, same_cpu_crypt, high_priority, submit_from_crypt_cpus,
no_read_workqueue, no_write_workqueue, integrity, integrity_key_size,
sector_size and iv_large_sectors), but the dm_arg limit is {0, 9}: it
was last raised for the ninth option, and "integrity_key_size" became
the tenth without a matching bump.  Tables using all ten options are
rejected, and since crypt_status() emits up to ten feature arguments,
the output of "dmsetup table" can no longer be reloaded.

Bump the limit to 10.

Cc: stable@vger.kernel.org
Fixes: 4441686b24a1 ("dm-crypt: Allow to specify the integrity key size as =
option")
Tested-by: Ryan Prinz <rc4d5a@protonmail.com>
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
Verified on v7.4.0 in a KVM virtual machine (null_blk, lockdep build):
a table using all ten feature arguments is rejected with "Invalid number
of feature args" without the patch; with the patch the argument-count
check passes and the resulting mapping reports and reloads cleanly.

Security impact: an availability bug in the table dump/reload cycle.
Triggerable only when loading a device-mapper table (CAP_SYS_ADMIN).

Found through manual code review.  An AI assistant was used in the
analysis and testing.

 drivers/md/dm-crypt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
index c90c6f108bf8..6fbe73b40156 100644
--- a/drivers/md/dm-crypt.c
+++ b/drivers/md/dm-crypt.c
@@ -3114,7 +3114,7 @@ static int crypt_ctr_optional(struct dm_target *ti, u=
nsigned int argc, char **ar
 =09struct crypt_config *cc =3D ti->private;
 =09struct dm_arg_set as;
 =09static const struct dm_arg _args[] =3D {
-=09=09{0, 9, "Invalid number of feature args"},
+=09=09{0, 10, "Invalid number of feature args"},
 =09};
 =09unsigned int opt_params, val;
 =09const char *opt_string, *sval;
--=20
2.56.0


