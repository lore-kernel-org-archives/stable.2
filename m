Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389763;
	b=OwT7nSHjB0unmRvNWGm54SEcSDyBQUieFW9fzvoYWn/Rvq7lqaLAEL76iuSGLoxpOguM
	 BUbN/Fu/GOB1G8dxkFRf6JmMSBAWxXhEADE6aVxAhJibdNV02hip6jvhtRKB+XcKAQdq8
	 odAAo/0D3PTO0oVnbC8WtKFj5dzH0I1R6EW3UWA58D+bt44pIkjoF8bXExL92XwKvzHuM
	 60OnMmqslVUVZML9XYL35g+EJZULv9qlQZCj02zBBnN1tDG4fjqz4aMGfwAYrf3GJD+iv
	 /h8gqnG8W8999fFshHGvzkH85pn5SxqB/StG8qLULgt54lSEfa3Dqh+uAgjS9oWGnmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m+F2evGNG4qvYg0mKjIbwhx10xBRiPHEHBWAPcz5YQg=;
	b=zm7foOAEOGGPcBmjzKAO8ZcTUHfjFfBqOYoopxqkSDqVIdJYu0YxBiIInxaP0JdPTVzw
	 40uaJ6NLKO59gTQ7pAH6mdnkXarMwm0ZQj9wq6GgQlzkdhawfEVhK+4GM/Oj7zINagqOc
	 1hJtMPKCgUTjQVg3+gKDBfqA2nW8PAck/uYJQKlqA5rCXm4gnlvI5pi8ZEUX40xC9UBRH
	 HZ0iG5MrQaD/8IxsBds/ZtGGqJ83kjnEZ66Q5wdseJCRZiv3GA5qpUavplGS7N7bbHrjq
	 eeCYNaopft7GLy6d+oO2khWapbsS1b5H+jD+5NjmXntFLtCZz5Ki8PwQ2ulJfF/rwyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tt96YnSE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D929606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tt96YnSE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DFEE1F00936;
	Wed, 16 Dec 2026 02:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389763;
	bh=m+F2evGNG4qvYg0mKjIbwhx10xBRiPHEHBWAPcz5YQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tt96YnSEcF40rX80SJz8ypKj+fZs/8U4myJ6HrjzEihbrfcqaqpHSXL0O8bUDo8A1
	 8c3yw91xR4UvqNo9qIswR2DxyO7HdbYS9b4m4Hd2LbCx8bVgjwIjkJIFer1zLc0jnP
	 IMFeBXeWJP/WUvunENnVK0HGcqjGtm9Wq+xJyEZWsBU7aedV6SnrqfEngGrP7UE+Ja
	 YBnyIVsX/37EyrySuyZA8pMepAYqqDKjiDDmyzEUTBla4ssE5TG2UjqPDfsXXTjvyR
	 JBCvtq9yNEd/vsP2kdqm12Sd91SEGiGEvUhwNi0g0I4TVQzoVPL8MDcvhiPZfRtEbr
	 y2ycO0YmWvbZA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amir Goldstein <amir73il@gmail.com>,
	Dominik Maier <dmnk@google.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] fuse: refuse kernel-internal files as passthrough backing files
Date: Tue, 15 Dec 2026 21:56:01 -0500
Message-ID: <20261216025537.1668965-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121551-pushy-breeching-a085@gregkh>
References: <2026121551-pushy-breeching-a085@gregkh>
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

From: Amir Goldstein <amir73il@gmail.com>

[ Upstream commit 22767ac8b0a55a17e2fa50ea463c2b14e78872d1 ]

The fuse server can register a regular file on a filesystem that only the
kernel mounts, such as a memfd, as a backing file. Such files were never
meant to be passthrough backing files, and some come with semantics of
their own, such as memfd seals, which passthrough does not respect.

Refuse files on filesystems mounted with SB_KERNMOUNT, as is done for
files on pseudo filesystems.

A fuse server that wants to keep the data of its backing files in memory
can create them with O_TMPFILE on a tmpfs that it mounts. Such files
cannot be sealed.

Reported-by: Dominik Maier <dmnk@google.com>
Closes: https://lore.kernel.org/linux-fsdevel/20261203020416.3569911-1-dmnk@google.com/
Fixes: 44350256ab94 ("fuse: implement ioctls to manage backing files")
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Tested-by: Dominik Maier <dmnk@google.com>
Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
[ sashal: moved the check from fuse_backing_open_file() to fuse_backing_open() using backing_sb and the out_fput error path ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/backing.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index 4afda419dd141..32d756d4f3217 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -102,12 +102,16 @@ int fuse_backing_open(struct fuse_conn *fc, struct fuse_backing_map *map)
 	if (!file)
 		goto out;
 
+	backing_sb = file_inode(file)->i_sb;
+	res = -EINVAL;
+	if (backing_sb->s_flags & SB_KERNMOUNT)
+		goto out_fput;
+
 	/* read/write/splice/mmap passthrough only relevant for regular files */
 	res = d_is_dir(file->f_path.dentry) ? -EISDIR : -EINVAL;
 	if (!d_is_reg(file->f_path.dentry))
 		goto out_fput;
 
-	backing_sb = file_inode(file)->i_sb;
 	res = -ELOOP;
 	if (backing_sb->s_stack_depth >= fc->max_stack_depth)
 		goto out_fput;
-- 
2.53.0

