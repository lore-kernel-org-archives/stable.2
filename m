Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798109317;
	b=zeH1GwygHxQJX7B4b8i51yyiluDxeAufgSwyh8yAgLZPC//O6R+MnBg+RpkWcJeFQLj6
	 43k6nwU9aWGeZhb4XC2rSNoGGjs/dSW874C6EA+zzAhCvlsrWpL09vC+vJL5irNLEXX+s
	 NJmZgkCsN2LH4fM+Ifob6sSF5UZV4GJz7Lp4xBRhSkc1jPGVaAKFWVP3lv+9zGc5MShD2
	 1Q/Bd/7aUD6mGlrQx0P/0IXwvWQ2A/x4CtoIXG2xz5xbtl4tqFde7R2W9kvfoJLjimlfL
	 +DksY8iGZ9yHbxexT+F736hkFW1tOan1q+L1WJ8hEQzuSyQmARtk//BImkt9X2AffQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109317;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qGLg4Q3vzSpMg6Fot9xNKgbWcFtgmejnOnTt+1XEnNs=;
	b=hIw2Lqr0fpQKTonu+kAw18VQ2SNEzE7rWHV4HxS+Mhs7gkMc53Ym6+U2atxEyTcuj2KQ
	 2f4iCWUkom99qzgCm4wgCpTck5MGS0W2lhgIarVTzw9AFHn7FL3j8oiYqiqx+91HRsx5S
	 CMCpYVpLt7c15LR5idMceJcIUKk8VaXjQF00oakh2deQAAtQwcf/QCWTH8pzs3xeejaia
	 SgmDBbZYh7bd7eXVdQBz3uKiAiuX8qTuHxP1oNEA0zXlu9d4sh/bihdHvB/DxXdGW9QR0
	 Nf3cuq7ooTc/fAX4DiDyn4US1LjJkb/npJMAR3w1YE7J5qZ5mGE9YRMBlopOGYGZ+Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jw8ffQMD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5C1606A33A;
	Thu, 24 Dec 2026 10:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jw8ffQMD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798109317;
	b=lKASfZv0AvjwG/aN/fPYQhm9ODPlicR0H+FHcb90rEjx0MOWclacB9g6FMfNOfSIyZfi
	 HLrSoSC7lxwvEl+l7upbzQQv+7dXZdxsDL1OctFg6/28wegBxm9AL268ZWS1NNh+Gd4jJ
	 RHPgBKbmFNBlU3yOZp68ky5B4pFs12gi2KAOQTgZGq/a3zIjG00YipAvIm4jri6g5q7YK
	 wuwdD31qeNy0c8QziwDeO5ffJ989tmxLWaLRCsRrP8yOZ9xTqpDVkRvnVgmWcldw/pG0g
	 GUCXyeNHwj9AZijw28Btld0E00QDqCm40dNKXt/heL5X12Bw/EQp+mUPkfWFZnQhOVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qGLg4Q3vzSpMg6Fot9xNKgbWcFtgmejnOnTt+1XEnNs=;
	b=N+0DpDHyEOMIgMCeCBInMSRklwKQPCLQHJErMrCtvfd1gcUZ88UcSHdqr4UizetWF0nR
	 E3ffWwazlW4SUFVyIWlD+RVVtpWTKXuN5tJNdpR65nhn8ArhI26GfRv+JIrGiM7am1Pze
	 asQLBRz+do87g1yELjt6Q0GLDaE/NnTJtnrgt50Dj5rJ/pkHxqkvpLUSkua0MQVcPdBm3
	 2q13gJxEG5Pe2uhiDy1oKgBfVYj+nDhMcpr8RVUUz30XLS+NZjHTeFH+ELNSy//t/Kc4F
	 mfnuupmkNPxgHpqKqJuXsXaI1A0bJaYqd+XjUaLrLBmEXXrh50UPdiZrRBwlBgVFG2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B3F11F000DC;
	Thu, 24 Dec 2026 10:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109317;
	bh=qGLg4Q3vzSpMg6Fot9xNKgbWcFtgmejnOnTt+1XEnNs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jw8ffQMD/KS0a9pAbXDm25nloMW2mqNoT9VAI1MzCkfbc7eC5o0XViCSeZb+z4jxA
	 sskI2Koi2MDX6tCCD1/pMB8wAfgKGDPOl9Fi5Vdz4wOmPxTtIRLtdHqGbPb1eV3MpZ
	 6gcKQwNMt3ElxRHaftVeBs7V+cTOhzd+KXM0tD1L4kCoUQl9oyxgmmhGlGmFSy4iCW
	 Zch2yWqXWxoGgtXdy9YCNq3tj0WabbPjN7zN8e65ryrVDWb9AvVwGktjuhn8fDkXGi
	 6YzeYCvbUkWVgjFUdOmI28qsCNKj5id94EeDxNDydLWuNIXCtTgdtsNASyU4wdhhxv
	 WQlbCfD0T/znA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AAB0E574D1;
	Thu, 24 Dec 2026 10:48:36 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 19:48:37 +0900
Subject: [PATCH 3/3] f2fs: keep PREFLUSH and FUA when merging node writes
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
Message-Id: <20261224-f2fs-flush-devices-v1-3-f3429df74774@samsung.com>
References: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
In-Reply-To: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Jingbo Fan <fanjingbo1@gmail.com>, Daeho Jeong <daeho43@gmail.com>, 
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109314; l=1789;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=GCinYUNRKVQJff1z0YFeHZha/fmOyqLXA5j0IFu1EO0=;
 b=2XvP6MhrjCzvw/dM3ciQS6Kgp5iXVa6D3PjcMYWPuhFPmiVtpUmc4ATuiyXkmm6Fj/SqDEi0W
 DcsoeaqswgrACBiztaI7ORwKp0Eq7CtElTvbxkIF5ux3oYd3XuxpGmg
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

The last node block of an atomic commit carries REQ_PREFLUSH | REQ_FUA.
io_type_is_mergeable() ignores both flags, so the block can join a bio
that was opened without them, and they are lost.

A power cut can then drop a commit that returned seconds ago, or keep its
node blocks without the data. fsync() with fsync_mode=strict can lose its
flush the same way.

Set the flags on the bio when such a block joins it. On several devices
this needs "f2fs: flush all devices before an atomic commit" and "f2fs:
flush all devices before a strict fsync of new blocks".

Fixes: 44749759d5e6 ("f2fs: merge FUA command with the existing writes")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Of 100 atomic commits that write 4 node blocks each, 100 sent no PREFLUSH
or FUA before, and 0 after.

In a QEMU guest on an NVMe SSD, back to back commits of this kind took
58 us each before, because they did not flush, and 1.4 ms after. With one
node block they take 1.4 ms in both. With 20 ms between commits, both take
about 0.1 ms before and after.

f2fs_submit_cache_write() is new in v7.4-rc1. v6.18 to v7.3 need the same
lines in f2fs_submit_page_write().
---
 fs/f2fs/data.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index c952c526aa..0e76f20150 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -1530,6 +1530,9 @@ void f2fs_submit_cache_write(struct f2fs_io_info *fio)
 	f2fs_bio_add_cache(fio, io->bio);
 	F2FS_BIO(io->bio)->entry_cnt++;
 
+	/* io_type_is_mergeable() lets a flush/FUA block join a plain bio */
+	io->bio->bi_opf |= fio->op_flags & (REQ_PREFLUSH | REQ_FUA);
+
 	io->last_block_in_bio = fio->new_blkaddr;
 
 #ifdef CONFIG_BLK_DEV_ZONED

-- 
2.43.0


