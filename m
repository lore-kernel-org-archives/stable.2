Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627623;
	b=pPVCBmccY0f9nUATKOqaUzgQEVwSakoux1lI0PlEbSwwRkSslNd+8rHjcLVFH7PCDm1I
	 KOQsrjfIVwugQq2h8hN6+e6EfZ+17zgOV0G4L1oqPdI1hAAVRiiRfgZSPWTWd1Y5S5Be5
	 D4KbdDn7WyBul1skyaOTNRAYY3DP568+kwcnxkGmFVeM6eOfids8lvqrUUzHMvMznxqBA
	 uSkK4o+uhPLEiwkEYulDqXp4QWZ/7UOAl3KXrSpkoqjVIQFgE83LmK2rQM+ztC9QIKu7V
	 kd8wIEbWE6u8IaAtSIxxhkfxHNPaRvXuNYaafygll/EtzHlevhFry5bduXnXpf4mOdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=0Scy+AeUen72M8B8D3h24H1mxUnhtQxNbiWsdxyExrc=;
	b=giWk3KpQ8OX2RUJ8kNc4fYVeqkLzLMOqjwS5zfoElQzeKrfOyZK+H2o4X+9iYT/Rn0p5
	 wD8VA6Nd3XdQHhfpmWJXW3loGn4DHKgnWY9l/enEbW6z0EIAWhke9Ij6WVhrpg7FrjGAG
	 I1MHBGXB2c5ksmbLM05Lc62aOcsAWuubPcuPQredZQnqtjIMgboKF7LC92MJsrEwHmA0r
	 bvPd2HTuqFj4qBoEwfhsT/rJiIYMbwwvTVizgpLHKJz7lgJIJO1/688aGnt5OdAbeVFQ0
	 x6+MNjEdUrpxu43Yuzf275UHA78EIR1P2ZHKj2rPw302730WRNUE5Sgn7b9dSUpg4RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BqwN4Wp/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF87606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 07:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BqwN4Wp/
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5273da69b9so346260366b.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 23:13:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796627622; cv=none;
        d=google.com; s=arc-20260327;
        b=DqXI4YCe2HZYSCWb6iA51vqXza9AIqrWwpUpQjtG81tVS6+MZiZdHfRDsgg2S2V/rl
         pm29TGXd8yEYNMFpDm8yWBCTB0qphJetXiAVYVhBi2A98KF6bmUIAY4UfozwpTORvH7C
         3IuSjvKne4ddcbeqkO09JXYq8pILKgBGV+iINc/Dk5tHNJS7oJiVGOsOnKu3WR5shU2P
         VVZ1kexMjhcxabQX3Q7ONN284kVxoIZrjAl/Q4c7J03K3arXfxjV4gC1beECtqRb1DC6
         DuoxFR1vLn8ypxLnwMYB4yYcE+j1SZKvZtSD0phXXIKEfFkQ9tkAxAOHPEEzpccjuJir
         2UGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0Scy+AeUen72M8B8D3h24H1mxUnhtQxNbiWsdxyExrc=;
        fh=KwtLwrXKgQNotnoXTrhqtRvgZOcde+jGZ4rllfKfTdM=;
        b=bFTiNes6n2Fu/1BvBw/7fkojGhyeylkyDN27uypOK7f/6vjwyNiqWjR+sVFUf3GVc3
         7PSkk+TSsFtJ6SkJ6I8YYVMkSRCZzBxwQm8pgG120baVnKpQ2T+poYsmHiNQNSX4Wpjs
         BRTvOeHvzUkt8x2D6kPiY4ND2V3Cn9bpatxy3lKsY054PrTrPWOAr3268EwCilI1lUG7
         1IyrSTr6bSol8b5tsoBs2eocXCy2wUms5IZHgmxZKiWEYjH8cov3u0H0HKtMVDDI2Tp1
         pzvwvQanHzf19qH+YKxKBLFEfpvmn8JgH0yoClLEWDCSGPr26AGB9a6bNJE9scwptcYL
         VAYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796627622; x=1797232422; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Scy+AeUen72M8B8D3h24H1mxUnhtQxNbiWsdxyExrc=;
        b=BqwN4Wp/RVLmG8HsvOzVadCzEIy3Ic9CvCPAqHuT0xCYVPwSG04JQBCc9mRRHg6kOc
         Guht5U3BxrGydu1IA/vRYKIRG7IMME9u5PsFtvM32AFWGmKL6/rFqfuZqif82AHjgNnK
         UPfVWVrqrzQf/L8ji6bXF9diSQVdn9Hs/bhhEp+BSaST7P9PEOS9rU7iPVc2Nqt+5td2
         oMfvI8zHSx5XYAlvryz1kE4g/GQ2AUQCxWiOK2ToVlqdPUwe47DhZcDMFxAWWGePPVS9
         jbVDi59TBjUc0u4NY2fg8sHHys9OnuJXF6FKEZftKOz5sYyZT9Z4YxNUD61A95Gu8QXZ
         uHCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796627622; x=1797232422;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0Scy+AeUen72M8B8D3h24H1mxUnhtQxNbiWsdxyExrc=;
        b=0l24jeZtL56UAYG+BQTCdFQ/bSSrnkseu0u3QGARLC8CZkCphK0R2Pn9OwFuRuRQHZ
         +gB+vpCC18dFn4/yNwLtltc+iMx8WUaPJGBcRUCfXIZx4+Z5bHynG0uMeFfMnD9W7IZM
         pq5n52NYnyFoDPtBJTDxTV5qeFcyRK95sovodz43+7+ZLuJRkGU18JCmiR82caniNuff
         tB2Pg2x5xYIXh0/NxWz69MZfAvval5zSL7GSsZ4kqDLNhexLZ1olJuNyXUXaQOT8VTPa
         JkV7CVkmHTwstuyK0zHfPvw8nNGNjJHHayqEEOKmdALa8Flj9TUKSAop5KbbUmaCHEhU
         l/+w==
X-Gm-Message-State: APuU4Z8m6UqMbvgi9D1rbmR7VWfqojH0pkBkSf6ZZQE+YKsRx+BLBVbm
	pGvhSrzs6OzG4FhqJ8ElwYlFkacpbZJniH+Ekure1W6dY1oxFke0gGnTMrXdJyTd6fvdYWFYxJL
	ZgyR6sVTdLHD7FhJL8O68WVymPBpRFflgvw==
X-Gm-Gg: AZFdTZcWFWDtUgVexc83JCgrPKXnERubFTUB0u4yPKzMxccD8EHViTNyTmyzuVzbJU9
	91/2uC79jUVLbVzLuHADlYZx/0vvyBh0Rsv23SJAeX1Kru6XYLw3W5HhZR/ZhffjHY0Q3Xfwwp3
	59+qEl6OIPAqRkJQU8H6nx0v7UNPFnY++/BIZ4KwdtOagZZLLbjDtSsmNUcWJ0iikUQyUNBE0Bb
	VHcDAUC2pUNupOo8IWSFp2K1EF/tKOdan1PTEOhDlKbmCGBWJQILAVZ2wOMsAOW9m8gAQ3bBeAz
	5N2vDUeVfFOuYiPYY1XNLKsj2zznpaNcEEjfzEUcYMKLzav34l/W9vDghH/1jiY3U0d5Spl0i3E
	6qN+8y0pCAXJWdLD0KUNtXlZZJsQT7+/3KwhglAhhtPbyGJfJnuvXkIQPgZ12HRN1fccva/RJfT
	IUi7BbBQ==
X-Received: by 2002:a17:907:944f:b0:c49:9383:a28 with SMTP id
 a640c23a62f3a-c526247038dmr600562266b.35.1796627621888; Sun, 06 Dec 2026
 23:13:41 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 23:13:40 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: zhiyuanzhang912@gmail.com
Date: Sun, 6 Dec 2026 23:13:40 -0800
X-Gm-Features: Aa3M54r4EHX36Hdk6jAFrNzxa0t7HXd7LOzKoMdCDqiDE1zX-pViAmZB1GjFf-8
Message-ID: <CAPzyDVDR2shzd8EZH6bqso=5P13Rb46basYij_3_FCgAeo4Xag@mail.gmail.com>
Subject: [PATCH 6.6.y v2] ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when
 write_end fails
To: stable@vger.kernel.org
Cc: sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

commit 5158f371faceb185235ba42882e67a840cfd7f48 upstream.

syzbot reported a kernel BUG in the ocfs2 write fault path:

  (syz.0.17,5578,0):ocfs2_write_end_nolock:1945 ERROR: status = -30
  kernel BUG at fs/ocfs2/mmap.c:106!
  Call Trace:
   do_page_mkwrite+0x147/0x310 mm/memory.c:3879
   do_shared_fault mm/memory.c:6145 [inline]
   handle_mm_fault+0x1a53/0x3750 mm/memory.c:6943

__ocfs2_page_mkwrite() calls ocfs2_write_begin_nolock() and then
ocfs2_write_end_nolock(), and uses BUG_ON() to assert that the latter
returns the full length.  But ocfs2_write_end_nolock() can fail: since
commit 7f27ec978b0e ("ocfs2: call ocfs2_journal_access_di() before
ocfs2_journal_dirty() in ocfs2_write_end_nolock()") it gets journal
access to the inode buffer again, because the handle may have been
restarted since ocfs2_write_begin_nolock().  That fails with -EROFS or
-EIO once the journal has been aborted or jbd2 has seen write errors
on the device.  The syzbot reproducer gets there by shrinking the
backing loop device to zero with LOOP_SET_STATUS while writing to a
shared file mapping.

Handle the failure instead of crashing.  ocfs2_write_end_nolock()
leaves the mmap folio locked, because ocfs2_unlock_folios() skips it
when w_target_locked is set so that it can be returned with
VM_FAULT_LOCKED, and do_page_mkwrite() does not unlock it either when
->page_mkwrite() returns an error.  So unlock it and fail the fault;
the faulting task gets SIGBUS, like for the other errors in this
function.

For an mmap write ocfs2_write_end_nolock() returns either len or a
negative errno: inline data has already been converted to extents by
ocfs2_write_begin_nolock(), and copied is equal to len.

The BUG matters for local mounts, where the filesystem is expected to
go read-only and keep running after a journal abort.  On clustered
mounts ocfs2_abort() panics the node anyway as soon as it notices the
aborted journal.

Link: https://lore.kernel.org/20261111023444.22688-1-zhiyuanzhang912@gmail.com
Fixes: 7f27ec978b0e ("ocfs2: call ocfs2_journal_access_di() before
ocfs2_journal_dirty() in ocfs2_write_end_nolock()")
Signed-off-by: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+42984127d45ad96219de@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=42984127d45ad96219de
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: yangwenfang <vicky.yangwenfang@huawei.com>
Cc: <stable@vger.kernel.org>

[Backport note: use unlock_page() instead of folio_unlock() on this branch.]

Signed-off-by: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
---
Based on v6.6.163. Built and booted on x86-64. A MAP_SHARED write
test on local OCFS2 passed sync, unmount, remount and readback.
Error returns were checked with a userspace stub of write_end and the
page lock. A live journal-abort test was not run.

 fs/ocfs2/mmap.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/mmap.c b/fs/ocfs2/mmap.c
index b9c4d3813563..5978c34ea43c 100644
--- a/fs/ocfs2/mmap.c
+++ b/fs/ocfs2/mmap.c
@@ -103,7 +103,17 @@ static vm_fault_t __ocfs2_page_mkwrite(struct file *file,
 		goto out;
 	}
 	err = ocfs2_write_end_nolock(mapping, pos, len, len, fsdata);
-	BUG_ON(err != len);
+	if (err != len) {
+		/*
+		 * ocfs2_write_end_nolock() keeps the mmap page locked so
+		 * that it can be returned to the VM with VM_FAULT_LOCKED.
+		 * On failure nobody else will unlock it, so do it here.
+		 */
+		unlock_page(locked_page);
+		mlog_errno(err);
+		ret = vmf_error(err);
+		goto out;
+	}
 	ret = VM_FAULT_LOCKED;
 out:
 	return ret;
