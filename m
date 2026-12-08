Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753895;
	b=ih0QlVx7O12pSW+LQdwvNU04paRfUt2uEOBFCEH5WrAuIjuSj1ufzmVNp/YU5t1Thgfi
	 io2T6V3SBLOFGml9HRCszhRw4ho2QSPioX/lRYN4Z/Sf71E56lSh7VyGQt0fQkWRgnbv5
	 tFcDrU0TpJJuv6MLLwX/oFpjiMv8XUZ3GWeLyuP2sq8BuFZALrJO2SFtHobTLGxblqkOB
	 ZVfm4CAgPMvwemcLF0h1aERcZarR5jGkTvIwUiPqNBD+5HSnW6CTEBBR5PFXjnFHferwx
	 mvowqByD1vLH+4heg5YP9hSXP0+y2UrWvTrrkkMNlFzFxqObQAX8Jdul5W8+sHnYgNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=K6h/ASITYUsgia4V51p1HQQ9fGA1cNr30mH/pXiDW0g=;
	b=KLdQyQKeQ24ESdofHHNNpfFHX7OMG6VBAwngNV/pJzhjj45CDrh0QyTVa+eglSybof1Z
	 6uWi8w3wDcRXF79WWezVulETAmifF/Lk0bJg0M/usEdtz8BzrED4xNIJcQiOLJnMZZsaT
	 Ou/cuGOJ7QuLSIVnSGG2eRiFT59NmI6jGrS4UiQ8OV5vGq7tDRjFttbYG6OPZAOXHk+9x
	 7MEq4A6UElknCr7q6T+b9EdQX4D+ssPr+G1mAp09j4sB2PQsk8+UoFqn3NQevKqjxpnfd
	 tZB82gCylKGDL7ooHvMe9zjB9Sll7JcTXJi8kyToSVbEpxV/NfNcQXENLboFiKkiVSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvDFVpKr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF59606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvDFVpKr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6581F0092B;
	Tue,  8 Dec 2026 18:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753895;
	bh=K6h/ASITYUsgia4V51p1HQQ9fGA1cNr30mH/pXiDW0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MvDFVpKr5w4DKlKcL8IEidDZ4Ba1je1roYc5cV4mBIvEUz7eo12MlGRbjdazGXxwY
	 aACi7m7ktVtgWpWIiAW6+XxEZJNXnoMZU/yDCK5JaXgloVD2xQs793Hu9Cm2W8rWzY
	 Yrbl5j4KkSRUJ107xwa3GHyHcx0+iKJ7sRq2W0r3xn+Fs34emon+HdvdGjZddy/dTJ
	 nI7f2qfgmnfA4wwnMViZPAmQf1PLnfoYrVoX2XwpHnddDdUd8BOFX7lNgTRv+iGlY3
	 ANLCbOWEBgcWNBPOSDu5jCkmGJ4yBODEmpL/rIewND537UHQXfGQOCQmkgy3rdVpGr
	 e/pEYoeDFLd5A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] fhandle: only warn about disconnected directories
Date: Tue,  8 Dec 2026 13:18:12 -0500
Message-ID: <20261208181730.3279112-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208181730.3279112-1-sashal@kernel.org>
References: <2026120830-showcase-conflict-c896@gregkh>
 <20261208181730.3279112-1-sashal@kernel.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit 7d7a30aa59b5815446466dfaa61145dfc68e12e8 ]

When I relaxed the permission checks for open_by_handle_at() in
commit 620c266f3949 ("fhandle: relax open_by_handle_at() permission
checks") I added a warning for when walking up from a decoded directory
ends neither at the root of the mount fd nor at the root of the
superblock. But a superblock can have more than one root. nfs shares a
superblock between mounts of disjoint subtrees of the same server
filesystem and each of them has its own root dentry. If the decoded
directory lives below one of the other roots the walk ends there and we
warn.

Mount two subdirectories of the same export with vers=3, encode a
directory below the second mount with name_to_handle_at() and decode it
from a new user and mount namespace with open_by_handle_at() and the
first mount as the mount fd:

  WARNING: fs/fhandle.c:260 at vfs_dentry_acceptable+0x2e3/0x4b0
  Call Trace:
   <TASK>
   exportfs_decode_fh_raw+0x1de/0x840
   do_handle_open+0x46e/0xb20
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

The handle is still refused because the directory isn't reachable from
the mount fd. But an unprivileged user can trigger the warning if the
directories involved belong to them, e.g. if their home directory is
one of the mounts.

nfs isn't the only filesystem with more than one root per superblock.
Every root that d_obtain_root() creates is IS_ROOT() without
DCACHE_DISCONNECTED. reconnect_path() stops there and so does our walk.
nilfs2 shares one superblock between the current tree and all read-only
snapshot mounts and the root of each snapshot comes from
d_obtain_root(). So decoding a directory handle from a snapshot with the
main mount as the mount fd warns the same way. ceph gives the snapdir of
a snapshotted directory whose head directory was unlinked a root from
d_obtain_root() too.

What the warning is supposed to catch is a walk that ends at a
disconnected dentry, i.e., exportfs_decode_fh_raw() handing us a
directory that reconnect_path() didn't connect. The root of the
superblock and every root from d_obtain_root() are fine. So only warn if
the walk ends at a dentry with DCACHE_DISCONNECTED.

Not warning for superblocks with SB_I_MULTIROOT would work for nfs but
nilfs2 and ceph would have to raise it as well and then path_connected()
would call is_subdir() for every ".." on them.

Fixes: 620c266f3949 ("fhandle: relax open_by_handle_at() permission checks")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: Adjusted context in vfs_dentry_acceptable() for a single-line warning that lacked the upstream comment and EXPORT_FH_DIR_ONLY guard. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fhandle.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/fhandle.c b/fs/fhandle.c
index d5b8bb9f8543e..e4d0ad31cfade 100644
--- a/fs/fhandle.c
+++ b/fs/fhandle.c
@@ -215,7 +215,14 @@ static int vfs_dentry_acceptable(void *context, struct dentry *dentry)
 
 	if (!(ctx->flags & HANDLE_CHECK_SUBTREE) || d == root)
 		retval = 1;
-	WARN_ON_ONCE(d != root && d != root->d_sb->s_root);
+	/*
+	 * exportfs_decode_fh_raw() does not call acceptable() callback with
+	 * a disconnected directory dentry, so we should have reached either
+	 * mount fd directory or a root that isn't disconnected. That's the sb
+	 * root or another root from d_obtain_root().
+	 */
+	if (ctx->fh_flags & EXPORT_FH_DIR_ONLY)
+		WARN_ON_ONCE(d != root && (d->d_flags & DCACHE_DISCONNECTED));
 	dput(d);
 	return retval;
 }
-- 
2.53.0

