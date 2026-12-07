Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649135;
	b=zbQ/hAG0+bCKu5d5Mezp1DfMvfFzoS8luHW1sx2BXeL5xrpUwOmCnAJxMkqWJKkESlQ+
	 m37pzzOVCDbjH71svaKJLOVsJr2mZOf4b1X6vLzy72SL/ZHNwMsuo10bO8eenQdAfH4Ww
	 +3xMr0mcpoHspzPALHYpJbHCPf0LKgCEnfGme2pbESysjofq67F8EtrsVFgms6fkMYOfA
	 Nw3w4f4KobwzJ8z2X/XLJHykyPZ4VOZ6TcaNFWhJQJn8t1J8O1o0Iq5h0zhvhay2e8sEh
	 cSRvEksu1+98HESBQcy0hbDWTpzlCKOBS1ckhHo6INXIn63K4D0k3Rfc4rj8ezWx6iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649135;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YnkI0vwsjVFXbluuX12YUv3Hrnlf78ZV9xwWTXqZLhs=;
	b=B6NZ4X7tcI0jh6RULMiOHA4FfO1+jWfD6ZIuTKoDXTydrh4HYO8VKXLLWs58eyvkgkmu
	 oGZXKAjq6gYK+BCitQka6Zr3mPwumKc1E4aIBJ7oG+lHxzQMvsw3UA9eUO6stF1bgg1zb
	 ralFmJRHZv8JHU8ZTIjFpIy/zv3ipIaw3HihEdycYuxe0Gp/pp5+pslK79yBUys0YOQJw
	 4UhQ9NZakl8Zw8Sh6Izpka0TBUj5fbtsetBtqqdhWyNVceGuXSwp2k0ZLwyRB/UVe46Mu
	 moVfeZvvCKKoq55l0oauzuXAF0GAHpjtWi9zu2PVNiRguHrVz5xxRTp8lp7rO0nwVDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ysZl4sb6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059A2606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ysZl4sb6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60AF21F0093B;
	Mon,  7 Dec 2026 13:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649134;
	bh=YnkI0vwsjVFXbluuX12YUv3Hrnlf78ZV9xwWTXqZLhs=;
	h=Subject:To:Cc:From:Date;
	b=ysZl4sb6UMJyGqOlYdKScA73lPY0U6ko9bRdKId0vYW0Yb019EKVN/X9kNVMlFj7R
	 CeGpgaoNRdp6rTxW5nki6sWQlkPG+GVI/8ugtQNbTAiJjUW9hT+N5X3SC+aSPC4d6O
	 hj4eAE4V7+SdjeAmA3UOX+pqTnsg9fpaROrWFsPQ=
Subject: FAILED: patch "[PATCH] ocfs2: unregister the JBD2 shrinker before journal shutdown" failed to apply to 6.6-stable tree
To: akpm@linux-foundation.org,heming.zhao@suse.com,jack@suse.cz,jlbec@evilplan.org,joseph.qi@linux.alibaba.com,mark@fasheh.com,stable@vger.kernel.org,syzbot+38fdbb551940270021f1@syzkaller.appspotmail.com,tytso@mit.edu,zzzccc427@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:12:12 +0900
Message-ID: <2026120712-degrading-venture-f644@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 3ed969df4756067a7bf633b48a173a2bb3d9b683
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120712-degrading-venture-f644@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3ed969df4756067a7bf633b48a173a2bb3d9b683 Mon Sep 17 00:00:00 2001
From: Andrew Morton <akpm@linux-foundation.org>
Date: Sat, 21 Nov 2026 19:34:56 -0800
Subject: [PATCH] ocfs2: unregister the JBD2 shrinker before journal shutdown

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

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index eb8e944f1f9e..ee8c916cb922 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -75,6 +75,7 @@ EXPORT_SYMBOL(jbd2_journal_check_available_features);
 EXPORT_SYMBOL(jbd2_journal_set_features);
 EXPORT_SYMBOL(jbd2_journal_load);
 EXPORT_SYMBOL(jbd2_journal_destroy);
+EXPORT_SYMBOL(jbd2_journal_unregister_shrinker);
 EXPORT_SYMBOL(jbd2_journal_abort);
 EXPORT_SYMBOL(jbd2_journal_errno);
 EXPORT_SYMBOL(jbd2_journal_ack_err);
@@ -2126,6 +2127,16 @@ int jbd2_journal_load(journal_t *journal)
 	return 0;
 }
 
+void jbd2_journal_unregister_shrinker(journal_t *journal)
+{
+	struct shrinker *shrinker = journal->j_shrinker;
+
+	if (!shrinker)
+		return;
+	journal->j_shrinker = NULL;
+	shrinker_free(shrinker);
+}
+
 /**
  * jbd2_journal_destroy() - Release a journal_t structure.
  * @journal: Journal to act on.
@@ -2199,10 +2210,8 @@ int jbd2_journal_destroy(journal_t *journal)
 		brelse(journal->j_sb_buffer);
 	}
 
-	if (journal->j_shrinker) {
-		percpu_counter_destroy(&journal->j_checkpoint_jh_count);
-		shrinker_free(journal->j_shrinker);
-	}
+	jbd2_journal_unregister_shrinker(journal);
+	percpu_counter_destroy(&journal->j_checkpoint_jh_count);
 	if (journal->j_proc_entry)
 		jbd2_stats_proc_exit(journal);
 	iput(journal->j_inode);
diff --git a/fs/ocfs2/journal.c b/fs/ocfs2/journal.c
index 9c4a48887c9a..a08ee229eff8 100644
--- a/fs/ocfs2/journal.c
+++ b/fs/ocfs2/journal.c
@@ -1115,6 +1115,7 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
 			mlog_errno(status);
 	}
 
+	jbd2_journal_unregister_shrinker(journal->j_journal);
 	/*
 	 * Exclude the final JBD2 inode cleanup in ocfs2_clear_inode() while
 	 * the journal is destroyed and freed.
diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index 69f12366a09a..94f71291ba1f 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -1567,6 +1567,7 @@ extern void	   jbd2_journal_clear_features
 		   (journal_t *, unsigned long, unsigned long, unsigned long);
 extern int	   jbd2_journal_load       (journal_t *journal);
 extern int	   jbd2_journal_destroy    (journal_t *);
+extern void	   jbd2_journal_unregister_shrinker(journal_t *);
 extern int	   jbd2_journal_recover    (journal_t *journal);
 extern int	   jbd2_journal_wipe       (journal_t *, int);
 extern int	   jbd2_journal_skip_recovery	(journal_t *);

