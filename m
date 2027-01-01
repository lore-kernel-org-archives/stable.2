Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833899;
	b=J5hDhCkvnpTGcPqcfCQ5fxFxl3nRBaUYK5gxbcnwlMTIaPppVb4fFoAuEbsi6HuDbdcA
	 WqoaHlQHnG3UcSwD6/S9GssJY2cBoGUf/8WR9VazJGxBgIJwRNbMHTm/Yab1GqNlMjGoZ
	 /TV5VClmYCqcK1XeKTMIfI8JgQSYdQ/b8Tt4AM3Elu50QRFvsPg4XCX3VJ1r7M90ch6SJ
	 sATkZLDgl2/Grn/PCAxh6moDuf7tJDejTXPzdGgRWcioGDRGENF6LdKEBCucRimm/KE6a
	 4pRoPF5ichMZz88R5I5PAuXS8k1w9uliuq41Kp51p8/tNo79hvU+KMEA3tF+I4a1b4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z0eqMmznauNuKSJVxlMG3pb2V5opZT7z0qvc/R1fu34=;
	b=AJ+gaRvgXArUZCsXLOCgIp/T9kAK3o4ULbTI8yQGlPl/zhMMnwEGucEgHvEX6XoeUsKS
	 gY+b3A/jEtmTfEu+ztZvPWDlwzzPwI3TQP8U77hn7MJ99kLspujbelVUVcECgDTrUaF9u
	 BTvbNMvx8xdH4YQ+G9bMVJfbonfdxw9zaWYt3PwkH1pk44jKtPqJJuw1LhDOeYR4EYPv4
	 GWcgXoE3+/jj7y0x0P5iSIlVA4B8do7YlrfqAJ8rm59k9mt600vKu4IvBcE5rZiBQ1Zvv
	 qPek+ZUmbn5FbebWy88ghdsSC5pTXcPISB+oN7yArMciCYAle4c75p9F7waQYG3Ukrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k+uq5DPt;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C4C606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C4C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k+uq5DPt
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86667bee4d4so5121072a34.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833898; x=1799438698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0eqMmznauNuKSJVxlMG3pb2V5opZT7z0qvc/R1fu34=;
        b=k+uq5DPtANrr0mLmCSEgTJueRl8LzWc7RAiDplXANkKjS3FKnX8deeWmKHX/o8dxxA
         Qc+IRwEHwo9+PUiH1sT+G3QKgW6mtC4NCNva9Ifi0KT8wKt5Qt1J+aknjtTq+i73UrQg
         EBjfW2JqbvMpovSoWls68vpHQAC4yqnakF7zGsOHH6zsoiiIZ6JfufY9bg3UF1uAYQms
         ZArX+tBedwtPb7hSW8UFns8aMqRIIsovJisKoTDtxy6ZZazpKSyHbnp3X+iDUTHhorb2
         YyJTp3wkudeqUNFG6be+Rg9+LEkyNGOyJflxohByF9IDC2zD+qVjBPhWuoY7bVV2G3YY
         puXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833898; x=1799438698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z0eqMmznauNuKSJVxlMG3pb2V5opZT7z0qvc/R1fu34=;
        b=kuILli612yrancjIkgd0W8DDTnzDeR7OJUdzcXp4gDK7xRFBOvLce5RNCCfOPNbBZ7
         qL/sDco+BnZJTm+xnQDd89hrTEYgC1+HdOigS3kSZNx+f5rs15raX08Ol8uMRt/vgsd2
         hntYB/cynri8PSGE/D7Gc7i32GMBPnK5RZwjeXjHgAEAOVL/9X3ROBls8TlbaxS36WkT
         HziqoKKZbA1vtrDVNHJcvXmbQeGTuonRB/CIy/a4rOHZJDag8RNxXi8CXFbPKb900jWO
         l10mw+ch/e/CfImps2R36HJGGnTzijBQO/JGesEaU5BAZpTiV1riG7t4cnH6+HJcZYzy
         /Wlg==
X-Gm-Message-State: AB4q+uEusvOm8ZuH+ONWLcbQnzTE3UHByojv/OS5AgGQZVzLy9vbyqiF
	uAcpjWzMMVb77C6ji2gMFc1dCchq7sK4mlUTvyt6Xkaz25kSALaRdfvqbR8AC3+2rBS/jq3MnnJ
	bFy7ro80=
X-Gm-Gg: AZFdTZc3L31FXF9dRTZUKGR3yAtvuWlsADvQPvi3pG+v+j1KRX+XzrSAUHYcWDNJx1e
	xLlr/CZCvtfuREhNSBBMIxJM96s/i3bK+bL7zxZkLX1x5rkKfB57iZ9t9vM+6hiuurdXi/BVEKJ
	H7d+6FBt8o74p/qNBlKSnyTlJ9leHRgJYiHVKnKGnleKNjNXQyIu7Jw6Yt3PWJRZvWRn4zei8GY
	82GHgP0b30uoVQhm0NlRJOQzCURsMcDmck+aiSyylvghGPorci1WAe4fHtQALtXyuLXsqTLgP9x
	rbHsDT1NFWu+2NMBnkHo1NTdMleny+Xya7OrwnLkBGA03PU5Jm5EYs4Kp9sjlNGsZWqZc26AAa1
	Qw3mbV/P5oR24ga+xnd+xZvvVWsySfWdHkSCiQZ3qVpAe1umGSJTRslv71/EcaKEoGOCamoPtol
	g+NP7XGO0e8wNQGeiacvMbhJwkD8ClXGNmFjuC81ik8z8ots2ldJqaZwkVXIqtzdEa0CToMyThc
	G+kMIlr84HtODOCKxraitKhvo+mLWEqwTx7wpV0UD5pVeYqeTFxk09bsgsWnlJPNqv82kJL9aSy
	oWMdPtwBl9RPiMf1z3CJhEK50q6VQe/DB7MAbL1cPv70cj+hWz3Ci88ZUf4jDnPBF1L99tJORtq
	P7i5wkwbNebG4VUhxwsk7cxAxBGiMpuwwNOdcD+/l00qT9PZFXllhO2jhKw==
X-Received: by 2002:a05:6808:1910:b0:580:313b:1e24 with SMTP id 5614622812f47-5899dccd1abmr24294747b6e.28.1798833898050;
        Fri, 01 Jan 2027 12:04:58 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:56 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 05/21] io_uring: announce the local task_work that a run leaves behind
Date: Fri,  1 Jan 2027 20:04:30 +0000
Message-ID: <20270101200446.2885154-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

From: Matyas Hurtik <matyas.hurtik@cdn77.com>

Commit f7abcf846258e6e7e49de456fc0e4ca3834b8edc upstream.

On a DEFER_TASKRUN ring, io_uring_enter() with min_complete == 0
runs at most 20 local task_work entries per run. They may post no
CQE or even complete nothing. Producers signal the eventfd and wake
ring pollers only on an empty queue, so a task waiting for either
can sleep with work queued.

For example, 21 nops complete through task_work, the first 20 with
IOSQE_CQE_SKIP_SUCCESS. The task reads the one eventfd signal and enters
the kernel without waiting: 20 entries run, no CQE is posted, and the
eventfd stays silent with one request queued.

The limit is from commit f46b9cdb22f7 ("io_uring: limit local tw done").
Since commit d46ab2c98aba ("io_uring: switch local task_work to a mpscq")
what a run leaves stays on the list producers add to, so the next add is
silent too.

When a run stops short of the end of the list, signal the eventfd and
wake the ring's pollers, as a producer does for a first entry. Such a
run makes up to two more calls.

Fixes: f46b9cdb22f7 ("io_uring: limit local tw done")
Fixes: d46ab2c98aba ("io_uring: switch local task_work to a mpscq")
Cc: stable@vger.kernel.org # 7.2+
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Matyas Hurtik <matyas.hurtik@cdn77.com>
Link: https://lore.kernel.org/r/20261223020859.321849-1-matyas.hurtik@cdn77.com
Link: https://patch.msgid.link/95665138e3a5246b81b7cca6362c5ffb51367296.1797991871.git.matyas.hurtik@cdn77.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/tw.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/io_uring/tw.c b/io_uring/tw.c
index a0a8eeca0220..c9fe8c4850f0 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -368,6 +368,13 @@ static int __io_run_local_work(struct io_ring_ctx *ctx, io_tw_token_t tw,
 	io_submit_flush_completions(ctx);
 	if (io_run_local_work_continue(ctx, ret, min_events))
 		goto again;
+	/* Producers only notify on an empty queue. Reannounce pending work. */
+	if (!mpscq_pop_emptied(&ctx->work_list, ctx->work_head)) {
+		if (ctx->int_flags & IO_RING_F_HAS_EVFD)
+			io_eventfd_signal(ctx, false, false);
+		if (ctx->int_flags & IO_RING_F_POLL_ACTIVATED)
+			io_poll_wq_wake(ctx);
+	}
 
 	trace_io_uring_local_work_run(ctx, ret, loops);
 	return ret;
-- 
2.55.0

