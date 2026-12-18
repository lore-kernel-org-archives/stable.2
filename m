Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607000;
	b=fpvP2J8215YxVoAw6GDYgAiaUeD4HQzgvn5lLHRvasS3tRMC7lrHWZy5UmM2XZzXKX7p
	 nu9JxQL0zviaNLiQt+bsVThOut75OJeli8Dkpq152+/iyJFtbPWNSq5xLoNF37bLfl0xu
	 A585xanjSuORsR1/Sb4veuDgfdcvPmgXCY34zYrIzEsNP7U6yxEG/gQW0RRbiI4Qt4u0O
	 JpM1y29l/L/1DrZwo1L+CrzgOv1mdn+5pUoT9M9D1YO1/YGx0ormVPR83+8odev/WOXai
	 cgqZne4p2lXasvOmZ8iwn8ITIkp/KaMVGDS+gT7PYlHoRWV4mNnByol4afeu86cQCYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e5Kcu5OEpPGKWZA7WOo4W8Ot4x21ZTWCaDBXlUvXkho=;
	b=dMgttaR9OugeW5PCWnep5hisC6E32b9DTKNjfrlA5y2ZjpaxwBQ/qnjHNqqxJucTNSAs
	 MuZw54SMruiYdnxU+4vjx9K2SvlcRUKHlaoNQE/xf2iMu262V0+S30OED6hhGMDpKioN0
	 BSGwgtd4qPXtpWGkwwxsdWPnFyv0MTs+05nUtV/dp2ny3jC1wG+H6dus7uAvZPF0T3gvW
	 7aQnEbFAXYATT52i3JIusV93QIUHRCNmDhd1BdVek0z6zgNMTABWIZV6SnmJjSCPVofYR
	 mwyUmm4jP/ogjLwVVqCT78mLqw8e/LzFEVFQVRY0edxkh9avfBM9p0tKWZ0kRsGQ+XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfC8Smgk;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3239606A69F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3239606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfC8Smgk
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-865d82bfaecso1285805a34.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606994; x=1798211794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e5Kcu5OEpPGKWZA7WOo4W8Ot4x21ZTWCaDBXlUvXkho=;
        b=CfC8SmgkDRIocyN85cOAoayMDgFpGl4bO5x5kRlVGIm6DNTBlEJgltW710+F3xqlT3
         CGfvsYbid4zQ8d0rYK6bxrIHzZH6/4kxm7unyCYRZ0K9FO0wjMO04536tK2hXCt/UPpN
         mea4206sjugCBkY/G2iF5Gmn034Dyu7ZjPS6M9vXq3wssAHWM5okWH+Ymb4kRg4Fb4CD
         1FPK3BoPozR0XdSb2xT7ihINlBxH3x9+YCB+Zv9I1woq4a/1ug3qy9hwz5RMMgG2stne
         kIHffMZU/PUPmieA7vqtxVUajijamL6ten2rzDq9LlwybxyFE7ARQWNXsV+UwXOHKlkK
         teaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606994; x=1798211794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e5Kcu5OEpPGKWZA7WOo4W8Ot4x21ZTWCaDBXlUvXkho=;
        b=AkNveP/IneMCRDoa6ViGKSo0KCznHuADIfjeM7BeN0NFvQGOn5XUId+G/r/DGCUESI
         MmU+lMPwNCvC55HWZEFWTE3Sk+jfaJ65VWNv1kS3BtMmVcVQyx7BN7eJMw7URGnDbIP5
         RJXbZQNzCg9btdhBTFHgUjOdWAGrNZJ4WDGcig+ebsdjnoFSJf4GhiC9yxdSvRU3TwFb
         ZIijZXsdM0gwFh+8wZxTR54gho/++YiQ9scWG1MVx87UFyzH8kPbi+ZI0zhSNF9agJlb
         7YMe1fXI6jniEtT+ucAB3VrbDHDCa3/w81eu3MmnC0oinu0MXhH66qUg1cN/55ngNKmi
         Y8Mw==
X-Forwarded-Encrypted: i=1; AL+hErHpEm2sqn6Py77RiaEkAVZFQaGbXG+dLt6qu/hnoiALtfPaB+578fOF3x+4xyMbKbGIbbd4Ii4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi77NfkXkcJK/BhHSp8Pj0HxheMhPtIBpyaBcf8gsVO+jOzvcC
	Z1FGJU/4UpXla5N/CjMCAFfy2/w9gpbni/nKLdhviHNhTN0A1Jeqk9u0
X-Gm-Gg: AZFdTZfhsDkxgff2cyeZ2vj/6qaNR015Lkh2idz1aya36n9HNNeaPUMDRliS4lbLAF4
	hY3+uqp3yhi+50RX/Ouc6x8EP9QS9HCAKay9BcDCWC7CwxxoS20sGf/RJBVOMVHCtcXqzG46P+v
	Ww/L37F5h2Q0/8uQBLkxEuz/SHcBYoM1ahLqhdWB0bkMVSzokSilJYKvHRT1hWCtcYUMNvZAJrs
	UZogaVtK2inRMKhEJmHxj7bG/4qRZkKaDaMz/jwTMEpEUQN55pP2DT5arHO4ifhIRlfo55gUXx7
	TQbzbYkfd+UD/Q0sSS73gti/FHL4PBln039Cg+UNbvHyE2dozLrf5GTFaI9VE/JnOKXRMXE+Bcj
	a3BXUl9u7nQ5cHZ2z6Za46LSPgGU8i2qIhh/OSEr41xSIhO9Of+u1Pe1bg05cY9qeouM9c7okdX
	kdox98m8zcsSjOwCTG2vQNFAEiNUlGgrA11ttETx1TI9vnBxmCb8IJQNRcWAXa2YDUE32fXOnq2
	d7U9b5n4vylPqg6WfQafUmbn2D2jIb5Tkc5iVpypGH9kN3v6FTaDCHWlIMv1sxSwhJH4o5b4fJC
	426SNPVA7KJ4TmHe8Bp89IyaRRsHBIJeIa9ehJaKaT70+FZV9bv0mxxns2b9dMXoRqaYAAq1vgj
	CDDtgbKt4BppGFlfEkJmWtDGyxAmjwosaA7yd4MkVdR7yPl7SOJTQvvGLJj/nWrzOaj7cKOMbMk
	NU9l4GyulqFPHJIgUM/RiCUzGOeEv9eWv02xwYJYs=
X-Received: by 2002:a05:6830:43ac:b0:81e:b506:592d with SMTP id 46e09a7af769-866304c52f9mr4610377a34.27.1797606993703;
        Fri, 18 Dec 2026 07:16:33 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:33 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 4/7] ublk: let the cancel helpers take a drained flag
Date: Fri, 18 Dec 2026 16:24:35 +0100
Message-ID: <228b8c0cf43c2a36607914b0db547c1676ba2bf1.1797605771.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797605771.git.tom.leiming@gmail.com>
References: <cover.1797605771.git.tom.leiming@gmail.com>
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

ublk_cancel_cmd() doesn't cancel a command whose request is in flight,
because task work may be queued for it. The command is then left to a
later cancel, or to the task work.

A caller which has drained the device, i.e. no request was in flight
when ->canceling got set, knows that no such task work exists. But it
can still meet a request in flight: ublk_prep_req() starts a request
before ->canceling is checked, and __ublk_abort_rq() requeues it. The
command of that request would be skipped, and it stays pending for
ever if the caller cancels only once.

Add a 'drained' parameter to ublk_cancel_cmd(), ublk_cancel_queue() and
ublk_cancel_dev(), which skips the in-flight check. All callers pass
false, so there is no functional change. QUIESCE_DEV will pass true in
the following patch.

Fixes: b465ae7b2524 ("ublk: add feature UBLK_F_QUIESCE")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 6a39464c275b..efb226707b7b 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2869,7 +2869,7 @@ static void ublk_complete_cancelled_cmd(struct ublk_queue *ubq,
 }
 
 static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
-		unsigned int issue_flags)
+		unsigned int issue_flags, bool drained)
 {
 	struct ublk_io *io = &ubq->ios[tag];
 	struct ublk_device *ub = ubq->dev;
@@ -2890,9 +2890,14 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
 	 *
 	 * A completed request isn't in the way: ublk has ended it, and it
 	 * may wait for a post-flush while this command is fetched again.
+	 *
+	 * @drained: no request was in flight when ->canceling got set, so no
+	 * such task work exists, and a request seen in flight here is heading
+	 * to __ublk_abort_rq(). Don't skip its command.
 	 */
 	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
-	if (req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT && req->tag == tag)
+	if (!drained && req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT &&
+	    req->tag == tag)
 		return;
 
 	ublk_complete_cancelled_cmd(ubq, io, issue_flags);
@@ -2998,7 +3003,7 @@ static void ublk_uring_cmd_cancel_fn(struct io_uring_cmd *cmd,
 	/* NULL if a cancel from the control path took it meanwhile */
 	cur = READ_ONCE(io->cmd);
 	WARN_ON_ONCE(cur && cur != cmd);
-	ublk_cancel_cmd(ubq, pdu->tag, issue_flags);
+	ublk_cancel_cmd(ubq, pdu->tag, issue_flags, false);
 }
 
 static inline bool ublk_queue_ready(const struct ublk_queue *ubq)
@@ -3011,7 +3016,7 @@ static inline bool ublk_dev_ready(const struct ublk_device *ub)
 	return ub->nr_queue_ready == ub->dev_info.nr_hw_queues;
 }
 
-static void ublk_cancel_queue(struct ublk_queue *ubq)
+static void ublk_cancel_queue(struct ublk_queue *ubq, bool drained)
 {
 	u16 i;
 
@@ -3021,16 +3026,16 @@ static void ublk_cancel_queue(struct ublk_queue *ubq)
 	}
 
 	for (i = 0; i < ubq->q_depth; i++)
-		ublk_cancel_cmd(ubq, i, IO_URING_F_UNLOCKED);
+		ublk_cancel_cmd(ubq, i, IO_URING_F_UNLOCKED, drained);
 }
 
 /* Cancel all pending commands, must be called after del_gendisk() returns */
-static void ublk_cancel_dev(struct ublk_device *ub)
+static void ublk_cancel_dev(struct ublk_device *ub, bool drained)
 {
 	u16 i;
 
 	for (i = 0; i < ub->dev_info.nr_hw_queues; i++)
-		ublk_cancel_queue(ublk_get_queue(ub, i));
+		ublk_cancel_queue(ublk_get_queue(ub, i), drained);
 }
 
 static bool ublk_check_inflight_rq(struct request *rq, void *data)
@@ -3155,7 +3160,7 @@ static void ublk_stop_dev(struct ublk_device *ub)
 	/* no server: nothing to cancel */
 	if (!file)
 		return;
-	ublk_cancel_dev(ub);
+	ublk_cancel_dev(ub, false);
 	__fput_sync(file);
 }
 
@@ -5543,7 +5548,7 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	 * No ublk char device means no server, and nothing to cancel.
 	 */
 	if (file) {
-		ublk_cancel_dev(ub);
+		ublk_cancel_dev(ub, false);
 		fput(file);
 	}
 	return ret;
-- 
2.56.1

