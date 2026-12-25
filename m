Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168900;
	b=wQlehgJ85FrtDRKGy3Kmdl8ewcTrC/jJlJiorzX2pgZ4ZMvYGcLYOtDaGJ9jdbR8l8tF
	 XrA7fO88B5M0NxdHsT9+c5RSFS6qmMq9xb77hepUzwKAacGtNS5+H5HwvqdYFTTqCfua3
	 Xnce0FGiWtFKPYAHDlKLrlMhZECeh6PBM2QsH4lKDrtwGjgzE6iWKPMqE7PqYK6s514zq
	 Ui/2eQFAWKIhB5hWkAfbsuyNZv6xcH+ijUFF/In7nUV7Vg0+UNjHzJp2wx+PmLrkn8A1S
	 blMrbpwh4Oh1j9TmpI0eeHRLq4CE5B9q2px3JBzLP0RfRRcScl9a/vvclIgDP/+lScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1vAMcr88mLia33LlHhPVbo1xawdoKrVPXWRL9TXb8kg=;
	b=2orL26YXdJmnVdEyzHJYRO2/c6ssOYECDu9Ex8hpnRrdV1TPXAvB6R3a0/zywT/BN/2K
	 guqRC379rKhxMP6N4bzznDtPwiR5QsB98hoGjAWfWMkunGpxApQOQIWtLZLgwirdm2liV
	 /PzBeoUODqkB/c//QtuLXK45yOQ8aycLS5rFAoe9kTdxxtmQy5drFZGnHa61MtPcIfLHp
	 XPVrOozQi/dJhZnlGJ4OxiQC/zU7a6RY1/9kcKfofwsrc0oR9oZLLF062fnpUFLR+In0j
	 HtZsE21m4xGBYu2jyNonvC1apyG91HR6yAkcePbVM1MXMJTiv/A7O1p73xJTn/QibbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=Y0iZXJm3;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8278E606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 03:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8278E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=Y0iZXJm3
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa42d64daso5351302eec.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 19:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1798168900; x=1798773700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vAMcr88mLia33LlHhPVbo1xawdoKrVPXWRL9TXb8kg=;
        b=Y0iZXJm31qncLtXSPEtcAdYKnqvzlXOUaupSsMUdfJ6LGtriJSj7B4o28zBSD977+S
         KbmCzIei84TEqTx0mNWXiXY1xRU8P8UkT0pNwabK8phqp+V0Dc7+yYvpGS8mHvvsNbiX
         L3FhvDbjfdUJ1PtCIKYOtSqwTNdK65+9FJKbg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798168900; x=1798773700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vAMcr88mLia33LlHhPVbo1xawdoKrVPXWRL9TXb8kg=;
        b=e6Euz32inmtBsABoeotm17QFmhaIp2rhyRraDmg/9uRmpTf3Z/qASBOOaaCc+eVROy
         mV2fiWrv1aaTsBoEBz/VZWG04Vvav/1QfDBGaYh7WGHjWUulZoaqUiWf4DoxHCAbXcTo
         pqOjc81TRd6NeI+5OdqLHQ/Bxe1aDlV0Dv1eik8iqJl3S5ffaBlfHc309Z2pS6c/kHAA
         Q2XUoqEELkWFBlZnWtlkt+onjQERaRk2/L+LoHIgTqzw0O5Gm4SSYXKAVrlLpkzFBJvW
         fgm309yib0DcqSgrUGXbjH/koVjQ3/3Aj4WU4FZSVIDjGvm+FUx0qArxYjDsfgwkqSIW
         Fbkg==
X-Forwarded-Encrypted: i=1; AL+hErGvS/uX3F7EPjKPPc/n8j9jJUMHRcxa3O6YSibxBjOX3YbEiaU4AaYGU5Fb+PGyMhfdTJQrbxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTsFNdSwEM0G6zvUlkO9sp0XtzgdoP3AEViA2M+TAnCeWaIlJB
	uW0ox1qDKQJlrFp3jwHSPi88NTL2/YfZ2r3YwkHBefrnLuDpDvFiYrkhgoUpyntY3sw=
X-Gm-Gg: AZFdTZcczpAxafOH+YsWIuVoBm/zlQBhqo6NYQlTheZrnTslBfEJIB13zOigd72TvM5
	kKlqi99H83jIPgxDzZ2VixgfVNV1O4P9X2rQ0a3FuG0eluvbFPF4pay4eh4hAmixk/w4BeHqnTn
	AtsjjgUHnPNZZwwakVqDthvx04jkkntd7TgfjFJEnwZJQ74lrEQufimp4JVvy891y/Rne2L5BDK
	MRrf6CW6J7JTtFX5UYrCkklgVOVyqTkHe+56+/32AYSZ5HOkKuGR3+DduZieOgqggm1kQD2dPSu
	3JaufJ5DDJmhP78LGNRC5lK+utKcqUzgHocwJ2dPeTIJfEOKbzmYO4d6fFgWGcqwvfYOAskw2xx
	Fk+pM6MUobx/6xguPn+L/yxXTfWQnWad/+nRGq+uDyKXNz7VorC5zBWOQL3lR+w6s59TXcs1stO
	vipVjUWJsAhnB7D2r+FBN5B9GXzsQulswMbRvYbrf9O7m8pS+ES+kcl5B3cpcVM6K1Pnz/DNk5O
	p+NS7sH/ZC4qwI6lU+RLdtgNNUwsXeez1e3VAm/2pneuFwu073Kke3bQTIJC62ZCTfiLcmhvy+X
	UWmx8TrKBR0d19v54fcBFVorDEgKaEHXVA2FuyG/0faIMCnTGxGVimneGc4Zh6uTKmke03dmRJw
	4yyVuG3LZ5RKkvWqx78uW1uTKTcHLUb2IuSVQU+WxrGpAlOnCeaGux55vW834aHqi/zAM
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr13656827eec.26.1798168899637;
        Thu, 24 Dec 2026 19:21:39 -0800 (PST)
Received: from smc-tnrt2-11.nest.netbird.furiosa.in ([221.149.27.193])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm58156275eec.19.2026.12.24.19.21.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:21:39 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Jens Axboe <axboe@kernel.dk>
Cc: Hui Peng <benquike@gmail.com>,
	io-uring@vger.kernel.org,
	Sidong Yang <sidong.yang@furiosa.ai>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] io_uring/timeout: post the CQE before starting the next link
Date: Fri, 25 Dec 2026 12:21:31 +0900
Message-ID: <20261225032131.1539912-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225032131.1539912-1-sidong.yang@furiosa.ai>
References: <20261225032131.1539912-1-sidong.yang@furiosa.ai>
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

If a linked timeout fires, it takes a reference to the request that it
times out, and holds it until io_req_task_link_timeout() has run. If that
request completes in the meantime, io_req_task_complete() sees the
additional reference and leaves the completion to the last put. For a
linked timeout that is io_put_req(), which starts the next link first and
only then has io_free_req() complete the request.

With a chain of A -> LINK_TIMEOUT -> B, B can hence be issued, and its CQE
posted, before the CQE of A. For NOPs with a timeout that expires while
the completion of A is pending, the CQEs come in as LINK_TIMEOUT, B, A.

io_wq_put_work() deals with the same case by checking REQ_F_CQE_SKIP, which
is set if the CQE has been posted already. Do the same in io_put_req(). If
the CQE is still pending, the next link is started when the request is
freed after posting it.

Fixes: 5530a5102e3c ("io_uring: post io-wq completions from the last request reference")
Cc: stable@vger.kernel.org # 7.4
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 io_uring/timeout.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 8be4627831ed..b5408ba44257 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -88,7 +88,13 @@ static inline bool io_is_timeout_noseq(struct io_kiocb *req)
 static inline void io_put_req(struct io_kiocb *req)
 {
 	if (req_ref_put_and_test(req)) {
-		io_queue_next(req);
+		/*
+		 * Only continue the link from here if the completion has been
+		 * posted. If not, io_free_req() completes the request, and the
+		 * next link follows after the CQE.
+		 */
+		if (req->flags & REQ_F_CQE_SKIP)
+			io_queue_next(req);
 		io_free_req(req);
 	}
 }
-- 
2.43.0

