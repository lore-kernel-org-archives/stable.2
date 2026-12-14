Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254729;
	b=mCrQEbx9GNOgI0rKeefhhBsv7bLM0leF/E9OCKPtQhll/6LgNT/t/8fu4qGEKC09EKc9
	 xkR+DrEQKSRVrYU6u8xMcJdSYT2R6k5PtXqsZLL7HqDJBh+yB+7LNEozJJWh3yqZCv+NW
	 mAy5OupNfDV5hJAohqYMyLph9/U6OkELKVNjiQRPrYvMFaJ7/uXYMWIuK8T5OVwt9pZ/s
	 D1im3jzJmkHgpxDUHRl4HN6knZn8ehEIYOH2HxPYuOYRh14QkM7V7gLGf8Z3Ug6x1tfkl
	 qbygBv8nzb6UVktgpQ1AegRPhEprH3x4ISYNIwdxyyiji7K54M/2rEn0LVvNs5N+SLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254729;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HuSkbgaGGuLrnwoX77wOxVJLw2zZfALDCD4+D06TpnQ=;
	b=frOa7VJMc4OSX4JPAl4xhlPbQjATYr7Tq8kNlS9iec74HnJ64VOwAcU3bbZ0bk/slrV8
	 c8VdiGbIFZ/Vm88Suuk5ngqzRYuOXwahTYLpvMCpYZSy7+8zuhUA3ZjidiSFcyU7Osbef
	 yxKMVRvCWxuOkhXPUOUR+xp+/HPaTgD4LU4xkgPcTj8cFaO8aWFqH+3WdNIy7yNrqvRUc
	 hyOyPyy7BLlD8b46QRtZGGzpzIV/3EmZy5rbn1axXUvREBjgJ6ZUTrQs3xoEDPgOtBPNm
	 PXlKHXmTCIUenT09MW1am2sWEWKpZ95GQJPSi0JqVjfkeJGp5RnqGAoB3JlR3fa788g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=osUHypt3;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7BD606A334;
	Mon, 14 Dec 2026 13:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7BD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=osUHypt3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Hu
	SkbgaGGuLrnwoX77wOxVJLw2zZfALDCD4+D06TpnQ=; b=osUHypt3hzGGPVjRYO
	aiks87FuMh6mKUGh8CgUEO4fdeJPe12w47unTk9Xjq60skKpaSJ53AxAAHZhTyLn
	lTn0DuuOKQYx8KZgZP6M7KWa7HWfozOphIM7fwYAZmpx9K+KtByjRx6QZ7T6j1tf
	feT53grkgV2m4VrIWXvoAaxJE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3v9Uu7h9rRjowPw--.24070S2;
	Mon, 14 Dec 2026 21:25:02 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ubifs: stop background thread and timers before freeing mount resources
Date: Mon, 14 Dec 2026 21:25:01 +0800
Message-ID: <20261214132501.227820-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3v9Uu7h9rRjowPw--.24070S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZrW3JFWUGw1fWrWfZFW3trb_yoW5Xr1xpF
	WrKryfKr1kGa4I9Fn5XF4kZFWrtw4kCa45urWUCw1fZw4akr12qFWj9FyFgr4UGFWfGa12
	9w48W3sxGr4UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZ9N-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q9puWsf7i8LkAAA3c

In mount_ubifs(), the background thread c->bgt is started before
ubifs_read_master(), LPT setup, journal replay, and recovery. On a failure
after kthread_run(), the error path currently frees orphans, destroys the
journal, frees LPT structures, and frees c->mst_node and c->rcvrd_mst_node
before calling kthread_stop(c->bgt), while free_wbufs() also frees
c->jheads without canceling write-buffer hrtimers.

During a read/write recovery mount (such as ubifs_recover_size()),
non-synchronous journal writes can arm write-buffer timers whose callback
wakes c->bgt. Stopping c->bgt and freeing c->jheads without first
canceling those timers leaves both c->bgt and wbuf_timer_callback_nolock()
able to access freed mount state.

Add a ubifs_stop_bgt() helper above mount_ubifs()'s kernel-doc comment
to cancel write-buffer timers and stop c->bgt, invoke it at out_orphans,
out_journal, out_lpt, and out_master, and cancel wbuf timers inside
free_wbufs() before freeing c->jheads.

Compile-tested only on x86_64.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 fs/ubifs/super.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/fs/ubifs/super.c b/fs/ubifs/super.c
index 38972786817e..7e12b3105971 100644
--- a/fs/ubifs/super.c
+++ b/fs/ubifs/super.c
@@ -875,6 +875,7 @@ static void free_wbufs(struct ubifs_info *c)
 
 	if (c->jheads) {
 		for (i = 0; i < c->jhead_cnt; i++) {
+			hrtimer_cancel(&c->jheads[i].wbuf.timer);
 			kfree(c->jheads[i].wbuf.buf);
 			kfree(c->jheads[i].wbuf.inodes);
 			kfree(c->jheads[i].log_hash);
@@ -1189,6 +1190,20 @@ static int check_free_space(struct ubifs_info *c)
 	return 0;
 }
 
+static void ubifs_stop_bgt(struct ubifs_info *c)
+{
+	int i;
+
+	if (c->jheads) {
+		for (i = 0; i < c->jhead_cnt; i++)
+			hrtimer_cancel(&c->jheads[i].wbuf.timer);
+	}
+	if (c->bgt) {
+		kthread_stop(c->bgt);
+		c->bgt = NULL;
+	}
+}
+
 /**
  * mount_ubifs - mount UBIFS file-system.
  * @c: UBIFS file-system description object
@@ -1570,16 +1585,18 @@ out_infos:
 	list_del(&c->infos_list);
 	spin_unlock(&ubifs_infos_lock);
 out_orphans:
+	ubifs_stop_bgt(c);
 	free_orphans(c);
 out_journal:
+	ubifs_stop_bgt(c);
 	destroy_journal(c);
 out_lpt:
+	ubifs_stop_bgt(c);
 	ubifs_lpt_free(c, 0);
 out_master:
+	ubifs_stop_bgt(c);
 	kfree(c->mst_node);
 	kfree(c->rcvrd_mst_node);
-	if (c->bgt)
-		kthread_stop(c->bgt);
 out_wbufs:
 	free_wbufs(c);
 out_cbuf:
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

