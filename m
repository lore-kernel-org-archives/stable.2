Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909970;
	b=CuDPi+t+8sqVm2JhYrzf88KZXXqhagLXmjTHUcQNBSq1fekMsfO62mQhfvlL5JOubBfB
	 3hR6VVq/hMc0FPjzO+sYy2tBO1ICd+N1fJaKS5gAVq3rlZsgWCnXXjyqpzgEsmdpWUYTd
	 GrWvruvRJTlKsO+Y49w2xMC2+1VJnM2l9EVHP39ZzNXdwrx8s+UH9Bv2YJlt1sNlLHekb
	 jGU5Gjz7N96rSVEnuVhqwXMeOIA2R5EWtRef/EKkEZRYEXU1Ft4djYlE0cDcPVga1E0Bo
	 is1TLHat+KAhCEmpwHHy5veiOaEr9K4zg0tWdNG46Qk8RG68pHg9gzsVKQxAxDcNe8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u8TcnKXq3GCB4pZSWGyx1Upc0RTtFSO+kQLJwyvzxew=;
	b=vWvM/3A0wos1f9qvdIHox5KSXdjw20fut36pvYzNsMEdqJSHszgRX8cSYK+Aufy2l8iu
	 4He0OLdmL8c2NaNWqyD5Hj6jny1c4sDlkechV+J2Q934e0VK1N2ynwFkoJtC02bePCvGW
	 /4a9OaJDbo773L9M7zmOEWnPAuV4N1JfIpMGodVpQEaiY8gbz2kOyEocLniGrlOLOLt7H
	 M0c/4LEPdpzW0vAUACa+ucEUPt7mSmQ5qNxc5hPzxYN398NrbtxAZ/7+Ad6sSUcWzMR04
	 HdEO7OCQc25dvSirWtj2InZbZ8WTJ+2KSsxroNDVH9ZN8UBJDSfy6mUFEdE9DHqaWbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz8UKXhL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0371E606A68F;
	Tue, 22 Dec 2026 03:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz8UKXhL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362F51F000DA;
	Tue, 22 Dec 2026 03:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797909969;
	bh=u8TcnKXq3GCB4pZSWGyx1Upc0RTtFSO+kQLJwyvzxew=;
	h=From:To:Cc:Subject:Date;
	b=cz8UKXhLiXhr2slBQHn8ya27Y61snMpphwTAAMwKt3MwCOiAoi6ojPNkwQFlPRQQE
	 1YeH9FgwkF2GOmOaSGsz+wO/cAiDgLf2BeaotCTmdRBotiuOI2NKHXMJ610EK+Blk8
	 s+Qa84AekKdFv6oXCN+RWoMaMxH9aQDLdPyLHkX3i/qGWZqln8qCgBT4dB8IXrBhM+
	 ko933TVG3LfwozVUzF43eJmuTraEGnaCNoaLwfzENMG/SsQg8rpBdpCAoIB2gsxeLG
	 PbUuE4Hhllu81WgB4bkpjFPRVW6kqAb6/sWPNMKwum4StpMkzTcZjoQokEEE3useDf
	 7tjcUT8H7fFDw==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org,
	Kun Hu <huk23@m.fudan.edu.cn>
Subject: [PATCH 1/3] f2fs: fix to do sanity check on ino in f2fs_recover_inode_cache()
Date: Tue, 22 Dec 2026 11:25:56 +0800
Message-ID: <20261222032558.481855-1-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

From: Chao Yu <chao@kernel.org>

During roll-forward recovery, find_fsync_dnodes() reads raw node blocks
from CURSEG_WARM_NODE via f2fs_get_tmp_cache() and only checks the
checkpoint version, fsync/dentry flags, and footer->nid == footer->ino
before calling f2fs_recover_inode_cache().

f2fs_recover_inode_cache() then passes ino directly to
f2fs_get_node_info() without checking its range. On a crafted image, an
out-of-range ino >= max_nid causes current_nat_addr() to read past
nm_i->nat_bitmap via f2fs_test_bit(), triggering a KASAN
slab-out-of-bounds read; a reserved ino < F2FS_ROOT_INO(sbi) also
bypasses validation until the later f2fs_iget_retry() call:

[   54.706854] BUG: KASAN: slab-out-of-bounds in f2fs_get_node_info+0x1314/0x15d0
[   54.707064] Read of size 1 at addr ffff888155357e80 by task mount/440
[   54.707070] CPU: 3 UID: 0 PID: 440 Comm: mount Not tainted 7.4.0-rc1+ #101 PREEMPT(full)
[   54.707478] Call Trace:
[   54.707480]  <TASK>
[   54.707483]  dump_stack_lvl+0x84/0xd0
[   54.707489]  print_report+0x153/0x4c6
[   54.707656]  kasan_report+0xf6/0x1c0
[   54.707666]  f2fs_get_node_info+0x1314/0x15d0
[   54.707749]  f2fs_recover_inode_cache+0x16d/0x1000
[   54.707759]  f2fs_recover_fsync_data+0x4f03/0xa510
[   54.710282]  f2fs_fill_super+0x70be/0x9120
[   54.710529]  get_tree_bdev_flags+0x328/0x610
[   54.710546]  vfs_get_tree+0x8b/0x2f0
[   54.710553]  fc_mount+0x18/0x220
[   54.710798]  path_mount+0x87f/0x21c0
[   54.710834]  __x64_sys_mount+0x20c/0x270
[   54.710842]  do_syscall_64+0xeb/0x660
[   54.711472]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[   54.711504]  </TASK>
[   54.712013] The buggy address belongs to the object at ffff888155357e40
[   54.712013]  which belongs to the cache kmalloc-64 of size 64
[   54.712018] The buggy address is located 0 bytes to the right of
[   54.712018]  allocated 64-byte region [ffff888155357e40, ffff888155357e80)

Call f2fs_check_nid_range() before f2fs_get_node_info() in
f2fs_recover_inode_cache(), matching the existing node lookup paths.

Fixes: e05df3b115e7 ("f2fs: add node operations")
Cc: stable@vger.kernel.org
Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
Closes: https://lore.kernel.org/r/F06B2C06-0538-4362-B836-B7034AFA5BA5@m.fudan.edu.cn
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/node.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 3ddf5d7adffe..49cb52b87b1a 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -2953,6 +2953,10 @@ int f2fs_recover_inode_cache(struct f2fs_sb_info *sbi,
 	struct f2fs_cached_block *ientry;
 	int err;
 
+	err = f2fs_check_nid_range(sbi, ino);
+	if (err)
+		return err;
+
 	err = f2fs_get_node_info(sbi, ino, &old_ni, false);
 	if (err)
 		return err;
-- 
2.49.0

