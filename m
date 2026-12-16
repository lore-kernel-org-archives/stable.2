Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386277;
	b=KUWBxilMVWgyJflYrXYNCJ7YCFPV9P2ZPeq1ph/YoYIXJg3nPXXQesvoge9I1n2yHCqz
	 1P1wL1ipt9OQCPA7x3IxaONU74GmVw3ewLLUktABrV34ABeVIMt8XpzXlrlb7zo664tgB
	 KhoDUpgF06dC44gFrpiWHXzBQgQdjrzFW4/oqnYDVzBG04Vd0MNioIoyN5c4Rx5VXbWcs
	 QH/G3R4WWZYWAFHWI6g307FW/XptGJQx9Co79/7wv3TfCMu58EZXA4I69FhbXJERxY810
	 piagTVAKI6mO+P2SFDg4xylUFlFLyRTC0ekndd/5TB1LMG7GuvICGUC1EGnoV7rSdwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jNCrXhhpD/bpchLSQPadtRd+EPOUFGpaOyXt/yMdL2E=;
	b=s2WLWETUNAbnxH19qiNyH/MTTC6j8IBo772EEd8kQoZNHM2oeMZFgj4bUIFL55WOrar0
	 zf0ibx3t2rTBs1Vy3Sf65TYAnZedRx1sSaZGfu1nyp+7mx5mDXnbtADHGNyo/ggnKlOMZ
	 UdltUhYst8GFdTLOGJBANP11VXEoIHbtAF+QkmHp3ed/n3ynQ2lKPg+VY+JP2h2ERxs6W
	 jg9tCyvy46jN34S7n2GWJjzAxjMR39BNhaXsBozcmUGJ4+JOogxneE+/i63jiFUUPeX1S
	 D8m7HbprPnJbyxRN+HLcxGJsZNWEo7uICa2Z7i0t/3BTRgU4t+0OvK6yIbEsZFsK5+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZIcT4Wl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB6B606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZIcT4Wl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3776B1F01562;
	Wed, 16 Dec 2026 01:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386276;
	bh=jNCrXhhpD/bpchLSQPadtRd+EPOUFGpaOyXt/yMdL2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IZIcT4WlOI+TmB52qtOTLE+Ne+6oFBANbITCNvMMYqfs1CA7G3SSBpxHfE2E6Mvsv
	 G4CxKPxPPsB6rqRpo9HEsnxgCT6hWOAyx/Bx4/sN0F/aMKA5PX466YTrGoGBi/HWFg
	 rna5H9G9Po4yFkdaZQtlsL4Cop/5p8a9dvmpMLew6uIiE4vvHur9Jgd1r/PRjoYFUD
	 aZdy+kqXx57iw3EfxXAOSFTzw6rWy37HSuyIMqzrLrR25AahiwsNroTdAD6+8/0rUy
	 F37Ii8vnGtUAHwR/XnRiOYbvjo4rNH+X8I5PFj+Ybcy8NMchHgPXb677K1FKDDQHb/
	 Isawc40OO3CAA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhiguo Niu <zhiguo.niu@unisoc.com>,
	Gao Xiang <xiang@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] erofs: print error code in erofs_err() of erofs_readdir
Date: Tue, 15 Dec 2026 20:57:54 -0500
Message-ID: <20261216015747.1476473-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121553-directive-spendable-b4cd@gregkh>
References: <2026121553-directive-spendable-b4cd@gregkh>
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

From: Zhiguo Niu <zhiguo.niu@unisoc.com>

[ Upstream commit bb6713757f26cb11a12723b7a8ae0ec6e7200eeb ]

Under system stress tests, the following log frequently shows up:
erofs: (device dm-8): erofs_readdir: failed to readdir of logical
block 0 of nid 124

Without the err value, it is hard to tell whether the failure was
caused by an interrupted read (e.g. -EINTR) or a real I/O problem.
Print the error code so that we can get more clues to the problem.

Also fix the similar codes in other erofs_err() call sites where a
real error code is available but not printed:
- erofs_read_superblock: "cannot read erofs superblock"
- z_erofs_init_pcpu_workers: per-cpu workers allocation and CPU
  hotplug init
- z_erofs_readahead: "readahead error at folio ... @ nid ..."

Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
Reviewed-by: Gao Xiang <xiang@kernel.org>
Signed-off-by: Gao Xiang (Docker) <xiang@kernel.org>
Stable-dep-of: c9f1f6a547f6 ("erofs: validate fsoffset alignment and fix metadata reads")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/erofs/dir.c   | 5 +++--
 fs/erofs/super.c | 2 +-
 fs/erofs/zdata.c | 8 ++++----
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/fs/erofs/dir.c b/fs/erofs/dir.c
index 4aa52a5f204a0..a39489fe7df2c 100644
--- a/fs/erofs/dir.c
+++ b/fs/erofs/dir.c
@@ -83,8 +83,9 @@ static int erofs_readdir(struct file *f, struct dir_context *ctx)
 
 		de = erofs_bread(&buf, dbstart, true);
 		if (IS_ERR(de)) {
-			erofs_err(sb, "failed to readdir of logical block %llu of nid %llu",
-				  erofs_blknr(sb, dbstart), EROFS_I(dir)->nid);
+			if (de != ERR_PTR(-EINTR))
+				erofs_err(sb, "failed to readdir of logical block %llu of nid %llu: %pe",
+					  erofs_blknr(sb, dbstart), EROFS_I(dir)->nid, de);
 			err = PTR_ERR(de);
 			break;
 		}
diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 9052c254b6d06..80e8e49bbcb50 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -273,7 +273,7 @@ static int erofs_read_superblock(struct super_block *sb)
 
 	data = erofs_read_metabuf(&buf, sb, 0, false);
 	if (IS_ERR(data)) {
-		erofs_err(sb, "cannot read erofs superblock");
+		erofs_err(sb, "cannot read erofs superblock: %pe", data);
 		return PTR_ERR(data);
 	}
 
diff --git a/fs/erofs/zdata.c b/fs/erofs/zdata.c
index 6b07e73ee2aaa..f6882432b9ab2 100644
--- a/fs/erofs/zdata.c
+++ b/fs/erofs/zdata.c
@@ -416,13 +416,13 @@ static int z_erofs_init_pcpu_workers(struct super_block *sb)
 
 	err = erofs_init_percpu_workers();
 	if (err) {
-		erofs_err(sb, "per-cpu workers: failed to allocate.");
+		erofs_err(sb, "per-cpu workers: failed to allocate: %d", err);
 		goto err_init_percpu_workers;
 	}
 
 	err = erofs_cpu_hotplug_init();
 	if (err < 0) {
-		erofs_err(sb, "per-cpu workers: failed CPU hotplug init.");
+		erofs_err(sb, "per-cpu workers: failed CPU hotplug init: %d", err);
 		goto err_cpuhp_init;
 	}
 	erofs_info(sb, "initialized per-cpu workers successfully.");
@@ -1903,8 +1903,8 @@ static void z_erofs_readahead(struct readahead_control *rac)
 
 		err = z_erofs_scan_folio(&f, folio, true);
 		if (err && err != -EINTR)
-			erofs_err(realinode->i_sb, "readahead error at folio %lu @ nid %llu",
-				  folio->index, EROFS_I(realinode)->nid);
+			erofs_err(realinode->i_sb, "readahead error at folio %lu @ nid %llu: %d",
+				  folio->index, EROFS_I(realinode)->nid, err);
 	}
 	z_erofs_pcluster_readmore(&f, rac, false);
 	z_erofs_pcluster_end(&f);
-- 
2.53.0

