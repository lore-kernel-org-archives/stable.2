Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899437;
	b=gESQ3emiaxd/c/f/uzYQ+SGF5j65t4pvYaglkk9AQ8BlTd4UASiw0+IkQImsqyoCSKg1
	 6djj1eiyd383Ukkiotn6co/HsSMa7li1cOx4aoajdc5pD90i92GfzsZD3cKwtigAQDiuc
	 QIsNYCYnvUilk9DdT615mgU3E9Om7n5hEnWPgYsF8VOcFlKDODbnx3WtlCKYVQmKlBNB/
	 yREEVPr98K/QTxUUWmPu+TbFw7cWoCahbSiumKTBC2UsgL57onU/YQ4VF4TVjNY2YWACo
	 hX4rD/9n2Trhj4OBwroR3MWrsAMfat3jNK6aqey8GrUxFsbXBlM5+HIe0bkZ9M2239g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899437;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5sCbsR9AulIlLuKH5H5GQ1T0uiM0oFHUzlEcjlcVm9A=;
	b=vbPe0L7SJCkWR1Eb+Ne/P32G8EOSLHGOnnUs+cPcY4xidkWXTx4BZceg/KaG6Cb2X8CJ
	 psnMNjo6wdrpj6BpbcgTQVmoSrFOfc/Nq6kcy4rVwtJ5lCLId5UCGPPQCC0FjL7vYRC5n
	 9a+epGUaU6el+cbLHCw4kgcQ+itjnxINsgtkLl8HmyqqXBxKP2OgpG7M+8G0aw9GmeA7o
	 aZK2mpA+icTx4j8Awvy16uGLrSQhUWaTLiSJF50zgX8ee396c81dRkTmGInECbqUqxENu
	 Aee107pqnmIBytwnEDFzqT+EuJHsOOk2vc99TDQZ1686pFmwrc8CAnKvnQ3nf3p4NEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="nmc/sIuJ";
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E85606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E85606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=nmc/sIuJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798899433; x=1799158633;
	bh=5sCbsR9AulIlLuKH5H5GQ1T0uiM0oFHUzlEcjlcVm9A=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=nmc/sIuJRJy4V5xN8h/7wuqVhkfPVj5fVuN1LiuANl32GhNggVXW9ezlDEfcnVu14
	 loHrOPaiINqdNl7pgN4OYi+HDGIGMnv5aadtdo0SvbxspHhuWTjR6H+VOO69bAxNmY
	 uj9ZQIY/K/mpHNI/vfNCvySkEnVxm+FT4Mp1UdAKXy7ckXp0d55wfjzns7RZargtov
	 Zo0u3mD1fb3hxzv7WI/kqXU8ejcSDGafdZ5B5dHVywXGgRshyrSubnZi+N+RiVVcNt
	 ALEgbI6wrYRmYu0oRl1fEIV+Ycx9+em7jJ8ixZwAUkpxiLNh34jEYjw3vOgEvxM/5Z
	 JWlS0p3bMbcUg==
Date: Sat, 02 Jan 2027 14:17:08 +0000
To: Mikulas Patocka <mpatocka@redhat.com>, Mike Snitzer <snitzer@kernel.org>, dm-devel@lists.linux.dev
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, Alasdair Kergon <agk@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, Milan Broz <mbroz@redhat.com>, stable@vger.kernel.org
Subject: [PATCH] dm-crypt: fix out-of-bounds read with undersized LMK keys
Message-ID: <20270102141647.424805-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: bd3ebed512e974a4fd1ac88e5f3764e260df2d21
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

crypt_ctr_ivmode() bumps key_parts to tfms_count + 1 for the LMK IV
mode when the key size is not a multiple of tfms_count, but does not
verify that the resulting per-key size is large enough.
crypt_iv_lmk_init() copies MD5_DIGEST_SIZE (16) bytes from
cc->key + tfms_count * subkey_size, where subkey_size is computed as
cc->key_size / cc->key_parts.

If the cipher accepts keys shorter than 16 bytes (e.g. cbc(cast5)), a
key size that is not a multiple of 64 can pass setkey and the seed copy
may read past the end of the cc->key flexible array.  E.g. with a
520-byte key, key_extra_size is 8 and the copy reads 8 bytes out of
bounds.  The read happens at table load time and again on every "key
set" message.

Additionally, crypt_setkey() computes its subkey size from
(key_size - key_extra_size) / tfms_count rather than the key_size /
key_parts used for the seed offset; when the two disagree, the seed is
read from inside the subkey area and the IVs are silently derived from
the wrong bytes.

Fix this by rejecting key sizes that do not divide evenly into
key_parts same-size keys of at least MD5_DIGEST_SIZE bytes - the
layout the LMK code already documents - so that the seed offset always
agrees with the subkey layout and the copy stays within the key
buffer.

Cc: stable@vger.kernel.org
Fixes: 34745785937a ("dm crypt: add loop aes iv generator")
Tested-by: Ryan Prinz <rc4d5a@protonmail.com>
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
Verified on v7.4.0 in a KVM virtual machine (null_blk, KASAN build):
a table with cast5-cbc-lmk and a 520-byte key is accepted, and KASAN
reports "slab-out-of-bounds in crypt_iv_lmk_init" - a 16-byte read at
cc->key + 512 of the 2152-byte crypt_config allocation, 8 bytes past
the end of the object - reached from crypt_ctr() via dm_table_add_target().
With the patch, the same table is rejected with -EINVAL at table load.

Security impact: the IV seed partially consists of out-of-bounds heap
memory, so the per-sector IVs are no longer a deterministic function of
the key and the sector number: data written under one key load silently
loses the first 16 bytes of every sector when read back after the
device is reloaded or the key is re-set, and the out-of-bounds heap
bytes end up in the ciphertext.  Triggerable only when loading a
device-mapper table (CAP_SYS_ADMIN).

Found through manual code review.  An AI assistant was used in the
analysis and testing.

 drivers/md/dm-crypt.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
index 010a72020803..059e2e6d3242 100644
--- a/drivers/md/dm-crypt.c
+++ b/drivers/md/dm-crypt.c
@@ -2816,6 +2816,18 @@ static int crypt_ctr_ivmode(struct dm_target *ti, co=
nst char *ivmode)
 =09=09if (cc->key_size % cc->key_parts) {
 =09=09=09cc->key_parts++;
 =09=09=09cc->key_extra_size =3D cc->key_size / cc->key_parts;
+=09=09=09/*
+=09=09=09 * The seed is copied MD5_DIGEST_SIZE bytes from
+=09=09=09 * after the last subkey.  Require every key to
+=09=09=09 * be at least that size and the buffer to
+=09=09=09 * divide evenly into key_parts keys, the last
+=09=09=09 * one being the seed.
+=09=09=09 */
+=09=09=09if (cc->key_extra_size < MD5_DIGEST_SIZE ||
+=09=09=09    cc->key_size !=3D cc->key_parts * cc->key_extra_size) {
+=09=09=09=09ti->error =3D "Wrong key size for LMK";
+=09=09=09=09return -EINVAL;
+=09=09=09}
 =09=09}
 =09} else if (strcmp(ivmode, "tcw") =3D=3D 0) {
 =09=09cc->iv_gen_ops =3D &crypt_iv_tcw_ops;
--
2.56.0


