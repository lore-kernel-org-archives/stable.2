Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797683366;
	b=tinJw4jgGkzRus6YfBBVuJ4o0sRcrczKXVyFe6Q2kAKgMPwD/BVDrfsCrUzPg3HIptnF
	 qjctaB77/qAq5XGd38aKeZJYw1mMtLlRAruzM2yZvtMnEcqecve2Yrectvg4VkIzeSLho
	 Y49hopRoN1emMKkuEMxq0IOE4EIPGL2PIg2tyVBzT5PQUofUXsRjRtFwpAUOEBu/v4UwC
	 dhpY4m6IX1tXu3tZRbkbwzQCSydc440U3WaWJ1mrNVq0Wka0rGPGwSTCB2DDeVTCh7jIk
	 XrTRCzSK/MrVrIh02TwVD/RpXBA5kzaMB0fZaWjZ6h/O3s4Wqc9Lmk4G3QyMWozLqyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797683366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4LOADxPsNUZ92lueZ1sL9p9J3GpeJdn4IWdNFvv1BG0=;
	b=JAvPbetpqVCkIELw/XuzgjvIJtUxQseby5ZjOg6EYopAQKKmTR1vjid7Ry3tWLyvIWQm
	 pvp77js3baFUtL01sUvDxazMeIhFZqoMKujKwptd51BPJt3J5S1/vGm6QsB3RosWsoxSM
	 c60UZ1YnmrcevppWhUS1w/p9dDjVkAFNN/uCSTnqfghNChUCUL8XhOq/P0vamA3jqGmKh
	 Ud1T+XNZ8Uxw3v4mj9trmX6jhEJhgcycqWC3SQDZkD9wr0gKbfRAQhfjNtMgUF0CB1K4f
	 jcUJO5zZdu29goW1m9P7C51WkNPeZirSwKm4ZIkIRfIsaWuMOEuAP7IF/X5LdH3KkKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLwu86qG;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B9C606A33B
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 12:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B9C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLwu86qG
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b586179dso899423a12.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797683366; x=1798288166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4LOADxPsNUZ92lueZ1sL9p9J3GpeJdn4IWdNFvv1BG0=;
        b=FLwu86qG/AFBZa5OUQMkyjIhf9JwaqRTyzMM90LWjHbp3pq9ccSmC7H3DpAS+XLTdg
         epyhMlH8iHuUlxir5ETVu1kSJ/Tf4LvbP4cgFc9fyCxeXdRWzkAnN5N/Ev17W4u0P1Bj
         ojItW3xHSSYyfv5msOcGmg1gCMAsoVNZDz7mSs/rd0G9SY628k2Bvv4zCA+mFJLuXjPQ
         +oz2YzUAQwANDjMbbimC0vceG4qf//+A5hXOot8MH80GprEEuvMndB7WNM4zaiKR/AWS
         2FmA8+MDX+WbgmFt54LrvXmnlFCj9aSanMVjcG6MlgWv0Chwc1jh06t8EuL9MfZ0yQQm
         FcyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797683366; x=1798288166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4LOADxPsNUZ92lueZ1sL9p9J3GpeJdn4IWdNFvv1BG0=;
        b=j0mxU3NJ6WZFKb+Thmj5g5fqDhe4qkPifqDk7PY2hOMbRPY12DoLzSL6DpF3End862
         iaIsSM7hWxR6VNXlHelct1TDslqJ14dkpl6LszvjK8L07UMVPhG5iPffzrtVmPTIPoeq
         2m4xw1Doir2TK5dc7U3+fmQS4xawTP7cydFHJ/OCKfn0KvMlyiuFiXiztq1/dBttARC8
         USmNoh1WKbZUXiI5otqWL2dh2MsxEkHDLIXBXI/ppPmPWGV6pzsllRpfgoVwI2jIWttq
         0IEGk7iBaMDHPzG0HYxSb5rYc37GzDY8nKzlAeIBdtCBvVhDzBvN5JnnlbhA9ccO1JkB
         LxRQ==
X-Forwarded-Encrypted: i=1; AL+hErF3F9uJunfwW7c1hCcOxBupavHvMADjmFTiLzNXbAZOp1+MR77wktV0t13ElZYWJnvsjLjDkZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0OVJM3MRYhKrm+yV6AJwR4IsX10B3RcS2WqlZ84uBipMCj+Kn
	bVjQ2eNkVRg28YniNxjrUlMYkykJCzuHDmHJA5ZKRLCF2IGZ2dRXqtB4
X-Gm-Gg: AZFdTZefhmudmn0P+2UGtN27wwbdW/zoxpzZHI17GJLHbrtnYY7NAsnC/w9KgCXO6LF
	id5gshfoq4vLyxxdcJtcXNIKEV6womcfTLDWJLuUvgaSblJ0572p8+lTRdZCAVFtjqcpNmqPXpB
	mXUh1FCAf8aHjCMhN9wXQ6VLFpdNcl9vTXjnNkQ+o6elSrUHipqKriuV0RSNPFjnDRfwmVNt8s0
	I8U5SB5jWsV5dFgn36TWRasMRWxbYig4fONGO7GcMBSNgHuEQJZFVaIITXSSDzzPjY2SoatHUsK
	/ehmRIctPkzldnxmR5rM1fu7OwGpdxaqeorSHTSEESyL0aQzY6eJ+p2S09mm4L9ENP8pA33tFRV
	5+FC7JMmziMQ3GGgN9Kg1S2742apyJOhGYT1MbFDbBgYRjLXJSDyRpDtKOT7goujIO2jleObIJ2
	27gdbajJ9td83tfeGS00JDnhRsHfR9AyVbYkmu0aMuls5BFxDS+g2OzfCCORb3sOiTfcQbGwEh+
	4NI7hifOtIH7nnaf9oh89j2cHqXLUIfGRUMfQcEPS+NqSx/AMMf1DUSE/lWsUbsz+dtq//BCDbq
	C0gf3Uf510U/Rc4gLZdewH1KXxzDCQHJY5Ru04VTmjX8Y7N2PNmY6sABA0N7tMQf48CYAzgJ
X-Received: by 2002:a17:90a:38a7:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3b9c876f982mr71071a91.23.1797683365747;
        Sat, 19 Dec 2026 04:29:25 -0800 (PST)
Received: from 192.168.0.11 ([175.145.217.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4e290bsm4847934a91.2.2026.12.19.04.29.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 04:29:25 -0800 (PST)
From: Kavish Sathia <kavishwer2301@gmail.com>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org,
	asml.silence@gmail.com,
	Kavish Sathia <kavishwer2301@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/poll: don't claim a wakeup without getting ownership
Date: Sat, 19 Dec 2026 20:28:36 +0800
Message-ID: <20261219122836.62140-1-kavishwer2301@gmail.com>
X-Mailer: git-send-email 2.54.0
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

io_poll_wake() returns 1 even if it didn't get ownership of the request.
That tells the wait queue that an exclusive waiter was woken, so it
doesn't wake another one. But the owner may be about to end the request
without handling the event, and then the wakeup is lost.

With two accepts on one socket, this happens if a client connects after
one is cancelled, but before the task work for the cancel has run. It
also happens if a multishot accept ends with -EMFILE while a second
client connects. The other accept is never woken, even though a
connection is waiting.

Return 0 if we didn't get ownership, so that the next waiter is woken.

A busy multishot accept can now cause one extra waiter to be woken. If
that one finds no connection it re-arms, which counts towards
APOLL_MAX_RETRY.

This doesn't fix the case where a request gets ownership from a wakeup,
and is then cancelled before the task work for that wakeup has run. The
wakeup is still lost there.

Cc: stable@vger.kernel.org
Fixes: aa43477b0402 ("io_uring: poll rework")
Reported-by: Syed Ali (GitHub: xuckless)
Link: https://github.com/axboe/liburing/issues/1704
Assisted-by: LLM
Signed-off-by: Kavish Sathia <kavishwer2301@gmail.com>
---
Based on for-7.5/io_uring.

Tested on arm64 in a VM, 20 runs each. This is how often the other
accept got a connection, before and after the patch:

  6.18.68:           cancel the older accept, then connect   0 -> 20
  6.18.68:           multishot ends with -EMFILE             0 -> 20
  for-7.5/io_uring:  cancel the newer accept, then connect   0 -> 20
  for-7.5/io_uring:  multishot ends with -EMFILE             0 -> 20

7.4 wakes the newest waiter first, so there it's cancelling the newer
accept that shows the bug. The reproducer in the issue cancels the older
one, so it passes on 7.4-rc7 even without this patch.

I also stress tested this on 6.18.68. The extra wakeups did push 3 out of
about 2 million accepts over APOLL_MAX_RETRY, so they ended up in io-wq.
It's rare, but it can happen.

The liburing tests give the same results with and without the patch on
for-7.5/io_uring.

 io_uring/poll.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index ccea952e3..f1190ecc1 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -453,8 +453,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				io_req_clear_flags(req, REQ_F_SINGLE_POLL);
 		}
 		__io_poll_execute(req, mask, IOU_F_TWQ_IN_WAKE);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */

base-commit: 7f8ecf0eea7b8508bc0abe0d9460f9da9663ca2c
-- 
2.54.0 (Apple Git-157)

