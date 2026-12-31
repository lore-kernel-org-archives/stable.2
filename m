Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749105;
	b=hGOskELZ5ym9E2+sxS3rvm5bUngtzp0SqSJQl9eUOx6F619Uhkjb/rDry3ZEA3UMGukj
	 VTZz6T+wMfuuFJaf3wyrkvcsfnT6Pindl2STgeXTrih4c+lyJWWzoZS/UgcXa49NIPc5d
	 SfsiaC5ibxJozIuRvz0CcvbNsL2hZD5RztCJ+zjSi1uMN+ddNVM3Bpi9f10ez/vW76cV2
	 5VrP/Qe+fdQN83jFXivAy2EcxkW4Y7/FQgPWvCkA9mBO3PVv/f0QdA36agocx1MN3qjm/
	 UfPLrs3NX15pvHKmSZ80SZeW2JKe6paSiZW78bvz8DbiGWIwb24TZgth5QjmzYdxRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BcoQyjSy1dDXGeSxBAYKL+EVPIMcW5jO/9Z6/rlYCI8=;
	b=q+zo3FDEwC1KAq1oveHmiwVrcWnjEpjOQ/jU1pSiw+W1lxCOeUlOHQu/RKkt1aGKqiiB
	 nKZBCXJBNbCUFbLtrYwuIyQfJ8II2jId3v+rREa+DZqGh0Nduw2n+Y1PzxiyOqN3EMxIE
	 Yv8RE6irgIavc48PRkoiFLPWjyWF48pwG7enBBtG3pK2RBqg4gTuSOQ1M7eheTM8Y10cx
	 FCfNOP/S6T/XyBKr5ODhXkg7RV2+zGsmcrtryPj4I7Iz5idLGva37/arVmMgfeXGkHym8
	 iBj8plmUZQ3N8FnAddA3Fnf6QcumEXxIb11R2+cI90DQ5SPuxFJr+/FvK/r8rU8beXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5mE4jIJ;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F22606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5mE4jIJ
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f717c964faso67132085ad.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749104; x=1799353904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BcoQyjSy1dDXGeSxBAYKL+EVPIMcW5jO/9Z6/rlYCI8=;
        b=p5mE4jIJ29cMwXRpKIZVBbN3cUEuSQLZ8bhJTTH/BlxADCPDUNN0iw7a+idEZX7pKA
         5ielIq8EbBxqnFaE47QZuCzuSJNBEe6OjcIn1AlL35p1F4mjNDIjViXOivETE6vtgjPv
         sJQn3cXR8d1IS3JSWXC4YApjWwVPEh4VTQOLEVOO26H3KFqRzxEpcOnu8qhIeLkFnrt2
         rDxkFtYzxl2Zsb51f5YOuVbig2v02yStb9fPzkMjUEdKP0svLg1i/8P1TFmYVxho9zUl
         AQ4vFcQpkyToj+53W4Z/zRDGK0eCjY+bH4rPTvEirU8VC9+tjEin6ocVTT9M5wd1pvKT
         +QTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749104; x=1799353904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BcoQyjSy1dDXGeSxBAYKL+EVPIMcW5jO/9Z6/rlYCI8=;
        b=vM4je8y/c3deleCletkhvGzPtKAT1p5swu/lqSlgUMQ9F3jhPbc7ZWh8qmJRJionjS
         NysAv46vYMqJBPP+1wdJFcbp7Gv4pM3uBgkeH5V5xDMHnQHIa+pOY9uNdPY2ZmIZiVW+
         yPRmLcheWXhcZj5ubGXNa7/0VKgWac5xoCVTWSVY0vZNaRH3ZWZ1lLGrZOa+IckbPNhP
         DaOYaDsV0X4PHfXjCwDbgPPUZzL/GD6ad2FEH+8NtfESZm87xKRzSB5KdLmu3OuSsBfh
         qxIxEGYpFtoW4fJxSj89qJX6pf6rXadk2kJI8sSZ0w6/YnBsCyg/Mx6W3aLPTuCdHJxk
         H7qA==
X-Forwarded-Encrypted: i=1; AL+hErHpSZ30vuuDJtUcvEYq40zVez2OxoAlhbqCpATtGZcZR7QP+UmQMJB9XiFjzWAVIl/zRQlB/KU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5fWW1edwabGOTBV8PDLYr6JmmQGEZItnKNLn0WrxcfR6Ns/Tp
	/633TUssjcRAj22wBAYMppJQtQpgQQBOfZGACjEpC2tQcYSXAMjU6jfn
X-Gm-Gg: AZFdTZeJ5ORmm/5899+MDOBo3zeU99XHgzqPSdFDIZIIJIE8oV0tj2ekak7kI4VaqcN
	UpJro+4NVvISawQ1DBsAEL3Nu8iy/3u2f2dGrfCnFrCbXDQhYtHaZvr1ueAqDrAabRddmGkRi8Z
	NyEVchIwMWWeB6nWJ15Dm6RPBIvHImiUh0lt4Us297tQN0OEZlKEYL9FCdgSIQU8ubYDD4rzZST
	HBTprB4+7/bGrKcabJ356SCkfmb10o+EDVrUOa0a1Wy722BoRH+JKnJ2jLJ805AakUeQ9Z/MfLZ
	mTgmXUp+QCQuxWZraOPxVX33GIr8TYgiI6zlqG7H6cRMk7y4bOofxeO4YAzt5yL2rKw1KKGFZnG
	hjRNQFsrA5K/f9GajenfmzBPgQk1+ccfeM7bxyILosAd8Kcs0fpEiXFBURL8/Cx4b4zOL/aOjPR
	A/Tp2Gdjco0Ji7FaqTK9twL8KQxl9do3X/adIsATHKdEuiXmSN3EUMJRSsU2RYaIPrWqVx+sguy
	RvjA1yX8xS16nl5nd4QYH48xzVmE5SP5SysOrPvBr2WMLlIiNZXmFLXAqefgBtzp7qnMOcLHrDC
	ewKNnrW0OnNyHnTBwLmt3bPEucfK3mdDO4EYva4cWs6JZDI8VifDLhnd
X-Received: by 2002:a17:902:ef4e:b0:2f5:9f70:4f1 with SMTP id d9443c01a7336-2f7722f96f7mr234882505ad.18.1798749104226;
        Thu, 31 Dec 2026 12:31:44 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm257592095ad.67.2026.12.31.12.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:43 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] dm integrity: drain bitmap work before teardown
Date: Fri,  1 Jan 2027 04:31:39 +0800
Message-ID: <20261231203139.3228789-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In mode B, bitmap_block_work() runs on writer_wq and queues
bitmap_flush_work on commit_wq.  dm_integrity_postsuspend() cancels
bitmap_flush_work and drains commit_wq without draining writer_wq, and
dm_integrity_dtr() destroys commit_wq before writer_wq.  A pending
bitmap_block_work() can therefore queue delayed work on a freed
commit_wq and later run on freed memory.

Drain writer/offload/wait workqueues before cancelling bitmap_flush_work
in postsuspend, and tear down writer_wq first in dtr before cancelling
the delayed work and destroying the remaining workqueues.

Fixes: 468dfca38b1a ("dm integrity: add a bitmap mode")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/md/dm-integrity.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
index b83bdde..f1d5d38 100644
--- a/drivers/md/dm-integrity.c
+++ b/drivers/md/dm-integrity.c
@@ -3827,8 +3827,12 @@ static void dm_integrity_postsuspend(struct dm_target *ti)
 	if (ic->recalc_wq)
 		drain_workqueue(ic->recalc_wq);
 
-	if (ic->mode == 'B')
+	if (ic->mode == 'B') {
+		drain_workqueue(ic->writer_wq);
+		drain_workqueue(ic->offload_wq);
+		drain_workqueue(ic->wait_wq);
 		cancel_delayed_work_sync(&ic->bitmap_flush_work);
+	}
 
 	queue_work(ic->commit_wq, &ic->commit_work);
 	drain_workqueue(ic->commit_wq);
@@ -5553,18 +5557,18 @@ static void dm_integrity_dtr(struct dm_target *ti)
 	BUG_ON(!RB_EMPTY_ROOT(&ic->in_progress));
 	BUG_ON(!list_empty(&ic->wait_list));
 
+	if (ic->writer_wq)
+		destroy_workqueue(ic->writer_wq);
 	if (ic->mode == 'B' && ic->bitmap_flush_work.work.func)
 		cancel_delayed_work_sync(&ic->bitmap_flush_work);
-	if (ic->metadata_wq)
-		destroy_workqueue(ic->metadata_wq);
-	if (ic->wait_wq)
-		destroy_workqueue(ic->wait_wq);
 	if (ic->offload_wq)
 		destroy_workqueue(ic->offload_wq);
+	if (ic->wait_wq)
+		destroy_workqueue(ic->wait_wq);
+	if (ic->metadata_wq)
+		destroy_workqueue(ic->metadata_wq);
 	if (ic->commit_wq)
 		destroy_workqueue(ic->commit_wq);
-	if (ic->writer_wq)
-		destroy_workqueue(ic->writer_wq);
 	if (ic->recalc_wq)
 		destroy_workqueue(ic->recalc_wq);
 	kvfree(ic->bbs);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

