Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934233;
	b=g3ZYbTZk+T8kfK1BSi/Rto2+b2g6dX9OrpnvN9+fJxA7rQcXY+vbUfN++3XloC2K0Cvm
	 3BiilmhgLtHFiYu8jflf8/P5P8sIGC1A7lAqGazGvtbKDADd5xCjvqMPqI49NJX+u2Bun
	 xS5EPs4ddox3t5e/aQZF31iH15DXxhANycxoZ3l4A92mmF8AI9uLyTxwIm7baBVTEKED6
	 9+eumPIA5/YYSLajzWSC++yw6+vme5A0u7VOTMfdB8L6xF5CBn3B0ltsd3MFla4k3PT9T
	 sK3UZpjlsjUph6NbcNT8YGMN4OTrqr8xbDX2X7P0hDoOHYfAv+ejuYx2/j33Jf51qzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934233;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=74N8o9/xIPKhSR2kNsS+RukTwboKMuerEoI+KjqGcW0=;
	b=DDpiUr6hR+Y18LCPSS/b9ov8hFGu8DL0s4lLKyBPrHuARb5sqGKjCUEE53LVEFGILTQm
	 s0i2GEAryfQsrp+C0hYQotxl3eZvhfZfbyNTmi+88PdEiaViy4SBvcXdZfuk22usI65hp
	 OJ2lQUKTqDUTdMFgQQUFeiDGoEyoKFvHzU08L8nM9gOc9QI57aqkQJxtPQWzCIqOWvxi2
	 DWldWIuZcwLInYRKIGox6MrmblEaeMNsHLNxRlN6dCKoK73RQ63uzeX1GqGNgT2xZItst
	 pCS7oyrKOwvO5sxEKFjPK0u36hCQku7eBEiSQdozuiJCeAFSUNxOrWWgiVts+zN006g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfAXPL9N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72806606A31D;
	Thu, 10 Dec 2026 20:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfAXPL9N
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796934233;
	b=tI6hv1Zm65eKjDZovKJjT8P/f1o3ksceo6xb1VbcoAKMZVvrNxMPJnX4vTh8nBI7E5XO
	 KpXIUOIc+xg6EPVIfUxCGcYC3OAmdgFAgtUwsPXn2vEoljhDElo9fp+FI3JY31CmyBGuY
	 xBo7b2FKpBlK1f2/hzGyKQrAUY2Asokcz7iaDtD/llu803dQl1mmy4DLcm84AfASkea0I
	 dioebJJUKIrZJSSvWloX9cXD1wPX1EXBKjD9gOz3roIS9N2atBxWj77PesSmMo3WQLgET
	 SMmskBpuNPRrru41RiWYsKSpnuUtGIwzmw1TPNEiGFPrQrwhQrWNrWSbeIyt+1ubaEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796934233;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=74N8o9/xIPKhSR2kNsS+RukTwboKMuerEoI+KjqGcW0=;
	b=R0X9a7jm7J+vroyQ/RUhLdLF4S9AS2Yk2uDDWmK+nZEwwEM0vXwiG6/KgKuS3XRtkDxy
	 DjdxrOw/tUN4vL75HAjsCF3UCx0cFyxvQXe8oAvQP+miOOWK30HUYGw8yGb7EQVjqKb6d
	 VQqDbWKg/+EMJO8niujtYjRol4A+HqDsq8H6lmynR8fhPYDUj06WIU7JYUP4TmZcGEIV8
	 SrsJlnJ38n42iBCRUDpe/DveHN1wwkCDSuWDyD5HWkp+TfuxdDpUv8p5vEHYNR2CHQDoI
	 XG5X3djbL3bgL+G66QkBGJ4hz7IWksS5BWrgASI6Yyu7/0eF3Ts49KMNmqijCsIE3+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8AAE71F00A04;
	Thu, 10 Dec 2026 20:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934233;
	bh=74N8o9/xIPKhSR2kNsS+RukTwboKMuerEoI+KjqGcW0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mfAXPL9NYxqkikUqNkP66ZsY+1SfUv/VeD33Bkj0Ay5QFK0FKMIHZUTv17ywE5o2V
	 xPD2+tTlDQTrRsG71R97XYviTTv45UVD1WZta8laC8iIa/Wp+1TmYB+jJkgOLwDy6B
	 hzk0ei3l9JTRe058Lkr9ttgagpB+JUtmsAjGt2CAeVllE6uS/Z4U+Rfuy8O4KQG7JF
	 Xi969+8GITIXGoqN/Q6dFOuZ8Zovv17EIDKCiRHXA09A/4Pidopztdv226kKrL3j1n
	 dYs19LVP9Lwv1HgrRGr28GY7inlEFteIXjzEahAMZFi/5DwJUCrJGPz/2BPUtffdDY
	 Bcs6qW75TWfRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E00C4522CF;
	Thu, 10 Dec 2026 20:23:51 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v2 0/2] ntfs: zero the old end-of-file folio before the
 file grows
Date: Thu, 10 Dec 2026 21:23:50 +0100
Message-Id: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OQQ7CIBBFr2JYO1poQltX3sN0AXQomAgNYK1pe
 nehxq3LN/l581YSMViM5HJYScDZRutdBnY8EGWEGxHskJmwinHKqhZc0hFewSaESYyohDIIuCR
 0AzSs5V3V8YZqTbJhCqjtsttv/ZfjU95RpaIsCykiggzCKVNORX7eP7isLANjY/LhvffNtIh+K
 d3flJkChYHXjWxFTWnFr1PwybvTA0m/bdsHk9QXT/kAAAA=
X-Change-ID: 20261208-ntfs-write-pagecache-extend-7286909671ff
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2533;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=ULjU5d+quy8HB+EUdRfA09GOyplHk+9oAhqBCLDtYgY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxprrDllZpS37XffzzEGlp7TI27de61UwvvT7juf2Hzx
 N03Hn1Y1lHKwiDGxSArpsjS8f9GiE/It0/L4rT6YOawMoEMYeDiFICJTFJn+GepL3j44r1339Zr
 zazOqTyxYom/UMv23bdkthqG/ZA72aHFyPDv8l71MIs4zwKtSo+1t38/Cbrhwqjcv2nK3co5yVw
 mj3kA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

A store through a shared mapping into the folio that holds the end
of file can be lost, or bytes stored past the end of file can become
file data, when the file grows. Writes, truncate, fallocate and
the stream write ioctl raise i_size before they write-protect and zero
that folio, or never write-protect it. Patch 1 fixes writes, and
patch 2 fixes truncate, fallocate and the stream write ioctl. Under
the invalidate lock, both write-protect the old end-of-file folio and
zero it up to the new size or the end of the folio before the size goes
up. They keep the lock until the size update and any zeroing that
follows it are done, so a later store waits in ->page_mkwrite() until
then.

The reproducers are in https://github.com/xerrni/linux-ntfs:
tests/eof_folio_race.sh, tests/mmap_eof_extend.sh and
tests/mmap_store_after_extend.py. On ntfs-next they fail 48 of 101,
8 of 265 and 6 of 95 checks. With this series all pass.

Changes in v2:
- Write-protect and zero the old end-of-file folio before the size goes
  up instead of unmapping it after the size change. v1 still lost
  a store made through a writable PTE between the two size updates
  of a write.
- Hold the invalidate lock across both size updates of a write.
- New patch 2 for truncate, fallocate and the stream write ioctl, which
  had the same window. It removes ntfs_pagecache_extend().
- Patch 1 now has Fixes: b041ca562526, the commit that started raising
  the size before the copy.
- Write-protecting avoids the read faults that the unmap of v1 caused
  in other mappings. A 100-byte append to a file that is mapped and read
  on another CPU takes about 800 ns, against about 650 ns without
  the series and about 3800 ns with v1 (medians of 10 runs
  on a non-debug kernel).
- Link to v1: https://patch.msgid.link/20261209-ntfs-write-pagecache-extend-v1-1-d637b8a31106@proton.me

---
Ernest Borowski (2):
      ntfs: zero the old end-of-file folio before a write extends the file
      ntfs: zero the old EOF folio in truncate, fallocate and stream writes

 fs/ntfs/file.c         | 74 ++++++++++++++++++++++++++++++++++++--------------
 fs/ntfs/inode.c        |  5 ++--
 fs/ntfs/inode.h        |  2 ++
 fs/ntfs/named_stream.c |  3 ++
 fs/ntfs/stream.h       |  1 +
 5 files changed, 61 insertions(+), 24 deletions(-)
---
base-commit: 4c99144c5e44ef57c3f620b0e0451f6e61780800
change-id: 20261208-ntfs-write-pagecache-extend-7286909671ff

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


