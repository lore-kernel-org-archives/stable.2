Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891621;
	b=0hHdTi6ZgaILhE67KLyGdz4BpfYeGeiAGRptZrgY7MRUx2IuWUMasQp/kiNES6I54u9A
	 vE03SCgaZL5pz+sLS3tyZo+n4329n1L8PV6GAAyTVM4Tcn5QuXQQ4nzkqLkbzmp/1qpW3
	 dQF361ZOGMfnNKNV7PrZcatTFwUbd80LwYLdI0BFizqB256sOod8cK2Bj+VpTNPClM9Wx
	 O/KQnMVj50JAJcZflRxhlp8yTRnTwTnBs9V489WTrX46KGbWbqonyxVAonIf1XICr19ip
	 o8FoxjAUq3EhvjF9AtQ7R+gYC9M/2K/sQFSKpyl+aTwKZXJG9EptkeHEINhNsSGKqzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wzHE4tLoeG1nQ1NqV98co0i+lZ/l2PkNbGER6O3OlLE=;
	b=sbGvsgHeca95xRLV8UnTj5qLo4eCTIeTfGohYpAGQ0Hd0OJC5bV1sFOxIedPkGArTqiQ
	 JYRPI0qs+hQzNG/LQ/dV8fE5wjwdRbuL/ITtd1de5xzZ1g89GHrvdVWnz+dDk+2GL5+nf
	 n12qsBkGvy0Phh3HAgTxiwNVUOWWPVmKOf2bd+WjgaMDzDm/gklSQgr9njHnVbwcFVpty
	 M/qsdQozfU4hT3I5fe7cMjqEIq6s1NrIGuHlNxJEo6/WRDe00AXhTSr0mKqIetedw+O8i
	 xPrgIgBYD7BJsdlGYqxvWIqVsWjKYnjltq4lfyUXFY/1AI6ei4iGTHKRyAPgz/lLm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k14LOMcx;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1610606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 12:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1610606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k14LOMcx
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso4077766a91.2
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 04:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798891620; x=1799496420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzHE4tLoeG1nQ1NqV98co0i+lZ/l2PkNbGER6O3OlLE=;
        b=k14LOMcxZ04LCqP4jfxK96VBtrRBC3oEp0OHavLy2Ee9h46PZHNbfE2iRMRJto/nUG
         zrkYv54S+C40gnfq7Y1U60qLwMdqky4i/8aApvarljT+42OcE9heIeDSxep3Sv6QQFNV
         DMyhzkoKI1MGSdqFEmeyztFPIVEiEJHoZDDlSyUdlujjJjhDSd5aTroMYKPoSsfdVM6I
         XzEnoHoUxgQyJLlKbFFEEcuMFY3vJi6RcldDtBP3uQLX70wxBDYKnQdFtznk5v4/uHj6
         bj46nxI5bI9y44mBgF0tKq99ln9lsf1EwPEDc4sDAxin9MPauKhySuo79+7RLyILXbe9
         H62Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798891620; x=1799496420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzHE4tLoeG1nQ1NqV98co0i+lZ/l2PkNbGER6O3OlLE=;
        b=DMZWCokfQ2wZ03Ym/CVuzDgsiXT4+kTjlty+8nrt2PEzos0g7MHAXvf8LIzWdhAPcE
         V4n1l//rc8l37YWf5M/9+0mYyNuGKbRZXOyctXSlFOcJ022Jydr3yqpEICXRDsOh/JQH
         m5qoqIrY5ZoSkss5rPaqXD8PZCYityPcyeXrsvj/yNDufkk4HAAPC8vnv7JAmLeCEXth
         plpclVHGx1Tl4kIIKz1CbN1QwDtzouW+uxg/492LjOg4xlnT4Nx4ZpBOe/HjQNA58FS8
         k003su6qz3IQvnRCc6yMFfxAeuhxTru2HhMKiS4tbWcdpyKGKwnt1ljnw7lE7jEtPtRn
         ryvg==
X-Forwarded-Encrypted: i=1; AL+hErHWLBgcIS6Huc5EdKBUPomcbj34zGQ8269Tr6DW6NQxfrUgS0VcsSDzbrj67lkXOh4ssBuh8I4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWAhf3K+JGhdBEaX/S2mF6tiM1owgdcr96a85udPc320d0r41N
	o3AlD2UJ42ZrSOTM7N/Ok+9xdJJwLC5HRtDPJq/fn8F5ITjAfHRQQ6y9
X-Gm-Gg: AZFdTZcb2GcHE+tOi4KtWIplAnrl9qVjXlmpSKhQd4STWz2XktSrlWdxUwkeoP+okCB
	7Nt9R3sCyTFC7WkZ6jtytUDHhq2iEs3xh07/hFJXS0SK4oVlXpkg4HAf4y04WqtRK3w3HeoLB+u
	apy31Ci/o+9gwLMzFVgMN1QPLYggN6xZ3tnQscJ+q8KoavWQCT6ue/LMDTRdWzqRfP5jYvch0TH
	wZ/MXsJYEpfdLE3peLvWr2LFTCvOk/sEDbwOZxH8XWQvwliPDaHdEvJ6FdituOLdoOPY68aQy2V
	2JCmYX6HCh/6kyD+p96qKhcn6OZb9sjrDYc8WNLwXg6jej/56sCt7OWxhtBMnz7jKEsBPINur3z
	v6MHA0E8xPM0z9far15NTZsR/CRGfghpJMf6MI5HVTTzj9mOFYxQu0ZYPemdOdZZb9EYoCwaRnZ
	xlXIllyMZkXgE4n+ZBivhaelSAaF4ChB/dkQ3kLXdJrD7ALEDz3tVQiXKlUv8lydU+X30Q4o5qn
	xemetWcxHbDl0UPgBFyjl1AMOLIpbUMXLKZIkMHSR8vs6juOWga3i0Ck/f/C2PwrpVzIwIP+GY9
	6zlQr5TPlmq5NzgN0OlQYuREcZr9xuRMygBpVPQeKF59R6CoSamAk8xUmD3bYPwFlYzPXA==
X-Received: by 2002:a17:90b:4d87:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3bbbb7d4e10mr24253888a91.43.1798891619799;
        Sat, 02 Jan 2027 04:06:59 -0800 (PST)
Received: from hj.. ([163.239.22.29])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm13646716a91.3.2027.01.02.04.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:06:59 -0800 (PST)
From: Hyunjung Ko <hj351016@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>,
	NeilBrown <neil@brown.name>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hyunjung Ko <hj351016@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] NFS: fix use-after-free of group_info in the access cache
Date: Sat,  2 Jan 2027 21:06:47 +0900
Message-ID: <20270102120647.76459-1-hj351016@gmail.com>
X-Mailer: git-send-email 2.43.0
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

nfs_access_free_entry() drops the entry's group_info reference right
away but frees the entry with kfree_rcu(). nfs_access_get_cached_rcu()
can still pass that entry to access_cmp(), which dereferences
entry->group_info. If the entry held the last reference, this is a
use-after-free:

BUG: KASAN: use-after-free in nfs_access_get_cached+0x308/0xc00
Read of size 4 at addr ffff88810ba1edf4 by task nfs_access_repr/147
Call Trace:
 nfs_access_get_cached+0x308/0xc00
 nfs_do_access+0x5c/0x4c0
 nfs_permission+0x173/0x3c0
 inode_permission+0x382/0x4e0
 link_path_walk+0xa99/0x1550
 path_lookupat+0xeb/0x730
 filename_lookup+0x1a4/0x410
 vfs_statx+0x7f/0x3e0
 vfs_fstatat+0xc4/0xf0
 __se_sys_newfstatat+0x4f/0x260
 do_syscall_64+0x122/0x360
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Drop the group_info reference from the RCU callback as well.

Found with a static analysis tool and confirmed with a reproducer under
KASAN. The fix and this changelog were written with an AI assistant and
reviewed by me.

Fixes: 6238aec83f3f ("NFS: don't store 'struct cred *' in struct nfs_access_entry")
Cc: stable@vger.kernel.org
Assisted-by: Claude:mythos-5.2
Signed-off-by: Hyunjung Ko <hj351016@gmail.com>
---
Tested on v7.4-22496-gf69035c81d74 in QEMU with a loopback NFSv4.2 mount.
The reproducer runs as root (it calls setgroups()): readers with 65536
supplementary groups stat() a file in a loop while a child with the same
groups is forked once a second to stat() the same file and exit. Without
the patch KASAN reports on the first replacement; with it, 200 rounds ran
clean. I can send the reproducer if useful.

 fs/nfs/dir.c |   12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 4643e06b69a9..83937c71eeb3 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2965,10 +2965,18 @@ static unsigned long nfs_access_max_cachesize = 4*1024*1024;
 module_param(nfs_access_max_cachesize, ulong, 0644);
 MODULE_PARM_DESC(nfs_access_max_cachesize, "NFS access maximum total cache length");
 
-static void nfs_access_free_entry(struct nfs_access_entry *entry)
+static void nfs_access_free_entry_rcu(struct rcu_head *head)
 {
+	struct nfs_access_entry *entry =
+		container_of(head, struct nfs_access_entry, rcu_head);
+
 	put_group_info(entry->group_info);
-	kfree_rcu(entry, rcu_head);
+	kfree(entry);
+}
+
+static void nfs_access_free_entry(struct nfs_access_entry *entry)
+{
+	call_rcu(&entry->rcu_head, nfs_access_free_entry_rcu);
 	smp_mb__before_atomic();
 	atomic_long_dec(&nfs_access_nr_entries);
 	smp_mb__after_atomic();
