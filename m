Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833921;
	b=zlEsbO2WVhp0QtWPX5BLJLSDxVjVihM9wKiF3uHN6lXLDV0OMnygyQqG3iKV15YNfSyF
	 OkrHsizmESPX0O544B3+XewZfJPGfeIO6htqeHMQKngJrSbu9waZO/A5qrg+EwI3oEyul
	 Cih8bNOuX8VCVjM52QCDAbTP473KD+Xzm1SBu0NmPfIDoC4aIpxRAwbvB7DuEvTXJM8IQ
	 9ArGou+VaDm+HXgh0nNY/C26ayyXW00o05u3MVWm+XZltOIS27+0neOiZPk/4UWPWqN8x
	 6bFZHwdkH2aJEyZNk+vifybQvXsGfaMIYmRU6jmcs9yWMuLyJaCsb35NfpZgL22WhQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bR4MrZTnC/+z9mVVPpzkSd8PRmAGzliI4QFPuukkefc=;
	b=WPPSxwnWHKgozDkoZBkgBYKiT+Zk1+hHS8cFk0FfgJSSUbGWwe7HvUObSM++9PL2LBrK
	 ainVVnuSrJB1/cc2Q80cyT2+Gvf4OdE7Odmsf0evO7cr6uOJ5YpV64KHsXINAiZLLN5pI
	 JhWxapjFx3jJm66e7S4JiiN7njUgxj0vFj8TAhcy8gJiwADflW6ACXZ/8u9ibRb54hvtU
	 AEIgm3lLNOyZFgJly8+G7UFS3LAGCWhobhW6tc66RVbmt+uPsXg1gwd53SE3CePMjf5Xs
	 iwvFKH6QCmCFVtrQLWHQx1P9BamCeSB457iiDNbTrpnh+9+mk8MyYn1IAyHlla2if1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KQ3kK7pr;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C014F606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C014F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KQ3kK7pr
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-5883d42c34bso4815397b6e.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833920; x=1799438720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bR4MrZTnC/+z9mVVPpzkSd8PRmAGzliI4QFPuukkefc=;
        b=KQ3kK7pr49tFUV9mrFDH1tM9Qz/thVo0pe0fW7B0AS0rMXFCUUxsnkTXtgMenoaEEB
         9QpUPLroXOJnIdYiIJMfA+7iGFASoUJXIDB72DYQKJW2fzuT11+yZhWCkewmnA3Ga8Ym
         wNWReW0lENjpsJk954DYRuFU8ZJ1vTtAOeItOtFRVmumR4OyfzSbszxfv25LbQJBeBK5
         q8keAbPCDqOXeoR0HfCl02gbqo+q1gnvridAjkJaKPtj8iYgA4FX5gYyvDW5HHNS5QVX
         phGOj+gyniUUsmEidPNyhoNS0JIgnvscbVG3efHIJpYKwdYgmMXlo1SWU7gO791oBQxv
         5MgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833920; x=1799438720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bR4MrZTnC/+z9mVVPpzkSd8PRmAGzliI4QFPuukkefc=;
        b=cIAhOwR5OGfNskJByiJKXkI4WdV6u0FqJKD412u0ZnRPyCQefogxwKgpKdMqMC1b2v
         Cjei5jJVnxdfNMTiy0jo9raP7Bi/gL+VzcDm/ogNHxkX22gGTppA7Eb6MaaVoi8nsRJb
         s6KsyI6uDMNoB3k4IW0J5tuudAr9ds7Pzm6yu9MEQ4qAkGJEqiCyp7lz+Wij1AGoG8tC
         bA3LXYhmcy6jsnJE8kHamWa5zempuzXPVA4kqJUOsVE50GChUZ9lzxTO3FHFFTVS25aa
         HXarPnMQ4FbjZiFr0IuHxc9bWfSUb5ZWpwly3k3lXF6zNvG9j9egXCZCUFF0VGCkKt5g
         em2A==
X-Gm-Message-State: AB4q+uGFiH233NjIaWSmiSJ2kvCfOraAatT3osu93pKp7WFHaAA4DvsR
	rfsm2v2UupgisBXypgCMkvt2BPBZavhSoOTA2CTLWjHdteG3Y8hzpNlv+16CAmn/DrruvelrkCv
	xRjbqkhk=
X-Gm-Gg: AZFdTZfhxYs3VXX6J0+0Lo5ZUpZe1HgrAQB3TMTw3gZfEkNlfJe3ynRgtFvs0+c2Iaz
	XIo1yrNRPnkCcpWECFBK4pyif3+oWXoDCsquw9QY98Xl5XksWfokPRgIc3bpdkljzKiQh4vft+t
	SDJg5wKiINkhFhtlf9A/pqnFfs3hhOVA0I9a/U2nsYkivwb1dZ2AOUNwdqv1o0zQ31GV0rdJLPw
	0SVmLhVMVOZ2+EDMWh6yx1oaM4GoK//6O2AGM54Gm+PREXks4f4+1yzPsw0T5986yZPOCe+Sx+N
	rUl9t1dz5chRedDjM+NogIY9qeLvTmipe9pBqO1d5QFkhwH9sxqafhDL4gr00DMkySC/Qolvq3R
	tgmktFD2zTqLdmR4DrGQRAtrszBUXVeZMK5SA8kkaDciU7sTUW6nnHSkw0EBk9lx9lpom2l1qfM
	1BvsaNS9PwcBbS4Zs2G7MT+RxEsbSixABwLiEVQBzb4s0GnpNBYs8+bIh37VT442GtC5xDL3r1R
	uWnl6Wtc7tL6X24NrJ0Y4pBZYEGxkt8hBj9/Ry8xJQTxHELkKO6/0MbSkPWfYBlAhnuuMg7aJmS
	IACzJDKxn8hfkz0a6oYQWNCVkXBJxgz10tUbOAHKf0+m2sO6Fj2T8OrBtIkbBW32092ruozTfyv
	yTdgGNpRfAOcYHFcwnB99B77k/JLAG/hWGLHd5IQa/qbwQleMqGpPdnT7+g==
X-Received: by 2002:a05:6808:4f5f:b0:576:4595:9837 with SMTP id 5614622812f47-589a376b40cmr28135840b6e.46.1798833919801;
        Fri, 01 Jan 2027 12:05:19 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 18/21] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:04:43 +0000
Message-ID: <20270101200446.2885154-19-axboe@kernel.dk>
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
---
 io_uring/io_uring.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d60aa5b558dc..53866b3d3b93 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1668,6 +1668,18 @@ void io_wq_submit_work(struct io_wq_work *work)
 		goto fail;
 	}
 
+	/*
+	 * The first issue attempt may block, or may only arm poll for a
+	 * multishot request and never get to __io_issue_sqe(). Start a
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

