Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136234;
	b=JpJnNFDn4NgnR42dibZqSp+oNipOF+Zaa/w477/jeS72fjUCZn5vneICuOnqOGTbSAt+
	 PWeJhTIu9fsD34YvkTN133bAZLZkEL5Fbg4fsRRgsk7LfJAwVZQYG4poImBoTqFOXehGd
	 JyDT8a5JfpD8atIevukBwEsRPJxn/qX6nPJhjY8q9pt6D/Kqt70EK0syL0EbFIQK6cKBP
	 8ce7bARps8Hrjv6d8RZ599aahozu225PLm3GtzlZ9CdnREGcMyRS8izzDrpUpROBJmjDw
	 G/TAlfzJxIvTIpLicjJd+mseuzfBANjwR7NaAe+slnWOmvRpbvFk57NqIdltL3yq7rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136234;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=RdsLPNWdTK1z28iwgoNFg/ee2dnXj2afnlfFDffk/MM=;
	b=sgNGJgcu4hJmsiK8eWxdmvb2pu/vQDI42DG5rilvjn/wVHxpxZaHxn7xnphg2Uh8kJmZ
	 UAli3rsIUyiD62zjGv2/wytr9rRP4qP+dRpPe/LGlKZnB81hNQ7pfYNg5eD5xUzu1aXPD
	 JZIElclWxt+fMxzItTgNsXD4DSJcB0CFxIXJeUrtFvKzh9r3eMkEiuh6nWYEJWwyr0gcF
	 BCoqd/YOQ6qeoTOfY34yGHNhtzERFbMRSWPwBOajRuIuFCydZ+Bhb937Pb+R/3Q8sFqAH
	 gfI8E/oogSFZ/cNmHQIPrpdNYzWlTfX/NliOvl9FM+PPs0vd4b5V5b0S7e5KueYvyMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aVEr2pbM;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886CF606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aVEr2pbM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Rd
	sLPNWdTK1z28iwgoNFg/ee2dnXj2afnlfFDffk/MM=; b=aVEr2pbMViz/F9DoAr
	CLwYLi/YL9Yh2jcEQp2kZPWg4fY5+3vtn4ekNyKhq9FpVdVYpPDLrRzD3zR9hniG
	tHpsh+0rqCQ7os0pvZtNhbwWAYEAMGmAeNSJKbvMMbOdgMoaibqFniLSntxF7gBD
	LA0/NR8B5TZba5wcYEqHzf3o8=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wBXRjiMYS1rj6xMRQ--.59617S2;
	Fri, 25 Dec 2026 02:16:45 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: validate parent link count before removing directories
Date: Fri, 25 Dec 2026 02:16:43 +0800
Message-ID: <20261224181644.3216820-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBXRjiMYS1rj6xMRQ--.59617S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW3Ww4kCw1DGw1rJryfXrb_yoWrJr1fpa
	yYk34UKr4UtrWfXws2vF4kAFyY9a4kWay5GF95Cw18Aw10gr1qqF1xKF1aqF47Krs5Ja4j
	qF42vay8uayUXaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bnsjbUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC0A2hqGstYY2jWgAA3H

Directory link counts include the parent and the '.' entry.  A live
directory must therefore have an i_nlink greater than two before
removing a child directory, overwriting an existing directory, or moving
one out.  __do_unlink() currently validates the child inode but not its
parent, while rename and cross rename update parent link counts without
checking that a decrement is valid.

If a corrupted or otherwise inconsistent inode arrives with i_nlink
equal to two, two such operations can reduce a connected parent from
two links to zero.  The inode can then be treated as unlinked and
deleted during eviction, including the root inode.  A further decrement
can underflow the unsigned link count.

Reject these operations when a directory parent cannot sustain the
decrement, and mark the filesystem as needing fsck.  Check before
changing directory entries or link counts so that the operation leaves
the on-disk namespace untouched.  A valid parent directory has at least
three links before losing a child directory, so this does not affect
valid filesystems.

Fixes: 6b4ea0160ae2 ("f2fs: add core directory operations")
Fixes: 57397d86c62d ("f2fs: add inode operations for special inodes")
Fixes: 32f9bc25cbda ("f2fs: support ->rename2()")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing and validation:
- git apply --check: PASS.
- checkpatch --strict: 0 errors, 0 warnings, 0 checks.
- Incremental kernel build: PASS.
- Unmodified kernel: With the persisted parent link count set to 2,
  removing children drove a live connected directory to i_nlink 0 and
  triggered drop_nlink() WARNING.
- Patched kernel: rmdir returned EUCLEAN and F2FS reported the invalid
  parent i_nlink before decrementing it.
- Patched kernel: both same-parent directory replacement and cross-parent
  directory rename returned EUCLEAN without changing the namespace.

Reproducer and logs:
https://gist.github.com/ForestHYS/7e7297fe5eb0fd485512a85348420bcb

The patch was prepared with assistance from AI.

 fs/f2fs/namei.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index ce5d536d892b..2668589d59c6 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -593,6 +593,12 @@
 	if (!de)
 		return IS_ERR(dentry_block) ? PTR_ERR(dentry_block) : 0;
 
+	if (S_ISDIR(inode->i_mode) && unlikely(dir->i_nlink <= 2)) {
+		f2fs_warn(sbi, "%s: directory inode (ino=%llx) has invalid parent i_nlink",
+			  __func__, dir->i_ino);
+		goto corrupted;
+	}
+
 	if (unlikely(inode->i_nlink == 0)) {
 		f2fs_warn(sbi, "%s: inode (ino=%llx) has zero i_nlink",
 			  __func__, inode->i_ino);
@@ -1050,6 +1056,13 @@
 		}
 	}
 
+	if (old_is_dir && (old_dir != new_dir || new_inode) &&
+	    unlikely(old_dir->i_nlink <= 2)) {
+		err = -EFSCORRUPTED;
+		set_sbi_flag(sbi, SBI_NEED_FSCK);
+		goto out_dir;
+	}
+
 	if (new_inode) {
 		if (IS_DEVICE_ALIASING(new_inode)) {
 			err = -EPERM;
@@ -1258,6 +1271,12 @@
 				old_dir_entry != new_dir_entry) {
 		old_nlink = old_dir_entry ? -1 : 1;
 		new_nlink = -old_nlink;
+		if ((old_nlink < 0 && unlikely(old_dir->i_nlink <= 2)) ||
+		    (new_nlink < 0 && unlikely(new_dir->i_nlink <= 2))) {
+			err = -EFSCORRUPTED;
+			set_sbi_flag(sbi, SBI_NEED_FSCK);
+			goto out_new_dir;
+		}
 		err = -EMLINK;
 		if ((old_nlink > 0 && old_dir->i_nlink >= F2FS_LINK_MAX) ||
 			(new_nlink > 0 && new_dir->i_nlink >= F2FS_LINK_MAX))

