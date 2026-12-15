Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371831;
	b=oChZCTcY63u/X14XlsRhG+wVHrdF/Gc5Ag+GIMGCtX/rWbLHrhNdV3vkXboDaFxWDRzI
	 HPpfTGfRcM96cVFfLDPawxKDNM9/BcE6FR6Iz2Ls0pfMwu/8mjP35o+eRpQcqZVvyNNdz
	 yhQZat5krc7wID+P4XvzceBLf5YLR/K33/WUh17Jzc4jmcwdWlmDPmIjW1XrHvx6Scxp/
	 95PCpGjYY8wOD/AQI5JC2l5gC4oyQstrZFHTvrhvFlgfXa8ssjJaHxxRDO5+FiZ36+FHC
	 9UOeVgEDl55Dtq+qnO5+dH2MRQRXtojGeK06qK5EfbkRSyk5suZtRKr5vahxPeZpcRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371831;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=VrgP4IWyqrYk8EiaY3FUdeYdQX3NLZkFThAkYuk8OuU=;
	b=w0jLX5ufjejq/VEsfGuApRgBA5RvU0+0TMMSFPiAfOTnbJpuPBDv42nH7LsvUN6Fmu7c
	 zGYHekKsC5jIAJAtT04+lJ7JZX62HPQ8BT7eHZ3qulWuLo9Jh4yh73nXEPP4Be0tmqC2E
	 dnVXELedcVM7sz0Y0O3AoHwGf6izJiUAqZre6hyGwQYOFndig3CiwEikT7dOCLjzcMPcM
	 477B28dyWxgJnKCw3msfPT2ibTpJY34HfyYim6AGiD20efGBmWHiK+RxkoeZ4rjn7LJjE
	 t4We8vZD4WdgRo/1E0CLm4G60Eg8U8XBi2dmBt/cTvb29ydSsxcCur+EHajzg4nH3qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="HPI27Z/t";
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B9A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=HPI27Z/t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797371830; x=1828907830;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=VrgP4IWyqrYk8EiaY3FUdeYdQX3NLZkFThAkYuk8OuU=;
  b=HPI27Z/trVCxmVQsFBMiJEUC0ECQp2N7lHZodvz/7W99PF7tM+hA0cNX
   9ytdDpln8lnt4W9boTHaW7x+lAhlGfhBq2RaODqrJ9fCfCfFjF2F/fdGW
   zxm9wjy0WEmDx++2IG4o0vjXh6Kmkk8ZzayRp+IIZNBBLIZLnPyS5+iAQ
   XCzQAaI6ZGx5mmjpZUEc/1FbxMjlnXecqHJ876nerU6W/A8HePJnGowC6
   IdguiTdPHBaFzo+haO3yKTxy6XXo39KmtjhixeotTe9pcfxp+cbdc/qd9
   psztwuOSQ+4NgLeRVJy3Iz+CMLoXsaOpSLQ3VEVyVpEKB2jWAorPHbb9o
   w==;
X-CSE-ConnectionGUID: OAwJQaPJTOadRjhFvW7plw==
X-CSE-MsgGUID: xjo/mnXfT6ClAswnctYfkA==
X-IronPort-AV: E=Sophos;i="6.29,104,1794873600"; 
   d="scan'208";a="37070282"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:57:10 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:25821]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id aa667b55-a097-4b08-a7a1-d65b73f81a32; Tue, 15 Dec 2026 21:57:10 +0000 (UTC)
X-Farcaster-Flow-ID: aa667b55-a097-4b08-a7a1-d65b73f81a32
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 21:57:09 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 21:57:09 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Miklos Szeredi <mszeredi@redhat.com>, Sashiko <sashiko-bot@kernel.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y] fuse: fix possible UAF in fuse_direntplus_link()
Date: Tue, 15 Dec 2026 21:57:04 +0000
Message-ID: <20261215215702.850553-1-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit 9191c2c1a76a759ac97be72481fdd4f9e920c902 ]

In fuse_direntplus_link() a use-after-free occurs on struct fuse_inode when
linking a newly allocated in-lookup dentry during FUSE_READDIRPLUS
processing fails inside d_splice_alias().

When d_in_lookup(dentry) is true, fuse_iget() returns an inode with an
incremented reference count and fi->nlookup, which is then passed to
d_splice_alias(). Inside d_splice_alias_ops(), if the directory inode has
an existing alias and splicing fails with -ELOOP in d_ancestor() or -ESTALE
in __d_unalias(), the function drops the alias reference via dput(new) and
unconditionally consumes the caller's inode reference via iput(inode)
before returning the error pointer.

If the existing alias is concurrently unhashed and dropped, iput(inode)
drops the final inode reference and evicts the inode immediately via
fuse_evict_inode(), sending a FUSE_FORGET request for fi->nlookup and
freeing struct fuse_inode via RCU. Because fuse_direntplus_link()
subsequently checks !IS_ERR(inode) outside an RCU read-side critical
section, it dereferences the freed inode to acquire fi->lock and decrement
fi->nlookup, and its caller parse_dirplusfile() then invokes
fuse_force_forget() on the error return, issuing a duplicate FUSE_FORGET
request to the server.

Fixes: b8bd342d50cb ("fuse: nlookup missing decrement in fuse_direntplus_link")
Cc: stable@vger.kernel.org #v6.6+
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-0a00a32c-3732-46fe-9cdb-3c67a11903cc
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
[ Context differs due to commits: 69eb56f69efb 9dc10a54abe5 ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 fs/fuse/readdir.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index 3dc7c6db67f9..857c747868c9 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -240,9 +240,13 @@ static int fuse_direntplus_link(struct file *file,
 		inode = fuse_iget(dir->i_sb, o->nodeid, o->generation,
 				  &o->attr, entry_attr_timeout(o),
 				  attr_version);
-		if (!inode)
-			inode = ERR_PTR(-ENOMEM);
+		if (!inode) {
+			d_lookup_done(dentry);
+			dput(dentry);
+			return -ENOMEM;
+		}
 
+		ihold(inode); /* d_splice_alias() eats a reference */
 		alias = d_splice_alias(inode, dentry);
 		d_lookup_done(dentry);
 		if (alias) {
@@ -250,15 +254,15 @@ static int fuse_direntplus_link(struct file *file,
 			dentry = alias;
 		}
 		if (IS_ERR(dentry)) {
-			if (!IS_ERR(inode)) {
-				struct fuse_inode *fi = get_fuse_inode(inode);
+			struct fuse_inode *fi = get_fuse_inode(inode);
 
-				spin_lock(&fi->lock);
-				fi->nlookup--;
-				spin_unlock(&fi->lock);
-			}
+			spin_lock(&fi->lock);
+			fi->nlookup--;
+			spin_unlock(&fi->lock);
+			iput(inode);
 			return PTR_ERR(dentry);
 		}
+		iput(inode);
 	}
 	if (fc->readdirplus_auto)
 		set_bit(FUSE_I_INIT_RDPLUS, &get_fuse_inode(inode)->state);

base-commit: 69b5e7ce35d05db6f1ce2d86e6aa3251eef12e96
-- 
2.50.1

