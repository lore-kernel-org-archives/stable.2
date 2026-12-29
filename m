Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565688;
	b=uQkIRWgabRGk1UvLJm6GOVD+I/82k8FvgtoDKElVJfmwiBxrR3AOEP/+5e8PpgxByr3C
	 xmbEDiO3GtVGz3Kc6nhg2BowJ558HEg7GcGVzikT5DhOLJaUiNRwqa2pwX255ldn/Jbno
	 EupNYpKwWufs2g5/ZmUAkKU0RKxhIID3zlWs7YKmnM4WDGqYrwY2NulzfRPkbEAoIDhYF
	 QSD+HtFezoj560VtPvPeGP/vG1ZT7VmshSaMrlcXtY/L38ip1SiWU5/ocBKtDw9ZA+DR9
	 xNRqOuBaI/csr6/OblkARQq1yD/mmbHY02ti2u1weP5MYWmxUtUldmL++NnJgpO16hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
	b=NWHhK+fi4J8HgOL89Vx37zcoU/aXiiSIsg1SGe3CyDmgki2p4TVcJ1gfOmCAG6JgEMRc
	 GFgi2Bjt31wxekohOa1AWU8p97Uh6W7UUTTnEi7Z8N+jr3jiN9VXFPrgVybV17ufxrCpN
	 ntucWSCtCZ7DV2W1/eh3YErkyXsPuTD1j7xgRKxupFtVZFsBwbK2LomGdIYE4BYY5gz7J
	 TZJmg3/BMDUlVl4FzGw/9kRiq8qLB3tvsnbWZEPA9ViB0+ILz8VlyZBSuJDUz1zSLKoFx
	 MhUF+oVfHr/IvHR+GcQuSwn0z0oeHWw0RfpV4ak5dlra4nrBXfIKziblZDFNt9xa5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxmivCeF;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157AA606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 17:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 157AA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxmivCeF
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12106497eec.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798565687; x=1799170487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
        b=HxmivCeFxXDCocVNitLFnYTLvtKwWwCShRmLQJBMxYL6KQ+J43+3TadFTt717u4jzy
         mfMEPV7jzJDSjpwmkKC/QqeLwXOUc3mLd4b65mG61EOrjJVbbJ2YBwbmLUY0uf1HxdKG
         Voppk8uY5b+OoVWTJqHRKEDQwnqNrBasn2hxr1HMLxiEwcmQE+9TstBej71I0SY4B8fQ
         T5bYd5ERdfJJW61RGN7JzdHN9Q/Ois7bf60YdL9sb69S/iq3/TCcUy32UGDhUyEEEs+W
         Kg3j74XB8pWVaILFMUV7j1Yxa7cNcfxYUdIDr36r6GwANPDEgd2fVLiGBHt+o0t/1Gor
         +XjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565687; x=1799170487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
        b=GHsnOKj2Eje5G2fT1VMkio8zbAL72Jf1i/Abmynoq4dZS38x0h+1vZLPXVDItII/xB
         ze9noU19SrYKL5S1hNPSwGV280NcbriweBDGu8XtTS6WMFsaEfglDYvqZrFG4ID2HjmS
         Swlf3O7CugNxQRPPwcD7fo15rFqEnmv6QN/14qxyJp5e26/9L82tstQW7ZPEEINstf1J
         yk6HJWxiW4xUhDLGm/R0gctzrp+ylK15UEDjMPtuwy8JpQGI3XG4rZotTkhNm+/UDawL
         o+/3PJpw30M+FyJIHnRAkP3mrH3HaM6mqDLpH9pIPfnhjqKrbt+tvWyM6CVHbyqqkVVt
         rvMA==
X-Forwarded-Encrypted: i=1; AL+hErHm0NIxkT6Tjo3On2M4rjlpAba1Pl/FjGTYIG35vxrNIFCd7e1VWF2p6PP/J1Y9L4IYGBsVcjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxj5LR7kWejDs0ZSoMo9t5bVIH4oSMiVQkOyjPP0LnDxGZSjZV
	4HmIh6pe8lGAHznEtWkZ4jJURVSuXrpvxqwNwQfYKITxelR8LHV3LL5j
X-Gm-Gg: AZFdTZfHuTo+jfKdmt0mpBCpxu9mqVcdQv/tJEqQ+Ty8JtKwLxGbuNTk/78umpABo0W
	oPmy23cWW/thBmknG8oSk60o4ADEu278Y8koW8XtrPuIGMQ0MSUTAf4rKdtie0E24p9cwstLnK/
	wWnUJ9apB5jKg5nkqB1Id8dpdwAiKIc/aOO2pfYH5848sw9Ymncb5yPWmmlrZ2i/o/aOSZWMQO5
	rNy4/22iPbyibB5nyouSf9y3y+uqUzqbsusB7ajleB1g4IwF/MkbKGJCrwg+iIH224qPVn7Ln5U
	KxsJOIEjUnll+kKVDHhyrbc8y+JD0ZSlYZMJiCU3DQjeQ8DgSkXTqPrH380RVwTQZaq1xdPQZ1x
	w1mEZBYfQT+kzzFiessSKLXHcBYCEFy3NJpyRZ8qWYcgIU4X07pN9AFJxcRK7y2PEWsyQZIoGtA
	zBoY7VhxIW5fH6j1Os86BZg/k/+Xeeo8MLCgxsP/e51MbBTIf5hov+h2dAQOj7Wxl2x2eWg78Lz
	/SmAyu1rne09zU6cK3Ct7gdmzy7bzz1cwWYT8zlRJ52b02Y8fKnEGz5gtMEcv63NZKV7K2PDqKi
	wNwia1l8gKTYwpP0OokUszaCHt0dgg5Xr+GkVa3AHW37jV/8/KS85IvAye8MZlCtvUtAy/3Zw63
	B8n1MSCpxSUnyJXIBxPfx6oQ=
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id 5a478bee46e88-38b2787c0edmr32870383eec.6.1798565687106;
        Tue, 29 Dec 2026 09:34:47 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm54467541eec.27.2026.12.29.09.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:34:46 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@bacik.io>,
	Jens Axboe <axboe@kernel.dk>,
	Yu Kuai <yukuai@fygo.io>
Cc: cgroups@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+810e8f3d667f9bed@bugs.sh
Subject: [PATCH] block, bfq: unlink bfqq from old group position tree on move
Date: Tue, 29 Dec 2026 09:34:24 -0800
Message-ID: <20261229173423.997527-2-bestswngs@gmail.com>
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

bfq_bfqq_move() only unlinks bfqq->pos_node via bfq_pos_tree_add_move(),
which is skipped when bfqd->nonrot_with_queueing is true. Because
bfq_update_hw_tag() can flip nonrot_with_queueing from false to true at
runtime, a queue inserted into old_parent->rq_pos_tree before the flip
keeps a dangling bfqq->pos_root after bfqg_and_blkg_put(old_parent)
frees old_parent, and bfq_remove_request() later calls rb_erase() on it:

  BUG: KASAN: slab-use-after-free in rb_erase (lib/rbtree.c:443)
  Write of size 8 at addr ffff88800f87e5b0 by task kworker/0:1H/129
  Workqueue: kblockd blk_mq_run_work_fn
  Call Trace:
   rb_erase (lib/rbtree.c:443)
   bfq_remove_request (block/bfq-iosched.c:2433)
   bfq_dispatch_request (block/bfq-iosched.c:5310)
   __blk_mq_sched_dispatch_requests (block/blk-mq-sched.c:307)
   blk_mq_sched_dispatch_requests (block/blk-mq-sched.c:329)
   blk_mq_run_work_fn (block/blk-mq.c:2612)

  Allocated by task 132:
   ...
   bfq_pd_alloc (block/bfq-cgroup.c:517)
   blkg_alloc (block/blk-cgroup.c:372)
   blkg_create (block/blk-cgroup.c:419)

  Freed by task 0:
   ...
   kfree (mm/slub.c:7014)
   rcu_core (kernel/rcu/tree.c:2920)

Unlink bfqq->pos_node and clear bfqq->pos_root before dropping
old_parent's reference in bfq_bfqq_move().

Fixes: 8cacc5ab3eac ("block, bfq: do not merge queues on flash storage with queueing")
Cc: stable@vger.kernel.org
Reported-by: <co+810e8f3d667f9bed@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 block/bfq-cgroup.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/block/bfq-cgroup.c b/block/bfq-cgroup.c
index 6039c6394689..a2d3d3d0e522 100644
--- a/block/bfq-cgroup.c
+++ b/block/bfq-cgroup.c
@@ -685,6 +685,11 @@ void bfq_bfqq_move(struct bfq_data *bfqd, struct bfq_queue *bfqq,
 		bfq_deactivate_bfqq(bfqd, bfqq, false, false);
 	else if (entity->on_st_or_in_serv)
 		bfq_put_idle_entity(bfq_entity_service_tree(entity), entity);
+
+	if (bfqq->pos_root) {
+		rb_erase(&bfqq->pos_node, bfqq->pos_root);
+		bfqq->pos_root = NULL;
+	}
 	bfqg_and_blkg_put(old_parent);
 
 	bfq_reassign_last_bfqq(bfqq, NULL);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

