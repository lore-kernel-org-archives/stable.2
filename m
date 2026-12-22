Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942604;
	b=T4vYQG8qeYPF0TTn+nlT0UznlcRE3eVFeCpUnLpISIBgPOHJ+fldkLesEYaTwgX0RZyX
	 ZKRwrS1Niz+GybAJDnpT4jDVgvxQmliC8DdrBNV/vR6LkDx52GKHd30Ye8QJlhybFZN0x
	 SzCFZLxZMslM1wbnFGUefJXca1fOmRpQoT/d9+N1TjN68QjlRwkMn8GLeVdfEpqJX6MXz
	 T5QdxXs/pu9ioDpmeS8yXHESfvPmnJ81U0ObjbTvL4Zfk9qCIrIUG+H5MeIiYyCV0xdOm
	 4xHbs2sEqVa5J7/CObhgi21BlmDpmwUmG2xeBfvaVzClni23ZHnKyxBAsu3H32FcYiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942604;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nVb9iLy9zwwlQYGc5+tYOpDBEZvZGy8T1P23Ovv7uqo=;
	b=jgjGDrLEo8i9yEcCV+4HGxXuuFWgqOgpQ4N0T9yhLgv+eSNucm/DZdvT8BatdEP4Tp0Y
	 52uWtaz05IJWfD1AEalhchKIEjlStOkTBYrtfBq67oZa+iLEyTx/NkwYQw9aWcL87uBvM
	 bfjQMfizDlaMdEvq7dTstb89cIP1L+SHRGn/Tm1MsXwiHUnGP2LBwD8N2eQ5Hrax8QSqG
	 tEN6Q+3u9nXmOPhtiPoJiT7rX91YvQXXhWtqU43pH7myL7zYhCKWO7wF6jxGq9Gl/p049
	 r1Wziw5fH2RZghx5k+ZT19udy3oHlYR19NUHr6Z0/na81Khj/Yu1eyAT+LH9Lxabq2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6r5plyu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC09606A33E;
	Tue, 22 Dec 2026 12:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6r5plyu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797942604;
	b=BjQj2vtggdEStMO+eFqRe8V013E/OIzxilyZzCG0QXdLxia5jAAr0RLkVAZVIHxTVmKW
	 z2o67+y/vTQqS4Qn5eCtRh6LqBP6xVyEwEZfQ5CqrFk4vxEagPCMEMeIsBwyZndxpywaM
	 mQBz/lPS9MC2y8Sk3xD3zAiC6/QM970UeSZTiEwf+tw7eAAApWHI7kaz6afXTbMXIaSOf
	 F6/5XESj0z4o5arxSNdipCNTrGFQdeGVfsxG8BTcEwMIvwk/yE4y6XBBVMfo4AZCJFasJ
	 1e/2VV5oAdzVscHjtsSnu0ig3NJPoWWizMp9Ze3eNSBvVCwXSVYzELnp9InMX1ytjmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797942604;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nVb9iLy9zwwlQYGc5+tYOpDBEZvZGy8T1P23Ovv7uqo=;
	b=3qunXv29y4WeRzvmN4U3y9X7yL2/yg3Rxc0lbsfBBVA+mvhtV5ZBWKVZBB3It9I4Z5tL
	 QBjbek5QspXkk+FS5aet+X9Sbu2jPlxaDDSQoosLhFzHQkT9ss5KUOVjItbSaqa1MBs6P
	 D13AGk+bbJ87uypZLz7iGlilq2RtnxEhN/EWcSuJpuGyAhFX+jdrLoSEkT7jKjyKCCjYX
	 oDtgJbEbux7xN0MQagXzcB/5FRTt/nCiN/DDXwj/mU2nrRbulSBEqsiRlhJ8gdW2r/V6P
	 9Wa3leLMJ+3pVSwyzl9uxVNF4fYNQqcCVFo5rdNDM5XFh+TSzck1Rs1ZOX8q8VoWuFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 50FF21F000DA;
	Tue, 22 Dec 2026 12:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942604;
	bh=nVb9iLy9zwwlQYGc5+tYOpDBEZvZGy8T1P23Ovv7uqo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D6r5plyuVipspX13x0g8h2Y7pNmKGKkVK78ul7pJjlFVeShoIV69ih69obDRUi8gS
	 ZEPs1GH6e4Oo+x8ybDy0pEn7YEJKKcql3tELg0GsSDdhpr9IL68V6kHN5qRvli6oPH
	 OMoYZxMPABEo4GydEIa/aBnFP0DV1S5nYUvq4hZDe7it5DwTolD/bDTX5BZ6gzgxy0
	 08SSTkULcSTqoi0L0RAeXunshxchRNeZ+icG8yZz+dXzh+JrndejvzwcOfbixvMM8h
	 20BDRU/OKZfyx0Yy7JOqhz2l/cZ+9SZZyGXFL6oXXKt19VO8ww7F3046kR14QYZ36W
	 +3L2c5BwzfuXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D128456789;
	Tue, 22 Dec 2026 12:30:02 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:30:02 +0100
Subject: [PATCH v3 1/3] fs/ntfs3: do not bound the vcns of later attribute
 segments by the volume
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-b4-ntfs3-extent-checks-v3-1-8e0b50817fc2@proton.me>
References: <20261222-b4-ntfs3-extent-checks-v3-0-8e0b50817fc2@proton.me>
In-Reply-To: <20261222-b4-ntfs3-extent-checks-v3-0-8e0b50817fc2@proton.me>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3576;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=eCiBRV9Yq7U6cMp0XdhEfn2vI5lB2WGMxN+t769CKug=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytXE9ft9mHH8xgkY3kuXBXSWKayI1fTwJDugT/qV/3v
 ernM0eqo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABORa2RkWB4qWp62xpZbVXY3
 n0XY2tOGyS8irZQV/7K43PqTmJJUxMiwgLdfNWa9yvFD82ff3mMxf63WpO3nekQS10YapW9/sSi
 dDwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Since commit 20fd9f64c005 ("fs/ntfs3: reject out-of-range evcn in
mi_enum_attr()"), mi_enum_attr() refuses a non-resident attribute
segment whose end vcn lies past the end of the volume unless the segment
itself is flagged sparse or compressed. Only the first segment reliably
carries those flags, though. ntfs-3g copies the attribute's current
flags into a new segment and, when the attribute later becomes sparse,
updates only the first one; the ntfs driver creates every later segment
with flags 0. A file that was written densely until it needed an
attribute list and was then extended past a hole therefore has a sparse
first segment and normal later segments whose vcns exceed the number of
clusters of the volume, and ntfs3 now marks such a file bad:

  ntfs3(loop0): ino=7016, mi_enum_attr

and every read returns -EINVAL, although ntfs-3g, the ntfs driver and
ntfsck handle the file fine.

Keep the volume bound for the first segment of a normal attribute. A
later segment that is not flagged sparse or compressed may still belong
to a sparse attribute, so bound its end vcn by the largest file
(sb->s_maxbytes) instead. That still rejects a malformed evcn close to
U64_MAX, also with CONFIG_NTFS3_64BIT_CLUSTER, so the "evcn + 1"
wraparound stays defused.

Reproduced on a 64 MiB volume with 512-byte clusters and fragmented free
space: ntfs-3g writes 2 MiB densely into a new file (three MFT records)
and then one byte at 200 MiB.

Fixes: 20fd9f64c005 ("fs/ntfs3: reject out-of-range evcn in mi_enum_attr()")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs3/record.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index d7785f9e8e0..050af1b0019 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -316,9 +316,12 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 	 * clusters) and must be accepted: "svcn > evcn + 1" tolerates it,
 	 * since "(u64)-1 + 1" is 0 and "0 > 0" is false.
 	 *
-	 * For a non-empty attribute evcn is a cluster index and must lie
-	 * within the volume (sbi->used.bitmap.nbits, set up in
-	 * ntfs_init_from_boot() before any caller of mi_enum_attr() runs).
+	 * For a non-empty attribute evcn is a cluster index.  The first
+	 * segment of a normal attribute must lie within the volume
+	 * (sbi->used.bitmap.nbits, set up in ntfs_init_from_boot() before
+	 * any caller of mi_enum_attr() runs); later segments only by the
+	 * largest file, sparse or compressed attributes only by the
+	 * width of a cluster number.
 	 * Bounding evcn also prevents a malformed value close to U64_MAX
 	 * from slipping through the near-wrap "evcn + 1" upper bound.
 	 */
@@ -336,6 +339,17 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 		if (evcn != U64_MAX && evcn >= (1ull << 32))
 			goto out;
 #endif
+	} else if (svcn) {
+		/*
+		 * Later segment.  Only the first segment reliably says whether
+		 * the attribute is sparse.  ntfs-3g and the ntfs driver leave
+		 * the flags of segments created before the attribute became
+		 * sparse as they were, so the vcns may lie past the end of the
+		 * volume, but not past the largest file.
+		 */
+		if (evcn > ((mi->sbi->sb->s_maxbytes - 1) >>
+			    mi->sbi->cluster_bits))
+			goto out;
 	} else {
 		/* Check out of volume for normal attribute. */
 		if (evcn != U64_MAX && evcn >= mi->sbi->used.bitmap.nbits)

-- 
2.56.1


