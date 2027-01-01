Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833767;
	b=szAQpCKMXGxyF9dtOnEckRcuoLnq3kxWyULSJ8KbGbYZCidsH72tXTZVzSagaA+pesUs
	 Bwm8EKjJoQnJJitDwPWIO7deMBrsrpHW7vNSj3QwFaBiIjXhPCYWarsydpnMbn8e1mBzL
	 NFBAoMUsQI5rvgUk17qHi6iDw7zVupOMrG1mE6Zt/rQleofHKnntnb/dZa8oInVf5z8/b
	 HN7vCQdAnigJJxbe1lvKrKdNgtdfJS9sQJjA25gkYslXK0fh1NduK3TfHuhC6l239tqCo
	 xD41f/wuGZH4H0i/TlHFHz1PVG/vk7QDcSqCBSldOo++3+eTAuCT+kKq0H6Fys+sAnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YQy+fJzNLiFYt0bWTklAlwiOduNPSWLQia0kEKa8X8k=;
	b=fHONBRZB8zHdZYWGwzhERaEr0MQrFw6iSXjmdpVrQVbe0V+P1wSsvv0d+QwLRJTt9iYL
	 mMplinb6kdZ0GaHTAE5mur7+8m7ZXx+/RXjcBt3+Jax8cjVfTasOkD0G+FaK6W1njp6+4
	 brl2FavHLYVGiYqJBS6ypYER1bXKYh+uh9mQuXDKnd8zyrRwpUlMcUHIBD2/PIGRSqRFg
	 SJkxTudc27mLRPmOEXYoqap1i7TNiaV9xlYozWGNhm0SRBaYuGg+otxmQL7dWPY2MnEmW
	 7ZMpM1BqFGIU/ALbNGEpqw5nBNhtvWo4uYJD7rM+xWyYYhKKw7zh02rIS2rgr9zI8zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WkIO9RI9;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D16A606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D16A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WkIO9RI9
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-531c6579714so1021090fac.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:02:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833766; x=1799438566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQy+fJzNLiFYt0bWTklAlwiOduNPSWLQia0kEKa8X8k=;
        b=WkIO9RI9DcuA8SdUO6NZYOo4WqGF+1J2xOmKbmdl2S2Wg37ObWbqFCeWVsCshjkkbI
         BQHpzb8V5wt1pjzhC8ne046ohFUd6D926etfB8+S9OOUAkzqCplyFsyzEnnF8pOGyCmb
         X5GMh8Alxv6Mq3YE7PkhPoXt9TlFvZot/Qv/CK6/cWdkTfa/Hkmpl+zQrHm3i5B/OkWB
         Zv/O/FAoBL0SM7SRpsTCt2PJyF7wBY4hufkWqnV6DETWSap4ChXEz1PpI+CS9zkGsbl6
         74uzkz1pHUya/pojRtcE+Llex3RuG9Fa33ZIC4D4meCOEP2aTI4VNgWK2XaPAlqPKHlB
         fnkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833766; x=1799438566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQy+fJzNLiFYt0bWTklAlwiOduNPSWLQia0kEKa8X8k=;
        b=hZCTspSl5i9M8AcKuWsGXEUxfu1nubhn0bz6u5LBXYSg8LYoeWAOJAL0asHcoH5GZx
         qdtHa6+PcskqOaGuSNe0j/xS2gSrpR2nPC5zbDjwA5zLha1WQO2Bv3Q4X06Cr0vYwkln
         lg737TKG7+YNW+2NT0nFWtKxbgCIVzjFQ9aM/J7k2kFoB3zUO/GYXRcGbvRP3d4Oi8kz
         N1NA5JLI2vSIEOhLYI3RFUtVdPma/h2DYW28BKIornke+13otinHms6Pqo765qmm9e7a
         9IZQJFLoeNK9hTs0NN5Mqfcn0uRrLm7sjU5ujRpLJU8lCBXdcS5tpyBFrSbHKqkZnWo7
         5EwQ==
X-Gm-Message-State: AB4q+uE1TR9nE70tA/UX8NThHbD43V65P6dIHU/xZVqeWEk2z6oXwLAu
	hIuQBvqZ/TUE/CIZVccH63h7urEHIxggepE5NPNE/X1IvSpjgq5EnKzzn5icmgq9rG3QSmvqdtw
	x99KcDT4=
X-Gm-Gg: AZFdTZfzboCKAAjJPMXjRcksx+jg9DUNgraIZd2s6i4U9GY2kZqX/r02kha2b6H2uwE
	JMzbZjLow2obGbImWQsl6hBbQ6lzH/oLpMZVQtGr7TV35V7VU1rhuEIHVSLnG94cBp1J62ZkYeJ
	BhJhtfL0uSz05+1Wjx30LxRUxo9T9IJq4/I81WWZpGlYYFmxoO0aOIIHun9rTlfKQvSrQJRC2/Y
	VZp5pTjwF/76/Mr3O4T/KXnuRFEiWiCv9to+Ri72aSfJGEywSaKtdG9VOEPpgKzrk2JZcc7VvpC
	u3YbcP79/OXn9IiwxDsjMOCxRFk6wBdeMVihvS0+u0wiNSNwnZpMMVayTTc6nhYICq7sDtfe6Ur
	ig2SXIQ3DA5uhbRSEjWsW7nDmkVkoKPKitXKR3pu7zAdZJxl67omzcoOg0gHwUj7zUiF9FbmH7a
	pe5GWlHuWDnb+eRrwiVw9ztJWtW9Bqbz+uaozY3656HTsMLhQ1qsLzNtKf4vQj/u1oajEaqEXA7
	XJIEZRQteZs5f+1dZOiwIxG0pNPsYHSFmRb8toi35uZLeTBWKo7UnLapmSZTtr+MrJSY1/jvbkg
	e9et0nhipbSwjSI4zHaksC7ltwJ+8OZYZ9Yv0cQg1yYht/SMsOxr1D+9TuZ8zWbmCsgWgyIahuz
	wuyw+82JvR0tL0wnuxDXxyA4LkF6fv9o0oOb/qqD2ZeAKFK0N4bTyJ2F4Xw==
X-Received: by 2002:a05:687c:4291:20b0:51b:3201:976b with SMTP id 586e51a60fabf-51b3201ec73mr16815406fac.7.1798833766050;
        Fri, 01 Jan 2027 12:02:46 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 4/9] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:02:30 +0000
Message-ID: <20270101200235.2868480-5-axboe@kernel.dk>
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
[axboe: 6.1 has no local 'events' variable in io_poll_check_events(),
test req->apoll_events as the existing check does]
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 4175e71fca99..a4e90ac75df5 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -238,6 +238,19 @@ enum {
 	IOU_POLL_REISSUE = 3,
 };
 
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
@@ -295,8 +308,12 @@ static int io_poll_check_events(struct io_kiocb *req, bool *locked)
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

