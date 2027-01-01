Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833784;
	b=S2fKIextybh02cFPH0njOhYM9YAqNhpAhhYt/nzFvAX6z91xeJj2fkpmVvORhwUjLn+5
	 K6dD/02Lhp8B/kiaA080az8m4v0Sfq8HvrGmO1e/tIgldRGOqMEl83Do/bKYLHSVUzenH
	 UjeVmbtCw07UA2tNOurGaK2tGsOuhI4Ja0OqJop+BQTmg7LOlu/LxV3DmlWk6HvGYvmpb
	 3jr8/rB6hXKXiLiQSUKnDTXZnKlK0p2c54Y59mCJkVYGoxxrg7qbGf/OW4klhshkgkd/e
	 LouRGzNUo0GjPSc0fUqD3HxDh2IdkButvy3kZ0vTjaNHFMlK0nUYd1kX0PpQ3r8kL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DxUvYNdZ72rPkBoMhl8wCOSyefOa1EEgMV1sbv7uRJY=;
	b=wmMO5cs6jy5ihz5iT+v1jsasDIv9j1Qhr7/r7hIbL+6VR5/Jf/BnG7fZOVQRnTW2+40P
	 5OI7sz6U3rCIvQWbh3wLZ17b5+yyNQf81/mOQbiskq17ZH50jJAPFG1fvTaK476II4/Gu
	 zTBxKrdmnkt9/lG3/fmkOxf622Tek6txdbeJi9wrOIQ0lLyaPWKoUUuLYBnB2sEBAooM9
	 dIK1JdZYHFqu1BU8aLYlewCcTtqGRrlw63zUQqo+YoE4ecAZi5dFuJ+33X6mUusDrN9QP
	 amvI/Trivnmt9KhVPpDDV7DDrbKD4JVgJx1TieAkmblKBd4gO1s5mpZSXDMorHje07w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kw5KvsKH;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F959606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F959606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kw5KvsKH
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8668ee26fc7so4844645a34.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833783; x=1799438583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DxUvYNdZ72rPkBoMhl8wCOSyefOa1EEgMV1sbv7uRJY=;
        b=kw5KvsKH6G3ifQqE/O3anZLD9597Gr8JcGxfGTB0DN/x7OSgr2j+KBnjl5/xyFzp0f
         KEhEOamK3R42Z5KvU+57+HsuFGyASQTLm/YUib6huJ7wJTv3WNrpAxmb/arA2J4KYOt4
         jAVYcKC6tgLrAusEC7973yIh8lGzB4qUO5BCnc3x/Tjlrb25faSvh0J/GZLZ6UVtWkRA
         bZcH28LqbYHuGoEYhRFyXQS4JGzWRnpf+HwO/gwdGjOsDaTtbvSBQbzNuWJ5FCgV9JnA
         AOfCCcjVJ7z6h6fvdpk0a68G+ZHeJ27RwIcOPLMa7V5nPxrgglfa+W2teNOpoxd4hszs
         9eMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833783; x=1799438583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DxUvYNdZ72rPkBoMhl8wCOSyefOa1EEgMV1sbv7uRJY=;
        b=byMEQO63ViTS2PRmbyMIAyQFHehJbNKtPJLT5JhBERiHaNMMMswx9e7GGb1a0N04ZR
         1k1lAq0lsMrI/p7seRB1MHP95VJhiHfsljhmKvkq/BovM4lu3s/D9cN3jwrPaOdRreHa
         r+uuDb21kk+WrRjJVEXGBQcQGju/BC/mS8ol8N4E5PqR7V/j8n7+MrlEGeH12zA/Trah
         oVN6qGbf9PKD4zhJIdOAVMfFOUjZTyf2aeMq9QUpVQRRb2yDicTUIXwjH16LH0a8jQ5i
         Q+4/A2XeKDJabGAMIAl/DBjBMnTzvhTUqTLSreRWY6NYvVH3g4jQR/jPYqdod1vJzt48
         Ky2w==
X-Gm-Message-State: AB4q+uET7FkS55VBhYIu7GlbjvJhft4sVGVXVphj37PCG4bL4h8DUnp+
	jDc2+BPmMkzqv/MKu7AUepJDjLTdWZ5OEpnCc31PYrzb0074/IHg2CkXho36FKelRECXiG43laG
	HGbXahqM=
X-Gm-Gg: AZFdTZe1nhAkwlAa8D7l2Zcr3fvTbbOU//RGatkY0FDmNGDpWsIhEhsDS++iV7/Yjyk
	Dk0+08FFU8Mi7kNmz5GAKNnMqOO/IEIsqn8Whh/pk1M5137vcyYtXZG3Hn2j84G2GBbTg+graS7
	92p+p2YnK8ps6kP8qGd/zGXHKyH00+pbaBNZRAcYVQZOzA7qyUz7WHvlbTUt4DCW/6SgK1KPzrf
	SvqpDT4HID3f0tGxvLtBufmjZgc1G3ARd/oGbcsEtSa3P5+NENTTmr2oxXQD4bKvd0Zcu4U8O45
	EiMA7xhsUIZ6CGiuL+fWQf9XMA42fjGDpJo5DF2ykHM2iSTta47OtprBaPFL1r4w7L4U6drc307
	hpMj5KwwymOLWmNPrGX6bvIBdyJzt1uDXYYpTojWuanIYYq5x03qaOV2kW6bnftFLgb+6wAs8rB
	ktoYexawcQKkcKAR94+MfgIavUL4Ya+sSsXfTtesVJNNFpEgs0L7/0Ac9ViMhFMISx9hIfWF9MO
	UtNOxNJJaXrzBl2V+WKkHsGp+yHsWCieiZY9OopWzTwSdYsxWD3tmydHb1VXqzfWa9pYZpPyUhs
	/Ee7TsUSrhk/UKtWSDzrBDd5lUt8sMlEdYvz2AOueVF+7B5AUBy32GuoAG/CFoEKkTsOFvDDBrd
	1KWhKUV4o7uDve5oPwPhK9kKPMWI3ldxOeI+pxosBQIsx1C6ovuTyikOrTNkkBuMgpxQ4BtRQzd
	k3b0c=
X-Received: by 2002:a05:6830:82f6:b0:868:753f:7543 with SMTP id 46e09a7af769-868753f7828mr11532351a34.7.1798833783324;
        Fri, 01 Jan 2027 12:03:03 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:02 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 02/10] io_uring/net: send a blocking connect() that got -EAGAIN straight to io-wq
Date: Fri,  1 Jan 2027 20:02:49 +0000
Message-ID: <20270101200257.2871077-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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

Commit 94fccc794e9c9f14f4cb94902726f579bed336cc upstream.

IORING_OP_CONNECT on a blocking AF_UNIX stream socket gets -EAGAIN from
the nonblocking attempt when the listener's backlog is full. The request
then arms a poll for EPOLLOUT, but an unconnected stream socket reports
EPOLLOUT right away, before the backlog drains. So the poll is ready as
soon as it is armed, the request is retried from task_work, fails with
-EAGAIN again, and so on until the apoll retry limit is hit. Only then
is it punted to io-wq, where the connect sleeps until the listener
accepts.

Commit 71537ed81110 ("io_uring/net: don't retry a non-blocking connect()
that fails with -EAGAIN") handled O_NONBLOCK sockets, by completing the
request. A blocking socket has to wait instead, and the poll can't tell
for how long. Add REQ_F_NO_APOLL, which makes io_arm_poll_handler()
return IO_APOLL_ABORTED, and set it for this case. The request then goes
to io-wq at once, which is where it ended up anyway, and a cancelation
finds it there. -EINPROGRESS and the one -ECONNABORTED retry still use
poll.

Closes: https://github.com/axboe/liburing/issues/1706
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has no io_req_set_flags(), set the flag in req->flags
directly]
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/net.c                 | 6 ++++++
 io_uring/poll.c                | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 6d30a6f49470..0fcd28268e7b 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -431,6 +431,7 @@ enum {
 	REQ_F_SUPPORT_NOWAIT_BIT,
 	REQ_F_ISREG_BIT,
 	REQ_F_CAN_POLL_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -503,6 +504,8 @@ enum {
 	REQ_F_HASH_LOCKED	= IO_REQ_FLAG(REQ_F_HASH_LOCKED_BIT),
 	/* file is pollable */
 	REQ_F_CAN_POLL		= IO_REQ_FLAG(REQ_F_CAN_POLL_BIT),
+	/* a poll on the file doesn't tell when to retry, use io-wq instead */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 typedef void (*io_req_tw_func_t)(struct io_kiocb *req, struct io_tw_state *ts);
diff --git a/io_uring/net.c b/io_uring/net.c
index be21db4d6279..54ed63bbe07c 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1613,6 +1613,12 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 			 * with -EAGAIN, like connect(2) does.
 			 */
 			goto out;
+		} else {
+			/*
+			 * Go straight to io-wq and have connect sleep, rather
+			 * than bounce N times. This keeps it discoverable too.
+			 */
+			req->flags |= REQ_F_NO_APOLL;
 		}
 		if (req_has_async_data(req))
 			return -EAGAIN;
diff --git a/io_uring/poll.c b/io_uring/poll.c
index 2a4b575dbdbb..f83d1ea76c8a 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -753,7 +753,7 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 
 	if (!def->pollin && !def->pollout)
 		return IO_APOLL_ABORTED;
-	if (!io_file_can_poll(req))
+	if (!io_file_can_poll(req) || (req->flags & REQ_F_NO_APOLL))
 		return IO_APOLL_ABORTED;
 	if (!(req->flags & REQ_F_APOLL_MULTISHOT))
 		mask |= EPOLLONESHOT;
-- 
2.55.0

