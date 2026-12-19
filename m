Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702969;
	b=QzXMp4mIM4LVOScHkL1fyoRZZcnVRWqBzks2LBwfsIrQc4tNaYqXsapudGDonUxd4/aP
	 7EcoRUlaPGlYOFE9ioNSKtAmqO2cnr3ZDjTMaRVSaqqvNsl5RBiR6FSJTpGnhko1Wxqhh
	 7d/xuKiT9oxEWijv9oiPsyyHl6AKpU2FJzju1QgTNbewIpJMtwkqGQmMq6RA2H5oDw1P6
	 J1wfMC+nSYcM442soAmzqa3U8SHlEFZVNXgjJQ4mPltxD/ScNBFCcz6fe96X5KbUH16l9
	 V0JQSGQ18gmiM9wgWbA1h3ZSTJccoGG+Gqox2/NH77vRdexp7XMuWKi0+fPqPXxxcRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+f4vhuReFso758FWooCZ+SRWJRpQH+QisZ39pZ7fexU=;
	b=VoRZDtnYCA820WCVEWjCudXN4Ru4bHL8qOZC8FlGPTbHPrcDxdChY1+tTGQ79pVblO9K
	 KgUZUhJjGb5IGnz2wtKuFkfIyWW5w9vgaR7USywUMUZYR5sQNRuVn+TtVSVZlicOuQ72p
	 lxX5el7Ssg3cRpEx5/KGenqOTAl8LvAbfa3C3A3UqcuC3wvCGxumEkX37TU/ASInSFz4H
	 m8ZqU85pBOsCic41nZ+uEKyXbU0ZmWTcHqLccILAaJuS/48/BsDuBBod5OGkfok2ZqM3c
	 LZRAtaGMXAgy718BjxOaiYoHbi657LEt5GlDErCa3PkMq9YhjUEB+ZQvwQEsrEZYkIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ytw6LwDF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816C1606A682
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ytw6LwDF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2B0A1F000D9;
	Sat, 19 Dec 2026 17:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702969;
	bh=+f4vhuReFso758FWooCZ+SRWJRpQH+QisZ39pZ7fexU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ytw6LwDFcv+6f0RmD1zCnW3/i0QeWkXu8SlXdz842aAXOZ4clgiDxUD6vJGUl5EaR
	 zJimYeSXocv3Ua6Ux9cgVM96LT0Ocf+tAk4MdiKQx6ki1tZpRTgcvn3ZbiY7eQsrTh
	 Jq7+0KTSvuIaUypYd1CVb55o7V5veY0ZOho8qyara//mNdmH9y6LApcKRGly8O2xyy
	 bv09KO5PrrQjpOrww4xYw4rHH9QTLPUCQtaaE9X+HxnV1UVMW0kZJtxNMlVAwVtw8W
	 WKpPK7c/6PQBuLiG192LJ6Bbm9XfaYz06VWaryI5I/PCnkGsUv6sWmxooMlAJSrAu7
	 IuFRGOlBVTUgw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Song Yan <imeoer@gmail.com>,
	Amir Goldstein <amir73il@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] ovl: do not revalidate disconnected real dentries
Date: Sat, 19 Dec 2026 12:56:07 -0500
Message-ID: <20261219175543.984922-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121920-snowy-facial-ca60@gregkh>
References: <2026121920-snowy-facial-ca60@gregkh>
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
[ sashal: Adjusted context for the older two-argument d_revalidate() interface. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/overlayfs/super.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 70f2a750ae3df..63e8b7566b985 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -91,6 +91,10 @@ static int ovl_revalidate_real(struct dentry *d, unsigned int flags, bool weak)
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

