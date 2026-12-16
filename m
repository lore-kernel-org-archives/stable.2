Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392042;
	b=EtJeKKnGMWFNG7b0hQ4U4kXe63QC8FwkBFZNIpKem/t/jl3SDpbwtmgbmociN1M8QxYe
	 uBU2vfhmXY9mpP+PCgUIwrif9M40ECm6bUaAmPsWDSuwEal6R89B3Y+cTJeh9DFclJLNv
	 hVGz0Mvqaxy+yjkkolBA4PuaZWfBVd8YXa6+WUa39Qki2Vnjf3w6TYW4cFSC337Sh3Rl4
	 5dSxcs2+qytnV2OrLlMLTH6wB+WMu0u9HDnl7Mt7mKAmc8c6ZqsbF37FIiUWSbP4hn25t
	 Kmpdp6wrZRszbLbpBCdE9qhZePMvt0RKgPKQtIKKvb15GR1EkuJ8Sgp0XEnYWE4tKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JqbXxY4gfEEIOtdJhhGa9lci6dNKIWM/aNYBhQzNXzI=;
	b=4uwdlESc4kHFuF7Em8P9k9xKs3eN+uJIP7aCThsltW34bkHhsrumpDFDeyFF6A/YttOO
	 rHfz0phIUOBc1+JcQbyLMFDSkV77PH3uTawDIOj6hBItY5SIuzsvoB2CpisvmXIdQyiD1
	 zra91uadKgkdIou1jnUzb9wjiwNnpZDNFMEoS9vyN/hmVsa0dK0rjsO+vK+tNbIbc4Akc
	 9UK4+r3lMSIwHdf3og+dm/DHMmyuF2qTF/Ihpw7Lgg2u3KXxgg6jjSYYVZk4loPc9/0EL
	 MLN77vs80TeYak0D+RQemL5GCBVyoDBNRKmMBlez99CMeQeymB9lNQyfk6zj3qwg/fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ec3dwB/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86522606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ec3dwB/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8CC1F00936;
	Wed, 16 Dec 2026 03:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392042;
	bh=JqbXxY4gfEEIOtdJhhGa9lci6dNKIWM/aNYBhQzNXzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ec3dwB/rHdnDR5JXdnRapJI/AVy2ksz5yYlffyUzf2bzutJg5t9vhLlmPg8LV8i2S
	 t7ic9gD9vjIZ9KQQtOXD4WjIo8XscqnGaqXohL0kM4ssIOqTfpTA+XsxaxZUlaXf4d
	 hJ/mYcIgf2JTWGtHGd5i4bEw/XD18hYZ6xlUJ+bHRG3aFz8taas/tUWbKFDNOLDvW9
	 ZRcmx96ybRGhD5BKszG+qUMQFz0r7x5Eqh3GsR9NEIKxgixBfG0WoO81vHPIEgTZdZ
	 L2zWeOHtJUkxb7W2lG5T5feBWGm8FNyl+UzYKGmt+TFbhG8Sp4+cPwR4s1GSUryOFl
	 9l6Uh4OT7/mag==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>,
	syzbot+975ace299d6ba2eb1cea@syzkaller.appspotmail.com,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] lsm: don't call d_path() when current->fs is NULL
Date: Tue, 15 Dec 2026 22:34:00 -0500
Message-ID: <20261216033316.1827944-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121540-protegee-avert-e2e8@gregkh>
References: <2026121540-protegee-avert-e2e8@gregkh>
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

From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>

[ Upstream commit cd045136b894113ca6e2a828738ba7c9a018723e ]

When the last reference to a file is put from exit_task_work(), the task
has already run exit_fs(), so current->fs is NULL.

syzbot reported:

Call trace:
 get_fs_root_rcu fs/d_path.c:244 [inline]
 d_path+0x224/0x4dc fs/d_path.c:287
 audit_log_d_path+0xdc/0x19c kernel/audit.c:2221
 audit_log_lsm_data+0xe0/0x12d0 security/lsm_audit.c:199
 dump_common_audit_data security/lsm_audit.c:421 [inline]
...
 security_file_open+0xec/0x258 security/security.c:2739
 do_dentry_open+0x2a8/0xfbc fs/open.c:973
 vfs_open+0x44/0x2dc fs/open.c:1101
 dentry_open+0x74/0xc0 fs/open.c:1124
...
 security_file_release+0x84/0x148 security/security.c:2424
 __fput+0x2c4/0x74c fs/file_table.c:506
 ____fput+0x20/0x30 fs/file_table.c:541
 task_work_run+0x1cc/0x25c kernel/task_work.c:233
 exit_task_work include/linux/task_work.h:40 [inline]
 do_exit+0x58c/0x1a74 kernel/exit.c:986

d_path() renders a path relative to current->fs->root.  After exit_fs()
there is no such root, and no substitute root is meaningful: the
record's pid/comm describe a task that can no longer name the file, and
the file may have been opened by a different task entirely.  Falling
back to another root would produce a well-formed but misleading path,
so report the field as path=?

Handle this in audit_log_lsm_data(), where the meaning of the field is
known, for LSM_AUDIT_DATA_PATH (Smack file_open), LSM_AUDIT_DATA_FILE
(SELinux file_open), LSM_AUDIT_DATA_IOCTL_OP and the AF_UNIX path in
LSM_AUDIT_DATA_NET.

Cc: stable@vger.kernel.org
Fixes: 4a9d4b024a31 ("switch fput to task_work_add")
Reported-by: syzbot+975ace299d6ba2eb1cea@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=975ace299d6ba2eb1cea
Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
[ sashal: Inlined the current->fs checks in dump_common_audit_data() instead of introducing the upstream audit helpers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/lsm_audit.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/security/lsm_audit.c b/security/lsm_audit.c
index 849e832719e21..984546b3a2b98 100644
--- a/security/lsm_audit.c
+++ b/security/lsm_audit.c
@@ -221,7 +221,10 @@ static void dump_common_audit_data(struct audit_buffer *ab,
 	case LSM_AUDIT_DATA_PATH: {
 		struct inode *inode;
 
-		audit_log_d_path(ab, " path=", &a->u.path);
+		if (current->fs)
+			audit_log_d_path(ab, " path=", &a->u.path);
+		else
+			audit_log_format(ab, " path=?");
 
 		inode = d_backing_inode(a->u.path.dentry);
 		if (inode) {
@@ -234,7 +237,10 @@ static void dump_common_audit_data(struct audit_buffer *ab,
 	case LSM_AUDIT_DATA_FILE: {
 		struct inode *inode;
 
-		audit_log_d_path(ab, " path=", &a->u.file->f_path);
+		if (current->fs)
+			audit_log_d_path(ab, " path=", &a->u.file->f_path);
+		else
+			audit_log_format(ab, " path=?");
 
 		inode = file_inode(a->u.file);
 		if (inode) {
@@ -247,7 +253,10 @@ static void dump_common_audit_data(struct audit_buffer *ab,
 	case LSM_AUDIT_DATA_IOCTL_OP: {
 		struct inode *inode;
 
-		audit_log_d_path(ab, " path=", &a->u.op->path);
+		if (current->fs)
+			audit_log_d_path(ab, " path=", &a->u.op->path);
+		else
+			audit_log_format(ab, " path=?");
 
 		inode = a->u.op->path.dentry->d_inode;
 		if (inode) {
@@ -346,7 +355,10 @@ static void dump_common_audit_data(struct audit_buffer *ab,
 				if (!addr)
 					break;
 				if (u->path.dentry) {
-					audit_log_d_path(ab, " path=", &u->path);
+					if (current->fs)
+						audit_log_d_path(ab, " path=", &u->path);
+					else
+						audit_log_format(ab, " path=?");
 					break;
 				}
 				len = addr->len-sizeof(short);
-- 
2.53.0

