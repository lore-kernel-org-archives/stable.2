Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706056;
	b=lzmxW3c8vUYsucIw0co6tG63jVjgxhtCys34gfAsJHJm+Gsqg8/8GiBB4ChiuKRmN641
	 bmDQW0taYzBhAwlUCo7SLFajIJWY480v0wL6gSL0ZhWEQ4oKf3R6r5vT9+qD8wYUUvVKP
	 H7gLAEhnMi/PZkdyLz9IOZmJYVu9JuwhIA/MrMPXxMe2Zcs1/+KOGfUezhI1Y5luzrV2t
	 coNz06E7o20AHzi9GTylp5okRun4JQQjRcCIZMPtsKi0+ub+k300HcgqbNjXCgDf9NUxp
	 /usQkVxLaP3unbQql58UwP09tE/N5PJjf2VMgCIZTQwgA3sSMXtF4DLeAYEy+7sYH9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7YXYQLYMy/D6Qv6uAY7Qw3Q9RmC6cqAcDuCxWtkIMzE=;
	b=wwSvAF5kVPTAmhAy545wHbgd5HnDplaKlfZW2iTXOpbX/X5BAO5C3C45OHiUME833MYK
	 2g8DMdb9UeMPcRqEQoGSFY5M3fBPiHKpS/GrqxKFrJLUMdSjFNLVD8bCGBcAj/OAtEjnr
	 5xKi2xWl1tVkoikyC1G3W/n3cPmWKx2M4PjmgW5rf8e/Sy/tUqR8tkGREnh6pzD6B5KF+
	 JO709uVJoyz5uMaIPgz8axhg7qUHP4+kPnOsJRsOmbLAaB82/++Y+9rVvkS50ukiytvlP
	 BxIfjfaxWSmMP49VqO7J39FuW435SrRPc7zIGhcNTQodSBIQaKhaofiyz7qO0yXSpEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTzxkMPm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C9B606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTzxkMPm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 061F31F000D9;
	Sat, 19 Dec 2026 18:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797706056;
	bh=7YXYQLYMy/D6Qv6uAY7Qw3Q9RmC6cqAcDuCxWtkIMzE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UTzxkMPmNbWBBXxxJblu7i2vVlRVaVGXvfg2dKbmWTCxD0OoBibTsMnYW084EAZtz
	 fIsi148egUKa2JxgndvU03wjkog8nIYTf28ZajkUJb+v+egp50MHT4u0F0eem2DS6H
	 VYmcMDEKax3iBk2yhgrrg8EyeqKWP0EhjaKbzg51TMDeKngBTVN/EiiFQVDxuV6gJk
	 /zQrjq0eonFnUCsJZ/wBhAxlD8mWTCYEOkHUbwFyxX0J8Wcjy6kwyTrwAloyPOZCP+
	 NdQNjnVGE1v7f8ZRqKE9drkavDpwHud99g1w6zW0R3N8uxaMWWB0fqCPlOiNMbzUHL
	 i8oJftfQVFH2A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ovl: check ownership before changing system.* xattrs
Date: Sat, 19 Dec 2026 13:47:34 -0500
Message-ID: <20261219184709.1228152-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121948-chest-crying-f5f4@gregkh>
References: <2026121948-chest-crying-f5f4@gregkh>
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
[ sashal: Replaced idmap with mnt_userns to match the existing inode_owner_or_capable() API. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/overlayfs/super.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 85d7f7bc1177f..fb3f03b85e154 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -1109,6 +1109,14 @@ static int ovl_other_xattr_set(const struct xattr_handler *handler,
 			       const char *name, const void *value,
 			       size_t size, int flags)
 {
+	/*
+	 * The VFS leaves system.* to the filesystem, and the real filesystem
+	 * only gets to check the mounter's creds.
+	 */
+	if (strncmp(name, XATTR_SYSTEM_PREFIX, XATTR_SYSTEM_PREFIX_LEN) == 0 &&
+	    !inode_owner_or_capable(mnt_userns, inode))
+		return -EPERM;
+
 	return ovl_xattr_set(dentry, inode, name, value, size, flags);
 }
 
-- 
2.53.0

