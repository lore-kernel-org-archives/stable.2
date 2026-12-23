Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009772;
	b=AKj3xRGG6cpEUERaJEL5ybnzv4L3hD/RgpLrxrFaplGqrqEvel57Mw0CJtrlilvELX4C
	 WxhP27hhKos0XdisRdt5nefJSY3bI2iV2jF0QfgxkoipWhsbNpDhXEx5JOwMMMWhW7+A7
	 AbJVylXAyqlwRyopcabhIhRLquMDd95oPoI7OlMZTt5hBXRxEDhf/l4ok6JlW1VLK0ltv
	 AEqhNexnFMVliKbTU/4QZTbptepO6MPEGC+XdlakHsxSdA8EP0IkRwIvhDKbJNb47hLUO
	 2lcUrSdvQFZDpWLUWWOlCu5gKE55kIG+wSrU/nrp5GtTjSxCGp6KQpsJE/RGyDbFzCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009772;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Message-Id:X-Original-From:
	 Content-Transfer-Encoding:To:Date:In-Reply-To:X-Mailer:Mime-Version:
	 Content-Type:Cc:X-Lms-Return-Path:References;
	bh=xjp+hla7/Rrr7fpDABMFjls+4l6oYvvso5syoivj0zA=;
	b=RAEpJHYXryRjo6/4YknsmB6CdFh/oRKg2vyjjEkDNXXMcCC9bmdn6VUlarwSwFcr186A
	 sXK5D37h4ZyHJUwEopsmw6tcXb56lZHbiouMP96YzGU/LJHir6yKUfbEzQIHC4BsBnyk9
	 LgYWgsGrQ5818QpJmdePXZTGTOxf046pFcTJbI+AbrvmJtLURgfFlsm025RyjHQjLLvUZ
	 EPE425U9dtDOF1aCDumYXnAgrZsuzLSU3qVGEayRkQFyCvQzFG+1ugwjq0uyKIAEnBcCu
	 9xakzgPBbT2+hWa+onKM6c0mVmR4sVaPCq/EbibIt5I3IrZlGO9ove3kdnKWmobfFJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=lugcvIAC;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F0A606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 07:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F0A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=lugcvIAC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798009767; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=xjp+hla7/Rrr7fpDABMFjls+4l6oYvvso5syoivj0zA=;
 b=lugcvIACO1rWz5dMEkM8+hqrNpFSDfIt3i1UilV13lE9GaV7jRGnF+J7Su/vLw6lA/nkKF
 6OKo0L/ygnB2hMi+cxmh0Sq3btpy6ZLXma3gUKn18ObIVZDEuOpfKg2RFaOU4ppVJXGztH
 TCWOknP4NZ1NxEPShhpaB+juak9+R7bsGdJyq/ahvoHDhxaP3SOVOrrBMG4S5M5AARKfr5
 oD5yHWTFK1PCvVoCAlEuleIDZhGCtd+zjTlGpLIUQ2nDAlU4Y21tikQSepyp+IYDFHD1Df
 JJcuCFwf3QPUbpg1W6P3jZjvnjsBvsp7uhYrntBs1V4/t8lbgbbpwZ6tQYTATw==
From: "Fengnan Chang" <changfengnan@bytedance.com>
Subject: [PATCH 1/4] ext4: fix possible UAF in ext4_seq_es_shrinker_info_show()
Message-Id: <20261223070857.865961-2-changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
To: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>
Date: Wed, 23 Dec 2026 07:08:54 +0000
In-Reply-To: <20261223070857.865961-1-changfengnan@bytedance.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Cc: "Jan Kara" <jack@suse.cz>, "Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, "Zheng Liu" <wenqing.lz@taobao.com>, 
	"Qi Zheng" <zhengqi.arch@bytedance.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>, <stable@vger.kernel.org>
X-Lms-Return-Path: <lba+26b2b73a5+bac3ef+vger.kernel.org+changfengnan@bytedance.com>
References: <20261223070857.865961-1-changfengnan@bytedance.com>

When reading /proc/fs/ext4/<dev>/es_shrinker_info,
ext4_seq_es_shrinker_info_show() walks s_es_list under s_es_lock to find
the inode with the largest extent count (i_es_all_nr), saves a pointer
to that inode in @max, drops s_es_lock, and then dereferences @max in
seq_printf() to print i_ino, i_es_all_nr, and i_es_shk_nr.

Nothing pins @max after s_es_lock is released: concurrent inode eviction
(ext4_clear_inode() -> ext4_es_remove_extent() -> ext4_es_list_del())
can unlink and free the inode before seq_printf() runs, causing a
use-after-free.

Snapshot i_ino, i_es_all_nr, and i_es_shk_nr into local variables while
s_es_lock is still held.  Wrap the i_es_all_nr and i_es_shk_nr reads in
data_race(): they are protected by i_es_lock, which cannot be taken
under s_es_lock (lock order is i_es_lock -> s_es_lock), and an
approximate diagnostic count is sufficient here.

Fixes: eb68d0e2fc5a ("ext4: track extent status tree shrinker delay statictics")
Cc: stable@vger.kernel.org
Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 fs/ext4/extents_status.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index b7fb8502f9d46..f9a4b96ec64a3 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -1814,8 +1814,10 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 {
 	struct ext4_sb_info *sbi = EXT4_SB((struct super_block *) seq->private);
 	struct ext4_es_stats *es_stats = &sbi->s_es_stats;
-	struct ext4_inode_info *ei, *max = NULL;
+	struct ext4_inode_info *ei;
 	unsigned int inode_cnt = 0;
+	unsigned int max_all_nr = 0, max_shk_nr = 0;
+	u64 max_ino = 0;
 
 	if (v != SEQ_START_TOKEN)
 		return 0;
@@ -1823,11 +1825,16 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	/* here we just find an inode that has the max nr. of objects */
 	spin_lock(&sbi->s_es_lock);
 	list_for_each_entry(ei, &sbi->s_es_list, i_es_list) {
+		/* Diagnostic snapshot without taking i_es_lock */
+		unsigned int all_nr = data_race(ei->i_es_all_nr);
+
 		inode_cnt++;
-		if (max && max->i_es_all_nr < ei->i_es_all_nr)
-			max = ei;
-		else if (!max)
-			max = ei;
+		if (inode_cnt == 1 || all_nr > max_all_nr) {
+			max_ino = ei->vfs_inode.i_ino;
+			max_all_nr = all_nr;
+			/* Diagnostic snapshot without taking i_es_lock */
+			max_shk_nr = data_race(ei->i_es_shk_nr);
+		}
 	}
 	spin_unlock(&sbi->s_es_lock);
 
@@ -1847,7 +1854,7 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 		seq_printf(seq,
 		    "maximum:\n  %llu inode (%u objects, %u reclaimable)\n"
 		    "  %llu us max scan time\n",
-		    max->vfs_inode.i_ino, max->i_es_all_nr, max->i_es_shk_nr,
+		    max_ino, max_all_nr, max_shk_nr,
 		    div_u64(es_stats->es_stats_max_scan_time, 1000));
 
 	return 0;
-- 
2.39.5
