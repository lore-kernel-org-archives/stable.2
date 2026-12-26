Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254937;
	b=rUDg/EXBlXUTv1RpHMdVR9wXfpAQwsWHKGAExYWqCnr8cKJdzUHZYZvnYA9CEV3APjHe
	 baVQ8DSClO73EZGVVDrqke5cWRBs6SZDHFSPY1VXlkbkuLR1n88hnKLaLOHhH//64Mwm1
	 QXFwrqb9eoAcSyZIX7zVslTmISJ4Yk+VPlAKyARQajfIugYZxd+DXuunqEnLLHrlt9Xot
	 09WJTVgCv9+uWXybk8Zj95qZMd04hbQ1QPzyulsNIXPg4Nu5zpOCCaoRTM4LR+Q2GryLi
	 H7axmH+pInDf4KrFx5fva3aVOFr8/Yo1iMycNtXR2hpT2RswEPhzLNE7o5AM0Alhy4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jXd6H8q9tjULl8248JBa7FeFyb8JjAfNbMGlzpJgNc4=;
	b=jBdgAvGCFQXubIVA91Hf1Ob5lEqNixWS6jfzKgSdsstF3v/vXbR9fv9cJhc1l6sgc969
	 uk4hzluA3OjmFnGLQp0TDArALfOppWcJBKBy7jyoK7F7yd5ZutWOT1ipHhyTc3wuykLng
	 pVSP6G5SHEwWrT8pmUBdiTBv6MxIwXzXDyAbsrQIIKZ1oCPH/ziqlRCs3ucQ8XsZP1yN3
	 qqGe6sD82urNYwdbfORVmI4YqpRkueRtroLOaUXeDWVGx14Owjcs9KdMXw8zmt8NXIR/e
	 TPrF6hfVxOo0GUubApTDyRDr8Dj/3KoE79Xg1LOhlu+rOdWydQS1zdlvcJnRcqBVjVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="LJ4zgAj/";
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27014606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27014606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LJ4zgAj/
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-582f41d47d0so2246701b6e.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254935; x=1798859735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXd6H8q9tjULl8248JBa7FeFyb8JjAfNbMGlzpJgNc4=;
        b=LJ4zgAj/f2OiL0XEj1kF993zdaB++GwWJRzxxMiVvmoEaerJwbERA/AUPjtXpp9yXa
         B5PxoVbhS/VOdpNdhYKFAjbGxdS5pt8TiZ71RQN4NT2v0afIARox+1tkcI2sjaXtzdN2
         2W8AMUZm9FVTP/HpyHZUs+bgZjDBPXFEyFVjmGkkzvczXWax01HCOWl5YKPCjU45vBfG
         ZmU20dJKtoKM8adEVRU0ZhpBEV1nOB6COHRMR3nIux2ceqGYnMS6iUb0U3E0PFbr3hVB
         QhBFovAe9Fu/FuAhqJttdzxfLm74uGLaynK46lQIS9DgvMI0t+TcLtPLmfxrzGAA26gD
         3NMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254935; x=1798859735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXd6H8q9tjULl8248JBa7FeFyb8JjAfNbMGlzpJgNc4=;
        b=zDja8cidlgDa+HAsBYg9bU66hQqwmUjSqLSTkRA253ODfNhSLGjEe2dlzPKfljQWfO
         bC9vaZjh70Y/FsoPGSTBPBK8Q7GtF4vbDSYFw+WZ8h+bq/n8lAxIb4++JrlDuquUWLRt
         T3Dhwh48ykHrDOnPpk7XL/vbixNgL5L1JD7HvmXIMWjqsrxuJED5BeSPOFo0PcUQKGid
         xmQhKXolSEScC1MpFW3auwn5r7AueF1m+cUQqs7KExgWJFEdDxEGodxST6yciTlUPHAr
         o74Tjxwz2U74eSwU/gkbAXpQGg9ZY0csgMyg05jgSFoqoZOUL9NYD0YLRISK4Th4fg/P
         3wdA==
X-Gm-Message-State: AB4q+uHX4ghlH5VryU84cQ0XjRVa8CdY/N4GaAR8kwzNcxnaiEGvJ0Nj
	EhKRJOk1/cUjYX+tt2LBwzZixLbJwIdt4j4O17TquO8UyCiVn+6aKoRFP7R48NB7NPTn8GBIGbb
	iXREGkmI=
X-Gm-Gg: AZFdTZe1kIfxylq52ri85pUMIH6UYLjY023f8SgW6dRsicQJg0nrONRzjr0Q6qIqg/m
	dIaDm5twhe1z4SyuRtI4bgZ0eVM8uV9H85LLREdSkMChBvdggkbmE1PMj2K8ENZ9GxJfN1weACi
	/Gn2Ie6iRJekXIKOeH3fFvKR0G4T5kTeMFwaN3Id5ZzfZX2GMGo+VePVZWA1vpgkd7NeVq12lfW
	IGH3wiFP/ym1Pn3eEFyvhTNBW/VL4DoWtKBsCg56fn7iQbytUXZBCqmKFw71jBEH3yDxZJE14lv
	2ATqEK/GdpP6kZYst57JXHatbQtgLqC/juasdKmipvxt18MTdhADo35eNyl9HKp0Y6mQQcvxf41
	p0MYMuc5XsMwZTHtvdhlRPVBbtRdiA0RL5ZDugo1KfBU0ITCGbWos0EPN6lqU0Q27KKJ8btL1Xs
	zGjQpKg4g8ajIRdITj3jP3vdILNi2yH/dtfapsqz2WEZqUONcAsG2lTh8IhOYESkwCdorMuCqSC
	TGGCzlNh2t0IjaxemjxDcEJdqUgPN9FtVrkAwrpyGxl9b3UWb6WoxXd10Fe4AHfO7jtNeWGjP76
	S49KcDmZxZbAHNJuAoky4DaXFtL9Is1z98GHil2TwJYKam6jy/yhJe2O7XQaL3ZVc0Q5O7wsTPn
	TNwyBoX6+/Sh7vw9FlGZIKoENCGsefdB/xTRYKXqc1Jveg9Fzc9KbjeUw8iUIh9gsaU7sO7N/tJ
	Y3eD8=
X-Received: by 2002:a05:6808:15a2:b0:574:f857:6554 with SMTP id 5614622812f47-589a2727e2bmr10701223b6e.12.1798254935122;
        Fri, 25 Dec 2026 19:15:35 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 05/17] io_uring/net: cap a non-bundle multishot recv at the remaining limit
Date: Sat, 26 Dec 2026 03:15:07 +0000
Message-ID: <20261226031519.3145372-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 7b60ba6c09720e1c730f759b46654713fc3091ef upstream.

For IORING_OP_RECV with IORING_RECV_MULTISHOT, sqe->optlen limits the
total number of bytes the request receives. The bundle path caps each
receive at what is left of the limit. The non-bundle path receives up
to sqe->len bytes into the selected buffer, or up to the buffer size if
sqe->len is 0 or larger, so the last receive can go over the limit by
almost a whole buffer. With sqe->len 0, a limit of 100, 4096-byte
provided buffers and 8192 bytes queued, the request posts one 4096-byte
CQE.

Cap the non-bundle length the same way. On a datagram socket, the
datagram that crosses the limit is then cut at the limit and the rest
of it is dropped, as on the bundle path.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 0ebc9a7ecf6a ("io_uring/net: Support multishot receive len cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261206042127.2023162-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index a0be9d52ad0a..7ea1d6242d95 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1209,6 +1209,9 @@ static int io_recv_buf_select(struct io_kiocb *req, struct io_async_msghdr *kmsg
 		len = arg.out_len;
 	} else {
 		len = sel->val;
+		/* if mshot limited, ensure we don't go over */
+		if (sr->flags & IORING_RECV_MSHOT_LIM)
+			len = min_not_zero(len, sr->mshot_total_len);
 
 		*sel = io_buffer_select(req, &len, sr->buf_group, issue_flags);
 		if (!sel->addr)
-- 
2.55.0

