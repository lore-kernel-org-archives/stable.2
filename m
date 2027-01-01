Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833815;
	b=q8Xk5HGXpS6gbgjPK2uAQ7IRsryTBU/CcdULTRZmBUnDt3BVygnMVy5HIsNM1zTGxcf7
	 k9I9g/reklwEj6C6l74gC8+RWP0/N7D8QDiZ3xk5OlavSZA3VjKYBtt1oGkJ3+FjvR5kk
	 fnBMou7GrkHOm3lMSZxOf6nu9Y98NzzDqqA5cufPY71q2i3Ptn5ESa/xH9GiPqRRd0kgE
	 hP0tYwNtEiXqy7zpl6p0Lu91JPZ6WuF975mePF3jHNW9fdIvbGQ66vewlI7W44YO+LZ7/
	 Css057K83YiPR0SnhX9bu6Mrpb6biN0yUBf9YrVaT7pOd4pIuOJepFTtBCJYWOmsStw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NaDlGHeEqGaz+c4INXGIuPwVUH7jd6sPD5Z9XOY4kZg=;
	b=GxrMhGFS+TIn2DZLC28UeGGNt2Livt89+lSWInf8CpPQQFo+cFtQXMQQ2ITNKzdy8wIS
	 DZa/TYgRG6SUeJEhb2TUrnlwg4DI945GUaBWRPBBvPJT4BJAPIIu228eJbyFQmMpRiV6f
	 /nfVVIChXyg+mhkbH3D3q4XhuNZY6udNTe9J5+pgj/xHXI5yvcmBIo2duf5J4H1eqIa7T
	 siIhVgUoFW2lCkNqKBXOU6DmNLDlI/eiACl4VKQ6jDgvXOSD10XLezYXYuhPJLgodajj4
	 UdrZyHxKkNc41Bh0gWQsOZoT/8q0zOfBEbm9+Zsavt7nh+KpNlBcG15+Lg+Q3D/YtZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tztd6f6c;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD49606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD49606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tztd6f6c
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-59866350c72so1566666b6e.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833814; x=1799438614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NaDlGHeEqGaz+c4INXGIuPwVUH7jd6sPD5Z9XOY4kZg=;
        b=Tztd6f6caaFgdlpYE8pPjFSjEbJFWtaaG3FAKOAdg51dh0+VO/Deq00+qRHAJlPuu+
         7PY/HuMvzlYyWdN6JOsq2rXhxQzIctEVdS/jdraB3DmbVWoIxLB0x0I/2pYMs1H4Chiu
         9AcHo65ZWeyZHU0kr+UPuzeJgO6xaPtDU/jerE3lY4pBchr3rbb6NvpE+5Z8my1pgSFN
         8fVfGp9ay1xLbzQ8fRjchY3ObRZ9kQpeMTfS9jvNwVrd/Kw0kzqemxvVSVBCdXjscmLk
         rtlEjgyptd6GfN5FuAe3lDV+KPNe72InLC8tJki8cJyyOqfti7a7sjOyx0+rj+RrKJqX
         q7UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833814; x=1799438614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NaDlGHeEqGaz+c4INXGIuPwVUH7jd6sPD5Z9XOY4kZg=;
        b=RE4jv/px3tcfXHfgY8B0VU/aNVjtX0rG+W11Vz8UqEcVklIDAvIz6LLaeSxt0JW5un
         /MJ7FI64E+5swdS4thJliia/la52/+keOst1cTP8VBRZDutEohToSqqMJJNjaiSmRjxi
         01ZgPMBCh4OwVfqYD7pzxtVW+YPyrIOjzbyV9vYgaYBWMXWuBBw3RUwjupJOQiQLfEgA
         V4gf0FQRp+SR8Ch9t7N83WuSJxfMC9C61xYoFYRbjDPz/fHg0cG2FcmrXwiTzRgPsC56
         2mqv91RbweRtN5VG+bH6Q7QP2/CjL+nRf+00Va3lGfpWROPNRiRdxQ+U4KErt4DjTlWu
         gu7Q==
X-Gm-Message-State: AB4q+uFLs4V7vRMNsVxLx+T/VOGZb6TbfWYWEFb4wA1rbQ5BrvjOwL7O
	ZvhvJMPmlqrzkYDnGpWCaTIAdA25nTx736a+NV3/7nonSUfdYJ3CSlVidLsJwvAcsq3ledK6awt
	mr0H4VFo=
X-Gm-Gg: AZFdTZf+3m1NNjao39gRvZVANdPLzSRhcxr8/+lMFwC7cB7V1wIQpwjGt2XxV5hRxR9
	7MDT5mZVFFrIteGPhmFv9Rwy4RkXcBVwWfq18zniaC/vomLD+tFXPZGia14G7NMPjYVBN8qFM3d
	P0fjXzkBC4LUGrAyKm5fLJen0P3EPjr9RXB7qJNMLzn4zX9YSTRxSYbbZENN8JhvrUH7v0OInLn
	kR088k9eaxUFkEh/MMgiVP5+HA22FMa2a8/xLcXmNlWkj9PL1PLAQv3E+TIObaH42P6ANgfos11
	1ebtbJ6k8J6pjCocn7AAUvB4KGD5ulzbkLG/Q0uCb61YkesoGkRmHTzYKlInAnb18unXnuxogMt
	REfYXlnETIUZehLrEaIPqK90EnTOdsQap19GUn3aFZaK0j+HqixoEhVaraiYFvL7IFlpqRrAJ5o
	1VYafjtPDWUIua/SkD115tL2K/QZdXjBiX1QTuZ5VZeypiH1/r++WET+5qfsVlusvHOWgtOfC+P
	JS53gfY8r0YPVu2VgQ/AAd03PbX2Kap+UclaXfvfAFTGGK1XeJuu4dy6YW0N7xSRrdt3TyeBO2A
	Bh3jTEVHdPQzF2hftVupReH0ZzJwoorJHpxf7SwMn7DgmzJGQkq0HJqToS4q67GZPRCIUj3CBsv
	vitEMadx1x+opzkWnVDUzRvtEmnsGd9FZxIEmg64QA1NPV3pS9+/IKtB7k6ARd2GwXNEe1iL6NZ
	sgGF8=
X-Received: by 2002:a05:6808:3c48:b0:573:8745:a98a with SMTP id 5614622812f47-58929936e0cmr22722658b6e.1.1798833813933;
        Fri, 01 Jan 2027 12:03:33 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 07/10] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:03:15 +0000
Message-ID: <20270101200318.2874063-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200318.2874063-1-axboe@kernel.dk>
References: <20270101200318.2874063-1-axboe@kernel.dk>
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
[axboe: 6.12 doesn't have __io_issue_sqe(), the timeout is started from
io_issue_sqe(). Adjust the comment to match]
---
 io_uring/io_uring.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index eef5965bf473..e7d98c1069c7 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1873,6 +1873,18 @@ void io_wq_submit_work(struct io_wq_work *work)
 		goto fail;
 	}
 
+	/*
+	 * The first issue attempt may block, or may only arm poll for a
+	 * multishot request and never get to io_issue_sqe(). Start a
+	 * linked timeout before either.
+	 */
+	if (req->flags & REQ_F_ARM_LTIMEOUT) {
+		struct io_kiocb *link = __io_prep_linked_timeout(req);
+
+		if (link)
+			io_queue_linked_timeout(link);
+	}
+
 	/*
 	 * If DEFER_TASKRUN is set, it's only allowed to post CQEs from the
 	 * submitter task context. Final request completions are handed to the
-- 
2.55.0

