Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495236;
	b=08ydsx7HoTJyAB/azxvgAxna+3zKV0VkNtYjb8vcgdwQYcHpFKXH5AHkRT50JSxPkb/2
	 WqkeUDRgPrrFmkbQrmmCFizidHKaw6HcjhwOF5zvPHbmPitb9qjQxyB7NSzisLnSV6bN/
	 fvhyp/CS2iy7sOPROyt+oiOoTDotgurKjqIrWSd9FHKUBTt16Db+M17t9Mw9kgfvZqbk9
	 87t3cDEoMe+2NN4vza5udoDqNAw1IDyE478ZtCsyVx8+28vW3zV6Z42eQ2rp/C+9H4fAu
	 le239d96Yg+nJg/sy9Ht9noqjoyabewyXyAcqvrAkyC5PD068t/ly6yJeAPmYC1+k8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495236;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nVb9iLy9zwwlQYGc5+tYOpDBEZvZGy8T1P23Ovv7uqo=;
	b=wR27nhc/a8SGTswbJJQc40ux0J2r9hhtOd6zL6zPmyut1503cAtmn0ULKD4Lh5dDopwH
	 7bVBQYj3Tjt/a3B1IDxiiaeITqYxlZ9VRrAQ1NgXYyIzQtRRDB6i+sfluqNKRcq/GF1nM
	 AKh/xz/LTkRLx36aHkGHW0gJ0DL0lY/SJ1JMSRUt7iQBVXDCaciMQAmjdFzhB3RsrzVOA
	 lTYvlxpd8gouLQzIIHwoR+yMjBDvA1DtxptQTQWMkIzCYyGJ6R3c6o8POB0XjO4t24ySa
	 d6mU6aI7NT/rNoVcQPGkq1lzjfSjQIhKGT1EJlV5GSPaOJnNULbew0OoCq4Nxgw+aHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdA+IDyt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384D0606A322;
	Sat,  5 Dec 2026 18:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdA+IDyt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796495235;
	b=DYZQ8hHJzS0sYj6qUMicyUGk4DVfqBJuyjRpYTi/+druHliZ4JoSfBspddpNR/W6j3pS
	 iaymvU17ze8gaJ5ILq3rmgWSDZkJueXCPhZj/m62s+rmEOMr7KcxNt4VCmRk/6JFm9TGY
	 g8KzwVro9i/DqGaMCljekkm2FjOL/Ha2CUU5jbRnlJXs6FisXptv4L5rDIpnz5VGoqirZ
	 32O3lZPhEp+v1MYwTRqWj2TEpS7aoo4UCmb95hSiwXEg4p+9kDXI+KQeanIEFppw6fGfQ
	 ByMPvvksZZK8eH/JMxhISJiRVVcdELQuoTsddw5EmYTaCKzI5WtHZ3r01jLvCNWhKjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796495235;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nVb9iLy9zwwlQYGc5+tYOpDBEZvZGy8T1P23Ovv7uqo=;
	b=dP5u8HS4yUr+ZqdxXY1cysQu5QwKMjEyNZ3AQW6iwduamjn949xviy0GrgMWjEs7BXgR
	 kIYZk1rLzXlLtnbc1JEzFZvgpF3pb3dSczguCVXCxi+qHxiTVP4+sSEFZU5pInjHA11UC
	 e6mUdSvYKdvgbkBUQjht+UvT7xPIkl7+wdL9tKVwJ3lOMchoaSTGnUez601wSDeNPzxMt
	 BIRvOF3O/dMHiBmqRw+v6JYsoxKhWWQs2w1xCjUcVieBE1Vpi4YCI8Ae0QjPh8SjkCZ+u
	 yQQ2zwHn8H1tNURtaNlfJZrbpnemwP1+fp5OHwHEg4H6GJR6neMMSNeOvMzlZ8o33pw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 51D0B1F00A07;
	Sat,  5 Dec 2026 18:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495235;
	bh=nVb9iLy9zwwlQYGc5+tYOpDBEZvZGy8T1P23Ovv7uqo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bdA+IDytdZ6gNHMRqK7DfpJGUiKRNGhgtQzVk1ATpylI7FJS1S4ynaFWwFB9zZwgn
	 m7rrgYXXJg3V+Kz2JAtKMF2nPfUwuXV/jBqKxAJ7v4mn6wkHwZ3U0aiakEfaOZhJrJ
	 DkPrqFwsU6pp64UEhtoSr3qvgzFN55wjbKfpO9T0/lZleGiOZy2XyaIHWXOIELVAdA
	 20zAiW6MuOfc79E/o7LVsN4zYMDTtzTGO3V+jB0tz5JaanKlP09DYjdQd2PbmstfBl
	 TV/d/U6JbBt6zsVL0OWSkTkhc72k+NhIn+/H2DoTX99qJqWRajXhWNIt+NEJ2nYiRD
	 1L6mN2pdHUHQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D67CF50427;
	Sat,  5 Dec 2026 18:27:14 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Sat, 05 Dec 2026 19:27:13 +0100
Subject: [PATCH v2 1/3] fs/ntfs3: do not bound the vcns of later attribute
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
Message-Id: <20261205-b4-ntfs3-extent-checks-v2-1-dc320696db6a@proton.me>
References: <20261205-b4-ntfs3-extent-checks-v2-0-dc320696db6a@proton.me>
In-Reply-To: <20261205-b4-ntfs3-extent-checks-v2-0-dc320696db6a@proton.me>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3576;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=eCiBRV9Yq7U6cMp0XdhEfn2vI5lB2WGMxN+t769CKug=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyR8MZtX63+WggcW3svb2vhiSvPXrsl/XDlzNuk/zFas
 /Cz7ppTHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiIvjHDX5kb+yKVv4Ws3BrQ
 rij99F/f0osmi2UrVhZcSisW835lfJ3hf236v8TEjb65oecU//r7nO1Z+uBl6owTXxTXuQkKRAS
 bsAAA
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


