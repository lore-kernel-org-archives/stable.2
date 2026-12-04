Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419888;
	b=e98XPSOuOoO3cWulKcoxeqvi1Fv6nFFvkYoW1oU+KlxevfRyn9fNTh/isDztCrbc4+97
	 ewjXaiCGWS9ZwNb8aQ2Cuhy4tqKXlJ9b/6lvs7BRadrzJWMQcoI/Ni8oGDqyS0DFctwbD
	 i7C1zVzmzxALdvAfkJRLAsQQBMy3JNaRr5aujI61sA/od/KDzkc267LHC/GWDEF7IqcuM
	 gJPSlV3/KgWvDEA5TPAnjxza1sePnXicyhU4jeYB8d0+/I3TyhHTyReil4XKgRd9klaNB
	 npgv4bCHTBIwNGpUcJU0juhmZ5c1vy02xEUaaMB3Um2BAuHi9W3DiZ5LCo3FmpgMj7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419888;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w8phXNogFXxbW7TqRMzMeWVefzr9ovO2hapboPcjgPU=;
	b=pF4ZU0TZqkj0p5EF/WcSGKZcObHZ2xYsBS7jWVZueoJkj9YMSKCoOMsa83NoTYhcxkD0
	 hbYdSYtpe1wzmTkfa2zrmp3Xd1bTim0CA7NRVtl8wYhMWBmL/Zbt1XM2av6/j9l02806Q
	 mtlIsAK3Wwhg9i54S7JPXmg4DFaWEdTeGZhLDlPa7KMWX9Iyp70gnlrVNWbIhyACW35SG
	 Zj+FRfYEbhmsSEcmtNDBrfgSefciAooZYUO4XFglgYj+98a0NgDgqEQr+1sDOY85nsQW9
	 AMb0ANFYNv857WGuaHS9o8SZgG7eok3USPt8TwZCPeVtTpnbNUiH3EIlVByi/NyuwyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtTw1XSA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45F0606A322;
	Fri,  4 Dec 2026 21:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtTw1XSA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796419887;
	b=ER9RyW0esastviJGTzBwMEzPzEijG88tPLM+EWrXIl3xPvQvOc7QSGq43PtiB6Zrf+10
	 sGXhdHVoUVESeGfxmhuWcX+fp+in1KkY7Vh7S7FMcCVHQpZ2SLYY0oWdQXoGUzkeFexdC
	 uZqidmORZM7AOaMynBWbpcLWXtDD7HQY9mRwvDWTT14iH5FUqaLUCreZsDGQcWSPoppnQ
	 kGvBoJR6AGGDdEaPJmnnNWBqXYuI8G6gHrVNb0OYE4GFnKgEDQSxwIwAdTd1Ms6P96ipz
	 hoSl5TNbay+XRlV3R4kighRzvnXGvH7xWosmfq5s+cVNcTLt3X/EYOwzNMsJWNfHL2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796419887;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w8phXNogFXxbW7TqRMzMeWVefzr9ovO2hapboPcjgPU=;
	b=VRRThiCdjYomUWQsf5NMOofIdgs51qz95N1B1wLhaWODijPjcGtTpYxqxZ+RCsoHPEuT
	 nay0Itjk3Ni5Ai1hJl4+dW78Dely8EoVsWm2FpqZY6xfk9D1RxKZhiL0Fk7zcuo2/dcTQ
	 SnRc1JO3juIiOcU/ZS2pc9N7JTiywyZIk8E+QYak+ZHVnbIpH4taYkedpLKHSiE6K5wXw
	 FKpWmr00uKGtgazF1H2Wg11wO7CNLWAWYOv252cBBrD/6R2M/SqD0eJSkuRlYFVIJQ9Z0
	 Urc4HRzBn61iSGQGUAzpvkbqMz9wqL9+XkxrTfWmq2MHkdykx6CSuB65xg2/douiFLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 340251F0093B;
	Fri,  4 Dec 2026 21:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796419887;
	bh=w8phXNogFXxbW7TqRMzMeWVefzr9ovO2hapboPcjgPU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PtTw1XSAuUbAm5OTDWtKjA9+BQqAbM+2BHb1Y5FHbF1Rf/eNkqe8s8o3LpRBPZMFF
	 QJA5Lqr50wNAk9gSR0do5vIeZq7Gs384rzlhnr8lXFiZrcmf3csoIUkX+SZYVe03Tu
	 gagAcsYiCoweoAWQ8DpW0QKM5my2jILmAf8YKbEjZ/UeHiPkRIX53GGEBH0mtO0q9R
	 pnUK70bDncSY5gfxzUERr+YpJEa4rdZkotqaZZ7piK2KGgI70rYp3OCfdg30lksCW4
	 CtD0O7Unu4q94b312rVYT99b61lks7/h/eCJw22VeMOz6U2gm7775A7XQl0J8W5xA4
	 BTI8Ci3l3KZeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B77C25004A;
	Fri,  4 Dec 2026 21:31:26 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 04 Dec 2026 22:31:26 +0100
Subject: [PATCH 1/2] fs/ntfs3: do not bound the vcns of later attribute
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
Message-Id: <20261204-b4-ntfs3-extent-checks-v1-1-646a5fb09b0f@proton.me>
References: <20261204-b4-ntfs3-extent-checks-v1-0-646a5fb09b0f@proton.me>
In-Reply-To: <20261204-b4-ntfs3-extent-checks-v1-0-646a5fb09b0f@proton.me>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3602;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=qEU43gwE8KYORvW8AobiGl4q5FUsQQJSNy0WIhF3Tx8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxhQ13Fmo4MXjWFJQd/xdzriV3GfcGiNo/9dt+pV6+nN
 a+PmeHUUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImYBDH8s3iocf+FlbrG+gl/
 l6vbT/BbFftWYc6Sv4HH9ha4BG3d0c3wh7fVQJs/UG62fN/Ui21bdzf9tGU4YHLjh6Gr3tHPcTe
 0uQA=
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
to a sparse attribute, so bound its end vcn by the largest sparse file
(sbi->maxbytes_sparse) instead. That still rejects a malformed evcn
close to U64_MAX, also with CONFIG_NTFS3_64BIT_CLUSTER, so the
"evcn + 1" wraparound stays defused.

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
index d7785f9e8e..7669db5314 100644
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
+	 * largest sparse file, sparse or compressed attributes only by the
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
+		 * volume, but not past the largest sparse file.
+		 */
+		if (evcn > ((mi->sbi->maxbytes_sparse - 1) >>
+			    mi->sbi->cluster_bits))
+			goto out;
 	} else {
 		/* Check out of volume for normal attribute. */
 		if (evcn != U64_MAX && evcn >= mi->sbi->used.bitmap.nbits)

-- 
2.56.1


