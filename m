Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390018;
	b=n4+my3KIZnic2WydjcAOswdfUKKUpN83ZaBCbX8qGNBflNyIb/i3KvB85HeryxsBEZLl
	 W/Jke84H2xJTe2GryKrNZhf9HPAqjumihALyD1zSQDiIsFxJBDR1/i0yXJRwbQTB63WOu
	 Qzh7WEjdztMrgAx+j7Dfu1/pUSKJHsJTN04WnOktug9VAcSPvB2jePRcJsIOnFAIjaxOx
	 FrMz+hf5cKVW3MkOJ///mPzi/eDqHIf7IxsM8pX3OQsL8GZ0WWchHfk/HU4mEE+IWHpHE
	 tVS1pRgW2ROxQwCieZNPw6Cvl6Ial/5HDW5XsNBJji+FudNmN4gqeqHywy5KV0NFa0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YuuctsO4zvxMvmNA8t+dHir/pqXbcG9nPPo8fmLCtK0=;
	b=ECSXOFiehms8WU7pWI59Fo8AHdBcrKoipBgZ6MBREjsN4VIik19FO9LHMJu4m4c4mbTd
	 0JeNkWAbsBSuCGCdcbvSrfNqeeT1T6Drm7ePQY/vFOmCKk5Z2bJH+lj1GyfitICmJjxk7
	 73Qcp7n4D9kueiZm/f1qwiX8EydOOaxbe5JEz0IQk9ByGgmdoZXbju5Wzo5A5zjMLz3Aw
	 mtK5S+BwvwlyXjnbuevUNetU/T6vMPJIR/GQ3neN1lotD7QCh7Sltkx49Wf/RXXyyrwHD
	 Y5qH/Tsxf32NUvMWfuyzYphOdxkn/vWdiMzFh1/uVXQ8hi2uLugUQLCaleqGrQf/jig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbFlsXbi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE51606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbFlsXbi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E4AB1F00936;
	Wed, 16 Dec 2026 03:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390017;
	bh=YuuctsO4zvxMvmNA8t+dHir/pqXbcG9nPPo8fmLCtK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WbFlsXbi3Mo7pluZCyVocP9F1Dsc08kSuRnBtAbNhp+Bamt3wI/ipxlAvqGUf0IZp
	 lkcjob+osxTUILiuP6cdJ3vTGV1RxNXfa/80x7da4g6qHd3VdGRdRMmwWxpNjSilhM
	 gm8vdYHRYMGrUY2cv6PpXDZEmqowiG+ApxY+TudSwPay6oVsZzghuF7AoCYAogG7s1
	 d6eHcBAHTkQazA/TuJ9lUiw5E6YlrJuvRW+5bxLLf7YNt3IoKToczDFu3VL9Yq9dKx
	 zno4GmPcqm23D7M2HlbtiXhrbYqQKAAxjI8u2NpZIHhfVkA+Rbd2VOOY+RvSH9d4iY
	 eyL5Sr+ZijPgg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amir Goldstein <amir73il@gmail.com>,
	Dominik Maier <dmnk@google.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] fuse: refuse kernel-internal files as passthrough backing files
Date: Tue, 15 Dec 2026 22:00:16 -0500
Message-ID: <20261216025950.1671651-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121552-sixtieth-gathering-cb3a@gregkh>
References: <2026121552-sixtieth-gathering-cb3a@gregkh>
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
[ sashal: Applied the change in fuse_backing_open() because backing-file management had not yet been split out. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/passthrough.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/passthrough.c b/fs/fuse/passthrough.c
index 140e150be0de8..47a08ded63521 100644
--- a/fs/fuse/passthrough.c
+++ b/fs/fuse/passthrough.c
@@ -233,12 +233,16 @@ int fuse_backing_open(struct fuse_conn *fc, struct fuse_backing_map *map)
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

