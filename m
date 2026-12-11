Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797028282;
	b=QEia47Sw+GH2TAykb6hNLDOFvvuSFrUAXjhsnN+AjAA6++k8urFmE08F2Dfk1IMs3Fs6
	 2vzOwAYWpBpgeO5VywSkCRg24Av7dBZc2hNswoQDgr4wSrny59Wvn6TTvxy6BrPvaI+sR
	 GPWFoH2DD/+O+6+6k81L3SL3zEcJ57p9VrharImbLWyFLkvSuaKvWTZhvfislTuorbkRg
	 teUkiTdtPlHP2zTUsA1jkf7c3cyo3fOpQoIfxV2qz4TfwwaSMhoJpq8IeksqhQFl5mCKW
	 i0F+q8WcGqK+v/tIDXxccYoBh+txEnfYWs4Zf2PhPXxuA8dsl5pKFqzHWeBPs/BXNwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028282;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Yk56xSgmfmHQpC9b1KNyHhMlfeFBtyMJC0CyOYvGYE8=;
	b=mwApVMRsNy0UFAOFoLIp/SG7+Huklp7G8j3bfy/BBnSz5Z4kfCeRQ2wB19SGg6OKeMBh
	 Uhxxe4ouTrmOk32bvskwsSH6f2c4tw2HAeSIPhkEubEoSTO1AhizrNQPkiW4sNRPuOczr
	 LKQufJIXsgnR+cIU5gLfm0VX4SA4X4WCRrzkVKv881+nQmX6ADIgMK5jLRrrSgEDo9G1s
	 lQyjVwH0P5+N/yh3bZAPJzsPwWbz85NlPgfybQJwzpK3H/BqFk+GozqZeNReAPqNCww1i
	 t1ee2/wQ1Q9mi00JyI9w5NPYZLDmRhtgUBSrJm/3gNQow06sowOfVBoVkcIZnVP48kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJJmLhCR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5816606A31A;
	Fri, 11 Dec 2026 22:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJJmLhCR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797028281;
	b=HxApbO1U2JdBGw+GN6hHulaTDlur9PyMt2u+F8A/SrzkRAoD7Y2C82NF7dR+6cXkH42O
	 Qi5GNDWu4GpVc4QhFUNQ9vWxfqv1bouznF91EdKsFL5Q+hw64FSH3XcH35xigah1R+Jap
	 k3Of8WvzL422I2DFH42UAgIg6E6+2dRfzibqPsc7/tXLHORVVVEZmWyjn1zvGpybwC5BT
	 W3W+57ozRVC4QHz9fEObhy5eLSJQnZnuX+gffSk22su3OpXzJNKZRg3xWV2IK5unVpDb4
	 yJPOwv3cCJRmpypefCR1ruY7ddchtBVSTac1e48L3agXuWaOogKc7StIIQFSitZhdTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797028281;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Yk56xSgmfmHQpC9b1KNyHhMlfeFBtyMJC0CyOYvGYE8=;
	b=fF2LqTnR+hedqsMpLs73WD4vAJvCIbPPxdtfQIizB1kZv2ZPbhluJuWeUZTDI7quMmvd
	 aLwmx6dTlvtL41PvuCZQum6w4SU0EHV5uZ0AtLIMPJAzrz5DRYTkk+zE7geT2bmrvYElE
	 k/DdXTnsIa/GIif1cGbSFpY7rNPXncVHgLWLXuzcNosDKAZmjlQ9st+/KJ9+7uU2xpekj
	 9qmWhemKkigD2ifPEV+dwCQXVJevv6egV170YUqfeivZvuh+a/ywCSbFAxUBgvSFWvfnq
	 1BQAgIdjdoumF12a+VLUhJmacBI+1vvgZiyz6z214X/pQWh1InaVRWxN7788ZQbiPKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC60B1F01562;
	Fri, 11 Dec 2026 22:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028281;
	bh=Yk56xSgmfmHQpC9b1KNyHhMlfeFBtyMJC0CyOYvGYE8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EJJmLhCR4ambBK8rtU1aiO3Gmrz6JIL1cUEOxI51PJbPQFpd7vG+osqPZT/36rebW
	 d3nHB7fdkByb1WAqsiFc/VCbpe2iohbrj0XpL5sBQMpXfmERGSbc0+zcs3TDmU0ve6
	 DP78lZ3q8vgoKxHKN/fGzZMvU0iieiqeKmHdOmem8D0PvMlm/QewZ7LW0KJi5Os+GJ
	 qVxKBGONvylOZ+kEYvF4rNfPMUDm5X2TY0C9R/xVNHWKvjLzhlykKvT9FgHhNf5Fps
	 DgXVE5kJ5LS0C1yzB5/ZRFhmDbd5jZt3Qknzy/ggK6xrobbvdDx7HhvE5S7G/DbOXY
	 o+YYCuAONUJGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 529C252B3E;
	Fri, 11 Dec 2026 22:31:20 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v3 0/6] ntfs: compressed write fixes
Date: Fri, 11 Dec 2026 23:31:18 +0100
Message-Id: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WPQQ7CIBBFr2JYOwq0FuvKexgXgFOLiWAYJBrTu
 wt140KXf+bPy5sXI4wOie0WLxYxO3LBl9AsF8yO2p8R3KlkJrnshJACTAs+DQQ2XG8RiWBwD5D
 YDUKppuVSsXJaNmU8Yw/HT6a7uaBNlVUbRhOCidrbsY4qcj1zPT5SLYyOUojPWSyLCvo4SMF/O
 2QBHLBVtjM9131z2t9iSMGvrsiqQ5bfkD+PZFkgm63uuy1vN1qrb8g0TW/dAh33MAEAAA==
X-Change-ID: 20261121-b4-ntfs-compress-fix-2e6f17734027
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4927;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=fOgj9WZ+LW3/KzGCVOf6a/9BEpomrphQI+uxHWdFOz4=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZym1n/708vGCD1Kk2ToPV3RO+rDOb9elrcoMYj96P7
 fUTrrR97ShlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBExHUZ/udnSrPUffkl1ix7
 xPn8iS+rnsz8Z/z25/Et7x7G9G53mLOWkeHSKS4BO30ejYXMf9YYa+h9meD1UXnL71t10YY75hY
 dP8wEAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Writing to a compressed file on a volume whose free space is fragmented
overwrote other files, directory index blocks and MFT records.
ntfs_write_cb() asked for one contiguous run, got a shorter one, and
still wrote the whole compression block there (patch 1). Testing
patch 1 found two more bugs. Files could not be created in a compressed
directory (patch 2), and an extending write read the pages past
the initialized size out of the compressed data and failed with -EIO
(patch 3).

Patches 4 to 6 fix the accounting and the error paths of ntfs_write_cb()
and of hole punches. Compressed writes allocated as if they consumed
a delayed allocation reservation, which dropped other files'
reservations and let their writeback fail with -ENOSPC. A failure after
the old compression block was punched lost the block. A hole punch whose
mapping pairs could not be written left the hole in the in-memory
runlist only, so the range read as zeroes until the inode was read from
disk again. This hit fallocate(FALLOC_FL_PUNCH_HOLE) and compressed
writes of zeroes alike.

The reproducers are in https://github.com/xerrni/linux-ntfs:
tests/ntfs_compressed_frag_write.sh, tests/ntfs_compressed_dir.sh,
tests/ntfs_compressed_stages.sh, tests/ntfs_compressed_write_errors.sh
and tests/ntfs_punch_hole_errors.sh.

They fail on ntfs-next. With this series all five pass on a kernel with
KASAN, lockdep and UBSAN, with 512-byte and 4 KiB clusters, and the hole
punch also with 16 KiB and 64 KiB clusters. They cover
the fragmented-volume write (kernel driver alone, and appending
to a file ntfs-3g created), operations in a compressed directory,
a buffered write that holds the free space next to a compressed write,
and allocation failures injected with fail-nth at every fault site
of a compressed overwrite, a compressed write of zeroes and a hole
punch. The files read back intact in ntfs, ntfs-3g and ntfs3, and ntfsck
-n reports no errors. The one check that still fails is the dmesg check
in ntfs_compressed_frag_write.sh. Reading the files back in ntfs3 hits
a double unlock in ntfs3's ntfs_readdir(). [1] fixes that bug and is now
in vfs.fixes.

This series and v9 of my delalloc series [2] each apply to ntfs-next and
merge without conflicts, but the merged tree does not build.
Patch 6 removes ntfs_rl_punch_hole(), which patch 8 of the delalloc
series calls. I will rebase whichever of the two goes in second.

[1] https://lore.kernel.org/all/tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com/
[2] https://lore.kernel.org/all/20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me/

---
Changes in v3:
- Patch 1: each run gets its own bio, and the bios are chained and
  submitted before a single wait instead of a wait after each run. All
  five reproducers give the same results as in v2.
- Link to v2: https://patch.msgid.link/20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me

Changes in v2:
- Patch 3: check the sizes before the two GFP_NOFS allocations and
  return zeroes when a read is entirely past the initialized size,
  so that path cannot fail with -ENOMEM.
- Patch 4: unchanged. Baolin Liu's large folio series has the same
  change, and he will drop it from his v2.
- Patch 5: the replacement is now a helper,
  ntfs_attr_replace_clusters(), which punches with a new variant
  of ntfs_rl_punch_hole() that keeps the old runlist intact
  for the caller, so the runlist is no longer copied. It passes
  ni->runlist.count instead of counting the runs (Hyunchul Lee).
  It returns -EIO, as before, if the runlist is missing or the first vcn
  of the range is not in it.
- New patch 6: ntfs_non_resident_attr_punch_hole() uses the same helper
  (Hyunchul Lee). New reproducer: tests/ntfs_punch_hole_errors.sh.
- Not tested: the error path where the old mapping pairs cannot
  be written back either.
- Link to v1: https://patch.msgid.link/20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me

---
Ernest Borowski (6):
      ntfs: allocate and write a compression block run by run
      ntfs: allow index root resizes in compressed directories
      ntfs: read pages past the initialized size of a compressed file as zeroes
      ntfs: do not consume delalloc reservations for compressed writes
      ntfs: keep the old compression block until the new one is in place
      ntfs: restore the runlist when a hole punch cannot be written

 fs/ntfs/attrib.c   | 145 +++++++++++++++++++++++++++-----------
 fs/ntfs/attrib.h   |   2 +
 fs/ntfs/compress.c | 200 ++++++++++++++++++++++++++++++++++++-----------------
 fs/ntfs/runlist.c  |  22 ++++--
 fs/ntfs/runlist.h  |   6 +-
 5 files changed, 262 insertions(+), 113 deletions(-)
---
base-commit: 188f19c76d418eae9e2f6064ec24f91fbf9aa786
change-id: 20261121-b4-ntfs-compress-fix-2e6f17734027

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


