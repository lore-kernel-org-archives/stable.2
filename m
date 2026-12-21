Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836557;
	b=KnX0l6/U9cnV+uIJJjqpEaqGWWxw6daxdO6SQJlQ6IbgUAwUfIoueYPUfsmnGxNRMScB
	 y4HuXY83p198WYdF2wTkba3P4a1lFxu1uK2sVGet7tQVifqAmmEYWlqzBpSOBg8QnP+Z9
	 UdrlMjUirImsKVSscYbgx8/5r2iD8QNF1U3c/z+GkJ+mis8kC6Fy7f4hQtdFkfCxlgHzA
	 s3WgAH2eldoPjEKxuE5U79pTqeqHru976g0ZVpI1Uxqm0cLqOVLUmqv5s/tbq6wNSMlma
	 hhVx/QyDd3xLtrPV4Dn79Lo80H2moaFCpFKoQh600jt//jL8xYD/hvrrM76+g1ED4Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836557;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1ozll5jHwSeG/gxHlPZ3kKxXST/odUg+PqDRP679t7g=;
	b=dGff0HKak+Ydgar6PywfLiX8ruaOxic2DcCIAP7AQGCZNQ6UHwa2yCm2/jucLRv1vfed
	 HYRra++LDg3lw0wiQdo4Vl1fqTRFkQ9pMpfD089X9owUI0nu8mhhN4eQ1YLHhGryrVqjn
	 u+hoOgVCwwu5ofW3AZO/23a41+P+FBks6J4X/MG6MHFkoEExqNVDxKruWJDUUovNb8I0h
	 CjJT+KXBVvJl3jP/fjQaosEPnPxfNO6Gn4yvmegTK+4JAjSo4fu01nvbbItq/2nd952pZ
	 /Us6HDQiScQkVdMxkZmgZIYkMzMVpVAnUjB6CdGIhsnXL0uNQnCxgc8auX28Xxuwtjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEerb1oN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81645606A333;
	Mon, 21 Dec 2026 07:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEerb1oN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836557;
	b=L4aGzDbLnSDxylZZME8gl7kz+Fy2twkqoG8WwijLSTagx1bKn6ovk4wvtRH4m/qZc1Mp
	 7PJP8sYp2iEhBTlD2JsFq32OiLWTGqM7bV2cheep6sYckaUjSPl7ouA5dSwtxXwg9nfaD
	 p5o63wYqC049yyJZmzTKqzKvBYqIEgkO043JfXd6OTm9TbBnonv0ysKnFoTXoGs5PSlMI
	 9zfXNq+Gaf94Lb+mU3P8VJoKmKBaZHPZHKEbfZibYPZ96MxnX+zsgwhB9wy967S6Qny2Q
	 s2el0Gzn0pEXfgX/YdoIqPt/E1K+CN1vuuMHlCcx0PCCrquwZR/DGV431RTdlXutKoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836557;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1ozll5jHwSeG/gxHlPZ3kKxXST/odUg+PqDRP679t7g=;
	b=yyM9pmS+mjuhsavKWmoSXhHxk88kN0P1uqnJpyhgfEHfBDu2eVL/FVeXoVru5rcXpUdS
	 eAsJkhCGusNzl1ISLDv5sIVU9sh2JCyFuhPP659fuMZqr0hdTczJZoilafe/JQ+x8QhqF
	 l33qOlAQNLOk2tVeLKvUqRHn2lZAG5ygEAI6w0nEik7nfwx1LXnouCxg6YMfASji6c4pN
	 8R6glWzU+aH+iI6kVreA3gcOXJq+4iRj2OQLhAEMTDzRZkbSs4xQOEv2Nx8JXlNGcjG/c
	 XkjtSIxElRWYqrGMRRQAs4iuZs9UZzcOpslT9ClCdWZ+assE56QmSzniEasZo2nWgZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 61D451F000D9;
	Mon, 21 Dec 2026 07:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836557;
	bh=1ozll5jHwSeG/gxHlPZ3kKxXST/odUg+PqDRP679t7g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oEerb1oN4DYCmoV7aQ2kpu6xg6gQMYUaO4ujnREwRHg2wDeajrIKapj3hiuaUpt33
	 sqku/nZA1isvmqjsEz7GhcNXiTe6tPa2slsV6qBGBoTjn1/ueNEAers+/Oz9X5f++Q
	 hrOJIaTV6WJVBgBqHrEeKGKG+Hxq34Nk5oHCJoqdps2usfDsHqvJCDnjb5bRsgpqaH
	 NEr3UAjC8aBpQ/MpQkbS1+tDbOOCgEqWf4sPU9mR4Ge5Q+xu91erUehU/ZGAWS5O2T
	 yy5L+nCkCY86+WssNglG5MufNExQaAwlxqCUkJy7pc+cnHA1lj6dUUpCvycO28W5Oc
	 KvmfqFOL1vC6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B6D2A55F61;
	Mon, 21 Dec 2026 07:02:35 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v5 0/9] ntfs: compressed write fixes
Date: Mon, 21 Dec 2026 08:02:32 +0100
Message-Id: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PTW7DIBAF4KtErEvLP3ZXvUfUxYDHNZUCEThWq
 sh3LzgbK2qkLt8wfHpzIwVzwELeDzeScQklpFiDfjkQP0H8QhqGmolgwnAuOHWKxnks1KfTOWM
 pdAxXKtCM3FqpmLCkfq0vdbyxx897Lhf3jX5uVttwUJC6DNFPbdTIt82NeJ3bwhTKnPLPVmzhD
 bp3EJz93WHhlFFU1hvXM+jl8HHOaU7x9YSkdVjEHnlyyCIqojvoTceUBrCPiPwPIiviHAOpDYB
 B8YioPaKfIKqdw6Hr+oFZrvkeWdf1F1X0YiG6AQAA
X-Change-ID: 20261121-b4-ntfs-compress-fix-2e6f17734027
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4943;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=clw1vx44D9G49RBSFPHwXtTDxrx6/oBIiXv2Gcg/xEk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN85ysmcJSaorWT0P+qxT2757UZ3NfvyMtjS+ULevf+
 s8LNv/sKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwESe3mb4K/7+85xbq01FQ4+a
 ua3e67d89syo5GM3JYpdr+6XFQ54z8jwVz7Ruq5rzkrr6mmVx/eKn35je6PN6PK5o9ePO9l/v/l
 rDgMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Writing to a compressed file on a volume whose free space is fragmented
overwrites other files, directory index blocks and MFT records.
ntfs_write_cb() asks for one contiguous run, gets a shorter one, and
still writes the whole compression block there. Patch 1 fixes that, and
the other patches fix bugs found while testing it:

  1  allocate and write a compression block run by run
  2  allow creating files in a compressed directory
  3  read pages past the initialized size as zeroes, so an extending
     write does not fail with -EIO
  4  do not take other files' delalloc reservations, which makes their
     writeback fail with -ENOSPC
  5  keep the start of a compression block in a loff_t, so a partial
     write past 2 GiB does not lose the rest of the block
  6  hold mrec_lock while a compressed write updates the mapping pairs,
     so that a concurrent getxattr() does not use the freed attribute
     list
  7  do not compress a file that has clusters allocated past its end,
     because they can end inside a compression block (new in v5)
  8  keep the old compression block until the new one is in place
  9  restore the runlist when a hole punch cannot write the mapping
     pairs, so that the range does not read as zeroes

Each patch has a reproducer in https://github.com/xerrni/linux-ntfs
(tests/ntfs_compressed_*.sh and tests/ntfs_punch_hole_errors.sh), run
with KASAN, lockdep, UBSAN and fail-nth at every allocation site,
on 512 B and 4 KiB clusters (up to 64 KiB for hole punches). All fail
on ntfs-next and pass with this series, except one dmesg check. Reading
the files back in ntfs3 hits a double unlock in ntfs3's ntfs_readdir(),
fixed by [1] in vfs.fixes. The files read back intact in ntfs, ntfs-3g
and ntfs3, and ntfsck -n is clean.

This series and the delalloc series (v11 follows this mail) merge
without conflicts, but the result does not build. Patch 9 removes
ntfs_rl_punch_hole(), which patch 8 of the delalloc series calls. I will
rebase whichever lands second.

[1] https://lore.kernel.org/all/tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com/

---
Changes in v5:
- Rebased onto ntfs-next 2b1076d0909, with one trivial conflict
  in runlist.h.
- New patch 7. Please do not apply v4 without it. An empty file with
  clusters from fallocate(FALLOC_FL_KEEP_SIZE) could be made compressed.
  Writes to it fail with -EIO on ntfs-next, but patch 7 of v4 (now
  patch 8) made them read past the end of the runlist (KASAN) and
  write wrong mapping pairs. New reproducer:
  tests/ntfs_compressed_short_alloc.sh.
- Patches 1, 5, 6 and 9 (was 8): added Baolin Liu's tags, Reviewed-by
  on all four and Tested-by on 1 and 5.
- The other patches are unchanged.
- Link to v4: https://patch.msgid.link/20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me

Changes in v4:
- Rebased onto ntfs-next b327e561ac1e.
- Patch 1: each bio is submitted before the next one is allocated.
  v3 held one bio back for bio_chain() while it allocated the next,
  which block/bio.c forbids for bios from the same pool. The runs
  are still written in parallel, with a single wait for all of them.
- Patches 2, 3 and 4: no changes. Added Baolin Liu's tags, Reviewed-by
  on all three and Tested-by on 2 and 3.
- New patch 5: fix writes past 2 GiB. New reproducer:
  tests/ntfs_compressed_past_2g.sh.
- New patch 6: hold mrec_lock while a compressed write updates
  the mapping pairs. New reproducer:
  tests/ntfs_compressed_xattr_race.sh.
- Patch 7 (was 5): ntfs_attr_replace_clusters() runs under that
  mrec_lock and checks it with lockdep.
- Patch 8 (was 6): no changes.
- Link to v3: https://patch.msgid.link/20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me

---
Ernest Borowski (9):
      ntfs: allocate and write a compression block run by run
      ntfs: allow index root resizes in compressed directories
      ntfs: read pages past the initialized size of a compressed file as zeroes
      ntfs: do not consume delalloc reservations for compressed writes
      ntfs: fix compressed writes past 2 GiB
      ntfs: hold mrec_lock while a compressed write updates the mapping pairs
      ntfs: do not compress a file that has clusters allocated
      ntfs: keep the old compression block until the new one is in place
      ntfs: restore the runlist when a hole punch cannot be written

 fs/ntfs/attrib.c   | 149 +++++++++++++++++++++++---------
 fs/ntfs/attrib.h   |   2 +
 fs/ntfs/compress.c | 247 +++++++++++++++++++++++++++++++++++++----------------
 fs/ntfs/ea.c       |   9 ++
 fs/ntfs/file.c     |   9 ++
 fs/ntfs/runlist.c  |  22 +++--
 fs/ntfs/runlist.h  |   6 +-
 7 files changed, 323 insertions(+), 121 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261121-b4-ntfs-compress-fix-2e6f17734027

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


