Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350977;
	b=TiUpQyFXNXfvJBK3Taq9TyDTc3TuVI3sUGgqrQgWppKsCX86rsRNVGeS63mantfzOyGX
	 6vW4I1x8RHSXnJk23kXIBTBNly9/BJHLdh/DBvQJiJSyzwEaUEV7FQqKL/KOp/A472bGP
	 tPAKQygeHA5nQMByTnA24F5rXF7zSxlTUskjwOLhfy1V8bHmL9bh8e9MBmwhli9yEuzB1
	 fC2qaQ8mslR7wfMmi50YN5xcu+NyEx+NWhiS/xbvlGlIs0kLBV0ODQpXi9Fyx/qxwRIH9
	 8tlQEu5R1B74VK8n6WcH2pIAlfVBa8BRdc/JWfllM9kN1IMtynu+O6wbf+AklFBsn1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350977;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=uzxYGjdgR7aheJaSaSPAyyga3LBLpoIRY4h/nE8e5uk=;
	b=hmcOZmL0PnCNbhB0j3FBPVlAP5u6QncuJtyo2cBA+4sUIAEBvOs952g3Jg4VV9NNE7ba
	 61buB1do9YoZyvYw6u5wVQjp5XwSGAd9MEeF8PC0PVGU4PpqCgdn/78BSM6ZeoIOvIujw
	 6Jd+fW7CWTGI5EAq1AA5VY1ZxiDEFzwCz5Kt8iW4DF29bcCJMKi4wRdYKKglTxKRJRCIT
	 BoPe5k1zEiDT5tVT+KDvxpbwWwpCjsO7Mv2TvJlxM4CblCdx78F5qTfEcdGEI520a//ID
	 S0uREaqtxmfVCMb7EsNwPGF0jrl9UwYujMR9POdjXYXB49B+/52LhZIlVz2Wu3QyNmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SGV3tO0Z;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=R2Re3+9J;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B87606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B87606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SGV3tO0Z;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=R2Re3+9J
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 59E4C1FB9B;
	Tue, 15 Dec 2026 16:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797350974; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uzxYGjdgR7aheJaSaSPAyyga3LBLpoIRY4h/nE8e5uk=;
	b=SGV3tO0Zufiuu/P03Lrn4ovG/p0KP3Cv9z8nlC09toB6iSZGwPDS19RaJ4iHwlNI6wWCCV
	A7QPudLnGSjduCdrGl7nVLkhLZbM5T0RQRnK8KREKIFdmq4QgHDOwf2HFs/kxoU42okE0B
	2WHnnHAQDWmkFGr3J+c3VzjwSOkR+GY=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=R2Re3+9J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797350973; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uzxYGjdgR7aheJaSaSPAyyga3LBLpoIRY4h/nE8e5uk=;
	b=R2Re3+9JnteydSYEFWt8tr3ciVlrXFQQoKwWQxJsT0kQSac+JTt8o/bhK8+KBGOwBqZqry
	rfyKxpRYR1irV3jfWbcwtHjyDrYHMgQifEh1a+ZCGSdYBaO+D4LLWMj3wPgEbgKb4N9YcY
	bM0/9C6KOw1k5MCYuifZv5/or1prZuo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3893813408;
	Tue, 15 Dec 2026 16:09:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id neoGCD1mIWvyUQAAD6G6ig
	(envelope-from <neelx@suse.com>); Tue, 15 Dec 2026 16:09:33 +0000
From: Daniel Vacek <neelx@suse.com>
To: stable@vger.kernel.org
Cc: Daniel Vacek <neelx@suse.com>,
	"Naulls, Peter" <PeterNaulls@eaton.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>
Subject: [PATCH 6.6.y] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
Date: Tue, 15 Dec 2026 17:09:25 +0100
Message-ID: <20261215160925.1309662-1-neelx@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121514-nearly-rasping-e41c@gregkh>
References: <2026121514-nearly-rasping-e41c@gregkh>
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
X-Rspamd-Queue-Id: 59E4C1FB9B
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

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
(cherry picked from commit 6b456f4640f5319f1f3223cba5faddb5970ae809)
Signed-off-by: Daniel Vacek <neelx@suse.com>
---
cherry-pick: A context fixup and a simple prototype change:

--	btrfs_cleanup_one_transaction(trans->transaction);
+-	btrfs_cleanup_one_transaction(trans->transaction, fs_info);
-+	btrfs_cleanup_one_transaction(cur_trans);
++	btrfs_cleanup_one_transaction(cur_trans, fs_info);

Signed-off-by: Daniel Vacek <neelx@suse.com>
---
 fs/btrfs/disk-io.c     | 18 +++++++-----------
 fs/btrfs/transaction.c | 11 +----------
 2 files changed, 8 insertions(+), 21 deletions(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index a6333cf9657f..73a2b618883e 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4256,10 +4256,6 @@ static void warn_about_uncommitted_trans(struct btrfs_fs_info *fs_info)
 			   trans->transid, dirty_bytes);
 		btrfs_cleanup_one_transaction(trans, fs_info);
 
-		if (trans == fs_info->running_transaction)
-			fs_info->running_transaction = NULL;
-		list_del_init(&trans->list);
-
 		btrfs_put_transaction(trans);
 		trace_btrfs_transaction_commit(fs_info);
 	}
@@ -4953,7 +4949,13 @@ void btrfs_cleanup_one_transaction(struct btrfs_transaction *cur_trans,
 
 	btrfs_free_all_qgroup_pertrans(fs_info);
 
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
 
@@ -4989,12 +4991,6 @@ static int btrfs_cleanup_transaction(struct btrfs_fs_info *fs_info)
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
index fef93a518849..fc69cfebc2bc 100644
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -2075,12 +2075,7 @@ static void cleanup_transaction(struct btrfs_trans_handle *trans, int err)
 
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
@@ -2579,10 +2574,6 @@ int btrfs_commit_transaction(struct btrfs_trans_handle *trans)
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

