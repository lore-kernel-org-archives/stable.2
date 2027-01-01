Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833761;
	b=FtO/q9QGyrzDQ3EZfm/uLzYO3E4J5lGXz/mguavVZYaR21RqtlX+xlQFus14sBnynih2
	 4Isves+nhnCO5OdJPMzBhw/TJQlKH3tFjbWb8CMCB/Q9K3EjUONeRY/s9s+2POjQf4L/s
	 KRfmW8IGt87jqggeQHbo4xdXw8FolGtblW0zCIVGfWGAtnHOqEkvndxgJqgLTaLdJW1rb
	 s4Z0F617U1GgH6l6pzA01GBpiTx6xQrhjrKSxUJUmB4x9v1SDgHczsYSiCCXTecKipFYe
	 shHJOkl98jNVf/UZgIDxrhOB2C8/vJBOoCwrkGX84zXlg8pcRlQKjKKzocnub0Qx90A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3ubMIkFZEX8zSeV0IyEFz6WlK8pDeGWGaN/JmqcXvTE=;
	b=MR2vNS4DP2v9PzB3ZlIK7NIkVdchVFs8rtz5caeaD9elwIb6RCqdXYkcYD9zliWYrZ3p
	 9ejclVCnrPTOB7BSx6hXUEbnCzy3AyncI4fB5xPSwxHd+SbXOCyJHmcdB+bOLHZOhEVvA
	 5nZLjNnybJntNEqAgcDVbF3Rists413umEOkrJCd0jpS1LH1qjrBfRZEPf2rltEITjU8I
	 lkVU8ID4veqVI2wL8mzrkDH2Na7uPjBKcSl4q6yPm2dNEvRG8kOBOn4U88eSqVBp3/y6p
	 LdL3l3LRFDIkWhk/SStn6mINrOfx4lPmG6JSKhl+GUQ+la8CJNYJAU93LfuWOJB/GWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=m3L40uPE;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B31A606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B31A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=m3L40uPE
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-48e94879f02so3325269fac.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833760; x=1799438560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ubMIkFZEX8zSeV0IyEFz6WlK8pDeGWGaN/JmqcXvTE=;
        b=m3L40uPEW1sC4EHfcG3fKwsatgOBZy7RvzdsTNsmMtzgEB4H00s/mYMgALacHih90W
         I+vPnYmatmJkarBtR2jYTLoT7Pc1ib4XkEph3yokgmFwrUoaGmOIU9bvyLt0wzSy+7af
         q4J1rGC0uW9/rJYMpQqM2a+BfNWK8HSVm+0mkTNXvRjMJAzn2y5HIHFqsi0fxntzSQdc
         OJZrSndEeOiOL11qdbX9BOip052sfkH9433b3JFc/mclKGSFNZmePWc9WLgOc+61sof8
         sC4iJsogF5nK5XsJBM2aUzE9K3ni/uI0XhoPsz5pCMEXH58VvI53/PIp/JWGJqus+hGr
         t0kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833760; x=1799438560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ubMIkFZEX8zSeV0IyEFz6WlK8pDeGWGaN/JmqcXvTE=;
        b=ZziguJfVldpClzQP11YnJMpZcWykLFrCZUQPGyvYaBT3aOHZeOn9R67kQgRbIMqshV
         WA0MQEBFIG5g3OYpPwiPhO2I4ZLEFwMf/zFU/w/b20Q4T9LwYkRewccnk3YP7b7fwlQ4
         haKGdJg5/Lxy825hNV1IWS5+4gS7er8/JzdMGoMk+osecIgFqLjw5ByXkW35xWLtoL3Z
         LlUmK6dfaYE70lwS0a7YydVZ8pADrUv+Mu9edg8bO8ULoWkUwlLsxiig5YETz31X7GPj
         OfJshtV/DUBp5uAAdEnVgOzy6W61GvMZaQuuJanZcQ9r5oGIIg7mSv7hJazje21d0ClU
         UwYQ==
X-Gm-Message-State: AB4q+uFqULtd9TKkNjlgVgyrytfF5HpEOjtAgIE32tbJ0H/WyHOVv/t8
	A86xEyseJhyAkLkfL25mOYB3mn39BUpPwnOO8EFPTSyNJ78ZKw+UbSC+ejoFKRtcfFFLnvIT0Ts
	eBiGxrB0=
X-Gm-Gg: AZFdTZdStZS7AoX+nGjoUb1GFfhiBgwVBGT/dXl7QGrvaLOESYftdU8vsDBORdEK50g
	GlOoTZlkAYI6+tcaiC6b7cnV9N8bmLWezhXCa5ZuJAd6j5Lx0p6V2vccCNyNx4kZG2kECVOsMeY
	Sp5b/mpsfbu5vk7hTQE+alagdyMtG7UGkd2ZYgkH4mstLMPlCte7XgqE8kXWw55zBc/ZxYBfILO
	Ce+DABoMOTC8KY6DCIVc14ghkoDsGPd3ibJlpOw88EP4xPah9ExL4XAkiOgn7x4IEelRrcsU+QB
	aZ4uOKc3K8/w0TYwCHPvQSF+VAarurM8KLSaqZLsrIGwm3frvHrlJRmjQGgxa2RfcPVnJi8aB2X
	B0YSiLR2Bw+p3S6f1ppTeht2OljjClloi8vCVN8NG2vY/c4CgoKuds4Pdwma//46MTKzUIeavem
	GPXWbRYibzLdXjiOoL7JN0hCTA9rgP2hBoLcrQq4X0ksavaFbWBaraRusZ9C3QOIufSHvvng0r5
	BJcL6yBU2yXfka3Ow0kenrXHlxY8THmxI4ifiauueJUqQx6pMHoeYqiEAS1RPdT01HGPygT8XoE
	P6r+/QSOSy3K0uN+jYMmJFzquPxPjVJFyY4eZZogAqicX0+DVexFH/RPSwrhvWtNe0z3py+2ACv
	1MvqzlhLDObrt5RfOsTF0eXx97k5Rii/tGJZ47Y1GwCPQ58V8Dwq6R49ddB+QhBn8K6zoswimeQ
	n4TAs=
X-Received: by 2002:a05:6870:3e03:b0:48f:e25e:e202 with SMTP id 586e51a60fabf-51a7a15c778mr27077059fac.61.1798833760179;
        Fri, 01 Jan 2027 12:02:40 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:39 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 1/9] io-wq: write next_work before dropping acct_lock
Date: Fri,  1 Jan 2027 20:02:27 +0000
Message-ID: <20270101200235.2868480-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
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

From: Gabriel Krisman Bertazi <krisman@suse.de>

Commit 068c27e32e51e94e4a9eb30ae85f4097a3602980 upstream.

Commit 361aee450c6e ("io-wq: add intermediate work step between pending
list and active work") closed a race between a cancellation and the work
being removed from the wq for execution.  To ensure the request is
always reachable by the cancellation, we need to move it within the wq
lock, which also synchronizes the cancellation.  But commit
42abc95f05bf ("io-wq: decouple work_list protection from the big
wqe->lock") replaced the wq lock here and accidentally reintroduced the
race by releasing the acct_lock too early.

In other words:

        worker                |     cancellation
work = io_get_next_work()     |
raw_spin_unlock(&acct->lock); |
			      |
                              | io_acct_cancel_pending_work
                              | io_wq_worker_cancel()
worker->next_work = work

Using acct_lock is still enough since we synchronize on it on
io_acct_cancel_pending_work.

Fixes: 42abc95f05bf ("io-wq: decouple work_list protection from the big wqe->lock")
Signed-off-by: Gabriel Krisman Bertazi <krisman@suse.de>
Link: https://lore.kernel.org/r/20240416021054.3940-2-krisman@suse.de
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.1 still has struct io_wqe, pass that to __io_worker_busy().
acct->lock is taken inside the loop there]
---
 io_uring/io-wq.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index d6a8d6f52127..2d24b19e811e 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -576,10 +576,7 @@ static void io_worker_handle_work(struct io_worker *worker)
 		 */
 		raw_spin_lock(&acct->lock);
 		work = io_get_next_work(acct, worker);
-		raw_spin_unlock(&acct->lock);
 		if (work) {
-			__io_worker_busy(wqe, worker);
-
 			/*
 			 * Make sure cancelation can find this, even before
 			 * it becomes the active work. That avoids a window
@@ -591,9 +588,15 @@ static void io_worker_handle_work(struct io_worker *worker)
 			worker->next_work = work;
 			worker->chain_work = wq_next_work(work);
 			raw_spin_unlock(&worker->lock);
-		} else {
-			break;
 		}
+
+		raw_spin_unlock(&acct->lock);
+
+		if (!work)
+			break;
+
+		__io_worker_busy(wqe, worker);
+
 		io_assign_current_work(worker, work);
 		__set_current_state(TASK_RUNNING);
 
-- 
2.55.0

