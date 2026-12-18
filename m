Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608783;
	b=pvdZCkEXlOfP/QJYFq3VrGsF68SC1NZsSszQwdrNuZDH++SJZTq46pbktG8kyZL6LW90
	 knFciTn/BktRltPYndseVP/7Ur78LEIgsxH38HEnYgYNkhd6yHkCbYc0cpJegQ4pV7SS3
	 0AzbyuoYWw5eg9siQu8whBjzKGcrd/MHvsTwoj/SBnQKnvAncPNayxSCdySTHeyKLuNgD
	 mqQhUK15GvPXg9+DK71eAxWTEQRO+cOmO66/3Sfl7HHUrwB90qdIKUndrCQ0oZZA3IDiT
	 6InlwNh9ZoKvZ4yDdeM+mkkPNEfBBpfjHAghMjpTDsZfO6k7BVciOSwEs5X1v5WkEhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608783;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=2MAp3faowPVHGxAF1wMfwA0OQCkfWhdCWH+BctR+8OA=;
	b=RiupYHxdHk/Yop2sJZmoigN59NfWW97qUc7wcKlnctXV+kgY2qpiDRif2Uvyli02K7mX
	 mbnoONl1G1Y/q3VgIdZUC31cre4T43Jge4m8akry3vD+LQrcfABM2n0bdHbVHSYOqnm5I
	 eG99Vjs+fS2dgB+hwUlro04mTexgFTUpm1Uuwn09elITJDeHlBfPnpnBATY/flVe2gAYr
	 O45XxoQ0KEGgnVHgK4dMEygKKhg/yWVHlnDZ2QaRfiN0oJqaoIb9XEeYcK2A+0KUfmx5B
	 joqigYicktNXDzddPDqnm07TQ7t6L5l5Dr38oaZJ0GWDkP2oSo1//MQ3FD9dId9Opwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iLOXOK0o;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iLOXOK0o;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4FB606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4FB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iLOXOK0o;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iLOXOK0o
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 908451F7B8;
	Fri, 18 Dec 2026 15:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797608780; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2MAp3faowPVHGxAF1wMfwA0OQCkfWhdCWH+BctR+8OA=;
	b=iLOXOK0oDui5JbcoXS1tDlD75EdCPSKnjEBYl8i003ijErZLWu4AQslnibguGzxrFcIITZ
	juF7AgsnWi2kanzXv1O1MLSRZRi73X/pV2w6g/7IMrO9Jz0MEHDiRWlS9U64rAhdnXdHeg
	7b/fX1ZOfY55R4rzLcB5fnoHFQerJmo=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=iLOXOK0o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797608780; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2MAp3faowPVHGxAF1wMfwA0OQCkfWhdCWH+BctR+8OA=;
	b=iLOXOK0oDui5JbcoXS1tDlD75EdCPSKnjEBYl8i003ijErZLWu4AQslnibguGzxrFcIITZ
	juF7AgsnWi2kanzXv1O1MLSRZRi73X/pV2w6g/7IMrO9Jz0MEHDiRWlS9U64rAhdnXdHeg
	7b/fX1ZOfY55R4rzLcB5fnoHFQerJmo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 70A2B1348F;
	Fri, 18 Dec 2026 15:46:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id rfnXFUxVJWt7SgAAD6G6ig
	(envelope-from <neelx@suse.com>); Fri, 18 Dec 2026 15:46:20 +0000
From: Daniel Vacek <neelx@suse.com>
To: stable@vger.kernel.org
Cc: Daniel Vacek <neelx@suse.com>,
	"Naulls, Peter" <PeterNaulls@eaton.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>
Subject: [PATCH 6.1.y v2] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
Date: Fri, 18 Dec 2026 16:46:18 +0100
Message-ID: <20261218154618.1623386-1-neelx@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121515-huddling-commend-ff01@gregkh>
References: <2026121515-huddling-commend-ff01@gregkh>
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_SOME(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,eaton.com:email];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_FIVE(0.00)[5];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 908451F7B8
X-Spam-Flag: NO

commit 6b456f4640f5319f1f3223cba5faddb5970ae809 upstream.

Peter reported [1] that running multiple RR tasks doing sync() on fully
preemptible kernel may starve other/normal sync() tasks due to
fs_info::trans_lock turned into rt_mutex.

This is caused by RR tasks contending over the mutex with priority over
other tasks, which in turn lack progress and they are no longer able to
remove TRANS_STATE_COMPLETED transactions from the fs_info::trans_list.

The offenders start looping in wait_for_commit() expecting the completed
transactions to get off the trans_list but since they're bouncing the
trans_lock the tasks with other/normal priority which are about to delist
such transactions never get a chance to do so due to lower priority.

A simple reproducer can be found in the mentioned email thread [1].

The situation can be resolved by boosting the priority of the starved
tasks or dropping priority of the offenders. Thought this fix prevents
the situation from happening in the first place. We simply delist the
transactions before changing them to completed state. That breaks the
loop condition.

[1] https://lore.kernel.org/linux-btrfs/SJ0PR17MB4288C46458DCE2C015839D0FBB9E2@SJ0PR17MB4288.namprd17.prod.outlook.com/

Reported-by: Naulls, Peter <PeterNaulls@eaton.com>
Fixes: 5fd76bf31ccfe ("btrfs: fix relocation crash due to premature return from btrfs_commit_transaction()")
CC: stable@vger.kernel.org # 5.15+
Tested-by: Naulls, Peter <PeterNaulls@eaton.com>
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Daniel Vacek <neelx@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
---
 fs/btrfs/disk-io.c     | 18 +++++++-----------
 fs/btrfs/transaction.c | 15 +++++----------
 2 files changed, 12 insertions(+), 21 deletions(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index f40548a9aa03..e62101a5f86a 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4566,10 +4566,6 @@ static void warn_about_uncommitted_trans(struct btrfs_fs_info *fs_info)
 			   trans->transid, dirty_bytes);
 		btrfs_cleanup_one_transaction(trans, fs_info);
 
-		if (trans == fs_info->running_transaction)
-			fs_info->running_transaction = NULL;
-		list_del_init(&trans->list);
-
 		btrfs_put_transaction(trans);
 		trace_btrfs_transaction_commit(fs_info);
 	}
@@ -5272,7 +5268,13 @@ void btrfs_cleanup_one_transaction(struct btrfs_transaction *cur_trans,
 
 	btrfs_free_redirty_list(cur_trans);
 
-	cur_trans->state =TRANS_STATE_COMPLETED;
+	spin_lock(&fs_info->trans_lock);
+	if (cur_trans == fs_info->running_transaction)
+		fs_info->running_transaction = NULL;
+	list_del_init(&cur_trans->list);
+	spin_unlock(&fs_info->trans_lock);
+
+	cur_trans->state = TRANS_STATE_COMPLETED;
 	wake_up(&cur_trans->commit_wait);
 }
 
@@ -5308,12 +5310,6 @@ static int btrfs_cleanup_transaction(struct btrfs_fs_info *fs_info)
 		}
 		btrfs_cleanup_one_transaction(t, fs_info);
 
-		spin_lock(&fs_info->trans_lock);
-		if (t == fs_info->running_transaction)
-			fs_info->running_transaction = NULL;
-		list_del_init(&t->list);
-		spin_unlock(&fs_info->trans_lock);
-
 		btrfs_put_transaction(t);
 		trace_btrfs_transaction_commit(fs_info);
 		spin_lock(&fs_info->trans_lock);
diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
index d0c3202260ac..2853f0996192 100644
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -2065,12 +2065,7 @@ static void cleanup_transaction(struct btrfs_trans_handle *trans, int err)
 
 	spin_unlock(&fs_info->trans_lock);
 
-	btrfs_cleanup_one_transaction(trans->transaction, fs_info);
-
-	spin_lock(&fs_info->trans_lock);
-	if (cur_trans == fs_info->running_transaction)
-		fs_info->running_transaction = NULL;
-	spin_unlock(&fs_info->trans_lock);
+	btrfs_cleanup_one_transaction(cur_trans, fs_info);
 
 	if (trans->type & __TRANS_FREEZABLE)
 		sb_end_intwrite(fs_info->sb);
@@ -2564,6 +2559,10 @@ int btrfs_commit_transaction(struct btrfs_trans_handle *trans)
 		btrfs_clear_space_info_full(fs_info);
 
 	fs_info->last_trans_committed = cur_trans->transid;
+
+	spin_lock(&fs_info->trans_lock);
+	list_del_init(&cur_trans->list);
+	spin_unlock(&fs_info->trans_lock);
 	/*
 	 * We needn't acquire the lock here because there is no other task
 	 * which can change it.
@@ -2572,10 +2571,6 @@ int btrfs_commit_transaction(struct btrfs_trans_handle *trans)
 	wake_up(&cur_trans->commit_wait);
 	btrfs_trans_state_lockdep_release(fs_info, BTRFS_LOCKDEP_TRANS_COMPLETED);
 
-	spin_lock(&fs_info->trans_lock);
-	list_del_init(&cur_trans->list);
-	spin_unlock(&fs_info->trans_lock);
-
 	btrfs_put_transaction(cur_trans);
 	btrfs_put_transaction(cur_trans);
 
-- 
2.53.0

