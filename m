Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703507;
	b=C+YSkplkn/QaKYQqgYcQXE3xQ6tdH+caT7vMBFy+4J8Ix+EgodHNCooqqm1IBesOWRdI
	 qnDLWpAWVF06KfsMl3Q8+wNCkfFhguNam2Zq9TfPSm9G4uwhEjuXh+p2QT3PgXU66T9xj
	 yQUcgnq993vzK1dOKG5lxf2e6Om/JG2XOiBuQi+nqKS2NBPy04pSG2unwbEFUoWDVq+w7
	 UBOB9VnvG9kG+zLa/ryxJueNZ9MZiRviEVNaHL95/dgqVgOJOnAL4hcuHZ1qjBmD8/scu
	 bjQcuYCAUE1q6GReL5yVBAFnexFp+xmmSRJ5V5WoP3BkRCF50y45mdLjNEkJduQReqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3Cc6/vKR1PnISmVN/k1Rqx+K6y/TBpBn/rI68ytCkls=;
	b=mK95Hsdr3fBjUsbKRFLBbpSVTODSC9ajNSa+Xjylu1rxxxs2dMlxOBKFBE6NfR3lyhmM
	 7PuD/v1MrE3c2mN83Ww9XjJT+5mXhzPD1RGJlGAUGhmYDvlEXWfWk3l1gEHRZZDLfZmMZ
	 rKmwI96JyognsUy2KmenFKcZQcXyD1sq4bkzaUU1waY3taFVRS7p1BQIYVlu4pLWm22bs
	 H1HNnHk1oSSJ+xR61MTJ91YHoEPnKKyYkhk7FFZyiyTgjDJycxJpJq0pPcf2TY0q5HYA9
	 tnGveGz4KEzXyBlBxF5juHSx8ifUuN/ia2rldD/u/R/dturG8LtQmu4A3llJMtNeq9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+ZDxDpf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2A6606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+ZDxDpf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52FB91F000DB;
	Sat, 19 Dec 2026 18:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703506;
	bh=3Cc6/vKR1PnISmVN/k1Rqx+K6y/TBpBn/rI68ytCkls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J+ZDxDpfRgwJ2HxypBSf4StLSDoANe5yK9c7PGvRKXurPZzQcuXlfN1kg4JJuxuiG
	 U5K8r6lCqT7JKE0Mn9HNU8vXxJhNWe7KrFXFOfaXKMI1fUCIN/Pl2mv/tM/p+N4NJx
	 QP5JQI854weyTdVrawyi8711oTK6FjYCiNy55zyG+FTdJd7R/dsxkMWfkClpYS/Ezr
	 voUGVI/r3bc6sQtqighofgAo4lujCb65k2Vn3PiUeu0cP9C6ddHeVzZSk6TbzFgv0F
	 goTxb+TtT/58WNMlfwRjX6N9Ua0tePeKCBVByhmKXAGfNYtzrNENPtKKE6ZJ1xh57C
	 G7FGrWOlSmiZA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ovl: check ownership before changing system.* xattrs
Date: Sat, 19 Dec 2026 13:05:05 -0500
Message-ID: <20261219180440.950097-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121943-platinum-photo-ac2c@gregkh>
References: <2026121943-platinum-photo-ac2c@gregkh>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 355f76d45b4bddf95e15aab6f2ea9a036450386c ]

A missing permission check for system.* xattrs can let a task copy up
files that it doesn't own, and change xattrs that the upper fs reserves
for the owner.

overlayfs works on the layers with the mounter's creds, so it has to
check the caller on the overlay inode first. But xattr_permission()
leaves system.* names to the filesystem, and only the POSIX ACLs get a
check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest on:

    vfs_setxattr()
      xattr_permission()                  0 for system.*
      ovl_other_xattr_set()
        ovl_xattr_set()
          ovl_copy_up()                   as the mounter
          ovl_do_setxattr()               as the mounter
            f2fs_xattr_advise_set()
              inode_owner_or_capable()    tests the mounter

The copy up stays even if the upper fs doesn't support the name.

The fix used here is to require the owner or CAP_FOWNER on the overlay
inode first, as ovl_set_acl() does.

Other tasks can no longer set or remove these xattrs on a fuse or NTFS
upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
EOVERFLOW, they now fail with EPERM.

Fixes: 1175b6b8d963 ("ovl: do operations on underlying file system in mounter's context")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
[ sashal: Applied the same change to ovl_other_xattr_set() in its original location before the xattr refactor. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/overlayfs/super.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 8f902ef3aadbe..fec4699dd0d95 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -466,6 +466,14 @@ static int ovl_other_xattr_set(const struct xattr_handler *handler,
 			       const char *name, const void *value,
 			       size_t size, int flags)
 {
+	/*
+	 * The VFS leaves system.* to the filesystem, and the real filesystem
+	 * only gets to check the mounter's creds.
+	 */
+	if (strncmp(name, XATTR_SYSTEM_PREFIX, XATTR_SYSTEM_PREFIX_LEN) == 0 &&
+	    !inode_owner_or_capable(idmap, inode))
+		return -EPERM;
+
 	return ovl_xattr_set(dentry, inode, name, value, size, flags);
 }
 
-- 
2.53.0

