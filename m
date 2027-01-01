Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833830;
	b=WnlEuX82Ob+POdR086kDKA6jyrjxwpeDBrSTrsQOGwYHZpAKQ6y+aO0/4bgiM0MfqiSa
	 foW5mJDQAoFYmqqPBcGiH8gkh16Shf2K5/1NWBKG0MmvDbYx8f5O9fGip4NT1OnjKbS5E
	 BR/OvtpSvalWEZtFbQ04KqEulWm6yxD35ONACZh0EbvyMrubtDQVw+dU4at1JGVopvPoZ
	 CePMoPEZvWyHH/yoCMsF4UeyQHOe4XFxWEmN0J+EYxx+61SZkbXpx+fLl+fTSSsXfaOTb
	 D5IUp/mIYrJYTPgnqAbqq3dP/FgI1fqiUBdQp4F4m3DnUE//7t0Nyl4wdUAy799xCrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bBwsaQAeIS0ZXB+Mqu0sSnN2VMybEu2S7W+xAb7wj90=;
	b=PjSFoy+IDoLc2b7HgnfHcv092cojX+/ouwFQfOd3srVABcmPW6rvXrQAi78ygAuAZ1Xp
	 Ip4AuQRfjt2IX69p7BwcW1+oxOQqtQUjnpxJOjo0MC+85xleaR+poaHvTRnw7Grqw/hAq
	 Gw/Jrbwh8mYHYd72tu7/95iTeLQ+Tx5mmbzz+IKSOjKQmMPkWViH2gYDERzVJxrKmERcU
	 QHVBU4CvW5B04y++VlreXtd9iIy6zhx+YoJuXDXoSY+gISJ70LwShA600Xeen1ZNAedQf
	 uHyvAxUrRzuvJqPDSxNizteNyfWFWidP7ty//mXNYH0aSs+tVrzm8soIn/gnfzR3+6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="hAr/KG73";
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A606606A686
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A606606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hAr/KG73
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-76652d8f903so288698eaf.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833829; x=1799438629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBwsaQAeIS0ZXB+Mqu0sSnN2VMybEu2S7W+xAb7wj90=;
        b=hAr/KG73z8RknC+XqKihi3+gyXalEq+w+e2MamMDWNtigMMSL/5aOuseWKK5eHrjeV
         /XQ+MNHoGUE9iDuinB9GIZVAEBT9zlWhwsqNbt2jRx8TELNThfMwgHTUrUvJSYSBSOZe
         QR0xn6nGqHZmbF+TTCxKBolDgg3Cstje+SFrpDrVtadlWPJwV2N122q3O0IRFNVu28RT
         mHEIsykW34oH2ts2zFXiwzhx3e8SvpMUp/rIsC2VpB+EOoqNsGStCwlu6psMUPP3U72j
         BzbbyC9KvOKkjdbkjTmC1N1IWrSk/JfP9xpsLsyFF4x9ZFbSFhiwz4SwPY14JFoNHQim
         v55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833829; x=1799438629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bBwsaQAeIS0ZXB+Mqu0sSnN2VMybEu2S7W+xAb7wj90=;
        b=pta25i5gJ6l4bu2Hc2RTcfzf9Cg8OdlSunZY/uKI2xx8lPHkbPAs0pea4g5qmQlNBC
         JNKGz5IXt//0CMzyqWeoNOrYTCxcHHUwQVpGxlo5KMCq07hMw2gwcEajSPIygAvJzikd
         NSZ587MJtx056vJTC5CTk7O6OACta4fmIgW4pSkmQK0E0+JtwfNFj5Cibnzy/mUNL7IP
         jQA2j+2ilidOb3WF0aJxJ273PeTKwhEUl5NnasgmwzyqQJLIE24gSQni7KjdtdR15IuH
         HEgGXB01EuL8PnoK6eB8ZI8YTsUHA/1RgDwts82KReSeFIKEPGGroT8EpYt2Z7N/I9Zb
         Q7kw==
X-Gm-Message-State: AB4q+uG/ohgnUHCwQafiUdD1ZQdbrgUquTgY9uHhAknM+4Vy6Gf5lXGg
	4A89cUdBvrqpYVngC0R9+BWzQbnqa6MNlyoeBcEK0XiM8fzz4z3RqnDupOYSqzfFte8ZAWio0HJ
	rBssLwWM=
X-Gm-Gg: AZFdTZcFwgjZZsPq2d5hNEEzH4JdBbt8xCfubAItauMcS0eELZE01i8CKInGEzpB9GU
	J12aPo5M/uA2RGrWyeqyrpJKXzipzM2oAUXKgxs+EgZMQdnjWOv9ohYOA8+ark8UJ8+f41uh11Z
	fBHjOOzIaKukfHZT1MT3lpSSkvtwquHtIlWShj72rEOTibaDVPO8wAHBLqjAYYhvCn8c0crYghJ
	0bkkurDIbDUz8GA8kZ4mVv52EyCHvPl/SPpzGJyLszWPpicdIo95Sgsqoyq1ZXtPjg++k93hlPy
	BJeF7+ZD9zwgsHthtMkxgfPaW9Z9ibfSHQIo8ExI/OYavClNnshDBqawUbfZuWuJNF2wXI7iRWF
	HuSDfTAuNIO7gkXVG7ao+VOU7Sg+SZQPJ03+LeyyopUFYq6fmUsM7huJQk8FwYPP2VNXzg0XzZc
	rKApRvEhUgm8ljXMPaKI9uOXw3BlHvrsSttkm5JzEPYz+7rH5YJYRC8raVXzkuJIZEhznYteN8Z
	81UYpUhdoGh+mRClQswmHMrv1VLh5NYPG/NbuENws1WG4J1kaGOQ9NriKTJWQlEeyxjPheFWMNB
	9ZGJzwZFjaZ6KGzEGvc2iqmxBO+Mky5mNuvWCTywkSq0eftcyv1SkFZZ1sbBYsp/H0ezCCm24Mb
	sXczZbkTA7VpvWKPVul5mEkZF3wVyYzZo62JZLAXRXfnEy42D6bUqErsfug==
X-Received: by 2002:a05:6820:f04:b0:71a:e389:925d with SMTP id 006d021491bc7-73ac7e903dcmr24498982eaf.74.1798833828992;
        Fri, 01 Jan 2027 12:03:48 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 03/13] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:03:30 +0000
Message-ID: <20270101200340.2877106-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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
index 8be915a49f6a..68f18778b9b3 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -450,8 +450,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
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

