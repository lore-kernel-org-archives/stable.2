Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704667;
	b=CHmmSe2kkl6qi1qxUrpX1H2vefeAb6N2H0zeyJzhkuLvw3anG88/2ECOxRSinjg2fSbo
	 n2rTiL4Ng4bvyIuCByNLPDToeHsiI4CLPvLMXYYWX1W54NbOn5bMnI0wOUYJ/R/PwCsmJ
	 DYtjE7FFhOTnyFzWNg6rglBC5JP+YBKjYVf5iUbq0zNNytDmhpS33jufWfcRWOsfhPRQD
	 CN6PRH0vszyp2aSIDDh3BI3eEqEC6QOfSiLNMzrvxMHolh3gATbV39q+vo52t78chVP9G
	 Ni0kpuVaA9+Dt6dR0ptqPMGIiLpkaNI5S0H2UUasS0/ImJkeUH538NJiyAFQOyAWkPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LKTz42TB+VUWdoUtKsv6SU84UPr4bRmlWi+NR+K924E=;
	b=mtazDMl/xx+RP/YtcPCNyHYZCENrKY8p5fo7Dd/bps71IatScyVMYyv8uOkDqQWeE1kG
	 DBiPPMZSBI6t+AHHNi5jpdrdfREdEVY69Trh7hrKgGa2x5kvluro8xxQHQ8Pj1LnnYgxE
	 ybF8YqtQB6q6wpwvPQ/V0FG7dZQhgBFV0fXa1+scze0EFH7NBzNmF+cFrtey/2MbixSjA
	 SjIo87dQ8RsT6epu575HxfnZf2rb7BsQVllkt/9Dh43AgIS/057ptnF117fZsGYku5Ebm
	 9AQ/dzw8LWRjD56n3OeEx5oMApUaTxLow6CecGdQ/lb+qO01C56DteVcrMbsajMFWOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emc4CY1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D521606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emc4CY1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41F971F000D9;
	Sat, 19 Dec 2026 18:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797704666;
	bh=LKTz42TB+VUWdoUtKsv6SU84UPr4bRmlWi+NR+K924E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=emc4CY1+sogB58Ge5evUwJdzKuUPAld4L3HBaSFnYEPem9dRRhQZ81hT+LT+ngMsA
	 +jGnX06y+smjlo8Zz5uPtXqC387raujzKRQzQ5jL9MzsJbgTk29FQ/jl11gU1dg/M8
	 jnLWKnhZAcsOtqyMjd+zwOhomyUmrxYbpk/Pe1zRv0jqt8eUBM3lkG6THOPKbYbX3D
	 tVN5zopHYHuSkIDux1GA+JUU6k5PKExZ4jFlSH+dM3LUQ660gFA958nfZM7XwodbS1
	 cZ2GoOIxEPRiamzDqRCc7pSGtGZEIGeMrRshCuelI7ApYC9mRlztg6lWIK2FqyDXKL
	 RVK7gHbmPCU0A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Song Yan <imeoer@gmail.com>,
	Amir Goldstein <amir73il@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ovl: do not revalidate disconnected real dentries
Date: Sat, 19 Dec 2026 13:24:25 -0500
Message-ID: <20261219182405.1123782-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121932-cacti-footwork-e862@gregkh>
References: <2026121932-cacti-footwork-e862@gregkh>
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
[ sashal: Placed the IS_ROOT(d) check directly before the older two-argument d_revalidate(d, flags) call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/overlayfs/super.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 8f902ef3aadbe..8d66bc1f5d6c9 100644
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

