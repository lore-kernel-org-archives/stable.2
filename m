Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437232;
	b=PX4VUEQMk4BXOh25ehD9KuchlFYuX76PBUFenP15bQRVUKrSBv7ni7Vhu4xhatoPV/LX
	 J56Y2BArbYHpT5ClOefsvj3aPuf8zCJ2A4asavpF6NoJHLwB77IFGTug4TQVQauxjKIKV
	 JNm5ZmF9ZHdVdf4fGFKiZ0snKNNZ68DHuKCI1g1n8ADYZtPIi2KOrvv5CkfZTaoYjIEpZ
	 T0mi8LmCZQxZ1LH3zcmLIIEsHx6Ogxb9Tqoc5DzcvctIq7TwG2ZsAe66aw3p3bVjhKki0
	 +DbM/ZgCjzzt+QYOQqfSw3xSVR9tnakRfQQ03K+P4W+nHkA7RT0XtE5PMiuwP5nHI1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AXJOF81Vyc0gUqULkYJq3kPJWktzgSSmCAyf2dLD2Po=;
	b=xiWhbQfNTrD2vTuDCgDSW3IVScIvHEEKd94gqOvbl8dbv4Keex0J0zhj4Jm2gIjgRL7P
	 GTy47M9Qcgcc4oIXm5dMJcXiyLOVogIHjclvk6neR9OrIKBxhbWVFl8+ZpvFC1ngxGZss
	 tc/ZDlwP5c5WumPbJOiunYdBPWaWzFBx/EjLHXelnNyMbrdHppubSJ4FuQ6SLNRAT901y
	 dT84uARzb1VeGjlYczkf9S5Gj0B9juMJESr8q0Omp8BLUpegjJuNmByjBraA07GnLw7oK
	 e8MSomZp7X315BrU+RgbncpIYMgK0OqrGiB0rlYmvlk26QBnD3e7W7rtq4v75uQkhSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNkue+89;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A389E606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A389E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNkue+89
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso9320409eec.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 21:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437231; x=1799042031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AXJOF81Vyc0gUqULkYJq3kPJWktzgSSmCAyf2dLD2Po=;
        b=sNkue+89ZGpD2Q6aLS0RSaU6TMpGISfyzzCI8WNY2PvXYY2Kg/N9El2zMKp5OqDSiV
         OTTrD2aRDopcH0W+PYf964/Iz3BM9Oi5cIYIC3VCQv43vxYN6Rqajaa5WMqe5RdUXf7u
         S+wQZrfY6pHJx8JkX+AIUoP4NzzHEu8xJcR/XP4Lt6jpyDHHIdxqnMwShSiwJUwpotsY
         elizNeFYghx9brg/R9z4X7O8RhzttY7ZIvEUP209q78cNJc8rz/YUBDHma6fkIojtnkb
         b93nPlaWF0W4Lat0DQvF2g3rK/d1HTUlTxBBJm2Dcyz9Vyj49q0h+jHeWaBGQVnIlesN
         YkFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437231; x=1799042031;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AXJOF81Vyc0gUqULkYJq3kPJWktzgSSmCAyf2dLD2Po=;
        b=ZvF2L3gLAK4rQ9oYaCbnoEnwIr/aehy5+mBIEwWA/v80NklYo5t/BbIAv57WjyMMIi
         qX7MqF4XUMDtBp2IfC83YV4UFSp6N+ulAQR60+yFJlVu/YluGs2Yr0ZoKqXNkNRY+Edj
         0EknVOoAls8CrOXiLPJTIxozqm1zExzaDcRhoLTwjTNGBDe22H4Too9QuUjxAAyUde4w
         Lh61D3MmP3TaYhwyZh/NwspjqcdTFPbCNrl2gk5lV3TDc2O1T2wGKyRANFEj1nLPDDgY
         v8U42yDGOv/+x6gDs66HGICB+ovHyaSQO6eqhMDmtlzlgbtEyimSRtLU0WtVZC/ZBdyg
         ZaTQ==
X-Forwarded-Encrypted: i=1; AL+hErEOICT6YhOrRdupvlbxa9mjMxBnnbIEKgdFbfIejCLhRwK8tNN8WZI8CxjmsDG+TQwEPH2UFLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcbS9LMVelow4t2tDVJOp9MB7aUAeGBmep2CUbtub0lqMJM7+q
	scytAsHTcyi1NyAfjCLdP/yuDl4660BGFbl1iy1666tdoOWuSbdAamKb
X-Gm-Gg: AZFdTZfo7mie8JYZf98WPfmc73QgNL2FIFJwcjEQjM2sY91+YDP+GQGmxb8X+5chrt8
	3iHhrfxtQLnVzBgA3roY8QWr4YQWtLk+rH2Vq0wsMSldbMtNoVP7Wx7vSiudhXwoRgB9GcQliLI
	eWpm4RmrKJzSJnHLDUzGbQo7xwgEttvQFg+TQdCHejY1trZ5hhkP7gqU2xF0hk7H43Il8Z+oBb+
	j9NP+ZS0mbe6wIbk8R8bJtNqDXwYuarksEgvV+fP/SUTkZQchQXj5gwX3hq0IwvskroutSP+J7p
	rgL5OrKycIbXGnW1E1XDYqlFxVcQ37inQ8mJEVkBaxb5f7NmojriVUDgu+CrGZVYWdgZQ3JkaGm
	jFBMm/CBQjWkyliIT5jZWtoxg3v8YGRSTTjpisL/kuqtLAaMXuQoBkZgFnsLdEln8Rxgu3w5SEZ
	3ijVT2wAtUbEYba3FV3wLkmUiVdRElHykFgB05rABF7Udf24/SznDkPEs/5gy/5ALLcKEZ1EwS4
	nqoR8jyWll6B4emVpSt1MsNEBHbn5yAZArJ/m6VjXRTI8c4ntL69+vwt7wHcIbaMndpQmM98bCx
	9b12oNDgk1xSqamMuw9LVl1jbwGaZXrs8j++OqUSVWuM4WOOrhWBIzGRs63meZuF4sGn9vhuG0V
	7pXzESlfShJNb
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr27226621eec.0.1798437230536;
        Sun, 27 Dec 2026 21:53:50 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41476312eec.11.2026.12.27.21.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:53:50 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: don't pin $DATA attribute inodes in ntfs_writepages()
Date: Mon, 28 Dec 2026 11:23:43 +0530
Message-ID: <20261228055344.2084116-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ntfs_writepages() holds an extra inode reference while it submits bios,
so that the final iput() of an unlinked inode cannot wait for writeback
from inside that writeback.

A named stream inode is unhashed when the stream is removed. If that
happens while the flusher writes the stream back, the iput() in
ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
for the writeback that this worker is running:

  INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
  Workqueue: writeback wb_workfn (flush-7:0)
  Call Trace:
   inode_wait_for_writeback+0x219/0x320
   evict+0x2e1/0xa00
   iput+0x680/0xb20
   ntfs_writepages+0x2bf/0x350
   do_writepages+0x234/0x560
   __writeback_single_inode+0x128/0x1760
   writeback_sb_inodes+0x6ce/0x18d0
   wb_writeback+0x224/0x9c0
   wb_workfn+0x126/0xc80

The flusher never returns and later sync() calls block behind it. An
unprivileged user with write access to one file can trigger this with the
default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.

Don't take the extra reference for $DATA attribute inodes. If the remover
drops the last reference, evict() now waits in the remover's context and
the flusher finishes the writeback. Base inodes and index allocation
inodes keep the reference. A stream inode holds a reference on its base
inode, so the base inode cannot lose its last one during stream writeback.

Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
minute without the patch and ran three times for 120 seconds with it, and
once more with a 500 ms delay added after iomap_writepages(). A stress run
mixing stream removal with create, write and unlink of plain files was
clean. The hang also reproduces on v7.4.

Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v2: correct the Fixes tag (Hyunchul Lee).

 fs/ntfs/aops.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index 9705cf18215..b03d5f647e1 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -283,8 +283,13 @@ static int ntfs_writepages(struct address_space *mapping,
 	/*
 	 * Prevent eviction in writeback to avoid deadlock in
 	 * ntfs_drop_big_inode().
+	 *
+	 * Not for a $DATA attribute inode: it can be unhashed while under
+	 * writeback, and then our iput() would evict it and wait for the
+	 * writeback we are running.
 	 */
-	if ((ni->type == AT_DATA || ni->type == AT_INDEX_ALLOCATION) &&
+	if (((ni->type == AT_DATA && !NInoAttr(ni)) ||
+	     ni->type == AT_INDEX_ALLOCATION) &&
 	    igrab(inode))
 		need_iput = true;
 
-- 
2.53.0

