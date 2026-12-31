Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682392;
	b=DOjH4xLin5+m0Wa+kipNENHBKIx+nKeioIxZuWeG5SMpMzR48ZwnG0krJ0rpP1GoSGEW
	 UJWrT9LvobNV1MR3171RHVqySJaRtVr60eNrPAPxlJEaBUWy3nOXCbFNCooijNrSUKPBD
	 psihAyDEdXG4Q907wCkLY6IYZBHRE82InUir/m7DZOsvLXt9yUTmnQ/4Utg8vk0UhOKBu
	 Q/z0O9WbYG8szckhbJvoqYmzqoaP7LtP5R94oTXSj1Ea/JtypSzwa6vA4SZQzSdx8WlB1
	 PcNmEy1dHnLRrhHubU/iAfbr8BcsD5xqIAqEG6nkAWKpPXeGBUG1nLIbipO6KjcCX4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oP+KmYy1/fS8mW5LDUP++0/GTkCh3KWObANfni+cBYw=;
	b=PKTiQGYc04q3cy2b6FwYiMYTBHWYr1rJ67Dw+zWln5BiS7jdOPuRiqOQIWnYCdcLMlgw
	 rCqiyS1E/KZdDU7MGfZurxwBv/Kf/HnMZh4KPnU/dIZD1mSVZaSJ0ltl9Uxa0J/+UwEum
	 T+mSRZJxTli6b9QcJqEb0fxPpGRk5VUfLoEoMC7bZ1ThlPPgXn1joVw8Dw38lcXUm/pFG
	 WrIHR4CUSt+/Vci5rmlxtiT/eMDgB/ggcbffmrR41866KB5lYHT+xqLy64XxJwZTi1Jqn
	 jLdaa6W0vMHAZJNzCvmiFEaaM6eqI3Pfduy0JU55sv1IlrKa/B+TJ3YsRw8M1xgxIqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F4TmqD/B";
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB6B606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 01:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB6B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4TmqD/B
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55eafee7931so109828491cf.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798682391; x=1799287191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oP+KmYy1/fS8mW5LDUP++0/GTkCh3KWObANfni+cBYw=;
        b=F4TmqD/BUO66daNy+wWCD4E/L6fME90vfRM3KjkYav6dYBYhYA0ImBWHwBwxovEwBt
         NUMwMQLok5v0jH5if1TZJyznXO3hs2CHCqqqv3gicvcGDZdafFH40pJhP6KwPUK1CJoS
         8Ct9LVaYY59QkgSUNSfJH1yI+GGIKJEaiTkJzUyz+xyBPuIbE0NmnfEDvGl3A1Fc2HEA
         raa+fsZp79J4ELgeEQ54j41C6vG/+GHj2Ko+xCsHUakMdhOV/CGF7Smkki5VcD5GUnem
         Opfd4ahDDv9ZwIOXrlAPg+EelLsotmXMzr9fKZyB7EAfcBQBJc2VgGiKMdB9ioas8iws
         pZhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798682391; x=1799287191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oP+KmYy1/fS8mW5LDUP++0/GTkCh3KWObANfni+cBYw=;
        b=vmhFktmSW07qE/XvleSNUsBn7usv3R4BlyDvzmi+ZZ2aonvaRe7D9OFC0jhGNrBI4k
         m7OWQuALkMDZNGh2MnbVOcOh7aMarOQmkY6MXlb/uckAPsda5AKDrdR12E7v2iD9s1GW
         gGEtySvr7mx3lhi2p8de5GEZgkGXfo3aBh0eNIfthsMw44YwRFdLPEaWC+UroyxUD7hW
         qdWEwuaKNkd3wdOp8l48ar2v137vY5oDUxuvflPxzyPcmi+HJBb472OiNZmrtgMXGIDj
         pCsngnbbvvqAsndKd0eFS7o3aIjA07n6i9K8l6+tL0wG9KIkJMzY5Caa/30sMnWuTrNr
         t5FA==
X-Forwarded-Encrypted: i=1; AL+hErH6WBYXIKzKcBSxqssMC4PzkYvfZNi+TSgIjsW2ORygp8baVKG7UiRCbYRU/zkMwFG8mtUjyoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnhXX2RTUUJfzAuoYiAkzakAQFqjTM1S1ZN9cwWpJSr64496Fs
	LglAe/ZOdBbZECaqHT00/EPm+YAdzpJMPBkZxaIsQ573astI09A3TmY=
X-Gm-Gg: AZFdTZcsFd9Q1oqMmGNNTFlHbcZz+dsKTpAdM38zPUBcpeE5vwR6EkpKrnxwPhfPR1/
	4/lgKcUk4lkDS5Sh1XYn+woJdpO9oEQCMJtQtmtgyEOqgsGYMs6F8maXBSa+T223xQ/PDmTAd8q
	N6yp9DvlI1otA86CwLLNaAv+ibG8XSJrrfUb8Cuu5lTmpTof2E0VgzLY+fiMt+hqznn3nfrT8NU
	J6RDS6T4MKR9P9NrSQk3bfrXcYcoGqcdTYlikYxrq2qmkAvNxTP3XDRrtLx/2qhkuilBCEq9XRu
	suRj9Pf/UlKku2HEOzZGgi5PS6Es/2NV7OVd1Y/it5b1vJCrpor3zByIFQNLSp1bLvbmZhZnfsW
	tF9dg72FIVc/Vlu2L3SACgD5/CPu3sGXRDvJE0MaS7JWOytHYI2uG31MIdPqUpJQMR6ap3h+mac
	n3SCXZf6Wr+kKitTMP+FJ2s2Ch2hU7KcFbDPu0qwcH2XDV+0/TDveq4Ox6kQszmvej2OiTh9+Pq
	1lzckI5uNzgqdZw3DNNcuhRCRyKpGFdJ8zYSOl9kf1zYOBQXhcIxZpsXXNqbgq0xO7b3w1OUJYZ
	iYiAIo5xu+ld12ZXyli4wdZvkABNPf+KYp5QU6JlF2qmAYQ2KdKj09GIWxQ76Md62M/6at6Defp
	/Qgx6owgFTuFgaZAjRjRqaF7IeO9yjBB9E2BZIys7fi84fALhhyAzBbX+0q2ygemLS60NjJkN1O
	boSEQlPtcSkic=
X-Received: by 2002:ac8:5984:0:b0:560:288f:bac9 with SMTP id d75a77b69052e-5608f4c3902mr410115341cf.20.1798682391420;
        Wed, 30 Dec 2026 17:59:51 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621f45ad18sm143993041cf.1.2026.12.30.17.59.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 17:59:50 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Myeonghun Pak <mhun512@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracefs: Delay adding inode to tracefs_inodes until init succeeds
Date: Wed, 30 Dec 2026 20:59:47 -0500
Message-ID: <20261231015947.81987-1-mhun512@gmail.com>
X-Mailer: git-send-email 2.47.1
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

tracefs_alloc_inode() adds the new inode to the tracefs_inodes list
before alloc_inode() has initialized it. If inode_init_always() then
fails, because security_inode_alloc() returned -ENOMEM, alloc_inode()
calls ->destroy_inode() and then i_callback() directly, without waiting
for an RCU grace period. The VFS assumes that nobody else can see the
inode at this point.

But a remount with uid= or gid= walks tracefs_inodes under
rcu_read_lock() and may still use the inode when it is freed:

  CPU 0                                 CPU 1 (remount uid=)
  -----                                 --------------------
  alloc_inode()
    tracefs_alloc_inode()
      list_add_rcu(&ti->list)
                                        tracefs_apply_options()
                                          rcu_read_lock()
                                          // finds ti on the list
    inode_init_always() // -ENOMEM
    tracefs_destroy_inode()
      list_del_rcu(&ti->list)
    i_callback()
      tracefs_free_inode()
        kmem_cache_free(ti)
                                          ti->flags &= ~...      // UAF
                                          ti->vfs_inode.i_uid =  // UAF

tracefs_free_inode() used call_rcu() and covered this case too, until
commit 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing
freeing") removed it.

Add the inode to the list in tracefs_get_inode() instead, after
new_inode() has succeeded. Initialize the list entry in
tracefs_alloc_inode(), so that the list_del_rcu() in
tracefs_destroy_inode() is safe for an inode that was never added.

Found by fault-injection testing and confirmed by code inspection. The
KASAN report below is from a separate reproducer, which creates tracing
instances while failslab makes allocations from lsm_inode_cache fail,
and remounts tracefs with uid=0 in a loop:

  BUG: KASAN: slab-use-after-free in tracefs_apply_options.isra.0+0x51f/0x590
  Read of size 8 at addr ffff88800a10eb70 by task tfsrace/129
  Call Trace:
   tracefs_apply_options.isra.0+0x51f/0x590
   reconfigure_super+0x1ed/0xa40
   path_mount+0x1822/0x1fc0
   __x64_sys_mount+0x210/0x270
  Freed by task 130:
   kmem_cache_free+0x1d8/0x390
   alloc_inode+0x13a/0x1f0
   new_inode+0x18/0x180
   tracefs_create_file+0x9b/0x6b0
   trace_create_file+0x11/0x40

The reproducer uses a test module to widen the race. It delays the
remount by 2 ms after it loaded the first list entry, and
security_inode_alloc() by 1 ms. With this patch the same test gives no
report. The ftrace selftests in 00basic, instances and event give the
same results with and without the patch.

The patch, the reproducer and this changelog were written with AI
assistance.

Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
Cc: stable@vger.kernel.org
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 fs/tracefs/inode.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
index 5020365ca..29ee1da77 100644
--- a/fs/tracefs/inode.c
+++ b/fs/tracefs/inode.c
@@ -40,15 +40,16 @@ static LIST_HEAD(tracefs_inodes);
 static struct inode *tracefs_alloc_inode(struct super_block *sb)
 {
 	struct tracefs_inode *ti;
-	unsigned long flags;
 
 	ti = alloc_inode_sb(sb, tracefs_inode_cachep, GFP_KERNEL);
 	if (!ti)
 		return NULL;
 
-	spin_lock_irqsave(&tracefs_inode_lock, flags);
-	list_add_rcu(&ti->list, &tracefs_inodes);
-	spin_unlock_irqrestore(&tracefs_inode_lock, flags);
+	/*
+	 * If alloc_inode() fails after this, it frees the inode without
+	 * waiting for RCU readers. tracefs_get_inode() adds it to the list.
+	 */
+	INIT_LIST_HEAD(&ti->list);
 
 	return &ti->vfs_inode;
 }
@@ -248,9 +249,17 @@ static const struct inode_operations tracefs_file_inode_operations = {
 struct inode *tracefs_get_inode(struct super_block *sb)
 {
 	struct inode *inode = new_inode(sb);
+	struct tracefs_inode *ti;
+	unsigned long flags;
+
 	if (inode) {
 		inode->i_ino = get_next_ino();
 		simple_inode_init_ts(inode);
+
+		ti = get_tracefs(inode);
+		spin_lock_irqsave(&tracefs_inode_lock, flags);
+		list_add_rcu(&ti->list, &tracefs_inodes);
+		spin_unlock_irqrestore(&tracefs_inode_lock, flags);
 	}
 	return inode;
 }

base-commit: bc0a931e0dbc577a668a14e7fa02e261e81bb42a
-- 
2.47.1

