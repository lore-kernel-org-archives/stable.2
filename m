Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833771;
	b=kJ8A6lJG9QnrvuzqBYvQWhriYX+X2dbJFjXKes6ehS2HG/i2yTshC7MkIxUny9rTj+XX
	 D5i4L5khOcVjyo9ZD934wP3OEP8PEx17FlZJkkNNaInwWm9LImkU7PbVTRAiysREVxFUl
	 aP7GzKrvJzcqGLCh90ctm47fQxNCRJkcQ2tsHkwSnruwrWAabWMRmLAPOHkHuYXnLWzMv
	 9D3izxmJi+LJol5kEWlvvlBFhhIyycpifDS4g4MrYun1JuilichLXpF/RUSB5Xh8I6f/z
	 0Ek5G3mDnFf3jYKk/x+T7y4QIEC2y6dht34vGG3+az+PqV4l7OwU40CuWQJLwfns5UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hnq7qNEPUHbLpBy8r5sfBVE2jhirf4tKvNVB76fxPfg=;
	b=MJ/uUWCWNY8EgxwlFSDhQaUjaqbXiMgjoIy187sKhn6C6kEG4AktN40IGOulf0ykQZdu
	 lLYRDLIr1QJviG32/Ib0azLsJfBNVWtOjjUsDLINvgO05HzJGguDLwlOO9VYe6p65ZWJp
	 4/Na/0y1aNO8OdgwqwmKfb7R3JIpQq2o3Hkryo/6LDFGiJCrYjFEw0lKV57LhDCuxf+wn
	 oYi4PKiGlkoJUKRQANghj+PJQp7gr5Sm+R5TMVhb9TqVSXeoy6WLMZTRksgwgrhwF0GgG
	 VnX8dhPyQPKDlhSj7okEbVH0UjFwkQu3VIVTtri/msnncSUeDB2LoqgDcjNj36AF2Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=opprBFSu;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1F0606A68A
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1F0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=opprBFSu
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-486f013db83so2919940fac.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833770; x=1799438570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnq7qNEPUHbLpBy8r5sfBVE2jhirf4tKvNVB76fxPfg=;
        b=opprBFSuex4RBn26/6ksW4EA50+BVgvY01EyWnoQDYR0nGsxmya074EmvYOJ6Xv2TJ
         oQyp4hj4HNYoHfsIRu03gKd/abDIVLO6O9v4LDMQ8Y7Usw5xhrJRRm5zNkXqrqAXpm7A
         RtDb+n1TyDzwfdAHlhGfUYLk82n0kOandibYZyyVQZo8qpjkhDS1iSW131xUo3PKQG7t
         KqQh6IymuAbLmfl2tpiFdL3kkCRBaGH3jSuM8KQW0ISje9qtBpMeeWkY1PG58zdpoeeH
         VVzXZ0uVi94JjZ9w4QZsff65tSLcVpZLN+j1F7tofcTb6OUZbYEInlQPulf/ymF57Waw
         jtSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833770; x=1799438570;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnq7qNEPUHbLpBy8r5sfBVE2jhirf4tKvNVB76fxPfg=;
        b=bnhIj3sPHlIWfSNpII1oh8tOnUQOArkbsN2qKfLf2AxJxBetn+4ljtg3wQ374jE3+V
         yaLj2zmCbZZNssFdQCpPE1fEsWUbURBcI6kMTi31l6dLOMbom/0brszZEaiyQqmLKcva
         NSbEynHI3HVrzdS2Nv8Oicflp7qBuGIaRIEs/5iRT3pF1xsjy3hFDGvk6gGdXGCE/QEX
         7pvXkepitf0tfTeMX0ihusFivp7XWeasDksOTEU5aPkFdYcOnQVzOXcHbQ8dIgNxJJcL
         A1G6+owS9vTvJHGLPbwADTKIK/ftDvVqcjuVgeqCeh+EeVNMU1/XMNTIVlzcmUa1INqP
         Qapw==
X-Gm-Message-State: AB4q+uE5+VI0YylIbKkbYHU6V4COYeu8J7hq0VsoPpfUK+hUBNriXF3t
	bThqHTmxa2tMJlQCW4xQ3tRVm0VSpoosZYU9dUTdieddFEpMtad5qaddy0O4jmkUGfWBfskDDLz
	0F8Qt58U=
X-Gm-Gg: AZFdTZezh/qCsS4AiVnCYUPpOv5c0OHOBuifaXCefLH+Zu727BJBix63Sc26aqn2Xe+
	EpIPHtePFuSsGms+nzqRim0Z3UTfi/KCUx5291XgvTR1UrKbnVDswWlmN0QvMZM/wDFpb0HTKc3
	uG61J4dYE27hZDY/rBw1ZbAHWqFL+ywaWAo3wsJd8AjujedQ74p72Cm43zOI6zy4ImYeEM4t68O
	PwL6IRO6uMLAryWa5gvIldKEWFnV8zaH2e+nIb2Jctp9COiUBpZxTx5oIAsRikFPo4dKYKlUVPH
	52Ggkc6xNsF5v3KFP40t7+mfrnrkkn7qm552goMnATWdAjdDmlf9Slrv6lYgGnZuaqGY81kwhFf
	cAE0KneVBAlcrpxFMeeZMQuG/jTGTwY2XCIubnrQpG+YzU86Z2ePMRshzHvCPqKMHKRo8qFh6Wg
	LHrBPrxWYW+2E18TVnhpGRwR/gZlmNUH3qvw630B12V05nfYsPEwGfY8SZNFMJNf+fZXzvMIFnl
	xBmuK3YiCgKpE2SPzomdR+hlTGPs/hLUJMBrVenEPabDIsc87y2US4pqdZ8b+xA3rKyxxWE791P
	GiIRN6S0ahKu1OxMTYAFqUcHH3z4n0JvLbZEyBjfHW6OveJk0a9/FWUD8DVJkuTY5ckivxzx6aW
	xv7QBc4Ru54vfUNpKHwYdA0TTsg04/dFwFLH4duDSC4OaRqKeOEso4awxKA==
X-Received: by 2002:a05:6871:2905:10b0:526:25e9:3bc8 with SMTP id 586e51a60fabf-52625e944eemr14329135fac.61.1798833769739;
        Fri, 01 Jan 2027 12:02:49 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 6/9] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:02:32 +0000
Message-ID: <20270101200235.2868480-7-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit 2604d657a316a4966d12a531133a0dcf69cf87be upstream.

A linked timeout never fires if the first attempt of its request is made by
an io-wq worker and that attempt blocks or only arms poll. Neither the
request nor the timeout completes. Three kinds of requests are affected:

- opcodes that always run in io-wq, such as a splice from an empty pipe,
  and an IOSQE_ASYNC open of a FIFO
- a request that follows another one in a link, if the worker that finished
  the first one goes on with it, such as a read from an empty pipe after an
  fsync
- an IOSQE_ASYNC multishot accept or recv, for which io_wq_submit_work()
  arms poll without calling io_issue_sqe()

io_wq_submit_work() used to start the timeout before it issued the request.
Since the commit below, __io_issue_sqe() prepares the timeout and queues it
only after def->issue() returns, which is too late for the first two kinds
and is not reached for the third.

Start the timeout in io_wq_submit_work() again. __io_issue_sqe() then finds
REQ_F_ARM_LTIMEOUT cleared, and nothing changes for requests that are first
issued inline.

Fixes: b53e523261bf ("io_uring: always arm linked timeouts prior to issue")
Cc: stable@vger.kernel.org
Suggested-by: Jens Axboe <axboe@kernel.dk>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Tested-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261229184643.98541-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.1 doesn't have __io_issue_sqe(), nor the multishot check in
io_wq_submit_work() that only arms poll. Adjust the comment to match]
---
 io_uring/io_uring.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index dd701b3ba6a8..4270679e2493 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1841,6 +1841,17 @@ void io_wq_submit_work(struct io_wq_work *work)
 		goto fail;
 	}
 
+	/*
+	 * The first issue attempt may block. Start a linked timeout before
+	 * it.
+	 */
+	if (req->flags & REQ_F_ARM_LTIMEOUT) {
+		struct io_kiocb *link = __io_prep_linked_timeout(req);
+
+		if (link)
+			io_queue_linked_timeout(link);
+	}
+
 	if (req->flags & REQ_F_FORCE_ASYNC) {
 		bool opcode_poll = def->pollin || def->pollout;
 
-- 
2.55.0

