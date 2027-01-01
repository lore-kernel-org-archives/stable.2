Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833789;
	b=4xczR775twnFD3ZM2nfrnluHWqDC4X1yRbHOneWxyDGVk7Vj1EDgzfaHdxDJSSYueCs7
	 njWXNgVx9s+g/Je88YNWI9gbfGewzq9AdOHd3iNOVcRbhLFS7Ez2SdL8IQruJb/XyK5LW
	 ScfErP1WsPAhLdSX/IAmZWtWOG/3NKKe5fbQHa9KShWoQU6YKX5A5BkWk0NkqTd9h22mn
	 ZvHmrPyveBZgCynRyChfuMZzoATiQ4fMY2ntO/oz3cfyJIolxS2YRTAA+jxhjPSVfzHZN
	 ElrYCbL8V224pU6uvRIUsfh0MU6OAnUJcOCg5Vz2nYYaaC8aMqel0s/7hxBCAk2bBHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KqXdO9plgU4ZWNzAtl+bgT0ZQ/aazyR/M/g9/UZJxA4=;
	b=2i4dXz0xXcBUzsuS+WxjR+CsJ+oXvvXvmeJN8AU439CscER/4yxPpxDcrVbnqTEwmRXo
	 Zyl+3kJq8CzrHlgyVs+o+nBD7BLrIfIAbZwtck+4vJLke/XsNn9dPqwkgnF3CMknytmdp
	 C/SRrmhLhFkcroIEHjT/bVUWZag+EDwmevKIKZFw4MNicMd2RD8bHfSDGPBJEewE+INO9
	 FAMhcrv6TA/rsPqGms8hGwmEhksEYJU8Jr0DFSRlmFQS+zpl5i7vMxWI/t2N4pioFXoAQ
	 lKk/nyYbAhY7CXzVlTPLzNVineKVwVXaVIPLjm7DEXxqkVhvtzWowDy7e/ocjw8oBiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=q5yDBGJm;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C72606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=q5yDBGJm
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-866154e7ca4so3447298a34.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833788; x=1799438588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqXdO9plgU4ZWNzAtl+bgT0ZQ/aazyR/M/g9/UZJxA4=;
        b=q5yDBGJmWrJxuCHcx2gPWyqqcQTB0CaPojD77IzHeT4++if0kZz4fcAHyDhmWz3vyQ
         UY3QNvSU9dav18cr+nBf+YtGDDB9pHH4BlxSaIx/Oe7WNqwMaq2xJ5y+EEjiQdFrUXjE
         WtKUVAwT1SFaEa2zaJr75IKKw0KhL+f92fN1nQkp0tuiQwnacI5C7iVqbeu96yvL425O
         lEhQRBiuANM+vuZVizVLK2A0KKt6QE7G2n86/ffCdpv6VyuJ2tqttaIEg+cXjkShAAJ9
         UJhPz9utBuWco0CNGm/kKQQjgM4pzDIJ+oDFt1/9xpgDRthx9bzF/VlDIcFmZZEx97Mg
         +t9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833788; x=1799438588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KqXdO9plgU4ZWNzAtl+bgT0ZQ/aazyR/M/g9/UZJxA4=;
        b=WLyKF2ReEef6gub2QxVgdWYuxhehdZ4J3b6NW8ZXhzQcrAzRixcsycM+CuXQUlWFyi
         B2zXNNxKlLeLgYl0cs3Q5MjqwaEoSfLMppCT0u2RGN+dyJX20mYuNVm+DTg5Vfc3VM4U
         eYuJ4xX6/2dFXVxYwWMm9xHjae5a3kqQjlX4syQ/cVziKs8H/Sr/SznRqnTxuBTo/3Lh
         vBHOcHvHKQOehFcun6wRx6Fa9PFMWCnMAeeY2FdPcf/Us9+8E5pK4fw1Jhsp6ySIpIF9
         IFExJ7JI2rP9/W5uWrnmL5fltbTHvGBofF8mSq+HkvSgieeHBxpPr9SyT9tpsJFebX2C
         NCtQ==
X-Gm-Message-State: AB4q+uFOV2037fqfmdpumS9B3bC0oXMS1e5zxQqU0LVR7qtk4Buv5j/t
	a0raYJoNshzHDbe0BZPTG1v6EkUvvAIBffHHS2Xiv2QA0QnUHWW3tYI1iZdvV0kZ8eYsPmDDeGs
	VgX3pFuQ=
X-Gm-Gg: AZFdTZcBFASRfZ39I6UhGdLNX7vCewkdlMssOSCQL/w2ELU/F3QrbgKzMMYU8Ww4Nub
	bjVM+697n37jFy++m5kwNPXp1dERtgcQd2HJRwCi185YqSCzkKoXgrEWhGxD0TWydaa+worQPxI
	dU1+fzRGBXY9565MoWReKfIPwtfuh88FOQ31x+l9o2hEhuWZ+1mo2bWDjxXSwBRJ6/+bmT9gZ1h
	cuOviIyr7MJAKtYR7WG8sZHosNBFwB18FJodpGdP0LzODyv7yOC0K6ffTqQQQ/qCGBGr5bBen7j
	lDQrJUg34J/zBzDtsbeSkkEVJNajPmkGjPPsw8rJB0Y0rX+0p91NrBnD2AKV1LjASFqZRI4Tq/i
	DJvgUo1mP80Q1wAn1aZXKH6qrsz5PFXuvhFFFiU0wvoCOhvdANQuBirX6lUF2eMm47CjHo3vZKp
	KXw7cEP3g1mE2f0TjKjpcojad3IulnDryJXs/eAkjPu95bTOpqE+o5a0mosaNgLNoRrVGsv7cPV
	f0DfZaCrb07wkall/KqX86WsY/6Omkt03avaYSSP+PMfemoi74DRyNwANYJH9ser7tlyK3ygpjw
	SYGlukadM2p+fmKOtxV7G77tyPgUB4jJF3PR7KAYPn/4XjofqF6C0ieGerTipFYWsc25Nlx6cAT
	CcPbTy4cy06Q2w7cOgYpQ+wHnit3w8O+FtW46kLTJfWbbreiZcQ8u4s66GQ==
X-Received: by 2002:a05:6820:c746:b0:71b:85a5:c1cf with SMTP id 006d021491bc7-73ac40f9fffmr19147368eaf.26.1798833788289;
        Fri, 01 Jan 2027 12:03:08 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:07 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 05/10] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:02:52 +0000
Message-ID: <20270101200257.2871077-6-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit aa744f9b77bf1b604b8cba9648cd487541c02113 upstream.

A read of a nonblocking signalfd ends with -EAGAIN after 127 signals that
the signalfd does not want. signalfd_notify() wakes the waitqueue for every
signal and without a mask. io_poll_check_events() then finds no event and
reissues the request, and each round uses up one of the APOLL_MAX_RETRY
attempts.

The reissue is for a request that io_poll_wake() removed from the waitqueue
and that nothing would wake again. It only removes a one-shot entry if the
wakeup has a mask. After a wakeup without one, the request is still queued
and can go on waiting, as a multishot request does.

Only reissue if an entry of the request is gone. A wakeup with a mask whose
event someone else took is still reissued and counted, and so is a file
that reports an event but cannot make progress.

Fixes: 6e5aedb9324a ("io_uring/poll: attempt request issue after racy poll wakeup")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Link: https://patch.msgid.link/20261228223547.67226-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has no local 'events' variable in io_poll_check_events(),
test req->apoll_events as the existing check does]
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index d89a4074535d..399ef0c5a0a7 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -258,6 +258,19 @@ static inline void io_poll_execute(struct io_kiocb *req, int res,
 		__io_poll_execute(req, res, tw_flags);
 }
 
+/*
+ * io_poll_wake() removes the entry of a one-shot poll that it got a mask for,
+ * but not one that was woken without a mask. Must own the request.
+ */
+static bool io_poll_still_queued(struct io_kiocb *req)
+{
+	struct io_poll *poll = io_poll_get_double(req);
+
+	if (poll && !READ_ONCE(poll->head))
+		return false;
+	return READ_ONCE(io_poll_get_single(req)->head);
+}
+
 /*
  * All poll tw should go through this. Checks for poll events, manages
  * references, does rewait, etc.
@@ -317,8 +330,12 @@ static int io_poll_check_events(struct io_kiocb *req, struct io_tw_state *ts)
 			 * should be safe and attempt a reissue.
 			 */
 			if (unlikely(!req->cqe.res)) {
-				/* Multishot armed need not reissue */
-				if (!(req->apoll_events & EPOLLONESHOT))
+				/*
+				 * Multishot armed need not reissue, and neither
+				 * does a request that no wakeup has removed.
+				 */
+				if (!(req->apoll_events & EPOLLONESHOT) ||
+				    io_poll_still_queued(req))
 					continue;
 				return IOU_POLL_REISSUE;
 			}
-- 
2.55.0

