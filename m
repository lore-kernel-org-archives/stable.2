Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833862;
	b=sCQSdywMJbe2Dm+HyE23RCBGCroZtOecg/r9ECCC8ZdLbAgqFmML4+ga2evbIc084Vcn
	 8GTqj5YzrifgDlV+LtGgc06fOfBejZXsOG4dWjk9Iw9HRYqczYymnNz2osQMzlc+8DgF/
	 XldSMg2U6mL0MBjuo8yRtIXMxF91kAJ7LDcJI32yqPTna7vfEr/PX8fmOjE1qE6V3ANBY
	 hNiEPCV8CPALn/eNXqFG3KY/pDmYtCRfFGxJBllOzg/Lw8NZVdARouu3xLA3BHSPUn8a9
	 QnqTAA5aQOFKtSW34pqxpYG4+wBwi41kLatBYd7TPr0Nj91umT2tr+/nOPQLd+6VIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hq2c9IXJglvs4wHj9ulaS+ozvdUdkGHYs/dirv54ATg=;
	b=UyftRySosQ38+J/xJlI7G0M8TMOrUyIOhTrw5ZoOjkVYjaeW0OCKyt9oEPJPdFqPgfHn
	 Ibm8uRfVaiUGg4bp7m39CRNEaphWboY7/2Lcv4k4/8j3H2EATuNodu6dWxX/OF65LShXK
	 oLC2kxfccA0hTfbmYGfvZjk0IE2fuaZPxJzrL6X8/mE4np5pWFnAOh9me4TV4WN6x7D6b
	 vPo4rFhnfWnOHiTvAkvZSweayMUBWgWbQX9bNkbiVvWf/1gougXpsuo5KkO+LgJO8KNRV
	 Q+tLtUdk75UuKffsek7TfT4SrNvjYiXbEJP2SZYoTILu07qkUwznpPJ9vDmgsTH5aPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vj87mLVr;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB99E606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB99E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vj87mLVr
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866530caba5so6204946a34.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833861; x=1799438661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hq2c9IXJglvs4wHj9ulaS+ozvdUdkGHYs/dirv54ATg=;
        b=vj87mLVr/CxqoINdBMGe5G1GxaAoIAMPCNJ3Qhha9HwdxkeU2lht2cqXmyuFNfDQhj
         SOjLHfmrkUruPbI9VakCn9huxKykhr8WAI2Sgm0s1oUT8DtV8hOprGQJmGdgAxly0swB
         tpzA4hpgh0NwCuzR1FOb+s11mXg5B2gTCrTM7AM91uEGWiXbj91yJikVRWLshbjZesiX
         n+5Y6Y2ykI5nRhOxaWct6/CuM7akv/CpwInup1QUoiNtJ1IbeWbdmnD4JN5ECn9Rzgwb
         vDeEIf6jarZPePOg5jMTLAuFjLd061/PY+LA3sZ3skuCFfhvQHYQ5YjYzJxDGM3LMPkI
         ctSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833861; x=1799438661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hq2c9IXJglvs4wHj9ulaS+ozvdUdkGHYs/dirv54ATg=;
        b=Tx5cgYCT9TKUo9aULjwPkOrksLh+DrNzANBeyzBYsgEHp80Yd4dECTeHgBm6Oi0nHO
         TFfXUAr5VS0WSfJkBj+5qGoSlcRs5AB2oXmXrXnWH5m6vEMAavQlJxH0knEaSx3QQ6fL
         u8d8og6VCDSRhnzi8334KEWTlZgKkGk8AXQXQ7Gz+ehjp8zTseAk+wfOLeCr8k5Q98vw
         rrecdr4V135Oa8R9cwzj6QIYppxQfUTMq2zxk3QBomFqxDraaL0nn+H5UdhinVQ2dgm2
         fyCNutkGLlcCRuSI/+1TtE4kieM/6QsILXiwbbt4qiMinm6gIX0pFT6A4deI02YZbCi5
         kkNg==
X-Gm-Message-State: AB4q+uFAQ4iGtos/nArt3NL+abHvieUfVpNxbqowuVmi7cgnpAAAGJos
	vx8YeDDV6Fl3WCpKRXxQZ7I+wSC3opi7+wpNQSUWJjCianlppHDNTCkEFLbHsN61oGO3VsaQPfQ
	Wubd0nn8=
X-Gm-Gg: AZFdTZenSF6SkikI7eRbLxv0bUIcoyTutL6wXlqz2VauJMraYaOXf9PE1IOWbnKo1G0
	if5N246TwaBSGtKqS0LxYt3nbh9sGUP3x5pZF3lr6wcJPa033Vowe4zI6ifXedaSVi+wrjMpLyU
	bjS0yhqT1K8yM937e7dXvMNhf/qHkTk/7/WZwICaXiZW5xvsPlfx37oDQOaqZawKfez/oDYcltt
	pphhpU3ms0voWfm6nwejFN5B12mUnnIYZTa4TEj0vJtUlgQQ679OHzRKxJtSIvPiOj8PKasER8o
	pbUN4fRJQavVL0u3vRSNuyXHzrnHUMKyE/H1iVEYJhehos0MfHbw+Fep7HTJQY2/SObIxKcWb8k
	bi55m7vMTAPlmgDVCTAmktFblXb9rTj+4+0UXHEKC5hsJSPYBvoYlHJRPLI1+rjuuu0Z7H23WVA
	exVPO4EwUbAdlQN7hvZ0cHoFoQo+dyuzUviaz10icrVHUnD3cqBkjl5jex6DEE+No/78bS0/ERe
	uXUeQHpYbluVsWKqLRL/iJW0i8ze5AqPcqDYJoGmqO+jkObkolfwx56IgZzGK3DeB8OtYQsTVb9
	zVD23wGiy0edixGEEzmVT7XX2rtsiIiCA0mcTjKLCPewRiSVNLDGnLFoMqPsUX64XfdGpQdEHoa
	SA4uAtdKtpPzB47EsEO+Bm7fYr2FiJtuQNmOsgfq253vx+OZhF0MCaIjqOQ==
X-Received: by 2002:a05:6830:2e01:b0:868:6f50:9bef with SMTP id 46e09a7af769-8686f509e06mr12744026a34.27.1798833860945;
        Fri, 01 Jan 2027 12:04:20 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 05/18] io_uring: announce the local task_work that a run leaves behind
Date: Fri,  1 Jan 2027 20:03:57 +0000
Message-ID: <20270101200410.2880912-6-axboe@kernel.dk>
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
index b92ff6141a2a..51afc0924dc1 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -367,6 +367,13 @@ static int __io_run_local_work(struct io_ring_ctx *ctx, io_tw_token_t tw,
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

