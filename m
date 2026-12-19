Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706427;
	b=3RcZipW9HDH17EuOmELzvmVdI4L9yDtfCFFLUDJSGoosdqFDLkULp/EMglZKuCUNrQVm
	 YKtt76FfImrS3hBzNsT1byfXqhk3a1qvZ9Q/Gpp8yb7+OmfKU0/cfjR/SURyC7Z4NNk7F
	 bmlxSqxu3ptPfr1BWuy3Auc7OqGeihmT+r0BMbdbxDy5u84Ug2rKGE5qOs1vjQfJjkPQM
	 ybbmJSe7neKDF8mDLx35lJlozpuvxPpvIM1cOANdyAaLra9wx5yG3x/WsY9JUQNjHDk3m
	 RrMOhc5hTunx2ZY5crlj5QZzgI8ejo12V3V+ObmpPxvb/nAtU1u/ctOXcaCy/oyLMVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/1Mh2gGWBvWGJUVWFBFrM7i7rjqs3wzrT39gKnrOCco=;
	b=FGHpS4BQeraCAS2IZrXlKgNrOPx+W4ZhNyL0J+qUz+VzsjgCjBq2O1HCboHHEnqf+PL8
	 /lEZms5JphfTQUh6tLo3/qa7ZwStcfr3qjL/Rwll0TWKwYbeuF0hv8qudkUq3ucwNOA0g
	 fKLVV2/CHj+jW7AMg4zurJeAOUU37s+8rXgPHCKnM0oTOgNCQ+yihzds6xSFF9qkRfa0B
	 51CeBrlKWWKrJlZ+97wwKxC0w+DnotVmjUzRg3Po2LYDZK7kC58uI4oP61O2/pa6egEfY
	 2LDqdb5h6LCeoX90srP5LzpKzDW21PU6kYG4ZWEQ554tRU2BlRpRV3xjiuqBsYeRIEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9OZo9V6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6703A606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9OZo9V6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FABE1F000D9;
	Sat, 19 Dec 2026 18:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797706427;
	bh=/1Mh2gGWBvWGJUVWFBFrM7i7rjqs3wzrT39gKnrOCco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C9OZo9V6KZQn9aShJ6jvZHeDIN8Rc1zQO+FbMPiUfY0fuId5mCKxMKI0ApJ+B6w1E
	 uRJM53cRLgl1Zam9W/sjZOARjj/smQU6CjjenJmAch8uiXtJBHsSrAYVpoDTsLhTec
	 NCU9fbr1sE60WOID7++VLAdZ31qZYialiNdeQ4Mue2kfS/7W+i1XJzzSl2R3uC2kq7
	 ntz44hlq8KSp8/0ibSH4aMor5chZRV6DSUHNLE/jS5R16Lao3gsg12J98F490148Z/
	 GHWcrtele2mAqoj8ubdJks/OoyKN7howC/BfYanoamb0Y4jRq2vfCUBWR52FbCCzTm
	 iyyWCgMtJx4KQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Song Yan <imeoer@gmail.com>,
	Amir Goldstein <amir73il@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ovl: do not revalidate disconnected real dentries
Date: Sat, 19 Dec 2026 13:53:45 -0500
Message-ID: <20261219185323.1308304-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121935-unwatched-unequal-f407@gregkh>
References: <2026121935-unwatched-unequal-f407@gregkh>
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

From: Song Yan <imeoer@gmail.com>

[ Upstream commit c2531939d5b959ece481f2c9f062cf53fe8a59da ]

When looking up a copied-up non-directory file with a lower origin
after dcache eviction (e.g. drop_caches=2), ovl_lookup() decodes
trusted.overlay.origin via exportfs_decode_fh() -> d_obtain_alias() and
stores the resulting disconnected dentry (d_parent == d, d_name == "/")
in oe->lowerstack[0].dentry.

On the next cached lookup, ovl_revalidate_real() invokes
d->d_op->d_revalidate(dir, &n.name, d, flags) on that disconnected
dentry, passing d's own non-directory inode as dir and "/" as name.
VFS never calls ->d_revalidate() on IS_ROOT() dentries, and on a FUSE
lowerdir this fails persistently with -ESTALE: since v7.1 (commits
2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0
while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
immediately; on older kernels fuse_get_dentry() invalidates the entry
timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
-ESTALE without dropping the overlay dentry, subsequent accesses keep
failing until the overlay dentry is evicted.

Reproducer with a FUSE lowerdir (index=on ensures origin decoding is
enabled for FUSE's null s_uuid even when redirect_dir/xino are off):

  mount -t overlay ovl \
    -o lowerdir=lower,upperdir=upper,workdir=work,index=on merged
  echo copied >> merged/f
  sync && echo 2 > /proc/sys/vm/drop_caches
  stat merged/f   # ok
  cat merged/f    # ESTALE

Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
and return 1, matching VFS behavior.  The upper dentry is still
revalidated as usual, and a root or disconnected lower origin dentry
has no parent-child name binding to revalidate.

Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
Cc: stable@vger.kernel.org
Signed-off-by: Song Yan <imeoer@gmail.com>
Link: https://patch.msgid.link/20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: Placed the IS_ROOT(d) check directly before the two-argument d_revalidate() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/overlayfs/super.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 85d7f7bc1177f..6382c09c1cae2 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -125,6 +125,10 @@ static int ovl_revalidate_real(struct dentry *d, unsigned int flags, bool weak)
 		if (d->d_flags & DCACHE_OP_WEAK_REVALIDATE)
 			ret =  d->d_op->d_weak_revalidate(d, flags);
 	} else if (d->d_flags & DCACHE_OP_REVALIDATE) {
+		/* Like the VFS, do not revalidate a root or disconnected dentry */
+		if (IS_ROOT(d))
+			return 1;
+
 		ret = d->d_op->d_revalidate(d, flags);
 		if (!ret) {
 			if (!(flags & LOOKUP_RCU))
-- 
2.53.0

