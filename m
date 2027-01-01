Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833919;
	b=tVOySTy7/hfk28LoDGvqZXxRn8p+wu1TFTPt6Gks2BAk+RpNV4huwSYUYAIr8jh3ij8w
	 Jkg0QgCLNpn5cU90zWpmWshK/eFQNcqI8jD1HOlU4T10PsXydvYFulpy+CdSyCbajI9F3
	 GGSxjtLw2tlfXMh3pEkBAF1q1rRv0HKonMl1KH1hMz/N/B3EGMR7F3J9iN3MJoI78oeex
	 sBTXFZ60biP8X1qSpt7MJuBiSph2sEX0/AIj9Nc027WGbYeF6GSERCo1g1M68hHwQ/YSe
	 4KaTLb5nX/nD6cPsATIPI+8ygbIlwBgChuApW0m9BvMcDsQcPyI/3DOig4EBmZjau/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2UQswnnV7IydouDLPlujjwo3eZK2Xb7Cl+ahyqYjkaU=;
	b=Gx/TJwpoUa8yozUWtWYMC+IJgPZEYZV+duZTqRtMEy1jhK8u32iYmU6/yxB47Mo+TXgu
	 fQ/yWkh8yMZuPr2GnnRDrcOSH7LTe9/wJu4uyAZqKEZjnU3jbbV/H57F90hHYOMFe3NwE
	 63BtjImizYCY0w0Is7j4yv+jI5kCpeACa+TIXS3Tq+ELfJ1mw/LoojKNjn8hiCiCOtHV1
	 PKo8UFh4z6EsubhM4GU1bIqUIjHsugurL89KF4qiV1g/69T4sIloxKko4Sa6n2ZqVPdV5
	 Nu1ldFPWyt7tD2Bt/ZET0rvUcMvf5tyOSgI2c+L9ws75q4vVyYy8S8INcaAjLF4G3ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OkZ25s3h;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B1C606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OkZ25s3h
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-70059e4dab6so4615017eaf.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833918; x=1799438718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UQswnnV7IydouDLPlujjwo3eZK2Xb7Cl+ahyqYjkaU=;
        b=OkZ25s3h+VFkLYCICS3P21QIENZW6RxKXk8IvvnEjwKmSJzD+Xoiwk/SnsqUPG7iWP
         JzmtTod4XsRlPnNwMU+lcxyjG8B8xy2hgK8p8DkpZGfFC0AgwZVGs9NG/0jL8oibjGSk
         q2KPfcJ1+I81/28pzt9Sz2fmtHDzNEQeAVF/HFHuurxNCi+Tae+OAJL38WQ39A0O653W
         9zWWorPq6/rIvI+PCyJ24B/OvBWNCGjFF2pIVHuUmfp/ME/fPWPOzu16k9NP86mrPxFR
         4CNmXxV5qKrvpbyXO8MzvlPJFPBadh1vh2to65ZUufXYcqE/IcK7luEtdACux9tz6df5
         ZJZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833918; x=1799438718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UQswnnV7IydouDLPlujjwo3eZK2Xb7Cl+ahyqYjkaU=;
        b=dEyUfAZet7X9sQEQa3sNbuf48ycYG8LwcVEmuNoyV6rdexdRV4MSG9klDeqqZTkVRN
         CiyGm6v4HE6UsSPteNOSfOf1Gq7RJFfYJbA+neMIDS20ITt+at8Dh1BqStrjAyJBUJv+
         eSBeSMOklRYJ4j8NIi7RrVGtkDV/a1RBDltyg5EJ1/CF2XEz9UvtDZQXx1xP4Xw5gIjU
         rb+nNakipmTS/5GEParbUubwE1Xd15fZob67VVZPLdPa4DYyaANisduTy5ml2VxchTO5
         4wnNwq2L8r4quT9Hcd2R2FgU1duKqDUreHtpb6GGFV05Pggwtnh3zDVSXvQiAxknO1xi
         tCqQ==
X-Gm-Message-State: AB4q+uFtK+F8iJb5mcoF5PUO4RIix/czahnCf0XRLPbhSs+NbNUguyDz
	mGy/xEZc7r3GQXp562+KjaAdCivrD33mPdiSnFUSyngPAvcG/ul08GohHLOcKvZF4e9+onK6jPK
	JAxJYPRo=
X-Gm-Gg: AZFdTZeoiKcW+p46dn+ADirBeJQC9tLLUOo/ezN4wYfVtdn6dg7cuxaIIHLc8izRNIH
	Dlricym3lOLwaitPvhQZoH7oOJm2dwMAphs49xPGBknY4jFBVodiJldD71UZaltdpvStdhspkjl
	+13hd1XtPbYjcZe0Gb2mGKJib9/+forNoYkkO8Qg6OFX8e4Br/NTfjeWRZ5L2R0O0wswOHAt+Tg
	UovS8105zom6qlsOx68a7Gb7+3A6eyK276C4tvFJsXbzA2hGb7AEMnS9J0/gJQVKAsunAmEjt4T
	Sw80ErRA9JTU2pDfQIC/Njt2JViBAeJzgskt52WjnQlXaTuPCWP/NT8VCKtLzX6LGQoceRsLTDI
	HiZRTRKUMPwhxOgd2chYiXy2F7uD5le1IP8hwgy1tgvk0e7Sc2/yvUmrJBoy9kY3FyMxI1awOnt
	CA/iskpfWVe3qoS/4Xwy3AI5QyPbOPLPpXRuE2z8DqbGUlE7N6JYpuHvB/iUwaFC+xjzEpplDus
	uWq2BZJm6IPleyqpIla+XpgGGG8wvgnFT0VLJ4XpoMePlyVQAxvc6IfCFvNlcXcKCefsTAqQxL1
	1ApeIqNluY81Ea8oSmrTGQkNdr/HsMa6tGLvtfoFK69ZadDHn9YttapanF8M6awBJoAcrRjRIPB
	+gIUGvxwNMPTstBIcx4EGjpJlAFkfBeeTD+ibg77j8bhyAijcWHQaW0Fa3E0=
X-Received: by 2002:a05:6808:1a24:b0:59a:1f2f:4e8b with SMTP id 5614622812f47-59a1f2f536cmr4036054b6e.8.1798833918129;
        Fri, 01 Jan 2027 12:05:18 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:17 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 17/21] io_uring: keep the file of a polled request until ->fail() has run
Date: Fri,  1 Jan 2027 20:04:42 +0000
Message-ID: <20270101200446.2885154-18-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

Commit 5b2b39db53f1f7446dee2ad8d5d454d6d2ec5154 upstream.

syzbot reports a NULL pointer dereference in sock_from_file(), called
from io_accept_fail(). If a request fails in io-wq, then
io_wq_submit_work() puts the file and clears req->file before it queues
the task_work that fails the request. io_accept_fail() runs from that
task_work, and needs the file to find the waitqueue to wake.

Don't put the file in io-wq if the request has been polled, and have
io_req_task_cancel() put it after ->fail() has been called.

Reported-by: syzbot+55a5a97d1dfcca64c9d9@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b3423bc.00b9346b.be1cf.076b.GAE@google.com/
Fixes: e53149d85385 ("io_uring/net: pass on the wakeup when a polled accept fails")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index baf46db4247e..d60aa5b558dc 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1137,6 +1137,8 @@ static void io_req_task_cancel(struct io_tw_req tw_req, io_tw_token_t tw)
 
 	io_tw_lock(req->ctx, tw);
 	io_req_defer_failed(req, req->cqe.res);
+	/* io-wq may still hold a request ref, don't leave the file to the flush */
+	io_req_put_file(req, req->ctx->flags & IORING_SETUP_SQPOLL);
 }
 
 void io_req_task_submit(struct io_tw_req tw_req, io_tw_token_t tw)
@@ -1629,6 +1631,17 @@ void io_wq_free_work(struct io_wq_work *work)
 	io_free_req(container_of(work, struct io_kiocb, work));
 }
 
+/*
+ * Drop the file before the failure is posted, to keep the behavior consistent
+ * between io-wq and normaly submit.
+ */
+static void io_wq_fail_req(struct io_kiocb *req, int ret, bool sync)
+{
+	if (!(req->flags & REQ_F_POLLED))
+		io_req_put_file(req, sync);
+	io_req_task_queue_fail(req, ret);
+}
+
 void io_wq_submit_work(struct io_wq_work *work)
 {
 	struct io_kiocb *req = container_of(work, struct io_kiocb, work);
@@ -1646,8 +1659,7 @@ void io_wq_submit_work(struct io_wq_work *work)
 	/* either cancelled or io-wq is dying, so don't touch tctx->iowq */
 	if (atomic_read(&work->flags) & IO_WQ_WORK_CANCEL) {
 fail:
-		io_req_put_file(req, false);
-		io_req_task_queue_fail(req, err);
+		io_wq_fail_req(req, err, false);
 		return;
 	}
 	if (!io_assign_file(req, def, issue_flags)) {
@@ -1722,10 +1734,8 @@ void io_wq_submit_work(struct io_wq_work *work)
 	} while (1);
 
 	/* avoid locking problems by failing it from a clean context */
-	if (ret) {
-		io_req_put_file(req, true);
-		io_req_task_queue_fail(req, ret);
-	}
+	if (ret)
+		io_wq_fail_req(req, ret, true);
 }
 
 inline struct file *io_file_get_fixed(struct io_kiocb *req, int fd,
-- 
2.55.0

