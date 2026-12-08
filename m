Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744035;
	b=2wKu2PQWVrkAa9tSDtGQU9WBaKd6qyTUoax9W62/hsFeGzCA5gWDL2bqMr2kdx3lCHxB
	 1DKWeGY5qYhZQ/KyigZGWPlStoxCJ0bgJTyFhNGQVb4Dc1yNOYtXXYSKVU4DS4JdBExhj
	 Bw4g2i30IsSKcC7pV0rWL1BVE5UsPu6Rt5Q1kcLaTTYt5tinFpt4uD96E2Gk+4Y6aGeJM
	 fld6M1yZCZ8K1Afqn9tQjPpXlryXk7j2zbYpDXDCuH0Yym6bm9SSfyyaXcrMX7lT7N9uQ
	 pTrtZL7oPTofkXOHt5L0P6PiL5sZUGilf1n38wnRU7mt+jo59xmDk71RNE5EtDWwiyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D900OmMbNXOAdS9wWRChX2ws18NuzmVR5MgFaYwsinY=;
	b=YWoNOyn4UAq80i0pjLzZtu1hlT/7lwSbwswWg76UcbN9+OAbNs6EMwQGhA+K0GWOu8wj
	 25rLZ2AcsmPdNuJz0sM7lZPlKqtCfUP5A5DnNyIXJoVj1ycNQbXQdPZFSel/UuuJ4LqSc
	 cMsw6fafRC97PuMMZKrzCi9+nkrRDs2broTVy1WlHG2Lm1GCQjHjYlRjPxNpRR8Fp4ISd
	 4NeVM/VI5qdGrbevKE3DTkJP8If7xKUVS98WegaLesgG0E5UphU2sEGBbXS/Oc+EmftcU
	 sd6JS/2HvuBO9lAIpCRYuR73i1ef2o+0HZNsoEbu5PTMFCR9Cgu1TdEUVmX+/y8dFuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Whbfcw3D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA6C606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Whbfcw3D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51451F0092B;
	Tue,  8 Dec 2026 15:33:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744035;
	bh=D900OmMbNXOAdS9wWRChX2ws18NuzmVR5MgFaYwsinY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Whbfcw3DrGKxHTlRhw6xcTj8TBPB46BxputHWzdvHZVx/98yGKnPffv0MXnlF4Cbr
	 o317qXtRPSc20KWtTa3+JKcJgmrwX30Gn+K4HvmjuqsYZvnFnebVaE6KCN4gmuf1Q9
	 PRMNJdxq7ZCTGFmTRhNWf4PDAdpqJbxh86/Db9qP1HpeVCsAAJeZpfM/plfyR8A/P0
	 EoCmyzEIQIbZH21noP8wNIujjKPSORfmXdf2aPsj2ypTd0N5cWuYGL1xrLZeHWBGx7
	 IWkVZ190/J+vFWZBgcPJl1IyRB/yzdPg06P64oopVvRB33QynXCf1dRdBxXIrWKqIm
	 KfG1KlGUWb74w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	syzbot+38fdbb551940270021f1@syzkaller.appspotmail.com,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Cen Zhang <zzzccc427@gmail.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ocfs2: unregister the JBD2 shrinker before journal shutdown
Date: Tue,  8 Dec 2026 10:33:52 -0500
Message-ID: <20261208153336.2622087-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120712-degrading-venture-f644@gregkh>
References: <2026120712-degrading-venture-f644@gregkh>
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

From: Andrew Morton <akpm@linux-foundation.org>

[ Upstream commit 3ed969df4756067a7bf633b48a173a2bb3d9b683 ]

sysbot reports a lockdep cycle through shrinker_mutex, filesystem reclaim
and osb->journal_shutdown_sem.  Unmount holds the superblock's s_umount
exclusively, while the OCFS2 reclaim path must first get its read side
with super_trylock_shared().  That excludes the two paths for the same
superblock; the report does not establish a runtime deadlock.  Still, the
lock ordering is visible to lockdep and produces the warning.

The write side of journal_shutdown_sem must cover all of
jbd2_journal_destroy(): ocfs2_clear_inode() can otherwise release a JBD2
inode through a journal that is being destroyed.  Move only the JBD2
shrinker unregister operation before taking the semaphore.
shrinker_free() waits for active shrinker users, so the journal and its
checkpoint counter remain alive while they finish.  A successfully
initialized JBD2 journal always has a checkpoint counter.  Destroy it
after unregistering the shrinker, whether unregistering happened here or
before taking the OCFS2 semaphore.  The semaphore continues to protect
JBD2 destruction, removal of osb->journal and freeing the OCFS2 journal.

The userspace-visible result is removal of this lockdep warning during
OCFS2 unmount; the report does not demonstrate a hung unmount.

Link: https://lore.kernel.org/6b0257ca.6ccd1e40.868ea.001a.GAE@google.com
Fixes: f277230d002d ("ocfs2: serialize inode journal access with shutdown")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+38fdbb551940270021f1@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=38fdbb551940270021f1
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/20261122093400.b726ecddf154f493dec1c892@linux-foundation.org
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Cen Zhang <zzzccc427@gmail.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Theodore Ts'o <tytso@mit.edu>
Cc: Jan Kara <jack@suse.cz>
Cc: <stable@vger.kernel.org>
[ sashal: Adapted pointer-based shrinker teardown to the embedded shrinker by relying on unregister_shrinker() to clear SHRINKER_REGISTERED. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/jbd2/journal.c  | 6 ++----
 fs/ocfs2/journal.c | 1 +
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index d94d272c0092a..64209cc572d93 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -2220,10 +2220,8 @@ int jbd2_journal_destroy(journal_t *journal)
 		brelse(journal->j_sb_buffer);
 	}
 
-	if (journal->j_shrinker.flags & SHRINKER_REGISTERED) {
-		percpu_counter_destroy(&journal->j_checkpoint_jh_count);
-		unregister_shrinker(&journal->j_shrinker);
-	}
+	unregister_shrinker(&journal->j_shrinker);
+	percpu_counter_destroy(&journal->j_checkpoint_jh_count);
 	if (journal->j_proc_entry)
 		jbd2_stats_proc_exit(journal);
 	iput(journal->j_inode);
diff --git a/fs/ocfs2/journal.c b/fs/ocfs2/journal.c
index c6a53c987fa99..aa356035e4c19 100644
--- a/fs/ocfs2/journal.c
+++ b/fs/ocfs2/journal.c
@@ -1119,6 +1119,7 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
 			mlog_errno(status);
 	}
 
+	unregister_shrinker(&journal->j_journal->j_shrinker);
 	/*
 	 * Exclude the final JBD2 inode cleanup in ocfs2_clear_inode() while
 	 * the journal is destroyed and freed.
-- 
2.53.0

