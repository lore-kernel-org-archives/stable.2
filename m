Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256587;
	b=MyyCJBiYTTm7ejYKreT4IDmnd1bCVk4FkKJd7dfmSfA7yB6BQEV/IHMJ+YzLrmf44/xb
	 ucWbKt0+i9NnQokL6rxGbDa2J9DSUxcduBeZb3QbTdYSCPotKM0yU9ska572p5Vdq3rsp
	 yewn8HqSru5bVBGB2U/ThMBAG04aAwAuVYuxc3cn42W0vYoHLan8whA/qTpFwl9KUHxzG
	 M+Mu4RuH0PYWE/gJZuiE4OiJEY81Bwha2ZCnG/bP9YJcXu9SAfM2xsRW0C63dSssbXbD3
	 0OeWS93P+EE2cwW61q7WtOGkhsxsGCmdP3pOM8y/NqvQMCg/vQxPSXsC3qiTSnO0S3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lR7utsxODVTS9bP5TnQJciWHYlMPnrnkDQls6j430CY=;
	b=s7rNF3kGuQD/qIHgzThwN6WTyp3iNx2t1Q80P/gsCayZklJqso6FWqxhj7wACRC77Xan
	 NDSoPSKpwms3p8bMe9NuDNhpUyLbrpJSEi3t3lkbH9MJjYzsoOhNP6KG+h9D8GyUO+W20
	 SZ/BasxSHEmZtU0Fxqgk+HO5Z/vWj5JACUMmj53fQTA7866TCYJqyBsYtzYuD+QGAQR7c
	 S82wMFyjlQUgyv/7TeSvjxwL1lQnazDnsquojmqR6kzZa21Wi335UYMbE8AosLybd8XtX
	 7xYCZpWQuKCWebTkVXUCipOeiR5D7KWuuZyFwsiSCkEZ5yOPglQAhsDAEK3LfYhGyqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UnANBU7R;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496B0606A333
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UnANBU7R
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8661bde0190so2694748a34.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256585; x=1798861385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lR7utsxODVTS9bP5TnQJciWHYlMPnrnkDQls6j430CY=;
        b=UnANBU7RCkmu2rtInsxcxRE5QIwWok20wxRzfYHRMCcCktjviVu4twWVYUkERfuWgh
         C8vvtoTiSvjj/Wlqoc8VcNdTWdeiQfIBfVupAVnjyZdaqCxH394ZGiBxcjXgpFJ3VJaW
         bl4ilPqCSaySK2AmeHJPi9PWbFU/rmItfsYF+zCb6tEs971fsE88irfuzFs8AlghYCmf
         dFJMB1Pxw1Gerhuzb5Je/TajfVRqBJzGEP+dilYpp+/Fnsol2o6y8U0s/xZnyIOfKBOO
         eCtkTt/2HegUtC3NJWuS5hjZObNzz/1cv6G0wpf1guYzW9bdl0Q97T7/5bQcjbOPZGCn
         U5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256585; x=1798861385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lR7utsxODVTS9bP5TnQJciWHYlMPnrnkDQls6j430CY=;
        b=qVgT75A10p6JQ9OAZvLzbm1YwA2wH91tpHmDkYOzE/X8JIw5kTHA896scKK+XjIQie
         gdr9ztsvKFCHe+mOhaUk0PgRbljm2U//stDiZYhB8f7U1pILVpUgi5k526NMwXrieIVl
         lNq4cfakM9qn5CCdBFIzH1hirbs55YF4hI5T6s2LFupRfDP6AN5oGZ+bUDoEbWLLX3SF
         gOjHxD2Dh5Yq1SmyixGrLgYVmNaB9sB1lPFCzg0SHYpZKjL1Nif7Gf2NUc+bzQLvl1MS
         EcuMwnddBEsz9+bfet887SZpm+H47kYrgUojidN7EcDBfr5YcjOFVFhr8fv95DkFxtix
         0FEg==
X-Gm-Message-State: AB4q+uHZ1IugKgf27/ndJypJIVd3FzBR88GP9Xez5W0we3QS4ZCXjww8
	X6pdZMpg2Xh46tOvfYydzdD//WfJ4AnFvgkO+SjdD3eGQICwRIk02gd3oQ8WsOIkpMoae8cc38X
	kzqV3Mgk=
X-Gm-Gg: AZFdTZdruezOmn3kY3niiPIkxRKzpOnhqD7XJEGu//UhgNLmJ3au7J7mOn21HtQhOSI
	3/8b2kWRmIgW1F9VQCcT/8h0tEPCzW171AIYql3jHqJZ2jsAeF66xP2nzGHU/l0JUfMLdUbshIH
	sLPBSgCP3sdR6Nqh5Y0eAw4P9vl+29qj3um+Y3yisTQYTIILfGiwXh/phboATaqkBYdk0uXpkkq
	03ZpMsLb69jmdib8K6yRshvyXL6vC4bMKQ3n9D/2WM0npv/FHlv+UiZKI6GYPIg660i0jcWldq8
	pYdfER1bdFGVUeyaDCN7cPxKxLn2pqS9Y+n8Uw8dl3UF0x/DPP278cd+Q7b7W8LIM1h1z6Bw2S3
	VMacj5EpcYVAGmAiS+efYRWckXexGj95RwhVZAcQUKklqNsCuuTlHm+bcPdNEew5fdyec7EdreJ
	DQiyM4pDIgHqcwMuxOzsGyK/KAlG9rY7zgQBDTZeYs7p9FaFGIR1EsGKY19lQO5/r070CZQ+a/w
	4yYT4D0LndXA0FzOOMhbK0yZe2S3vWWctynTNjXYj3nzKFJAO5ry6XXugG+CSbqGS2K+hWGSUwP
	vPvQA1krnWvSEKigMoKt52i/P1JE2kUiXL+gZgf4V0WegZlEnxeM0ifBw2Forn4grs2HeaxGw6C
	/HJZQ0+8Omwlv8+QUJ5cK5aUjEKXN7aYGIvGcWsdCQxSa1Q16O1RQ8fywEw==
X-Received: by 2002:a05:6830:4123:b0:864:4b95:5706 with SMTP id 46e09a7af769-866840491eemr11667764a34.23.1798256585381;
        Fri, 25 Dec 2026 19:43:05 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:04 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 16/24] io_uring: flush deferred completions in io_req_post_cqe32()
Date: Sat, 26 Dec 2026 03:42:23 +0000
Message-ID: <20261226034232.3326424-17-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

Commit 90101b16b003beeddf4376b6453660b834656513 upstream.

Unlike io_req_post_cqe(), io_req_post_cqe32() does not flush
ctx->submit_state.compl_reqs before posting an auxiliary 32-byte CQE.
If earlier deferred completions are queued on compl_reqs during the same
task_work run, CQEs posted through io_req_post_cqe32() (and
io_req_post_cqe32_overflow()) can overtake them and be observed out of
order.

Flush ctx->submit_state.compl_reqs before posting, matching
io_req_post_cqe().

Fixes: ac479eac22e8 ("io_uring: add mshot helper for posting CQE32")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e67b7f5772e0..e5e870e513ba 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -966,6 +966,9 @@ bool io_req_post_cqe32(struct io_kiocb *req, struct io_uring_cqe cqe[2])
 	struct io_ring_ctx *ctx = req->ctx;
 	bool posted;
 
+	if (!wq_list_empty(&ctx->submit_state.compl_reqs))
+		__io_submit_flush_completions(ctx);
+
 	lockdep_assert(!io_wq_current_is_worker());
 	lockdep_assert_held(&ctx->uring_lock);
 
-- 
2.55.0

