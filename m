Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060510;
	b=Nw7Lq0w6R828W4oYod/+3XykgAqrBPZQPoYYixR7eaakxdpARHBPlHfywEOwnugxwjpU
	 KcX51h6W5RSUwEyF3eRt4sMj4cJ5VbYg0TP76wnoO1hYuYWZFUwBbPXpXy+3ZiIr/b7Oo
	 0hCVk/vi0O3fnrC7Ol8OrAfwdH2CNAfJVL4uDuW+f1PUN2N87L8re7xIL8Bo4gWwygSUL
	 xkKvoAnr6gc7/N/tCx4rdiDBLO2dR1a5rRl4Z5/H7Hcex/GCf3eLUIdMPdMhLI60Nh8mw
	 HMrtlrhXSo4mizHM9r/uYmulK9lbKSnXX90+021PL0U3Ko00AMRi2zMcfResXSk1qeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f6h62TE+23AsrhhG79hNJOuY0MhEwQSnuEDAUDvbTpw=;
	b=GY4BsgUXLvgd6O6L8zYV3/NhvI6RD0uTOJu8/N6gUOpHfRxxRP7JV8dElykz22fA1aZQ
	 J9Idpy6l4hmt598rc2SBkRBmq58NYhDD4rvOw6i+nlblq2GDBRaUfQH9zG9Fx+OXUN2tJ
	 dU4n3TY98L4WYlmISZjK0gYoijUQz4u+Ki8J60mjWhaIFzpH4xiXfvfhlXQ1RPWxcBfOf
	 It6xAWGWvoP006xAaLaQuW2cvMkIigH0TKuvv6uz0XnaM9eKh7tXu8rB2/BzKbQlyoktv
	 HMlJCop5zX6dvQNlitV7T/hXvu+nq7C+NsDBHHbYv6nLwfDtFuPZGbnVPwYEA04fGPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oABu1p08;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E3C606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 17:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E3C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oABu1p08
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b271e573adso4596794b3a.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060509; x=1796665309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f6h62TE+23AsrhhG79hNJOuY0MhEwQSnuEDAUDvbTpw=;
        b=oABu1p08o6/m0CQUXS4ou8kPQ7v5mxSwJ2tP7v9gwl+vdllXdRXbXiTsR+jiSmDfOQ
         25fPoYIFbzSyYuUPSBxkynhCILPvaevQ6souk0hVtQpcDjz+I8LjygmPwND4k4j/kaeO
         S3n+oQsBDtr28V3lO8ItyCS+dgJhEwzzNPFKGChtWdYU8ygqjeb7mKDk6lzzlj+Tv1To
         fa62XkmHGG4mgWFsAdT+WCaye0pZYTG2jZmEESt0aDjrcpgsALVjHVFUfHM/hEPUjNqO
         2h62YnJR2+c7f/b7KymFcvTSxp/K2F1l5i15xZAdyPlWF6cBg+fr6RoV8gAXWPZdwWwY
         ubDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060509; x=1796665309;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f6h62TE+23AsrhhG79hNJOuY0MhEwQSnuEDAUDvbTpw=;
        b=cCdblzUjBhx3addnjq4I7Fo6JwA51DY1+P3piMJBocNsZShRgWGU4KtIqN3T1vwVaF
         ah5HMODXDhOiSB5P7ogDuezbKwCeHkF2EeTvz2Sk7uzmzSuCe2cQceVA0NtjlDumoAtY
         116qR6Hm4FoWsrnXaY38vC2dqdsiaro0Vg1nLKSG2ZvvFH0OHQ51fJgpsMDhy04F9Vx+
         vJI1f7eMmrFASH3SeRSNmzTnEhptq9+y9ZBOM5o1Omi0r5MLAkDURjHmhqDRnBIytA3f
         DTfZ3AJOATViXWaEa+D68Yn8u5aSmhd5zfMBNDdYFPRxAK8UtUAw/ZE7JKrR0PDlFD52
         vm4g==
X-Forwarded-Encrypted: i=1; AL+hErHykyFptA9aPVf8gxLo7EXW7JTWvj61w5jBtSRuJcmCv3cTrPtXxf/QLwBA/EGODufdFT8AI6Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BSfcg8bQ75r5UIdddrCedFazB0Oz/Fox8WxokROxsFmiTFcBX
	p4BqbT7zUYjBTTrlxqne5uYKanM85vnI+MXGlNXxKtYvTkeJgO0RAdE0ZGficrr9
X-Gm-Gg: AZFdTZfB+32TggWcbAfbD19xGB7U/HReLfVdud1OpIrXQTZEVoDmtmf9E3px7nLEQWq
	yYjag+NJKYRDuupOBI9SIb+JF6TIe3AcxeRFyszXqwWQRE7/sveeZjhfrdASalQft5vLpVm+Cfv
	oGr2Nt88gsxL84cMCyG5UVnIODuZI2NmCLPATyQBp74+Brnhj7jZHpODhhIeVetMTOa/V4U5CLd
	D5DsMUum0xoeZVb0aCcb1RwU7uqcFa8g8TWY0xqQR0pud1KdWsh5KzbnVCKnOFIzpP5vuzX1LFQ
	M/FJtNDvtWN/DSUprynKVKrjy586pkxLvZY7CHOYQ2/N0/cAIp/tnVjJzHOWRFAOn7TgW5vnsiz
	F/k8PQqe99zyod+7wWPUk+9uy1VlDNCEGmE55FS3l7u47jX7BqPFJB2y/A7mV31ZlD7kLFo1aDD
	kln+jroVKRpOwWpaRe4RyeXSWSa5G0MZdMy/IOQL+Pr1UzneUTkKZWjYBJmSh2OWOrTaHLt19Io
	jnPue8DvpOoPHKqP8ts+7wweS8rASkbN+m+kr47Iw1MQCAmahC6KgIOD/1YkMGH58FitcIv4sME
	W08lBgPxjKDOjICpmK30Vasfdth+Z/DEeMXmbV/FDv2W
X-Received: by 2002:a05:6a20:c70e:b0:3f1:456d:c018 with SMTP id adf61e73a8af0-4014b56458dmr35112680637.17.1796060508829;
        Mon, 30 Nov 2026 09:41:48 -0800 (PST)
Received: from localhost.localdomain ([61.255.248.240])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d03adafsm18846484a12.23.2026.11.30.09.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:41:48 -0800 (PST)
From: Song jeonghak <thdwjdgkr123@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Song jeonghak <thdwjdgkr123@gmail.com>,
	syzbot+70f4e455dee59ab40c80@syzkaller.appspotmail.com,
	Zheng Zheng <fengaojigui88@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: stop the slow statfs walk after one pass over the rgrps
Date: Tue,  1 Dec 2026 02:39:35 +0900
Message-ID: <20261130173935.226991-1-thdwjdgkr123@gmail.com>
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

gfs2_statfs_slow() stops queueing glock requests once
gfs2_rgrpd_get_next() returns NULL. Since the resource groups were
moved into an rbtree, gfs2_rgrpd_get_next() wraps around to the first
resource group instead, so with two or more of them the walk can
request the first resource group's glock again while still holding it:

  gfs2: fsid=vda.0: original: statfs_by_dentry+0x8a/0xe0
  gfs2: fsid=vda.0: new: statfs_by_dentry+0x8a/0xe0
  kernel BUG at fs/gfs2/glock.c:1490!

This path is used when mounting with statfs_quantum=0 or after setting
tune/statfs_slow in sysfs.

Remember the first resource group and stop when the walk returns to it,
as set_rgrp_preferences() already does.

Tested in QEMU with lock_nolock filesystems: before the change, one
statfs() after mounting with statfs_quantum=0 hit the BUG with 2, 9 and
63 resource groups and did not return with 64, 65 and 96; after it,
statfs() returns the same values as with the default mount.

Claude (Anthropic) was used to help with code analysis, testing and
review. The fix was written by the submitter.

Fixes: 7c9ca621137c ("GFS2: Use rbtree for resource groups and clean up bitmap buffer ref count scheme")
Reported-by: syzbot+70f4e455dee59ab40c80@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=70f4e455dee59ab40c80
Reported-by: Zheng Zheng <fengaojigui88@gmail.com>
Closes: https://lore.kernel.org/all/CAO-4RZ2nS7ToE6rJxbTJM7CXHVY84YL4zqysFZA7=UzYg3SB0g@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Song jeonghak <thdwjdgkr123@gmail.com>
---
Testing details: next-20261126 with lockdep in QEMU, lock_nolock
filesystems made with mkfs.gfs2 3.5.1 (-r 32), statfs() after mount.

                                        before         after
  2 rgrps, statfs_quantum=0             BUG (3 of 3)   ok (3 of 3)
  9 rgrps, statfs_quantum=0             BUG (3 of 3)   ok (3 of 3)
  9 rgrps, tune/statfs_slow=1           BUG (3 of 3)   ok (3 of 3)
  9 rgrps, remount,statfs_quantum=0     BUG            ok
  63 rgrps, statfs_quantum=0            BUG            ok
  64, 65 and 96 rgrps, statfs_quantum=0 no return      ok
                                        in ~78 s
  1 rgrp (rindex edited by hand)        ok             ok
  default mount                         ok             ok

The BUG stops at 63 resource groups: with 64 or more, the first pass
fills all 64 holder slots, and the first holder is released just
before the walk requests it again, so statfs() keeps going instead.

After the change, the values from the slow path match those from the
default mount, also after creating and deleting files and writing
40 MiB. No lockdep or other warnings were seen. Not tested with
lock_dlm.

Zheng, your report mentions that the reproducer depends on earlier
state; on next-20261126 a mount with statfs_quantum=0 (or writing 1 to
tune/statfs_slow) followed by one statfs() was enough.

 fs/gfs2/super.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/gfs2/super.c b/fs/gfs2/super.c
index 77a1f0a28e04..f1f687c43a99 100644
--- a/fs/gfs2/super.c
+++ b/fs/gfs2/super.c
@@ -884,6 +884,7 @@ static int gfs2_statfs_slow(struct gfs2_sbd *sdp, struct gfs2_statfs_change_host
 {
 	struct gfs2_rgrpd *rgd_next;
 	struct gfs2_holder *gha, *gh;
+	struct gfs2_rgrpd *rgd_first;
 	unsigned int slots = 64;
 	unsigned int x;
 	int done;
@@ -897,6 +898,7 @@ static int gfs2_statfs_slow(struct gfs2_sbd *sdp, struct gfs2_statfs_change_host
 		gfs2_holder_mark_uninitialized(gha + x);
 
 	rgd_next = gfs2_rgrpd_get_first(sdp);
+	rgd_first = rgd_next;
 
 	for (;;) {
 		done = 1;
@@ -928,6 +930,9 @@ static int gfs2_statfs_slow(struct gfs2_sbd *sdp, struct gfs2_statfs_change_host
 							   GL_ASYNC,
 							   gh);
 				rgd_next = gfs2_rgrpd_get_next(rgd_next);
+				/* gfs2_rgrpd_get_next() wraps around */
+				if (rgd_next == rgd_first)
+					rgd_next = NULL;
 				done = 0;
 			}
 
-- 
2.43.0

