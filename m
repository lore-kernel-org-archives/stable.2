Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320835;
	b=oq9ox3Vj7cH1pV6be9tF2taMzicaqAhLp1D/BasAE+joQNE6360NJvGkEPi+s1knhQjB
	 MHuWGsDtuHfxmiPTIu+cGdeCT2ZVqoJwSn7tGDscFHrM2rh3fAgvMllDgfFpTXQBB/Zva
	 gDq7dBEGUxdXhbkOhYQuIquOYX5OrQLSirDPKbbOcAIkQ5mXO1jgo1eAYGASi1++G7VTr
	 fXhqhYdZYrp9BXm2f0Rol+HZMTkl2uSRW1srT1DfdaWMaC+MnRMt2Cl6c+FmDyPLysl5f
	 NbHCInXVijaQX2+CIwr788tsYBG7xeehAkNMlThSOzTHl1IciQdSgo01Hi8qojbwZGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u6lYjvOpUlbf5jhne8+EwjUGkkdX+cjOQI7Wzf+Hs04=;
	b=PLbFx5s1uoc6uZaGDahVvjBhnTksO8wCU6en3gI9g/92JoDGnFybxNGMPFop0DMhcqL9
	 UhwNWY/DkDfI/PFx7wf2nL3W2QsXid523Ro5dkwF7NuRilM/jDCQlvHAJTXuE97hzCozS
	 0+s5k2HSutl+PlSMx7n/7KD31MWNcB1o8OCjepbpfP/tkHbXJWJlRsvb9oHbs/0CWtIH9
	 bZRn+GGrRkZZZJtBx8E74xBFwbSmFMJ4OJEZ+JUf9m0iTcRcnktg7CFOE6554J4B3KxXI
	 au6mmOmJ1eRjz5mro0dPuLhz8Al5Zi82luW1QERjF4BHdEcC1BP5w8NqDUsEkmjjglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEdadAtF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12ED606A31D;
	Tue, 15 Dec 2026 07:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEdadAtF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 071621F00936;
	Tue, 15 Dec 2026 07:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797320835;
	bh=u6lYjvOpUlbf5jhne8+EwjUGkkdX+cjOQI7Wzf+Hs04=;
	h=From:To:Cc:Subject:Date;
	b=gEdadAtFsBxrMwkXYTjEe6o/d7W/8JRCWPfNsBGTga5DWSJfKhRXh+mwiQUYEDKlx
	 I33li7lzFhaceu97yQuJd/zYpOLOHe/u1NH/RBrjceQgOQme0F5nmi0QRKKJoOX0Kb
	 0c4ipw3jdKzUBHm1pshJ/vYddPLaycU9JK3pncdLVVupD7xpxRyw9Ks9bUDutNTGq1
	 /U9Vto1lc6skpz8ALu4oLaBtsrZMAZopN9sNlYT3EdlyWWVvCjDDEhxr+6w7xtLqCJ
	 bPGvzC5wQmaHV1wHzdWfBYqTYNbBetdvKllX7YVzOhUelYiLd/MOYho+bSaM3Bu5YC
	 XEpSX9sb26xwA==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: fix to check curseg w/ sentry_lock in do_garbage_collect()
Date: Tue, 15 Dec 2026 15:47:04 +0800
Message-ID: <20261215074704.252194-1-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

From: Chao Yu <chao@kernel.org>

BG GC hit the f2fs_bug_on() in do_garbage_collect() during a
consistency test w/ atomic write workload and fault injection:

 F2FS-fs (vdd): do_garbage_collect: segment 236 is used by log
 kernel BUG at fs/f2fs/gc.c:1974!
 RIP: 0010:do_garbage_collect+0x431e/0x4bc0
 Call Trace:
  f2fs_gc+0xa00/0x28f0
  gc_thread_func+0x199e/0x2a50
  kthread+0x363/0x460

__get_victim() selects the victim w/ sentry_lock held, and
f2fs_get_victim() skips sections used by curseg. However,
do_garbage_collect() checks is_cursec() after sentry_lock is released,
w/o any lock, while f2fs_do_replace_block() w/ recover_curseg = true
switches a curseg to the segment of new_blkaddr, updates its summary
entry, then switches the curseg back, all w/ sentry_lock held. So GC
may see the transient curseg, and trigger the f2fs_bug_on():

f2fs_gc (BG)                      atomic commit
- f2fs_gc
 - __get_victim     (sentry_lock)
 : segno is not used by curseg
                    (unlock)
                                  - f2fs_commit_atomic_write
                                   - __f2fs_commit_atomic_write
                                    - __replace_atomic_write_block
                                     - f2fs_replace_block
                                      - f2fs_do_replace_block
                                                   (sentry_lock)
                                       - change_curseg
                                       : curseg -> segno
 - do_garbage_collect
  - is_cursec(segno)  (no lock)
  : true, f2fs_bug_on()
                                       - change_curseg
                                       : curseg -> old segno
                                                   (unlock)

The same can happen w/ atomic write revoke, and w/
__exchange_data_block() (move_range, collapse/insert range).

Since all curseg switches are done w/ sentry_lock held for write, let's
check is_cursec() w/ sentry_lock held for read in do_garbage_collect(),
so GC won't see the transient curseg. The summary entry is not locked
at this point, and check_valid_map() takes sentry_lock in the same
loop, so it won't introduce a new lock dependency.

Cc: stable@vger.kernel.org
Fixes: d625a2b08c08 ("f2fs: fix to avoid migrating empty section")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/gc.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index b18836661596..a3e1b4146cce 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -1951,6 +1951,7 @@ static int do_garbage_collect(struct f2fs_sb_info *sbi,
 	while (segno < end_segno) {
 		unsigned int cur_segno;
 		unsigned int block_end_segno;
+		bool is_log;
 
 		/* find segment summary of victim */
 		struct f2fs_cached_block *sum_entry =
@@ -1968,7 +1969,16 @@ static int do_garbage_collect(struct f2fs_sb_info *sbi,
 		if (unlikely(freezing(current)))
 			goto next_block;
 
-		if (is_cursec(sbi, GET_SEC_FROM_SEG(sbi, segno))) {
+		/*
+		 * f2fs_do_replace_block() may switch a curseg to this segment
+		 * and back under sentry_lock, so check curseg w/ it held to
+		 * avoid seeing the transient state.
+		 */
+		down_read(&SIT_I(sbi)->sentry_lock);
+		is_log = is_cursec(sbi, GET_SEC_FROM_SEG(sbi, segno));
+		up_read(&SIT_I(sbi)->sentry_lock);
+
+		if (is_log) {
 			f2fs_err(sbi, "%s: segment %u is used by log",
 							__func__, segno);
 			f2fs_bug_on(sbi, 1);
-- 
2.49.0

