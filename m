Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288155;
	b=OpBSIcDuZGKjWceF9rncJS8SYaZWwgDVasWVWWHMnuKsrCAbe+PvxA2/5gDzcf+h8GOU
	 Eu1LtrU/HZkYvUVbahF+qwf0SFsXD3TQ2/UxDvQB9beRyzmeo7UNxVx3xDCKMv3MsiNxx
	 nfHURWgNEbxRYB2XUwJ6IukHFLR685BFU4/vvsqHvX0qcNx6baP2xF0tGXDii5r3XT/9C
	 QJLsdXIYfAdakSWGMpV/BLjn+giodLW0P5AdqkdPYks9NRHSoCOjKXU9NnTkI/Mc0IfCQ
	 ATCBoZDpXjh3hSAn5zKputS6ePFTd79HQQ7YMhKKLGohfu+ObGRUnbFga8ieutLKWhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Mailer;
	bh=nE7PWOWvkSUllplhg69rH2VCGajPxh1OLgj+fcwrxmo=;
	b=X8jBm2ijD7LQYrOIaMBXxHwYRSXbaVqLVu48fKYltTcfPG0WupQk8KLN2o/22JiBapfF
	 Bc5WuPOFmIBMAe8xpbs7JhVmLyaCguPJTKLM8GoJH99n558DzpIqeVcTPNWLM0BM5vgC5
	 /AIV+zmnnOjldGA/IPFhISy76xI9qYdQUiXzC5HHFWIlUTy1SJQOAs74CIEPW3sEW+myE
	 6Je2ulDwluDAl8CIiLXEraB/gVhWvUsFyCMsfpmX4xycjWU9WjJMwHWvNWcFYih2a5qog
	 tp/lmHN3KGJOvwHJD4qv90tfVHwTY3hDCfZyw16aAMLAdkZ50AXA0XGGiOVXfhJsDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hY3gUxaT;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82885606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 08:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82885606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hY3gUxaT
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so3992900a91.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 00:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796288155; x=1796892955; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nE7PWOWvkSUllplhg69rH2VCGajPxh1OLgj+fcwrxmo=;
        b=hY3gUxaTi8V4X/QJ1UswQSGfn585WA0BMfe7+W9FOqlujAUd+Mhte+RmKXFP7peVzj
         x1qhwV4xM+mhcCxB6kRRYaEuvg2KflhElAG4wlwHRDHCRy9W2NmBJpQ0V4J9Acnqulk0
         s921pM622R6QInJqPZJHcYQwf4OVYqqfrk75nSgjzEGFEYpHwXBcHS/L4NN9We1cjWuA
         skm6y0x9C6jVi3Bhwv5gHA1OEWqE4TvMB40VLPpfNYAHj2oNhJDqN8wRky6zFUA/KaYS
         13PBjrfAhxcsqurZx0V8uwIFQAh6ffX5+Q2ulU1Pv4J7coCOlmQ+p/AzdXFDzk5HuAH/
         JEgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288155; x=1796892955;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nE7PWOWvkSUllplhg69rH2VCGajPxh1OLgj+fcwrxmo=;
        b=RXh1x4YMkCUs0IPVOwnCLTnrT6CZq/ihv9m/r6RDDVeRnu9AZDg8oYIuFw0Trbhwxn
         TA2pH/w2++H8tSvA3layyDqtVkbnslXpa2oIVMzXwsWWTxCqHB+HM6On1oU72jmT8GzV
         agT3ueYpfmQkTrfBYtPbeT9cDW/Fyd7n7gjDNAemzDR0KGMsvfdgCUt1FNL3HNM6yeyz
         EygMZCulBxCDYW4U3e+IyZZxGE7FChP/PIjQKLaWjYTA4+sTa8yCeoGTYpDlmj+0+B9u
         ubMP6KFOpBaOjot+KcGf6OZ1TWrpyYyPNcixfHOF/kg16Sg4512NVm+iFXyJg3oGpoaW
         zL8Q==
X-Forwarded-Encrypted: i=1; AL+hErFgdyX1qv3BLGKCii7hcV5Ty2ZBNdWMiQsAyLLdSblarRNptKE5OubxrjI/THwj+nQ+c0lyDVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xyWIECGbsC8stRZUvXWVXsm0uTzjZrSR5pXl4q724HBumvyFL
	u5sKYLpaeKQeEWXnnhcAEJYtEVpAu+PJ5ibmXgAXpA2L2EJJXKJddq8+
X-Gm-Gg: AZFdTZe3CAvf8RsKdpk3pIVFRCRZ13SZiZ1yNvgUjoxUALgo2YZALO5EtZ30CgaZDCh
	PpR8sQpspgiTP/35wzUC3cJsfRRjvyfWWFcwJZMaD79qKwLUUyBReXRhsFpNI1BL2FEMRZQcGEP
	zgvMHq0qYSs4i4kWgioj2PTba2qMa9RDAlNFLRCpzlXznVeoMPN9YGTkQrzs8gKBiMCU7snRE1p
	OzQvNkGrozTBLJB7bZdCTkNqn2GgQEyboIZ+HY60754tlWqzaCou3W5+bXWafoKCZf/dxikhfvf
	R8t4AmL2W8rhjdGiJhGYcJOc4GIIUdi1kFAZgW1M5NDTZkJ2C67GwuouAZ5xNB49xQSo2qJwCz6
	42xpNOSMAo7zG2BaEnc68HirPG8adGStvpskACusJ1OqxTgZllD+hhTJ8fJLx2I5EuwKtBxENf0
	fmXlZoibwld7dvllB+xPXKC7rrbKVxKO7YqYnfiMORCS830FZXXUkB+LOY0qXDBBgzhFX+GKhL2
	YD8ZmpVJIKrnp1vgEOIEFroY69pYuSTI6n/vnuqNo+b6uQzFnrxXfMvdmcTCyY1KQWVT2RF87Kx
	VhQVw1E7vFiJl/lNaiCwuaIFM1jnHfmygKdTUwrx
X-Received: by 2002:a17:90a:e7d0:b0:3b1:8396:ebf8 with SMTP id 98e67ed59e1d1-3b41c9325bcmr40807931a91.36.1796288154750;
        Thu, 03 Dec 2026 00:55:54 -0800 (PST)
Received: from hhost ([120.231.212.214])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78641bdsm3379855a91.9.2026.12.03.00.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:55:53 -0800 (PST)
Date: Thu, 3 Dec 2026 16:55:46 +0800
From: Xingyuan Mo <hdthky0@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: "open list:NFS, SUNRPC, AND LOCKD CLIENTS" <linux-nfs@vger.kernel.org>,
	Xingyuan Mo <hdthky0@gmail.com>, stable@vger.kernel.org
Subject: [PATCH] NFSv4: Fix nr_active_delegations underflow on a duplicate
 delegation
Message-ID: <20261203085534.2255439-1-hdthky0@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailer: git-send-email 2.43.0

When an OPEN reply grants a delegation whose stateid "other" differs from
the live delegation on the inode, and it is not an upgrade to a write
delegation, nfs_inode_set_delegation() keeps the old delegation and hands
the new one back. It does so by parking the freshly allocated object in
@freeme and clearing @delegation, so the exit path runs
nfs_do_return_delegation(), nfs_mark_delegation_revoked() and
nfs_put_delegation() on it.

nfs_mark_delegation_revoked() decrements server->nr_active_delegations
whenever NFS_DELEGATION_REVOKED was not set before, but that counter is
only incremented for delegations that reach the add_new label. The
duplicate object never did, so each such OPEN reply drops the counter by
one while the old delegation is still held. After the first one the
counter reads zero with a live delegation on the server, and further ones
drive it negative.

With the counter at zero nfs_delegations_present() tells renewd that no
delegations are held, so it no longer sets NFS4_RENEW_DELEGATION_CB for
RENEW, and nfs_delegations_over_limit() never trips, so the per-server
delegation watermark no longer bounds the delegation cache. The revoked
path also clears the delegated dentry verifiers of an inode whose old
delegation is still valid.

Treat the duplicate like the other delegations the client fails to
record: set @orphaned and leave the object in @delegation, so the exit
path sends DELEGRETURN and frees it without marking it revoked. @freeme
is then only ever the old, counted delegation of the upgrade path.

Fixes: d2269ea14ebd2 ("NFSv4: Add accounting for the number of active delegations held")
Cc: stable@vger.kernel.org
Signed-off-by: Xingyuan Mo <hdthky0@gmail.com>
---
 fs/nfs/delegation.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index ad774316f7166..a9eee4654ffd1 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -498,8 +498,7 @@ int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
 				__func__, clp->cl_hostname);
 		if (delegation->type == old_delegation->type ||
 		    !(delegation->type & FMODE_WRITE)) {
-			freeme = delegation;
-			delegation = NULL;
+			orphaned = true;
 			goto out;
 		}
 		if (test_and_set_bit(NFS_DELEGATION_RETURNING,
-- 
2.43.0

