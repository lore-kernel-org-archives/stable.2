Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625426;
	b=AmjFkJdWhmRwvsFaww8+3NpQWGybOnRNpkUkRaESrtP1UItG+vcp+GBEAvEmUreY4fIo
	 zb1u5D4dh3taR2/YAIC3qoQ7TS6rjIiI8h5T7ejBWZcImDwthrF9f564FXNzmB1GywNAX
	 LafYojhuPHZtmj6oqk/p0VMDxZm7rmNVT0pzd1VOUuwZUzRVUF0sSwX5zyNuLx+S3d4QA
	 jEEworpIxkvW3CwYfF1tyf65P2uaXhXtF5dn9HnY4JM2su7kn19XboKb7Gx40rcqiBDv+
	 8k7GL9+wgsb8Mjfrt1e0rQmtXO5Y0tuBuiDw05luNpHweyGPGUAbJK3n6Wi+Xs7bydA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WnMpyEe5etSiIEevT7MYR9Ul05jRYNYYbLMSTYr3+M8=;
	b=ifTEqRfBI7fzZvmPHejk9g4bXdLkRQupXqBIb4Xn+1g2pCD4aWwQOzAjQAE2k3dlC/Bo
	 jZ1I1v51XnMqqYuBcf36L7hSfJFAAetUjKh5kJT+NHrF04pZ3KU/E4KbsEsOUH5u/JSYY
	 4v8Kah3NqyAWTtIZL4eVUL+zztYRYdA9fi3bFAKcLGppMAecWBbc/CKFomVkIIsi440uY
	 Q3tYJaoRG38P+lTftudmC+yrqRO4wVA3VDbB8wSFETBmdu97Pvx4uAP8130dlBh1ebnIN
	 IP0nV/aBPsQ8tqYKTQRK6ccJLGCQcF9VRmtAv5IfJvva69Nkm1KcznXJiulCKeOZKdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0o++yBFu;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062A8606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 06:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 062A8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0o++yBFu
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso3747594eec.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 22:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625425; x=1797230225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnMpyEe5etSiIEevT7MYR9Ul05jRYNYYbLMSTYr3+M8=;
        b=0o++yBFud+T6YjHGQqbAl56QPtts3NwYJhN/orWTrY49bopf5d75XP+0drU4EMEArA
         76kIgmA6Yre4wF1LFhGoxYCtLtutx5Fe5Wse1gihM8wYKNcAIsf26ttAok/2vgYvcOSL
         rHeZ7pvGXeQFjTZB1d7BgJ4ISG5retQvkiJrt61XE6WkwqBA2mssrt5Wlci5nzVwf4Yi
         kziXTV+ygar3FUctnmAXbGOzAJdJ7lUAP6t+Hetc3FRXHr0kPNWVah+2CBf2yWDTtIL8
         qxaU/irfLqTnMtGXmNpl9tKEesNzpoQnVYHUGSMHRWL+6znXt09Yn53V63N/iao4Our4
         bVag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625425; x=1797230225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnMpyEe5etSiIEevT7MYR9Ul05jRYNYYbLMSTYr3+M8=;
        b=nIP2nc50ZUPkR60oJ4uZBhTiujzyN+yarvSsbMG7itvnVxK5IfpvWEFFyXivb94/Bz
         h0wUM2v0cU9844uE20y0EYhB4W7V7gIr2LZtiyfv86pDpnilpo6jhhLwpPg2I6+P1CM5
         hVElQHDaGjYVEk0xdIcGp8iWceVeT/W0NAXiRh0Dbj1JBCcmQIrSIeuKMu+WW3apxNsS
         iQduE3UOkamKRePb6Uy51/yfuiNrQgQ2nsm8pDhPTFBHuGLKUogEeXmjtbmiVDjagBNq
         rkmlGBoPQ+tY1IsWX0a8WUUvrrWlVuARqCWTiYlIt6lwmwGM5co3SkjSyp1vTalui5at
         EbQg==
X-Forwarded-Encrypted: i=1; AL+hErHxSyu11mNU+Oqb7wYBo9njCEpTl8i+FwkGxdg6lNWXGCnXAhXaceEpDpJaqJXpHK4S1WH6mVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEIjqOzUZCBr8Mp4ogo0/TaSf/rJ/h7wXu3BqY38BKBEEi6E22
	oJ/scMUWRDAI9oZjkRXdEZTYkrLkzLHllj1Kl4z1YIWoCEUGxShuj3QDDfcSX43PEOg=
X-Gm-Gg: AZFdTZeML4o9Zs8Hb0AvRU7MLepQ3ejISuaZyhGNClrgggVbkezPKGA6DZqBeBb1HpY
	wbdOfTjoh8yO+btidSOCx+liSrg+a7esQFt0Y9C49lmUA9OI+J+F6Jb57qtBt8Cy4Nax/4/70eR
	DBMQh55BVhUndqPq6I36oTpK2If6CDxoVOtcY+lllMxKM3VhlsuY+ktAUyhYaPgpXd9RrKRJpfV
	VZ4qvdeY7Nr/zAmRNMqhR6lkfO1sZ9n8LirqGhHdyh9PLy3K5XAWT9+2fPaMHO3oYYRs2R/hIuO
	tFJIMHMw69XFtWb1Y2D0L7QyMBo+J70BjBEwgByqHDKm6i9yi74hInrNLH9brto22An9YqKoA8I
	3F2Fx5dYK6SVu++Li8hcJ0EZ11cc30JTwSq6XMmwmukU48tXos/rPAKxDoTKUTc9wLIDSU8Lif7
	E+dOk/4CMCtN6WTchwEGbmEYiB6eI2OVYRzjGvc1zP0guG1l3Yua045CSc8ABMQlPfRl9wVX1SM
	36ZiD9EXc7VvZxZzssAwJaIeHxSDIGo1oTn2jBSSakqGx/R4C1cIDKnYi1kZPE1nd7umEMQZTDw
	kMpc9+AYmLjzWD7IQuUzkTACNHXXQ33ZQd+Qtr1pQbf4fEM4UyRmiQlyNGWCHIl4JA==
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr10131003eec.41.1796625424779;
        Sun, 06 Dec 2026 22:37:04 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm40823102eec.28.2026.12.06.22.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:37:04 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/net: cap a non-bundle multishot recv per invocation
Date: Mon,  7 Dec 2026 06:36:59 +0000
Message-ID: <20261207063659.2460527-1-hang.zhengyang1010@gmail.com>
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

A non-zero sqe->len caps how much a multishot IORING_OP_RECV receives
per invocation, but only the bundle path sets IORING_RECV_MSHOT_CAP to
requeue the request once the cap is reached. Without bundles, the
request keeps retrying while the socket has data, up to
MULTISHOT_MAX_RETRY times. With sqe->len 1024, 4096-byte buffers and
four TCP sockets with data queued, each socket gets 33792 bytes in a
row before the next one gets any.

Count what the invocation has received on the non-bundle path and set
the flag once that reaches sqe->len; one receive fills one buffer, which
may be smaller than sqe->len. Also clear the flag when an invocation
starts, as io_recv_finish() leaves it set when the cap is reached just
as the socket runs empty.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 6a8afb9fff64 ("io_uring/net: allow multishot receive per-invocation cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
The liburing test is sent separately as "[PATCH liburing]
test/recv-mshot-fair: run with buffers smaller and larger than the
cap".

 io_uring/net.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index a062593e9ba3..e7791a87b0b1 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1236,6 +1236,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0, consumed = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished;
+	unsigned int mshot_bytes = 0;
 	size_t len = 0;
 
 	sock = sock_from_file(req->file);
@@ -1250,6 +1251,9 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	if (force_nonblock)
 		flags |= MSG_DONTWAIT;
 
+	/* the cap is per invocation, the last one may have left it set */
+	sr->flags &= ~IORING_RECV_MSHOT_CAP;
+
 	if (req->flags & REQ_F_IMPORT_BUFFER) {
 		ret = io_import_reg_buf(req, &kmsg->msg.msg_iter,
 					(u64)(uintptr_t)sr->buf, sr->len,
@@ -1322,6 +1326,13 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	else
 		io_kbuf_recycle(req, sel.buf_list, issue_flags);
 
+	/* a non-bundle receive fills one buffer, which may be below the cap */
+	if (sr->mshot_len && ret > 0 && !(sr->flags & IORING_RECVSEND_BUNDLE)) {
+		mshot_bytes += ret;
+		if (mshot_bytes >= sr->mshot_len)
+			sr->flags |= IORING_RECV_MSHOT_CAP;
+	}
+
 	sel.val = ret;
 	if (!io_recv_finish(req, kmsg, &sel, mshot_finished, issue_flags, consumed))
 		goto retry_multishot;

base-commit: b5d802b5bcca3350851e18b3c1a1442affee24e3
-- 
2.53.0

