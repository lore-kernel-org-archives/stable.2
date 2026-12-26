Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254904;
	b=cwZEU+v4cQBioBkXeRWfMDrlBbBvFLOeSSiX6N96GFMAzqrSyV8vShnJZmJ9+fsOJonS
	 8hkLrTM4enX9cb+xfoY+hMaDzNsiUqbnc9pmBf9C/rljEPD7Ro+7RQvww6VlWSz0EXuYS
	 28meGbB8GOT/1ZZO/cEGAMtvwpSts1cBKKYPc8TDjtoPY9Tgae/TmhD0SlVO5dWZCimKk
	 cjkQx/Oh+OV6brQxiwNq6Kv4xhddtNwNJi3Zm0tLtbMpeOdyWrvDiKUZxXxkKjyhZpyqU
	 MOPgpOUFucNS+M6T3kGhlFvDE9IoGfI+XzEgWH10pz9VSVRc4zr5/CqK3zOUMWYNsaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zbTN6fYX1tJ4f3Lp3TO1b+2HpMjjG250dgtckqMXkN0=;
	b=L8v4pVJGFoeKVuf1isxyTx1dtBAUY0B0g0U126bIG79KAeh/PX0wOTi5pOe5fGMZ9Kbs
	 RU3bT5wMZw4hmLGljcZhFUIrapT/6wliSdZacUDFUNjV9fkVvw6zu+jG1xQtGIkPreq/c
	 xj7uduWgj4pBDOTP0mqDGJpUUYarKN1jr2BwRV0KIyNBhtnDU6ofK19DGjF+JQ7yhTpwH
	 4XHWNy+upn9QF4jm+lmq1D/E9uXwgIGfAhE1wgm7S/x/OTB8S7/rdnsvxEmxbd0wLjZCn
	 EOHvNgcvyBm3bs1AQn1qL9UEpq2croyPWQXwkhAPE44KsRJAn2exw8W6kKCUj1kzESw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=r8szEJYk;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08E4606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08E4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=r8szEJYk
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-7206decfbc3so2054246eaf.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254903; x=1798859703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zbTN6fYX1tJ4f3Lp3TO1b+2HpMjjG250dgtckqMXkN0=;
        b=r8szEJYkMpMqKYRNHWybvLbj/7KXvv5hTxFqGwZNJUwaS3s46Qa2CwWEKSdIQ1sJ2j
         FTlYNnGcPXevBH7q6/i14u464Zf6D3+GgW4Mgx5QTzOL5WUsbJfuql/CzvhNmN7KnaIR
         IVR2M2VA/wKIx7S4/+3UgkvGKV2so8ajMpYDguOL8RGQHW5NkqqUx1Fjnt5dmF7+EagY
         PTgw4R7Q2RnHEukmXau+UezwWNzJJJTalLf+DU1zouDH1CaR9ltGHOYRCZ1rFDO+vdq4
         72khHoEzEROSdKp6F1QGunMDfnal39MR2xZuZm/dLGsKFuElEPLYB0gGTpljERRbErnR
         +k3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254903; x=1798859703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zbTN6fYX1tJ4f3Lp3TO1b+2HpMjjG250dgtckqMXkN0=;
        b=bB3Z8yO+BhgtSjWDgRRvyCjF2oYVK7fNdcaAklMvE89kvwGDPL8r4FFsz3sNKcgBRb
         JKyKoNWLPoww8jHU8UJLFq+5KCSzOPO7YT+K3QSpR+ijXL10e87CRtrNDz8ia/xlIG4r
         28PNxkvMCpT03hfDGeRnUtit5oCgl4ma0qXOhpX/+LT/BoBtv2OoLuS86hj4JWVkrz2x
         NxWzasv61cPavKhbNtMOJM52FLHLR+wPaaM6Nl3UhAlNI4Pe45f/TN+UUDIU2Bbx7cff
         jqz7vT8lhbHhaVZri32DPvsT4TgDs7kPno8CVhzd+J6wP5ay5NHUTmwXJOxwfr77skHu
         K1Hg==
X-Gm-Message-State: AB4q+uGk5/PwZ3RD5huPFa+Ziq5uc9AGa782nsBwRQeOUvInyIgnflk0
	eSklq/+SxDjf3cOQNsdGZUkmEeHR+UT64xhPzDu4bAFFhG3o0c0P//7SbbNxHV9sV2937bbE+IM
	mjt6ZUXY=
X-Gm-Gg: AZFdTZf0dmp9aUShBQLTo6Tn2YJowkbJEO3N/0/3vSMOqlqAJdKYOW9vJ1JMiO2B7oy
	6y+vqpr5+CRNDygg/fFXp0ScNUb/n5KVzbsh/vHmA79GNESTX9MBDxNEdjGaqkWXaC/Q+zUJV/x
	hXZ7IWqpt09/dX0M/58Ff7kZP68JryKNjOlN1OBJoRZ0kF/ISxtZxrza6owvZkJANSKUFlOoBHQ
	GZ+UbFBJ/+U7T++i51XelkmPSE+3GsmJygfB/zM6b5/DtgvzhCvrTK9hpnN+pIM+ltzUygkVT2o
	MkdUqt0AuUF1tOXJoiECiq2E7qyI3txJ0LDsKYJwhL39cW6ov7lJ9fNGtgH2GJVgSvir1R4dAAB
	nuYsKeMOBfWyjeXpxW7v7GzwTOHqzb4SzZ4L6JVXAlnDed5qU6MTTr3TZI8j837ONCo5bGZlAib
	g6MN/Jq8HPSpoqyvOKA1W1ABH8RvHhD8VqEA8SOW9cokQyLjBMnBJL2wNm/gSJhZrmz4E7s+h+W
	MpW3ayOY/5Df48tbXrmEnUKTRJDKZ6Ak71Ib2xGY3Qo6KUEJ6HwG51PYcM3IGDZkJRcRhHN3Odv
	KHPwOCWzn3Bz2NdgWAOC2KSXhTS4CKE+E3ANORcn/hF2povsL2VOQpl/167c+/2kK04QiGkHvLU
	HZHH0ptRYRXlpg2J8GcagLqP/7soiCcadSszu75W6Pc3oMEOwzNAbhaHzvQ==
X-Received: by 2002:a4a:eb98:0:b0:71a:fdba:b5a with SMTP id 006d021491bc7-73ac4b8e927mr7167562eaf.43.1798254902739;
        Fri, 25 Dec 2026 19:15:02 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:02 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 14/21] io_uring/waitid: hash requests that wait for a specific pid
Date: Sat, 26 Dec 2026 03:14:26 +0000
Message-ID: <20261226031434.3144574-15-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

Commit d245d78696c9d01c7c5931510788eae9c486f367 upstream.

Each waitid request has its own entry on the ->wait_chldexit waitqueue
of the task, and a child changing state runs the callback of every one
of them. With a request pending for each of N children, that's N
callbacks per exiting child, run with the waitqueue lock held and
interrupts disabled.

Have requests that wait for a specific pid share a single waitqueue
entry, and hash them on the pid they wait for. A child changing state
then only looks at the requests waiting for it. A hashed request is
linked into its bucket with the waitqueue entry it already has, hence
the request doesn't grow.

With 16,000 long running children and a request by pid for each, a job
server churning short lived jobs goes from 1,900 to 27,000 jobs/sec.
With 32 such servers in one process it goes from not making progress
to 64,000 jobs/sec.

Fixes: f31ecf671ddc ("io_uring: add IORING_OP_WAITID support")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 include/linux/io_uring_types.h |   1 +
 io_uring/io_uring.c            |   1 +
 io_uring/waitid.c              | 219 ++++++++++++++++++++++++++++++---
 3 files changed, 205 insertions(+), 16 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 61d4a9e3549e..06c5b27d1594 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -472,6 +472,7 @@ struct io_ring_ctx {
 	struct list_head	cq_overflow_list;
 
 	struct hlist_head	waitid_list;
+	struct list_head	waitid_pids;
 
 #ifdef CONFIG_FUTEX
 	struct hlist_head	futex_list;
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index c46fe01cdadc..f5e5bc4409a2 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -286,6 +286,7 @@ static __cold struct io_ring_ctx *io_ring_ctx_alloc(struct io_uring_params *p)
 	mutex_init(&ctx->tctx_lock);
 	ctx->submit_state.free_list.next = NULL;
 	INIT_HLIST_HEAD(&ctx->waitid_list);
+	INIT_LIST_HEAD(&ctx->waitid_pids);
 	xa_init_flags(&ctx->zcrx_ctxs, XA_FLAGS_ALLOC);
 #ifdef CONFIG_FUTEX
 	INIT_HLIST_HEAD(&ctx->futex_list);
diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index de130a586141..91d569b8eae4 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -7,6 +7,7 @@
 #include <linux/fs.h>
 #include <linux/file.h>
 #include <linux/compat.h>
+#include <linux/hash.h>
 #include <linux/io_uring.h>
 
 #include <uapi/linux/io_uring.h>
@@ -31,16 +32,196 @@ struct io_waitid {
 	struct wait_queue_head *head;
 	struct siginfo __user *infop;
 	struct waitid_info info;
+	bool hashed;
 };
 
+/*
+ * Requests that wait for a specific pid share a single entry on the
+ * ->wait_chldexit waitqueue and are hashed on that pid, so that a child
+ * changing state only looks at the requests waiting for it, rather than
+ * run a callback for every pending request. A hashed request is linked into
+ * its bucket with its own waitqueue entry, which is otherwise unused. There's
+ * one of these per waitqueue that the requests of a ring wait on.
+ *
+ * ->list and ->nr are protected by ->uring_lock, the hash table by the
+ * waitqueue lock.
+ */
+struct io_waitid_pids {
+	struct list_head	list;
+	struct wait_queue_entry	wqe;
+	struct wait_queue_head	*head;
+	struct list_head	*hash;
+	unsigned int		hash_bits;
+	unsigned int		nr;
+};
+
+#define IO_WAITID_HASH_MIN_BITS	6
+#define IO_WAITID_HASH_MAX_BITS	16
+
+static void io_waitid_wake(struct io_kiocb *req);
+
+static struct list_head *io_waitid_pids_bucket(struct io_waitid_pids *wp,
+						struct pid *pid)
+{
+	return &wp->hash[hash_ptr(pid, wp->hash_bits)];
+}
+
+/* all tasks that may issue or complete a request share this */
+static struct wait_queue_head *io_waitid_head(struct io_kiocb *req)
+{
+	return &req->tctx->task->signal->wait_chldexit;
+}
+
+static int io_waitid_pids_wake(struct wait_queue_entry *wait,
+			       unsigned int mode, int sync, void *key)
+{
+	struct io_waitid_pids *wp = container_of(wait, struct io_waitid_pids, wqe);
+	struct task_struct *p = key;
+	struct pid *pid = task_pid(p);
+	struct wait_queue_entry *wqe, *tmp;
+
+	list_for_each_entry_safe(wqe, tmp, io_waitid_pids_bucket(wp, pid), entry) {
+		struct wait_opts *wo = container_of(wqe, struct wait_opts, child_wait);
+		struct io_waitid_async *iwa = container_of(wo, struct io_waitid_async, wo);
+
+		if (wo->wo_pid != pid)
+			continue;
+		if (!pid_child_should_wake(wo, p))
+			continue;
+		list_del_init(&wqe->entry);
+		io_waitid_wake(iwa->req);
+	}
+	return 0;
+}
+
+static struct list_head *io_waitid_pids_alloc_hash(unsigned int bits)
+{
+	struct list_head *hash;
+	unsigned int i;
+
+	hash = kvmalloc_array(1U << bits, sizeof(*hash), GFP_KERNEL_ACCOUNT);
+	if (hash) {
+		for (i = 0; i < (1U << bits); i++)
+			INIT_LIST_HEAD(&hash[i]);
+	}
+	return hash;
+}
+
+/* double the table if there are more requests than buckets, best effort */
+static void io_waitid_pids_grow(struct io_waitid_pids *wp)
+{
+	unsigned int i, bits = wp->hash_bits + 1;
+	struct list_head *hash, *old;
+
+	if (wp->nr <= (1U << wp->hash_bits) || bits > IO_WAITID_HASH_MAX_BITS)
+		return;
+	hash = io_waitid_pids_alloc_hash(bits);
+	if (!hash)
+		return;
+
+	spin_lock_irq(&wp->head->lock);
+	for (i = 0; i < (1U << wp->hash_bits); i++) {
+		struct wait_queue_entry *wqe, *tmp;
+
+		list_for_each_entry_safe(wqe, tmp, &wp->hash[i], entry) {
+			struct wait_opts *wo;
+
+			wo = container_of(wqe, struct wait_opts, child_wait);
+			list_move(&wqe->entry,
+				  &hash[hash_ptr(wo->wo_pid, bits)]);
+		}
+	}
+	old = wp->hash;
+	wp->hash = hash;
+	wp->hash_bits = bits;
+	spin_unlock_irq(&wp->head->lock);
+	kvfree(old);
+}
+
+static struct io_waitid_pids *io_waitid_pids_find(struct io_kiocb *req)
+{
+	struct wait_queue_head *head = io_waitid_head(req);
+	struct io_waitid_pids *wp;
+
+	lockdep_assert_held(&req->ctx->uring_lock);
+
+	list_for_each_entry(wp, &req->ctx->waitid_pids, list) {
+		if (wp->head == head)
+			return wp;
+	}
+	return NULL;
+}
+
+/* returns false on failure, the request then uses an entry of its own */
+static bool io_waitid_pids_get(struct io_kiocb *req)
+{
+	struct io_waitid_pids *wp;
+
+	wp = io_waitid_pids_find(req);
+	if (wp)
+		goto found;
+
+	wp = kzalloc_obj(*wp, GFP_KERNEL_ACCOUNT);
+	if (!wp)
+		return false;
+	wp->hash_bits = IO_WAITID_HASH_MIN_BITS;
+	wp->hash = io_waitid_pids_alloc_hash(wp->hash_bits);
+	if (!wp->hash) {
+		kfree(wp);
+		return false;
+	}
+	wp->head = io_waitid_head(req);
+	init_waitqueue_func_entry(&wp->wqe, io_waitid_pids_wake);
+	list_add(&wp->list, &req->ctx->waitid_pids);
+	add_wait_queue(wp->head, &wp->wqe);
+found:
+	wp->nr++;
+	io_waitid_pids_grow(wp);
+	return true;
+}
+
+static void io_waitid_pids_put(struct io_kiocb *req)
+{
+	struct io_waitid_pids *wp = io_waitid_pids_find(req);
+
+	if (WARN_ON_ONCE(!wp) || --wp->nr)
+		return;
+	remove_wait_queue(wp->head, &wp->wqe);
+	list_del(&wp->list);
+	kvfree(wp->hash);
+	kfree(wp);
+}
+
 static void io_waitid_free(struct io_kiocb *req)
 {
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 	struct io_waitid_async *iwa = req->async_data;
 
+	if (iw->hashed)
+		io_waitid_pids_put(req);
 	put_pid(iwa->wo.wo_pid);
 	io_req_async_data_free(req);
 }
 
+static void io_waitid_arm(struct io_kiocb *req)
+{
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+	struct io_waitid_async *iwa = req->async_data;
+	struct io_waitid_pids *wp;
+
+	iw->head = io_waitid_head(req);
+	if (!iw->hashed) {
+		add_wait_queue(iw->head, &iwa->wo.child_wait);
+		return;
+	}
+
+	wp = io_waitid_pids_find(req);
+	spin_lock_irq(&iw->head->lock);
+	list_add(&iwa->wo.child_wait.entry,
+		 io_waitid_pids_bucket(wp, iwa->wo.wo_pid));
+	spin_unlock_irq(&iw->head->lock);
+}
+
 static bool io_waitid_compat_copy_si(struct io_waitid *iw, int signo)
 {
 	struct compat_siginfo __user *infop;
@@ -230,8 +411,7 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 		/* Don't retry if cancel found it meanwhile */
 		ret = -ECANCELED;
 		if (!(atomic_read(&iw->refs) & IO_WAITID_CANCEL_FLAG)) {
-			iw->head = &current->signal->wait_chldexit;
-			add_wait_queue(iw->head, &iwa->wo.child_wait);
+			io_waitid_arm(req);
 			ret = __do_wait(&iwa->wo);
 			if (ret == -ERESTARTSYS) {
 				/* retry armed, drop our ref */
@@ -246,19 +426,10 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 	io_req_task_complete(tw_req, tw);
 }
 
-static int io_waitid_wait(struct wait_queue_entry *wait, unsigned mode,
-			  int sync, void *key)
+/* called with the waitqueue lock held and the request off the waitqueue */
+static void io_waitid_wake(struct io_kiocb *req)
 {
-	struct wait_opts *wo = container_of(wait, struct wait_opts, child_wait);
-	struct io_waitid_async *iwa = container_of(wo, struct io_waitid_async, wo);
-	struct io_kiocb *req = iwa->req;
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
-	struct task_struct *p = key;
-
-	if (!pid_child_should_wake(wo, p))
-		return 0;
-
-	list_del_init(&wait->entry);
 
 	/*
 	 * Cancel or issue is in progress. Leave ->head alone, so that whoever
@@ -266,13 +437,27 @@ static int io_waitid_wait(struct wait_queue_entry *wait, unsigned mode,
 	 * before it can complete and free it.
 	 */
 	if (atomic_fetch_inc(&iw->refs) & IO_WAITID_REF_MASK)
-		return 1;
+		return;
 
 	/* pairs with the smp_load_acquire() in io_waitid_remove_wq() */
 	smp_store_release(&iw->head, NULL);
 
 	req->io_task_work.func = io_waitid_cb;
 	__io_req_task_work_add(req, IOU_F_TWQ_IN_WAKE);
+}
+
+static int io_waitid_wait(struct wait_queue_entry *wait, unsigned mode,
+			  int sync, void *key)
+{
+	struct wait_opts *wo = container_of(wait, struct wait_opts, child_wait);
+	struct io_waitid_async *iwa = container_of(wo, struct io_waitid_async, wo);
+	struct task_struct *p = key;
+
+	if (!pid_child_should_wake(wo, p))
+		return 0;
+
+	list_del_init(&wait->entry);
+	io_waitid_wake(iwa->req);
 	return 1;
 }
 
@@ -288,6 +473,7 @@ int io_waitid_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	if (unlikely(!iwa))
 		return -ENOMEM;
 	iwa->req = req;
+	iw->hashed = false;
 
 	iw->which = READ_ONCE(sqe->len);
 	iw->upid = READ_ONCE(sqe->fd);
@@ -329,12 +515,13 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 	 * iw->head is valid under the ring lock, and as long as the request
 	 * is on the waitid_list where cancelations may find it.
 	 */
-	iw->head = &current->signal->wait_chldexit;
 	hlist_add_head(&req->hash_node, &ctx->waitid_list);
 
 	init_waitqueue_func_entry(&iwa->wo.child_wait, io_waitid_wait);
 	iwa->wo.child_wait.private = req->tctx->task;
-	add_wait_queue(iw->head, &iwa->wo.child_wait);
+	if (iwa->wo.wo_type == PIDTYPE_PID && iwa->wo.wo_pid)
+		iw->hashed = io_waitid_pids_get(req);
+	io_waitid_arm(req);
 
 	ret = __do_wait(&iwa->wo);
 	if (ret == -ERESTARTSYS) {
-- 
2.55.0

