Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699425;
	b=HxdhfXEf4Tvi0lt0VL+Nsl88P4U01wwnQuAhzENyyt36mL4rWitnXguOi+YOP50701Df
	 +vlhOo6mNXvGGxRXRkIEP42Eubhv3vXDKj4PixPR/PODI0CpZWteIt9zJwXz6BirCDKxw
	 4SE836v5E0oUW9HXAk4uZrR+Usyh5iI0NGHdIQZAfW/kZlfhCtEgofYNnUWVu6Z6tuqbX
	 Eyxc0/QbS1mEo4FMR9DshznIVFa1GT1g9zA4VlnM5wo0lhzEA9rd062V019G+epvd+DEM
	 M3oK5FqzvJGCTSyQGAmzu3dw12wM3XcDwFczlCXR/u6mkBqdw/h4ezHg5SRj+CgKu3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oGxgj3/m3Y7vu1Qtrp8nrDLHSU2SY1jvXFggeWYxcQo=;
	b=kvIEmkQBZg/oYjN9eefn1YR7UxUk7ufJ5G/Spj9ol+X6sxkSAN2Ypnxmm8fwXS+p9YdG
	 lJXlJz5LPp/wtsMAimpikuW7WN7sEcjGpWJqBJCJ2HcY9wYRSh03r+UJM7JiRf1BCPkzl
	 1NVj+302b7k/Zj2k/Yk/cdiQxt1Wj1pD+RYL7u8o7txYCbsSb8OJmnQ7tOc32PmKHwVar
	 +PTUYPWqzUCXFuYvgkSs7jTgu26/Gcs7tqmpHR+GayO/43CskUsdGcoRxH82Xvdc14tUq
	 nLJWO6yidZPZ5rBSdR6McBCTGdvaKIsuMrE33kjqpS+nqWD1a3/w0Rzn/g98E+TVY3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q1uxIB3/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33D0606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1uxIB3/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F08C91F000D9;
	Sat, 19 Dec 2026 16:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699424;
	bh=oGxgj3/m3Y7vu1Qtrp8nrDLHSU2SY1jvXFggeWYxcQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q1uxIB3/f92NJ8leRX3qgazVKtvNumWVriLdlNTkdM9G8Flb+UTfBBPDW1pwoMgqN
	 09YWuYSB6W5jSqFtXJqSkpwaaqQldm2mAJ9VU7s8NVm8rGwi7AIc3QgN9+VuB1KH5a
	 w9KiAUNITSv3tM/K14Dk2pM11bXsYaZmYClH0vUgEmqtaK8ywmUArr0W6HQYbm7zgc
	 Zwl/XVe+nbnbpqM1LKhHWGF/J5b9U64XJ/cBzf+zor50Nd/IFEyTaEH1EfSFdZgIlX
	 SAK1lXcVW/Dtauj+yGAxepd+J9DJJn2I7EcX1gSrsxVlkprx/97PRQ49XLqAeWGHTo
	 VDGj+hnZlP31g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Tejun Heo <tj@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/3] kernfs: Acquire kernfs_rwsem in kernfs_get_parent_dentry().
Date: Sat, 19 Dec 2026 11:57:00 -0500
Message-ID: <20261219165611.165224-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121903-washroom-bullpen-b88a@gregkh>
References: <2026121903-washroom-bullpen-b88a@gregkh>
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

From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

[ Upstream commit 122ab92dee80582c39740609a627198dd5b6b595 ]

kernfs_get_parent_dentry() passes kernfs_node::parent to
kernfs_get_inode().

Acquire kernfs_root::kernfs_rwsem to ensure kernfs_node::parent isn't
replaced during the operation.

Acked-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Link: https://lore.kernel.org/r/20250213145023.2820193-3-bigeasy@linutronix.de
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 4ac90b9c4e94 ("kernfs: check the active count only before a node's first activation")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/kernfs/mount.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/kernfs/mount.c b/fs/kernfs/mount.c
index 27f88e86a53fc..76a0b5b31586a 100644
--- a/fs/kernfs/mount.c
+++ b/fs/kernfs/mount.c
@@ -145,7 +145,9 @@ static struct dentry *kernfs_fh_to_parent(struct super_block *sb,
 static struct dentry *kernfs_get_parent_dentry(struct dentry *child)
 {
 	struct kernfs_node *kn = kernfs_dentry_node(child);
+	struct kernfs_root *root = kernfs_root(kn);
 
+	guard(rwsem_read)(&root->kernfs_rwsem);
 	return d_obtain_alias(kernfs_get_inode(child->d_sb, kn->parent));
 }
 
-- 
2.53.0

