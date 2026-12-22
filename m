Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942604;
	b=rjJp6FybjUnPJUxo+9oFjFmbTKk3VTTyXX0LylV938nDCCSdax5RA55rKLva1B9KDONx
	 FzIWe3KZHbbZIr1oC2xZjSeb0Megb+nz4K30eGBtmIIicsrJNdtmynvY7hTtR7JqA2869
	 z0FD7c7z6oKqhL2hEId4RM07IaMcKT16KAWX5PNEAfANLP1c/gRQAYJWD8rvhqeHozxCi
	 BQFbonwJAhQ4H1KmQbinu5hpTlVDsx+Kn2F+aw8aY0kQzrxnX1YhGVUE5h3yHmWvh0bV2
	 Y+48YegiAOULu5GRRo+kJfW0bZb3zUztP5x0IICqeRxDpLWH+6X6m4jDWgbF71V0uJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942604;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5tv2HVKqPUWuZvazmWBiAapRLAPbopdt1SUBNrjcxOM=;
	b=A9fcewRndJM9oW6GFS+M0/NXyuzQ45hwGkQNHcebdfp7PtGpclW1qrBLGH7TlMUV5CrH
	 pJGQCymsFWOGcSBeEW8XLQrKFcUULiHhHxox8lwtL6h6Q1EvjHbmxPe0H3Apjkre2ap/Y
	 pgP4UHJfBFdHXsgDwWDBaq6prlEZyziw8wj8p8PJn5kgNw1gEgUNtbBjETrmIKD7plZUM
	 TWN25oKcHDePlJ5jRbTM8yDQfB/NVFsrvt3ShyHe2EKixWIAskcVxnv2p6Ushd14vVxtv
	 9Q/Dh3S77CQcQAU+qSnIZVH1zjhlYKZ/1ehHpL2A8pAiiqehryW0J0AAtAgyYKxcEGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbAA+bZz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84FD606A688;
	Tue, 22 Dec 2026 12:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbAA+bZz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797942604;
	b=jV7ZGWbjJV/gPB1oSasu49YcLXbMo/14YDLYxCGIVJiPpIs3WM65Y1I6icEun9iNXmdU
	 GDavTjSabvtW6HNRwugjZlOFNA1muIWRijJ09g/6HYg6yZR1fr5eIMdWLqhjt6MLXwVSB
	 ck+/T1LSr4QXAHNEpzLeh0eCDwRr4b+O+QNz7ygYZXqg6S8J4IWNSsr/T376UIFL2YErV
	 sKTs2EbCjafYEodmNuj2HHUiCFm11uZ1xSBS0LtZdFjoaNHK7Xn32qZBmr6/ljW5WE82C
	 BvHulRgDNv58oGhms1fKSsGf3sqvghmri+ZMKDQd6wvdh38habcxR6hHrgaJqHU7sdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797942604;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5tv2HVKqPUWuZvazmWBiAapRLAPbopdt1SUBNrjcxOM=;
	b=f33awalKUqXeNaLCMb1VT+D+lLetDvXTgFPyoyVmttGIUsIP47KyCJbFMa8zBjPZPeTG
	 OlE+R4OxcWdpGyb5BNo1n2dxR2M4GQagFzdNOyjuLIfCtpd8pKkLMjwQEkjo3yVXXuXQP
	 8px3PJSQx4DwD9K/p4U4o8BvLB3K50Xa+EVj7q6t2LHPYihOzqeic7rWpBqNEGzOcmc3A
	 e+sIL8v0aW0ComA9X+k9Sy4zJxuntmZHkw8UxxDbAxK28JSwJ2OUnj5TNf5pkeBSM1rX1
	 WzJv2uGXu7Eva6MkEQDNSHvLkorI9xisKnhVQa5sg9ciNITDZfuCqTG6RkcLaSdi/zQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D50B91F000DC;
	Tue, 22 Dec 2026 12:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942604;
	bh=5tv2HVKqPUWuZvazmWBiAapRLAPbopdt1SUBNrjcxOM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UbAA+bZzJ+4cGfK2WgQrdQgwFo8NRW4cYu3A21WI00J2sNL2edWc4E12IxZGkO0Fg
	 OdmfMDEeOMYU/2AP6Lk+JxwKc+P6sow8kT68x8kNGN0plJdGjlSWXSixwuup4OX/BI
	 o8LNL/2ncTVc39qZRndd5K1/amAF45/Zx0my2acLmqOyM3y2xG+wN9MzpIZUNHkHZc
	 I4wBEcvT8Hd3FBqZL4uFmfUK5jZ6u0MBdqhATi6XNuaBtK3s7xyHZibKV57mLVWZQa
	 kj1u0jyXg1EoIZ5fB2ru+JeNyWrS/z6zgZtbvB2qNpoz6HyjLT5Fpcmz5RJiAwsD0z
	 buKi2TKm0oIQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6199556791;
	Tue, 22 Dec 2026 12:30:03 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:30:04 +0100
Subject: [PATCH v3 3/3] fs/ntfs3: do not require compression unit 0 in
 later attribute segments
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
Message-Id: <20261222-b4-ntfs3-extent-checks-v3-3-8e0b50817fc2@proton.me>
References: <20261222-b4-ntfs3-extent-checks-v3-0-8e0b50817fc2@proton.me>
In-Reply-To: <20261222-b4-ntfs3-extent-checks-v3-0-8e0b50817fc2@proton.me>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2143;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=xNRKFHy9pfUErH3/4kbcMCf7k3oAwwGKN2MkgLLl1dE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytXM+LTS3WxzgfZs+9OXXyK6Ft70yYys3iZvhkb5hjx
 qX476VURykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACYiW8jwV2TxY6aqyskKR4xc
 FHu/TGlkbdpvFSXkHeevpOH2W/2JIiNDU3fP8e6W7YsSthao7b/2d2LP79LfG7QE84MX5Qh+0Wp
 hAQA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

mi_enum_attr() requires the compression unit of every non-resident
attribute segment except the first one of a sparse or compressed
attribute to be 0. ntfs-3g (libntfs ntfs_non_resident_attr_record_add())
writes the standard compression unit (4) into every segment of a
compressed attribute, so a compressed file whose runs no longer fit in
one MFT record cannot be read by ntfs3:

  ntfs3(loop0): ino=7011, mi_enum_attr

and every read returns -EINVAL, while ntfs-3g, the ntfs driver and
ntfsck read and check the file fine. The segment was silently skipped
instead before
commit 2afd4d267e6d ("fs/ntfs3: Mark inode as bad as soon as error detected in mi_enum_attr()").

ntfs3 never uses the compression unit of a later segment.
attr_is_frame_compressed() and the other users take it from the first
segment, and since the previous patch a later segment is never taken
for the first one, also in a record without an attribute list. Check it
only in the first segment of an attribute that is neither sparse nor
compressed.

Reproduced on a 64 MiB volume with 512-byte clusters and fragmented free
space: ntfs-3g writes a 3 MB compressible file into a compressed
directory; its $DATA takes three MFT records, all with compression unit
4.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs3/record.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index 050af1b0019..b24a7cccc78 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -381,7 +381,12 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 		if (tot_size > alloc_size)
 			goto out;
 	} else {
-		if (attr->nres.c_unit)
+		/*
+		 * Only the compression unit of the first segment is used.
+		 * ntfs-3g also stores it in the later segments of a compressed
+		 * attribute, so do not insist on 0 there.
+		 */
+		if (!svcn && attr->nres.c_unit)
 			goto out;
 
 		if (alloc_size > mi->sbi->volume.size)

-- 
2.56.1


