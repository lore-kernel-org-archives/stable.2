Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833788;
	b=qQHFbr4Mz4QdzxgrRNBPDnvm73l2sAxp4ACBEbfPHFM87xi4jddwNx7UfY9WJlGWnODS
	 9K1QpTWDYM8YZAZCILmOpkEqS0DzRPMnY9nCps8Vbbx5oVdoKuB3r4ziR7OGwUH1Z63u9
	 zY3MOGhiHGERC6zXWG+X9bSNNSs7PhthICIc2yclvv5bTiK3kRa6Sqf1eqT5TOqYPDqUq
	 mH/pLFjdzqw5iusNoWrGOFqsuTSwAK7KjhxunGak5CMqKkqjgIgjDBXGn486AGMDEZjxd
	 dFJjQWH1855Q09B3c/bcG9vs8geOKx6uuk73YwthUBoK+30lcrxOyRPfIrV9027LMbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fiEehcyA313XC9mMz+YU/OGtnl2gCDR8Uxoteicb++o=;
	b=uTrY7ddfQew9W12yqn9qkPjTQ/d4+F7rDHvxITw/VaHt/VlmoNlGfKk1fQPJMNYO3t+k
	 iI4JRgkPO90ShimJXiyDmjMHDXa/mcmlgB7FYFSbxpbd7A9v5wBKR5SsXh/2c9KraFi8O
	 J4fG5hsR5Z4ypgxgQukXZJ4TfeG/oQGWb48LHhQxUMQ79XNRxejK3I/UiM2nrmEiIhQPG
	 oy4231IosRilHwlhFv/jmi9amusRfptxBOXkzJ5qTpC8vmZMSItVhvgA+93cnxebpdH5w
	 s/bs+m5zR8dC39sSqpD1Mjib6YieDiraOUGvU+1yBK5TxKvtGre5DBouCV1jvJcaSRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xAP1RwNr;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1895606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1895606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xAP1RwNr
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86649c36fa0so7819694a34.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833787; x=1799438587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fiEehcyA313XC9mMz+YU/OGtnl2gCDR8Uxoteicb++o=;
        b=xAP1RwNrELna5N+Fm3xJeNcJ44KbBm7/NR9O76iJNx55xyWGLuReYm8F3hSdcWeOM9
         s0xzl31er2xrxbpjhtp1ebL/73qofHWqXdQGvDcVJNjCYBRXUqzWM7XVgx+5CHXDODLa
         pQFWdsbN+XxlOvaTTUf/le1nXhGsOBKSiGB2g0wqiwrzMH7ph6cmg15eQyGK+LJ/nwIm
         8VW3mz+UC0dkdgzbYSLUNHA+YDSQAKqtdqTLV43v7WlfN9LpZe2qXybwLPcA+TD4tpq4
         ZYarhxq0DtplvyzDsup1lhbdc9V+9P/D4MkPQTyPHc3wzQJolO/MM7iU8Tb9BtQNwCfY
         P79A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833787; x=1799438587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fiEehcyA313XC9mMz+YU/OGtnl2gCDR8Uxoteicb++o=;
        b=Cco7fblDi8Vdi/gPOTTCG+yUzuAPeGGpmfbKB5yEasEmCYdBWe9lHEfBF9Jxe90cD5
         A6iwtDK5yyarclS0dN387/0I76OBOaH+1jqb4PmIedRUG1R4UQsv34IkWuEawws/NmDn
         Wxf9zp1wXIBSMBNJTTbn6aGh5JUWnZTaxgEfEa26cr6B/Nkbd8UNoPcL5OzmH0lrXi1g
         aQIFj/lD0k6EdZOyxMteqYxj49TNgBppIjTIdv4xzUCYXz8pJgCaELecbxCRoSWyGur4
         y3U1FPvRbDkXaYwKsaoHdVqX9vrWly6cO99OoPNvtR/1NIHUd4zEn5yeYii9XsVD9UQG
         fIqw==
X-Gm-Message-State: AB4q+uFNGA9nTDba6F4BNudOeY4Q4JCyF2W/X1nKXlCfEIfltcvjnd0P
	yVfbHCi/2L5mVVzsCKWvwHbEcTJ8TBErsJ9b5Uk+WUw49d/I6d/i7YeErEGbJz6VmsR6C69Sppx
	G/4HbZ6s=
X-Gm-Gg: AZFdTZdgKupKRbasQhnz/PTud2M5E1sUzmpTRibnPxwgXDvxmg8TXtKqfPqgJ0KKQOk
	NV5D8fRBoaG/OddkyWh39A1mNeBoOixhvlna64z1mDU5pEOok5zORAXfR9IA8DTl3tCH20a+ZPK
	I5aE/Q3vF4SyY3GIGxqbc5NaEAeVsbC+p5fcTPdNeVPsPva9yINVqm3wADdhN9vJNstZb1W3+gF
	Dz5RKAUGcjxBDRJCb7Jvl4rCHQ9YRJhRJxwB3932r0sd0Idl9dQiDq8XLH9B9YQPhfEPznOpXVs
	I+TgAzC8OPguxWQg5jvU/h4//KikOOlkgR70nIFGO18r1pJ0cE6Yc4HR11Vs3ncR7vbz7nkq4Ya
	h0q1UAoEBKlOCOuMyWoeeLqETLzo5e1EgA5WK9dRkBBKTHK7jOINHi8nhHJv+w7jFZy75ijpxlg
	iQKADo14mDb2HUEEmOwI0chovhDvgaJfJajSSjbnv5xNHjQNqoGp1gsXRdJFpqFVjTWy0TtXGJJ
	T35hLjl4mH/9np9RrrtrC/yenACCiTYduFrFYwDrMsc0/gWQ5H1g1lG2Uf1icW2FUcdhr0OE5ST
	z3mD353pLuyjAAXmzMSA1NPz924lNrGSMumveh7/dOQJuPkdMoMoOIJLR0FPgsgcY9KEHFJl6IH
	Fmw9D6kUmHp5WpCazRZOM4DxfwAzNTM8wKvCnyGFL0SHGo9znfV2kf551nQ==
X-Received: by 2002:a05:6830:440a:b0:862:af88:e9bb with SMTP id 46e09a7af769-8667b123ec4mr22580227a34.1.1798833786727;
        Fri, 01 Jan 2027 12:03:06 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 04/10] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:02:51 +0000
Message-ID: <20270101200257.2871077-5-axboe@kernel.dk>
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

From: Kavish Sathia <kavishwer2301@gmail.com>

Commit 956777df0039358d52c33697e426effef25dd127 upstream.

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
Link: https://patch.msgid.link/20261219122836.62140-1-kavishwer2301@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/poll.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index f83d1ea76c8a..d89a4074535d 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -485,8 +485,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				req->flags &= ~REQ_F_SINGLE_POLL;
 		}
 		__io_poll_execute(req, mask, IOU_F_TWQ_IN_WAKE);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */
-- 
2.55.0

