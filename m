Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011555;
	b=BAK7nfJdJekNciCutE3WQnEDF22fuy1TzHBR3nC03qyX2ihWWsC+i13fCOHhSk4i6ppS
	 8yjXw6MVHugBPsPAB264eR6i8prhtI+pIXPIAKSi46Tq7UCriBNH3mLYGVV0tJu/XUMh1
	 p4m1TDEfJ20NjnnPJ0oN0qKCVJwao8yRDYQ7dQMB5LKkfm7jCSS4a+0lC6SX2dylAWGX8
	 glRDXiVCL0Ly4mWOOQZgTvveo7GK8q5E/Kgjs2zl3lTuoNvhJ3B0JfHNqfZ0TPSKyLTMH
	 JSeWwGVZ1s95RPaV8EQoo1UmTZKaLk0YImytMiCNfv0nf3J4Kp8ei1ShLspCJc2cESA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011555;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=w8YXarTvF4OM/UPXC+D7nL8tDmGHp10VCu02dwUG0I4=;
	b=5PNE1Th5sU025oCVyVDCOg8TvA+QlqEiM3evXS3n7SwTsIpvtLrdaMV3eLkTiaRDIqgR
	 4E+jMLjG7fcdw4Js5PUrOzMbwlywukWcqM7SpJpX4t9AHv5pb+A3Lt6GE3FKCJCU1LgTS
	 WHHvuuBzkzEKRHHvwKl6FW+kbz4UcpaxHGXD8n41uf8kDtn+KbIuWi/TCpdbnA5BqSbkW
	 /LIWcSNTXE8k/pFVP/324iobiI0+1Yomnw57TeEil+4Bb8Uv/jK9Y5ZIj+H/WHa67qKz2
	 dMsljkfjuUcoZ398aSfUQaaNoR9GR1p3KWRzOd9DKgLuBAr7JIs6SyAAMcNNciWLdzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwtWhJ4X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D84606A692;
	Fri, 11 Dec 2026 17:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwtWhJ4X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797011555;
	b=Y6EL+RM10wLalaHG+zJ5bwPkgiTBRd2OOOyNF1qX3PrfA2D8XVaYzBglFtxpjpjfAghF
	 unbeAjIPn4HYTS+9ft1vE0/1c/f3OkIn5/IR3SkAKIx8v17ZvlN3yA+QzmQ94gHgMrBEJ
	 r8hU3SzCx1hlnlBM+Ie9PqQOo+XTZ2M6WkdGQ5Rxp4kN2SLQm1ToWNarWvkb3smUxgAz8
	 osHXDS3yXe30qb9duxth51OLhrhKl/yL2D4T1LqCjRnf2RCSCorRV32DgfnnFZM3+OJJO
	 ZjaPBAUwCnj8zY9/VnfQ+ViPfYlkg3Hf9YASw0RzSLeBcsKq6XAzkYky5ycK3+vTA5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797011555;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=w8YXarTvF4OM/UPXC+D7nL8tDmGHp10VCu02dwUG0I4=;
	b=tzsUwI/ToTU3LcY5aboeNserHWi7BwqTc6n7W8X5dmwTnv4fAWAVSJBG6dviOkrdGxgy
	 ldDZpoei5rKiMOc2SN2wAaDFTFXpVsjfEYKOxZMU5eEGXgDLG/kxgKPCRdNzZOTB1/WE6
	 6EypnztPkhhVtQzIT4CToAdN6u7Mxx9l+efuZrxlRDcfiOPgf3Oq37XG/b+JUW3EOqiji
	 X5oWeLATnkICdMAUay3yrrNzDk510ZV4zYqDJ5frZDbgRxTMGmD4cxHCvxGvy2Qp0D0Zo
	 1Q0NXTXk9fyg/18wxo1oWgD/x73Wy2+C3hcFZNwFT3bu4Qsu3wgdPVvUlMfMm3nOriQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE11A1F01562;
	Fri, 11 Dec 2026 17:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011555;
	bh=w8YXarTvF4OM/UPXC+D7nL8tDmGHp10VCu02dwUG0I4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UwtWhJ4X52a2o4moKI94OiYuzc/pmBryheVg+MA798u2TKFmwBzTbx2OkDlI3I5x1
	 w3zeguKc4raxAONQx71F+WXrjovshQsnGS5kaNxEyVF8AAfFQXTfumBPAYJm6dWzt7
	 SQu8o/vU8PJ/a6ENd1UIfwoADZY4DkkncyIHhHmmJ//Lw6t57+Qt/FFw9RlciwmOCp
	 dixySgwFIBH5FX3Pw/RwvG/d6dZV5jW2fXH3VnbGZgN8F5bJNn7EUueDmHn0bbuAv1
	 STt6NsPxt5yXsMenb3a7+nD+Yv9BcXztwoAm5uVp+lMirQxKpcjZDNoVhz0GaiDRD9
	 ivWJNRh4rCgVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F5AD52966;
	Fri, 11 Dec 2026 17:52:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v2 0/6] ntfs: compressed write fixes
Date: Fri, 11 Dec 2026 18:52:31 +0100
Message-Id: <20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22OQQ6DIBBFr2JYd1pAo7Gr3qNxAThWmgiGocbGe
 PeCbrv8f/68vI0RBovE7sXGAi6WrHcpyEvBzKjcC8H2KTPJZS2EFKArcHEgMH6aAxLBYFeQWA+
 iacqKy4al13RJ9YF9dmemj36jiZmVF1oRgg7KmTFXGXk7uA7XmAejpejD9xBbRAadDlLw/w6LA
 A5YNabWLVdt2T/m4KN31wlZt+/7D/YNa/XrAAAA
X-Change-ID: 20261121-b4-ntfs-compress-fix-2e6f17734027
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3957;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=NjTF1dX6l4y98/rqxU2FpJr8cuotcuJOB3HSR9P4E2E=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmwZi4Q/QhmXwlfzTg4IZmM4tkroEK/2pTUGF2oVFsg8D
 2vdfd6po5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABMResHIsPTErnPq09/kvzxz
 UfjxlTkW7RsC9fz67j/1/nzmjUnr7zCG/4W1U2eVnAnU/7Wt+fV7l3OzHK+umL8mIHbd+985bD+
 mlrICAA==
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
-n reports no errors.

---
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

 fs/ntfs/attrib.c   | 145 +++++++++++++++++++++++++++++------------
 fs/ntfs/attrib.h   |   2 +
 fs/ntfs/compress.c | 184 ++++++++++++++++++++++++++++++++++-------------------
 fs/ntfs/runlist.c  |  22 +++++--
 fs/ntfs/runlist.h  |   6 +-
 5 files changed, 245 insertions(+), 114 deletions(-)
---
base-commit: 188f19c76d418eae9e2f6064ec24f91fbf9aa786
change-id: 20261121-b4-ntfs-compress-fix-2e6f17734027

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


