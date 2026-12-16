Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389599;
	b=OkqE3N5gpyTjmQqZ3cjRxoqq9tKkNBimxkhySEmvpffqbeS+6YWjB+wwq8PZZIxPoEaW
	 DgM5y0siUreiVyDuaAUaqUb17GbNf/ki3STO0wdW/L61Kj13Fo+t+yarKPmm9PYjvlLk1
	 o/OIdbwJuHv2QS0F4dLFpQJgVzImI2MKnjJe3qM/cyHRPGo0TYZ5CcMw8GpZnXr4GO5+q
	 T2j463OC8qi03JP0AtyB+ANHGpu6gcjT01NBL1vCwF/hUaRwEQWjQQ3bdBf1I3Pwacal/
	 wFnhTOF1zlqK3d4zKCVrJVTMs1D/u8pl883zgsO/TrtD3kZnVmIF2PZ306Tti/x1azA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5H+mpYIdgmHFCevwVxqu0T5XZlauV/pPw3Dq63dOEK4=;
	b=hBBkKp+xwY+YngcDN9c/QbrnNkYNP9QK5m1nGdXffhxJpBlzYdGRA4UUnOyFviqMwCcL
	 tC6+dYFWEymNwjO2rmWl3hzexilzw1LGJDkAkh/9CPN5ys9ejICScyFBdZIFU991ES5FO
	 GBL0Cx3WlUSnj/4J9rmlIpRhUXg8lYe0TxJKpu/3jL9Eo054VdWPqYtdQkIsu8ZM4tc9E
	 V9tS206ad+LxXJ03SUy4SPqriCfGJv1GyXVKyX2RELt/mI4UzCorss2KlU6IbsHSnlG4q
	 DFrtM4+PG9gCcfIGB1elTejT84ux7Ci75AJtZ+J6RBnRkunmg3H0J8qjf+Ig3fEBXvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QH/ZTB8U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E5E606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QH/ZTB8U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3584A1F01565;
	Wed, 16 Dec 2026 02:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389598;
	bh=5H+mpYIdgmHFCevwVxqu0T5XZlauV/pPw3Dq63dOEK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QH/ZTB8UGMqnj0bm+3Memp8AIL27wu5wvWAgtZWo+sWfAKdLSqB2vYXj1ZKBUOl/D
	 sD94p+zfFxqlxuVi/wYtuOYyR4o70fcfR8KU9l+Bd1lZhAou+iaW1td2fyf28h+dow
	 sHL98O/RBWDMnpFX1tv5pyTQ5eojPkYHyvSjOx9XbxrfGMJAMQqGnxfmP9+0eAn1oQ
	 NzgSqrqZxFY4iEpkoRFD1jGG0Ck0OIdohSr0tL/0hxOflFE6paJu9YCAtxAyNcgYmO
	 1+vIKc8AGY+3Z7lv2lTtQ3UumWlPNRNNRD8nulZC4cK10YE7Jubn7IJ84vPfXYM65+
	 Fo/eI3Tl+pkbQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amir Goldstein <amir73il@gmail.com>,
	Dominik Maier <dmnk@google.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] fuse: refuse kernel-internal files as passthrough backing files
Date: Tue, 15 Dec 2026 21:53:16 -0500
Message-ID: <20261216025221.1638437-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216025221.1638437-1-sashal@kernel.org>
References: <2026121551-carless-whimsical-1dab@gregkh>
 <20261216025221.1638437-1-sashal@kernel.org>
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
[ sashal: Moved the check into fuse_backing_open() because fuse_backing_open_file() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/backing.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index 472b6afa7dfff..3890af6bbef6e 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -103,12 +103,16 @@ int fuse_backing_open(struct fuse_conn *fc, struct fuse_backing_map *map)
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

