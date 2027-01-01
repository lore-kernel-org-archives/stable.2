Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833876;
	b=147SNmg4P9t04ajk5coUSypkNDDkXA3hqRB6AmNqDOIzUvcCaOWo0WsiDcgRIzv+923x
	 0/iqfTErxUQHg4Yr0pZa8VwMBsFkUhuk0II2NUgO6Y6V+7V+ts6Tv3j/tW4/UPZ0Jdbv/
	 CIC+8NVcNQFQ+Vb91a/NPBkgXwACMTF7Bizu8sx9eFj3irk4dDxpY5vH9RTrawN260hLL
	 o6+r1gHTw169qQHmun+ZQa4qmzenqhinS2MoeSHqAItxEoS/apbUV8EVZxnxiLbPJQNio
	 uDKPQLHWRJstEFu1oPS9hM/RHTFXtHwZVl0zNEw7DbNZATMhEow+H9GNyhL4KWJY2MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p0SyTYmL+NJiaOH4P7SsLgNpOHommaAyZHeN6KgI57M=;
	b=KUKRSqrtoXx6deVHweTq4/6mvmtlPKLoFtW44TCQNC52cYpjdVQF7uManUa2L3zKB2Vb
	 cBWAY+UByFFVM700xCPao7GbKZfypdKhwrXRKH7tlKUnQ2oKbqG5SUIW668D0I3kxa1X6
	 /i7FISIzJ9UBy/Ai+5zQk1JqPPC4Ygrlqdwok0MAHBRHsM6ixTcrlfFR7qYQmvdlGOPTD
	 Md5WrIBHjEKaNm0krZowZGx1T7gyqWrojGmzlMmzIigq7HSobEBj32O2gG7rUiunbVt2q
	 MgBS6StxPEixomyfOD4d76WWlE1zFaLFfhMdzOHQjvZ8PVVpx3A1ikAEr4ZKAb1C2jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PfhSjNY2;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE2B606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE2B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PfhSjNY2
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-868a694e321so232243a34.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833875; x=1799438675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0SyTYmL+NJiaOH4P7SsLgNpOHommaAyZHeN6KgI57M=;
        b=PfhSjNY2g39B/oN350ktrAU7m4OKDboabRxzeU3r9n35F8NYavwes/xPVYtKMiEhb6
         9GXdm6qXnGbA6rAqgUNVVfeUf3Wazl+5f7r73YR2RaOszNaMYlNu40eOWzT0NSk9/pVJ
         ZpaxbYDcvCfLG5BMXkzxuVd61C8QaJBdH1rNMOTfKpKgmKU1LE7SBloBLlW1EMBF3glC
         sEoZZmDhSWFmIRUe+frh3N83+7ueDikHNroMOpCpmaVJ0W43Tpn2rco7QNf6P8wyt0+8
         WBwT2hRyAQbJF86Vfft0wv0r2XgL+f6fzqa6NOZstHO602urYLZf1muwf8dV7BfgoBDP
         Toag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833875; x=1799438675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0SyTYmL+NJiaOH4P7SsLgNpOHommaAyZHeN6KgI57M=;
        b=fxtBxSxamwqZ6W6J08/19pfSboHtEwKPdjKwHw1iLvlH1TC4laY8/cyzuXjeWAYaD3
         5LPkSFfz5k4SgXbJUvuOvzjcP2yUnAlxvJFJty6K/kOaXjp+vgeI6YzZNze7E/oJMbvl
         iFpa+RIJgpFy9b+KFNKIv1vLHXW5pFakYPZZ4eR/4gghRzxuuDOle7jEzfjz0rhuNzbO
         gqNsweY41ZjNXBJlOt1aqbZuB7qk703aJl443XZoQk/7jW/SPr5OJbARQspBF7evEbM5
         6IEp4zjuoJGL3qW8RCXKNErEuGuuWBWfi49wntNFu2oYwzh3X8vTYgbs7oP3eaf17vnK
         8OPQ==
X-Gm-Message-State: AB4q+uGChSwRvvomQRtxPEudgxSgo9lvVBeQnWfFY10ZtDEjgOx2JWF2
	tt6q8fVnrDlm1Tv+IqdY5lpxgJlQDgkk0nIb8L8VKlrApTUhM1xJ8YQKMes1WD3tQYNbphhf9wI
	kmEVWE74=
X-Gm-Gg: AZFdTZems7iZlYQSZe33/r/Uwc8XxXsr3IH07q00hexpVdouQoBOqlvRQUemJnvY8dj
	JHBcYjF71l+ZTjKtxUvSkz+cU/nMoJCgD3FwFUjr2UDCPYqgTW7Zrqub73zG+JFOAZdsbPPjL/R
	kY2TGIwk8xJSpR8cykhV8594ThcyXqZOKXEVy3sBRt3x4mQ+nSTNFQL06rUyadIInSPIxthAlTo
	sna1rz47bf72+Vj0mFI1iaR4QZL52axvri8HE2UCxOcTu7qvhuHS1j5Pi3vidTeBzYJJYZzWlPq
	VGxu0qn77ny5GK77KJh4EgP5wQ+smPQ9F3URHZUEm80n/iT80mU7CShRj2d/fviEViPMpqhODyW
	tg5J4bOeH8V6AjCdb6pOi2ax+x/otwgUA8ne0Ob2Aiaed9iP9tet+gUvSQ/jYucN9GMdQB5Yuf4
	xP6f2w6erIJfLCisTGypXrrJS3mhskNmk6VVk0JN3RS4GM/dLf1yDrtlxjzcMMlaW4chkpeq8Zv
	KQ7iP7j7qpPp1DDrTtzRK/NoHgkztyPaMT9HmoBv3vwnv1KSTmB2sU8lroTa7uYDg1X6hncwFYH
	ixIhWGewsf96ajJD1KT90+Jgd0j5wf880X3mTTsMo/B1CqXX2YDX6Gl5iL3uucnsEbuaCf5uf3i
	q9f1GBNwgUeeSRM/jrRdrNLA2M4TQ0nAgGQw3ueTDyyXFcfs6Tgcqe2+YjeVJpfQoE5C7LBCQ+k
	ZwGMo=
X-Received: by 2002:a05:6830:44a6:b0:866:58b0:e6bb with SMTP id 46e09a7af769-8668405b402mr27490688a34.27.1798833875000;
        Fri, 01 Jan 2027 12:04:35 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 13/18] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:04:05 +0000
Message-ID: <20270101200410.2880912-14-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 39967e4734eb..5146439772e2 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -241,6 +241,19 @@ static inline void io_poll_execute(struct io_kiocb *req, int res,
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
@@ -303,8 +316,12 @@ static int io_poll_check_events(struct io_kiocb *req, io_tw_token_t tw)
 			 * should be safe and attempt a reissue.
 			 */
 			if (unlikely(!req->cqe.res)) {
-				/* Multishot armed need not reissue */
-				if (!(events & EPOLLONESHOT))
+				/*
+				 * Multishot armed need not reissue, and neither
+				 * does a request that no wakeup has removed.
+				 */
+				if (!(events & EPOLLONESHOT) ||
+				    io_poll_still_queued(req))
 					continue;
 				return IOU_POLL_REISSUE;
 			}
-- 
2.55.0

