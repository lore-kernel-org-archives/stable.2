Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833857;
	b=pawtsB1c4/l51xabsSu00/yWsM6K46+xEby947nbN+ZXI9qjOp+zUd/2Jds6rGTEc5+M
	 rhDaaaENAwx/LbDhThvrUaPSKGOHFYiNl2jccM8WhpMzGp+m2cakyxlNx2e/KUnzBj1SW
	 xHMCPjABTIn2B1VqjpyOuX3d5Qf+KkpW/MLjqe9M0AI5zSdp4oFf+xc2vnPkfemnQaoYq
	 FJhbqRKgjU1cX5E18y4ESye6ATyTN239PKbbyblrfc0qdbJh206FvDVJnNBgfefX5Q333
	 Qt7phZWWiewZ4vPLTJYCeB1KUi899FAe42cXk47zQa8S6rtvmPvEGtAVE9sJ37HJ3Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iPbdLEQrfnRgUtXj/vO8Nyn4nqUWfCLV9gOeLJUD84Y=;
	b=5korEU5KJvnGOl9fqD4NdZwHkURMtcLVYIEt/QrBw8O9IUTtwL6UyFiD623tO8xvZ5wI
	 YCCw5JEtHx0xA1OlE/zUETYg/HvNEQr6KiWO3WdJ66CISwDPHYHn5kNorxosbaje8rvx7
	 x5FFoW1kHWLsDB7jCZveJPcPZQd+yWjge+O/Upu8gheV2k+2Q6QtAhcjuvvOA0qwPXSzm
	 GVPuW4rVr0gSNoYAVpRbzwgk+sPhCnOfPsWmBWRU9bRdegh/UHPUGT5SyYKLIPyuTeUEg
	 FZW2RihYlUAmEjqjXvQdWyeV7luiCPT9qXvU0lxtVZP304/TEekIlEcR9hY9AJbYtxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Puz661Bf;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE20A606A686
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE20A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Puz661Bf
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-7324cbf47c8so4323578eaf.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833856; x=1799438656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iPbdLEQrfnRgUtXj/vO8Nyn4nqUWfCLV9gOeLJUD84Y=;
        b=Puz661BfbKT8itXLZiDY85evRKE6+hFzkLSkLL5VVvvBfaNfvXMsrQBM4ps6HGz6Bg
         DXMAN0j4UvLEVG8ErPgO5vnyewzwbKvZuInfhWaLRjDLpPS7bT7/ADLSKg0ElIn3ZXZV
         3Ed/yoghSevCE39pDCjdBfWFlglureQJuoNOC/4uvAg1Y6PNcikZy6b2/j3QUTVFTKJZ
         CR2Y1MGcW95xnNjM6zrpcbI29Hb3ZW3t0orcozl5lvB9DLdLmP76Rhwjw5iSDZ0b0qod
         pQSGNRwUk5+d7RA5pvwUZWjmE41wfbNr5CXkiRtpi3m/aReiqztp+kxm3B12NJy7jJyL
         dTiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833856; x=1799438656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iPbdLEQrfnRgUtXj/vO8Nyn4nqUWfCLV9gOeLJUD84Y=;
        b=I7OnpBA/w1FiSZ5MBeKtVuxHd1oE3oH+3KokLg9eZcBtCEpYdU+KF9/8CKoYCWV1AA
         Nw9R1iwMzwXwESRSvRroiYxJOElT21/C0oKhlhZLIPc1x20p/IzwdBEW0BqCINPgt1Cm
         MK6esx9RA2w+3yqyTveN7T7jT9Z64d4BYIh6D7ZK+4Tgj5jsJ46heoYNufUI5FrLQYSD
         8aPeZUP2ZDz3K0H+xbxu/8H+M28LvjvVmvzMV+p/Fmbwd3zH63RFXhar2b6AM2O+JP+/
         CMBNv9Hpv1mEh+Z+TyLYyavp5Lnr9h1EY3HvU04nrkzpiNiAGfYwWV8IrnG1Q5ytNJS7
         O5HA==
X-Gm-Message-State: AB4q+uHAWWuDKxFaUb1fk/xwNmzUVWw3k9YuymQJAigtXe6YWsCxo6S6
	hAV+wUR4v3IJ95u+Ir4wbE+mLJpIe/LPVYDjXIAjCsD95v1Jd+1talIJpJGDnkjf3pUNPIMb/gg
	ef0Jp5lA=
X-Gm-Gg: AZFdTZdfqbTwTCTT6STtYsog/vF8i7XDz4hBxB+CdIAlywk+flDN6PHVoyQ86wZqV5V
	V5XEpU7KFvXHZV/K97M1I/3nwj27PQo9FGac+WcBrm6yzc5CojxvEarCTSAf7A9hbz9erPXNOYj
	3+4x3U5/Gvco8Vl6HnL5k1pj9UJsZ36tyjOsbQHwyL7XwcnfPS0U+xrXoI3zppk4GB7l93rK+mE
	YhM/LQBBLEburd6jfKbiBFIB7Y7bKEy/Z0fdb4o54YadTJbr5uRyL4INpg1DWE55v3lnUzgBicg
	ou220ii3ZCmmZNvSmf4pHsUtZjGEVE3LGlkksOjQOp2XOiD1vQzdzBEc8w1Ecad2t7VoM4SsrGV
	FESBliJoIrZEYeohBbH1Evw2Up3eCNtpG6yQCs/5Ll2F3yaczzs1JYd1fu8MWijONKAaBOU+t8m
	I52hArXVV7ktyztTXz3ldg0ZtA4ooLXggOgSfNAEJ+XLlAxoKY4CHmZFQmakXJ1uVEKZqMW0JXl
	oq1vrFmEi83wlszXngZM+fmL13tKNNDE6YqMtA8GIkQ/RTYEU4GXPZkr5mvo5Cida1qAC4CC/9d
	JWe2rXrjWd0kNlegJ81TuPfiOOZ5hygwhdxgnOd/RO5uaJsM9/6UZ45QAA4wmBwqQK89Kj5g9iL
	GDIdejc8y0ATrqj7/ljJ1Ndr9Q+SMAyQ6TY/aO1Dv2uRiGpVhRLEGg6HIdZV3YHsDBItj/Fmzhz
	cuRsx+
X-Received: by 2002:a05:6820:1347:b0:714:6714:59ff with SMTP id 006d021491bc7-73abd9e101cmr26523959eaf.13.1798833855924;
        Fri, 01 Jan 2027 12:04:15 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 02/18] io_uring/net: send a blocking connect() that got -EAGAIN straight to io-wq
Date: Fri,  1 Jan 2027 20:03:54 +0000
Message-ID: <20270101200410.2880912-3-axboe@kernel.dk>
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
[axboe: 7.3 has no io_req_set_flags(), set the flag in req->flags
directly]
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/net.c                 | 6 ++++++
 io_uring/poll.c                | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 06c5b27d1594..9bbe9becaa23 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -621,6 +621,7 @@ enum {
 	REQ_F_IMPORT_BUFFER_BIT,
 	REQ_F_SQE_COPIED_BIT,
 	REQ_F_IOPOLL_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -716,6 +717,8 @@ enum {
 	REQ_F_SQE_COPIED	= IO_REQ_FLAG(REQ_F_SQE_COPIED_BIT),
 	/* request must be iopolled to completion (set in ->issue()) */
 	REQ_F_IOPOLL		= IO_REQ_FLAG(REQ_F_IOPOLL_BIT),
+	/* a poll on the file doesn't tell when to retry, use io-wq instead */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 struct io_tw_req {
diff --git a/io_uring/net.c b/io_uring/net.c
index 33622554b1a7..14f7357a480e 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1942,6 +1942,12 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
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
 		return -EAGAIN;
 	}
diff --git a/io_uring/poll.c b/io_uring/poll.c
index fc1800c7097b..bf7a23726d4f 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -743,7 +743,7 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 
 	if (!def->pollin && !def->pollout)
 		return IO_APOLL_ABORTED;
-	if (!io_file_can_poll(req))
+	if (!io_file_can_poll(req) || (req->flags & REQ_F_NO_APOLL))
 		return IO_APOLL_ABORTED;
 
 	if (def->pollin) {
-- 
2.55.0

