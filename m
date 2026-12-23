Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798025489;
	b=gmCShz8/LTtpbRKifoau0Pt+tamcge/5HAaUpt/ZJvfDRyT93YKVy5KZE1jKQsmEPJe5
	 kspSQT2k8h9Q4ApZwZKas4tQQTlxmrqKGCrQ0lIscyOoL9S74vBhLV5SGXJMkSXbHB949
	 OFVyHY2l6NWmRB+6J1+93ttl9JTP7grapKmLn4GLRhjzgM5DYP8bf7LIE+GQV+yBeNSJC
	 s449X0vcNMeRFppbsmZsKqRCrNXOHoqyiBew5yJHA+0sMN0E4gywSpPbjxJ3NK46m29xt
	 pwT28EVS0fJGw5uTxGZvVwSCBA6lxd0euvtJCfKq/pTRRihUKopIoVFA7t3/A7wJ98A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025489;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wb/XZ0030dhlzXe4HPEb7h3fbd/3ILNq/7HNyIcYx4w=;
	b=WK6uB38BaaCsD8HyUHUPzzuQ5OgjTb5N7NBVYLgQSqE8eiwmgfrN0I0+411i1DzgDQCW
	 Fk4pv3HbAsmwYEOQLh4pZEkePR0ld2/mGBjLNatyhp8okjQvOQTeM29Ow5e+79HG0gfxM
	 D1BOrkKAMsc9JPpeFVesGhC78XXsgSc7ciZX8rHC8YcIHXNMUJFvDoyKNUVlrHjgfHNOL
	 F7D1xdZHBJ+VSktJ9HnRtD7u9UO2zyMmORDYqYY2UXHyevC2Bg0ZrFDYexLOEWT5L1PhX
	 CNYbuyUtlcQ4X5qVVPbXyKHkAZrbXA5ZDlIJABeSLxc8z0mL4p5fWY8ZazTQ6cR3rOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEQXPuaZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2BE606A31F;
	Wed, 23 Dec 2026 11:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEQXPuaZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798025489;
	b=Qr5FzIehcZg3PuEUh72fW+5vweV6Okh+xKKShjCkyjGWTZQ653EhJQuNGmk/GhplKgcl
	 bNcw+h1j8wdQWqS7OggnmExdv2uTGCqLYSroppNA4SVbZ/JaRC9/OXg/SHXJE4S2NeBd4
	 7r7N59SG5cMpHIt+76Y5Og5rMux+9I2N11c+B0nGUco7i1cJgzkigpXkSmMeFx0V51Bd+
	 SbZpqf0tFH6HNdh5hHEnp/ZPihRfLFl5WqBrZr7yTpgz8aYsH8sdJT0HH13Ge9+E6Uy8p
	 67pgtUEx7KOOo/IJVdv3mU4wR4aG1t3y4dsUei37W93KdRwF5fxzWAbEp0K4Np8zliQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798025489;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=wb/XZ0030dhlzXe4HPEb7h3fbd/3ILNq/7HNyIcYx4w=;
	b=dNb0lu8Ygr3DEFs5okuKmH6vL+rLfqIjYgdyx1Z/Pmf3VX3TYOAXa6qxJ39J5JD9/wJE
	 ukFD80MGf++0BizqZleq0WqHbBovihwURao5EuBgvV5yeSgKNRlaM0ZVw7GY8EVMguN2r
	 1rP9j4iOy+7hNyC5q1hHjIk0K4iNQ2U2ybJduEBsNV53h9JpE+Hi93YLi8PUX3pkFllly
	 DydYqGXXPZmc26fflXlix6P+ovqS8dsKUuXd54zxL+T7jOVrp2u5LGHKSVdbCYI9L8wvH
	 8oeDoi0Kf+wD7ihxV5CHwjy7N6p409uLMGWW5juuQbiz9Jj8UesSJseS7RT6VhnyUOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D267D1F000D9;
	Wed, 23 Dec 2026 11:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025489;
	bh=wb/XZ0030dhlzXe4HPEb7h3fbd/3ILNq/7HNyIcYx4w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oEQXPuaZxuQSmg+8PBPZEJjRM5STiODxN7/x1rIl9TTg9o/0MG3B0Y6Imq5o9q4hL
	 Rrck+vU5CfrfwifRkLnloDGzQnvQ2UHluQeBkyvZALvp8edkfUgrj18/pZXEhok7Aw
	 hhk0QZm5wDQMs46Ou0hU2UeB8t5nr0f0a5ezojvdiQh0fDkBRcyZxRxW6rJ0enK5A0
	 fc+qjMcv8y6jmsPxnuZwr77cDb5NxDi/8yWFyrq3bl6MnKEJZ/MWqL4CwyiNFKZmId
	 fXeiYSV4/LYw5wRKtud+lRIwb2kDwUMje6J5+jAmFRisjQ+AA+Nds9wgkRh/QL/tdX
	 rTO9v9MTu9E5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D17756F55;
	Wed, 23 Dec 2026 11:31:28 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 20:31:28 +0900
Subject: [PATCH] f2fs: cache: rotate busy entries in the shrinker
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
Message-Id: <20261223-f2fs-shrink-rotate-v1-1-10d349fe96d3@samsung.com>
X-B4-Tracking: v=1; b=H4sIAA+xK2sC/x3MzQpAUBBA4VfRrE0x/uJVZHExl0ldmpGUvLub5
 bc45wFjFTbokgeULzHZQ0SeJjCtLiyMMkcDZVTnRAV68oa2qoQNdT/dyUjt6OaqyerSVxDDQ9n
 L/U/74X0/8Vnt7WQAAAA=
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Wenjie Qi <qiwenjie@xiaomi.com>, linux-f2fs-devel@lists.sourceforge.net, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798025487; l=2159;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=9/ntBytpT7DhMV8tLqEWxWBMg3LCsjXT7GeJcJg0sq0=;
 b=pZ28JCKd7tQZXRNQJX88kEFylan958PSwciLhA37V6sAUaBP8tjKmISo/4xBxqhnDoo9/3rth
 dptE+Jih4wYBAJHLrLOeT6LmGuhX3rCLq+p/0Scuxn/9OxgsdH5ZRQ7
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

f2fs_do_shrink_cache() leaves dirty, writeback, locked and in-use entries
at the head of the LRU list, but counts them as scanned. A call usually
scans 128 entries. Once 128 busy entries are at the head, every call
looks at the same ones and frees nothing.

Inode blocks of regular files are normally written only by fsync or a
checkpoint. In a guest with 1.5 GiB of memory and no swap, 1000 new files
were enough. Repeated reads of a file with 280,000 direct node blocks
then grew the node cache to 1.1 GiB. A program that needed 700 MiB was
OOM-killed.

Move busy entries to the tail, as is already done for referenced entries.
The same program then completes.

Fixes: fe1c66b4a6e1 ("f2fs: cache: introduce shrinker")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
35 seconds of reads, then the 700 MiB program, on v7.4-rc1 with the f2fs
files of the dev branch:

  1000 new files, sequential reads: OOM in 3 of 3 runs, 0 of 4 patched
   200 new files, random reads:     OOM in 3 of 3 runs, 0 of 3 patched

A checkpoint 59 to 81 seconds after the start ended the state in two
longer runs without the patch.
---
 fs/f2fs/cache.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/cache.c b/fs/f2fs/cache.c
index 5804691e3..6c0b52736 100644
--- a/fs/f2fs/cache.c
+++ b/fs/f2fs/cache.c
@@ -623,13 +623,14 @@ static unsigned long f2fs_do_shrink_cache(struct f2fs_cached_block_list *cache,
 			continue;
 		}
 
+		/* Rotate busy entries too, to reach clean ones behind them */
 		if (f2fs_cache_test_dirty(entry) ||
 		    f2fs_cache_test_writeback(entry) ||
-		    f2fs_cache_test_locked(entry))
-			continue;
-
-		if (f2fs_cache_refcount(entry) != 1)
+		    f2fs_cache_test_locked(entry) ||
+		    f2fs_cache_refcount(entry) != 1) {
+			list_move_tail(&entry->list, &cache->lru_list);
 			continue;
+		}
 
 		list_move_tail(&entry->list, &dispose_list);
 	}

---
base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
change-id: 20261223-f2fs-shrink-rotate-29bad57064f5

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


