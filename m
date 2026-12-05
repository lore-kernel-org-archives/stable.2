Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796490276;
	b=UV2LCBfWEIfEBZ8SpsHKbhNd8xjGgNMIaJ7V+mMFH7dh6eVAgUFd5JIEweFpwHUk9vg8
	 ZvVA+0VLfQkVNPIdDpayycn9dzfXdQ95vxUu54nVMiYQD6qTIBeWZIJywFP1CKHl4aJxF
	 1WSyCrh8xrdwS/qyGIIrSebEu+5tGz+Vu39x1KjTt4WwD76H7B17jLU3Zo0NNt5WehlRV
	 BaXM9LibDAd6WpeD7y8GI4CkTx/GqYyQjsytnYnc1CxVRU0xvuRAirDCvFY2cHxRikydz
	 9Ui0nODSoiiuFte3Nhu30Cjjyr/FCQGe6RMW+Qwq2fXIKc/Cx7MU/nFWMjTzZVyTkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4AGUHyy6TPKB3+3yBE5vT/PrOQUd0LlsqdUM+XxfJUc=;
	b=TBOegRON92aXjgVKTbi2qwrm3orxJegQv+udECqoKrc3+lIeXoRmB4EYdOGPUYWjVLN3
	 JIT6mXxQA7q4Cn7lLprM/6qzHLu5zvDh6igbUvHOCj2Kag9S+Os5J0k+R3YtfGb78k9Ol
	 Unvtqs4nkajt+8Kw5G54EZnrNmscIp48jp1uEpdOdTWrz6cCyvCkeBVea1HB6K42bZ74z
	 5+xHZtxCnemWb2cGVwZoTrzmeXFUPqmN5gdBEb8SbDGz1g3NQc0pijMoc9A/cripPXf6i
	 6om7+Pi75l6aJDQtdMn1pxBTl0IMssbm5iH88NfXF3pZG4jN4CpFa1bNfEpoqtN7L3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaKgnP2y;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3AD606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 17:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3AD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaKgnP2y
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so240121b3a.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 09:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796490275; x=1797095075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4AGUHyy6TPKB3+3yBE5vT/PrOQUd0LlsqdUM+XxfJUc=;
        b=IaKgnP2ybAjXbwtVHzztZcMrH34TScWGRETusgMLd7EWdVfrL7vqE1ZrphNL3la+iJ
         g4defbrhVGn6nzpHQM81WEFAihmd8FvJXDaZAkEegrMXnWTWV7U/oZrtzqdgbv7Ised0
         Od/XDE5biI/GjzUR4OVobeA8lfieJuZxprrfHMCIxEorKLJyFCYJgeJ49k54OO3ibgSw
         MkBkVo94msp6DPyobdkt6ochl9Plgo+zneOBGXlQGruY4ZhLohX0v3tevRyaQVipamJr
         hP7O2CXdfLrTgxQHLjOznsz7UEfxXMoboTZik7vN5RZ5Bs1loBJuxW8D+uZ8dpdKLqbH
         FW4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490275; x=1797095075;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4AGUHyy6TPKB3+3yBE5vT/PrOQUd0LlsqdUM+XxfJUc=;
        b=QLo5I0E+a/vjigCO8WrIJ/K8ZSTFstPHErZv8Zcp0G2CUJCYgQDP4wNfe0nPCDx/ZR
         MccGTsAyG4Y30bvPbDRljytM0egTiAQwH+8Genm6yUZMeU070JWBoZj2HcT4KrEpS+ls
         7SN0F1uFaU4iOiTRqMD2ceWhF5NNOKe//3Mw1c0epN56wlFzsZkWXIrQcHyu1HirSEKi
         BagZMuK1PpfKO1mHID3e1AheuMauooqodgx4/hI69/xFNQynXIQZYZT6SYq39QVhz2TV
         yCorkJUAxR91ES9ZWltYFGr5Y7Zy4CId3/542irQ5d1B+4sIJxitMKHAkzAMN2FArzLs
         nilQ==
X-Forwarded-Encrypted: i=1; AL+hErHgbj/1z/ZZmQNxDn+x4UQ37qZGgyLK697wRiomk5DzFNrycvc2/5+FvgUSiiaa5GG7+wvyYW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFo9tgS3Ox9PUzPjE42wmLJf+ap/ZuBpGrx9yaSJBazPsDSWa5
	w0Hztq0lHOm5FrMD6ViWsF/jHpTPN0dKK7eQibmEZVbWBLz0bIrcniue
X-Gm-Gg: AZFdTZdbpcy96GLSmrX9WiC3t7rfOWenjZRCkUJTX/YB4LVvOW98kqTR8qypiYUtPOx
	HBJiBkcaMtbs1eKeC86akluyvUufYmdFQQyaKBxrguc4lNMlcjLpTNRrrkm1sBFZNcF5Tnbraxh
	GeYuCDNuTiQAPxfu4umu42OcK3Ot/cTdb7mkXzCmqgrqynXDq/SjzThIua8Pa4JhHQ/6FMgjU62
	T7B3m+B3Hck7nZYtwJ+tefsbIbDe5phvcLuqmJ5pZXs1XOp55i1FKsGx0TsS0qbVQwRgdUm3boT
	r8ehHbWd5aIu5Gru2dcU8sxL4G6bxLjoYGRr7o8ptbt3V0LlePuJUSTPy7y1MvxIwUci2aR1vnC
	Kp21Y7tArNLnhiR7dX4ezM9Nb0auegZsPli5UrCzxMpoqDRQ6kBN0lXU9Go2bJPRwItx2DZS+uf
	CWeI0GHjwrjtZYOA+QJxuoYp03xy5C4tdjEOq44zEhcPFi40sUtxv7zegpepOIP3W9Er40fSO/0
	w2SY9niY80nqCIS+4l3vqtW+JRKzAB04Y62fSfZ1JxUDYTelAnECHCgUfYl4jXuUkqTMLHr7pbY
	4HKQ6JKT+Og67JDnjjbOG2Q+W8VKwtOveIugp/Pj0A==
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr5093811a91.60.1796490274508;
        Sat, 05 Dec 2026 09:04:34 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm9270490a91.2.2026.12.05.09.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:04:34 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: Theodore Ts'o <tytso@mit.edu>,
	Al Viro <viro@zeniv.linux.org.uk>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: skip gfs2_dirty_inode in PF_MEMALLOC context
Date: Sun,  6 Dec 2026 01:04:24 +0800
Message-ID: <20261205170424.3686244-1-r772577952@gmail.com>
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

When VFS marks an inode dirty, gfs2_dirty_inode() writes updated inode
fields to the GFS2 journal by locking the inode's cluster lock (glock),
starting a transaction, and reading the inode metadata buffer, assuming
the caller is not running memory reclaim:

	if (gfs2_withdrawn(sdp))
		return;
	if (!gfs2_glock_is_locked_by_me(gl)) {
		ret = gfs2_glock_nq_init(gl, LM_ST_EXCLUSIVE, 0, &gh);

When a filesystem is mounted with MS_LAZYTIME, timestamp updates only
set I_DIRTY_TIME on the in-memory inode instead of writing metadata
right away.  Since commit 0ae45f63d4ef ("vfs: add support for a lazytime
mount option"), dropping the last reference to a linked inode in iput()
flushes I_DIRTY_TIME via mark_inode_dirty_sync() into ->dirty_inode().

During memory reclaim, tasks run with PF_MEMALLOC set and shrink cached
dentries via shrink_dentry_list(), calling iput() and gfs2_dirty_inode()
under PF_MEMALLOC.  When the inode's metadata folio is no longer cached
in the glock address space, refreshing the glock or reading the inode
buffer calls gfs2_getbuf(), passing __GFP_NOFAIL to __filemap_get_folio().

A PF_MEMALLOC task cannot enter direct reclaim to free pages for itself.
When free memory sits below watermarks, that __GFP_NOFAIL request hits
WARN_ON_ONCE(current->flags & PF_MEMALLOC) in __alloc_pages_slowpath()
and can loop forever once reserves run out, while locking glocks under
PF_MEMALLOC can also deadlock with the distributed lock manager (DLM).

Triggering this requires a GFS2 filesystem mounted with MS_LAZYTIME
(CAP_SYS_ADMIN to mount an image, or unprivileged file access and memory
pressure once such a filesystem is mounted).

Return early from gfs2_dirty_inode() when PF_MEMALLOC is set on
current->flags, matching GFS2's existing PF_MEMALLOC guards in
fs/gfs2/super.c so opportunistic lazytime flushes during dcache reclaim
neither block on glocks nor issue __GFP_NOFAIL metadata allocations.

Fixes: 0ae45f63d4ef ("vfs: add support for a lazytime mount option")
Closes: https://lore.kernel.org/lkml/CANypQFYMFA8zM_PE+0omF7neUmXFJ+iHJLxpkAhWgsx_6ObCcg@mail.gmail.com/T/#u
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/super.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/gfs2/super.c b/fs/gfs2/super.c
index 04bb4cf787d4..3ec6599a36e6 100644
--- a/fs/gfs2/super.c
+++ b/fs/gfs2/super.c
@@ -497,6 +497,8 @@ static void gfs2_dirty_inode(struct inode *inode, int flags)
 
 	if (gfs2_withdrawn(sdp))
 		return;
+	if (current->flags & PF_MEMALLOC)
+		return;
 	if (!gfs2_glock_is_locked_by_me(gl)) {
 		ret = gfs2_glock_nq_init(gl, LM_ST_EXCLUSIVE, 0, &gh);
 		if (ret) {

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

