Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798109842;
	b=of15u1WjxyOY2zCX4Z6FZWPEckidh7uTig6AucVSK/s/xKbU9mB8xjREvc4csUYe2J0E
	 Ld9QJjW26qXjo+uAa94nMX7UQ46fpDY9ecyn6BBDDBZBsge/8gIKGJuRbELrp6B5scehl
	 9P4YKcNUVwAq0V0qfVBUtiIC+47FF+/Y5/IWc5Q0Np50kZqzyv6Vo/OBqErkvBd/yw5dv
	 9R5HZFUKnbjEWqDujg4SP7avcyF4eWNEaaik2gyAdn83IYfr9jTTYJu5b9dJd0JAXY1rM
	 d/9cfGimFPpFqkXdMH47FZwr30P/lGy+aYqfdciy0D/CK1+XGDyG0VsfQPOCR/X/a4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109842;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qxHnbh54pTuKRLYonHIKafcVTWphYZNKHiMEMDM2CBw=;
	b=yz2gEiTrOkFLt4FHhw6nIwrnh/e3Rd1JCGHxLqpp8b38ZVBHfY8i2rPskoQ9bsyQq3nm
	 5UdX3bzyZFujv+D9XPST1i9PFhyUPt0U6wnChpza14vHM9pJmNOJFZCuZ0U3Z2aZFQCwP
	 QysRIid9MRtgE53+iT6yL+dte6INfXRckIOGPAUeE3GNseuAAYT3uM9fMgDRyNhEfMAMD
	 PoOiT63pp5gTZ/2E0iLtoaXuAjlgQQCAiAeDU5IYO5n1o4j2XtypyKyOj5xQwKhuctfKP
	 v/15PozFTUhBzBEQhD6fduy0v1B4XD5+ud2qeskCj2hVE6kE+avp/0t4Hiz26zq6teQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f427YMNo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A592606A322;
	Thu, 24 Dec 2026 10:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f427YMNo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798109842;
	b=Dw7L4wcTEqxUha1RAFnv3qFokjvbsGRapxvyHdqBJLqdGv4nC14RaK0NRurvSdrdmK77
	 +EymVsyuOEzRB/xKBX2wnLddXdg4OW8j7zMzfj9ZNgP/hb+96eML5MsD7wnKKjzvMM/1D
	 dneCSOw6Gt4X06o/XZJEimegwVQiOepUMyZmXlWO9rhVQBhlTSujrIFIBXA94D6uEieOJ
	 pO+z4BkaBLVH734nN98WB4Yn7TQY9jtPaDmO/HMSlhIZY4Lg4d2t+hGigZjDp6rxjAEwF
	 pxTwupaFybPwy3/ABXvy/If4IL31nJp31nLOJz+v1c6fn0e16Phez/nKmyNwXMIGrfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109842;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=qxHnbh54pTuKRLYonHIKafcVTWphYZNKHiMEMDM2CBw=;
	b=F6DfU1c2xXl8qnJc1XZJ3i7Y2RH3gERJ1ADe9sGwPDbUEyWTxfwT58GsdtsAfOFd/0Ku
	 6rdItG32E97G1i0VM3nvqcATv0QUXp2NZ44smSKRZg5X7fZGPm0RMqsmUqNfYPtDTmAg/
	 mfZ3eg181x+ISDZQ4xQPYC7z3lzdOmDftKVnUpQF9NdGmUkwIJT57xHcd53yQLX9V/9hU
	 pZXDW7nqv9ukTFYQMSqSLHNAB97fbaycGp2XNsRxvM3CYdT80XOfgw3UO+Azi5HveluU5
	 yg7FINTiSZdD6M0GAe7PzWQZ3vOrKy6xolNHGH1qKjxtf2uuI2bCipMTZQW0ilwERwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 983EB1F008B4;
	Thu, 24 Dec 2026 10:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109842;
	bh=qxHnbh54pTuKRLYonHIKafcVTWphYZNKHiMEMDM2CBw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=f427YMNofg75wft/tiKvz9ONgdKaO/8BdyDeixlroR6Ld3eSevJFfzmzxyJkrkYY3
	 1u+IptwLXewDPN5X6jvODcrS+EiyGxqeTImuJ6tsEOPGF6+4JZnl208EuX6fsdA6k4
	 Aa31alTmVFrW8nMzZ7h/gceetkcuk4y3dmjjCqlhDl/qWK9hw9kVSylprZj3Ja/qoq
	 8wN7/R6iTAyOScZL1ziCPgQiA2jwLupkaF3EJvsYeKD3O729j6aeD4nD+lOBzcJynm
	 plqC6zqEgPzY/WHVK+x1HChVNmNUPCWYHuLp/qVIpO73odLkUgrKM9w+rqZk5qErg1
	 qkRQ7WABdhXDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E403A574B9;
	Thu, 24 Dec 2026 10:57:20 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 19:57:21 +0900
Subject: [PATCH] f2fs: don't wait for the EOF block if it is not on disk
 yet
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
Message-Id: <20261224-f2fs-append-nowait-v1-1-2fe31f1ccc76@samsung.com>
X-B4-Tracking: v=1; b=H4sIAJD6LGsC/x3MMQqAMAxA0atIZgM2FEWvIg7VJpqlllZUEO9uc
 XzD/w9kTsoZhuqBxKdm3UOBqStYNhdWRvXFQA21hsiikGR0MXLwGPbL6YEyW8vcd2JmDyWMiUX
 vfzpO7/sB75Is3mQAAAA=
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Jan Prusakowski <jprusakowski@google.com>, 
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109840; l=4736;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=T5HXvh1xqsYS6Vt1qyQ0VuhlNYlcclArlOeELiDsYp8=;
 b=OiT8TWx8ahh1E+n6ToUi8BBdvU0xMoPYvxOOQECJOgLyXjX4IPDJd49NpJdQgQbOYBr+kllZW
 KHANR/MhpX6D49iY4pVM7n0MsFiZ3Z6bEntiga/dWg1q76CCztM68Pi
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Growing a file from an unaligned size writes the EOF block and waits, so
that old data behind the EOF cannot show up after a crash. This makes
every small append synchronous, in every fsync_mode.

A reserved block has no old data on disk. Zero its tail in the page cache
and leave it to normal writeback.

Blocks that are on disk still wait, and so do compressed and pinned files.
As with any new block, old data can show up if the power fails while its
first write is in flight.

Write requests until the last call returns, in a QEMU guest with a virtio
disk:

  workload                                    before    after
  20,000 appends of 100 bytes                 19,948        8
  100 bytes every 10 ms for 60 s               5,687       67
  5,000 inserts, growing SQLite WAL,
  synchronous=normal, no auto-checkpoint      10,522        2
  5,000 appends of 100 bytes + fdatasync      19,929   19,929

Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file size")
Fixes: fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
In a QEMU guest with an NVMe SSD behind the virtio disk, the median 100
byte append without fsync() fell from 15 us to 1 us. With an fsync() after
every 100 appends the guest did 67,900 appends per second instead of 38,700
(median of 8 runs). With one after every 10 or every single append the rate
stayed the same. generic/794 passes, and fstests in the default mode, with
mode=lfs and with fsync_mode=strict show no new failure. They ran with my
other pending f2fs fixes applied.

Once the block has been written, an append into it still writes and waits,
as in the last row. So does growing a compressed or pinned file.

This also applies to fsync_mode=strict. The base writes the block before it
changes the size. Without that, four cases get weaker. Other newly written
blocks have the first three problems today.

- Data in the block that was never synced can read as zeros after a crash
  that keeps the larger size.

- If the first write of the block fails, the call that grew the file has
  already returned success. A later call such as fsync() returns the error.
  Old data can then show up in the whole block, today only before the old
  EOF. An O_DIRECT write that falls back to a buffered write also returns
  success.

- If a checkpoint, or a sync of another range of the file, completes while
  that write is in flight and the power fails, the whole block can hold old
  data.

- A store behind the EOF through a shared mapping that races with
  ftruncate() or F2FS_IOC_MOVE_RANGE can stay visible in the larger file.
  With write() and fallocate() it can today.

Jan Prusakowski's pending "f2fs: zero post-EOF data regardless of
fsync_mode when extending file size" never waits when a write starts at the
EOF. This patch still does if the block is on disk.

The patch looks the block up again because fill_zero() does not return its
address. Passing it up through the helpers would make the backport larger.

Commit fda0c0dcefc2 is in the dev branch. Both commits in Fixes: are marked
for stable.
---
 fs/f2fs/file.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c30162..d8a1fb35a2 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -43,6 +43,7 @@ static int do_zero_post_eof_page(struct inode *inode, loff_t new_size)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	loff_t old_size = i_size_read(inode);
+	struct dnode_of_data dn;
 	unsigned int offset, len;
 	pgoff_t bidx;
 	int err;
@@ -67,6 +68,23 @@ static int do_zero_post_eof_page(struct inode *inode, loff_t new_size)
 	err = fill_zero(inode, bidx, offset, len);
 	if (err)
 		return err;
+
+	/*
+	 * A block that is still only reserved has no old data on disk, so
+	 * normal writeback can take care of it. A compressed cluster can have
+	 * data on disk behind a reserved block, and fallocate() on a pinned
+	 * file gives a reserved block an address without writing it.
+	 */
+	if (!f2fs_compressed_file(inode) && !f2fs_is_pinned_file(inode)) {
+		set_new_dnode(&dn, inode, NULL, NULL, 0);
+		err = f2fs_get_dnode_of_data(&dn, bidx, LOOKUP_NODE);
+		if (err)
+			return err;
+		f2fs_put_dnode(&dn);
+		if (dn.data_blkaddr == NEW_ADDR)
+			return 0;
+	}
+
 	return filemap_write_and_wait_range(inode->i_mapping,
 				old_size, old_size + len - 1);
 }

---
base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
change-id: 20261224-f2fs-append-nowait-fb44ee97f1bd

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


