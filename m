Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512297;
	b=2F7+TN7tgDMYECbXdKD84BMZbEOfBljxtl2eAjogBmxUzw9rFtZW6ber6U0vJGj2dq5/
	 lk4OuTApXGDheGIHMTM3loBfW9vXn/8TO2UgW3XqWo86u9wtSiEJjlsffEX2doexGrQwA
	 dycpc5EOmZlf4mfJO3Un1cGrzjlV5Uv8oQm45brbsQgrS/AHw7V3b5bztYN4MQLR95r32
	 xSczIzq0KEkzunfrsl8pNq8pS1cu4oWQKlvtYWiBLzrpKBV/dtSXVSx7SSANO7SX0CZIT
	 xdM++Jpn8E3s3ZSkEMGIc0NyL7k3hX3yqtr+hLvlLY2Ka21TK4WSa4qfj6qtF5dAtgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ngGHs1rW18SDqgNc4UCw+i6O9H+1uJuXlZceePsdb/A=;
	b=RZmQNYrprPUc3SZtdA642jorrYCPcfopESY3vkZZkydikkNkZitmGAC8dPXA9jzOw2RD
	 5K8WlNzvNf/nN2RR9Db/DGFxzhnAd4GUyx3HHamWFMNVaIzKzfoXF01zD3dLJP7+vFgo2
	 thwqfpAQP7Ln3In+MBwpYlv8vn/3PGdrXv5+Pr0Fg4qcxC0p5npZjJbpEXgtE97fO/8d0
	 GjWz1NMAUcdDf9IzlIvjprn1Pt36guWIlFRAsgECebY/xRARkYwmKnzRZAcxrqLUDLWom
	 8OtChP+eZPEXP6V7jWvUvK54UoDtW+ZDVhVQAD0B64yIQsUj/tcT5ELe9KH5uorhqTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L0z5qN2+;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2BB606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2BB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L0z5qN2+
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-85ac281604dso1253846a34.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512296; x=1797117096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngGHs1rW18SDqgNc4UCw+i6O9H+1uJuXlZceePsdb/A=;
        b=L0z5qN2+UFyltQk5LZFvyJwEYRegJc7kUkw7z6egdzYM/NtO5Oqinm0CvYPYhJ6ghl
         0JZn5pX3HP6jPbNzYXRbIaOKY3RJslx6W+yT/xxsA9gtJ/KuVZL9PMIRbwgZVEeQigYt
         6/RjOl5xrCg3fSAEu16DdpCG9Qy6TfAdsguG/UxlzCEMZbq1h2JSctJmrL0LR1qh2SoB
         tM9q5myy9hvl9w0YQwG7jayHZOLZ2A2Sd0nixONz2wuUy+2bubd/wCi70G0brkUo/183
         LRA8h7Z35r7WrYCcANK3r/2Vw+0oTasZO5mzsBrqbxDW0TlclJgQT79odt3PWoWV1Oug
         n+Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512296; x=1797117096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngGHs1rW18SDqgNc4UCw+i6O9H+1uJuXlZceePsdb/A=;
        b=qGDzIVRgR+WynNQ5zUxI+S1FUoeLwmGzCe/IVMsAoQN8Ey1ZkCLJygTgFFoswCE4xX
         AfAmDMZ57NLoEOtqNNAMtni/Kb/V4O9I+A2V7jaGcCSMxDahQdjKqs5uvWTwRag8Lyz0
         Bldr0rBCAQc63GcJRMSX15S5VUKBhMaI5cTjav6P0nJ31iCVKieDS+1Cvqv/5LqbVooy
         l/NYiolaip0ZZUn8Mqx6HSwKXi7y3mPhwSVPbjGbV/9cp+gBRsvFI10gZTdc8C50PCCN
         CKMyQB2I+L+tIy0FO2ZGgIRvrftb39e3UL48W3Qy9IfMmVv+Ef7uSUL2pRFT2BQJlIp3
         BNyQ==
X-Gm-Message-State: APuU4Z8CsAmbib/s7hDoAtwv03xFAJuJbbPdDvFVrco8gizygouC+rgq
	97gF0rbGWymGJxj1PBMUFSyA4YxY1xrSrmDdo2XUpvA2t7Rfk6yXKvcv2YWGfs5crWkXZVAWJvQ
	/FwgOi5M=
X-Gm-Gg: AZFdTZduMvNFFwP1UdJZZfRujL7AT0BBH9TTlXrQtpTNqVucwuW/FSeiAXSOT/RHX3t
	7Kqiz7B9TeapN/bpVzxPkBs0QbdC1fkDTtdwZcgnscqmwlL10NPCgFbavZ0exIo1EAi3zcg+qc/
	0CzhBQ53LnTpMQxu5qnWLF97ePnkNSgK4KKB5RSmjci0js6wmN1IVVaO3IH+LRVyM74QdsWGFPU
	B8yHP0qdj/vsDRqP3CZ3p37DQEzu6rLiPaIzV1OtFuELhr7q8JfwDPkaASTg24Z1BznmRozNRIW
	uWhJ02p43ASGvvogkeXjDrBm32Ag8xDxeGAYuNzKgZsbVrYMqiDLdr87SnHNrgRznJWKCBDbotw
	YweQDMVlJ3HucSari9qdsqMDmytrHnovYk1D068o0fEh4b+lrzJnYlhsm3YRIU5wo3aL3agRrjC
	fZQFVlNKWDZOezNrRQE8WOzFFa6Zsyc4MIiO2Zrmyyai/0+gLk13yqHLm98t3WRHy2J9FbUxOgv
	t/fFyYpx3BErnabBlysEguGIdQUffLUa4VKTs14mLjsmdzHzzDhUORFgYnl2+5hArMQAOweBDrM
	3B5u1ENrA5eG/tUMHOnvUozIju8st9aPM5D4TSpJOxsmGeropXNe5ud+CMdbCK8Il8neyV6DapZ
	CmdmqpVA4SGKbbErc82h0fsiXOKZ2NVF39PF/
X-Received: by 2002:a05:6808:4fec:b0:4c3:7695:1177 with SMTP id 5614622812f47-57f203f15camr6478338b6e.6.1796512296401;
        Sat, 05 Dec 2026 15:11:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm4163964b6e.6.2026.12.05.15.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 14/15] io_uring: close poll activation race when enabling rings
Date: Sat,  5 Dec 2026 23:11:06 +0000
Message-ID: <20261205231107.4023506-15-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231107.4023506-1-axboe@kernel.dk>
References: <20261205231107.4023506-1-axboe@kernel.dk>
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

From: Andrea Parri <parri.andrea@gmail.com>

Commit e20a070b2a2ba35411251850c8969c1ac1838433 upstream.

An epoll waiter can hang with completions pending when polling a
disabled SINGLE_ISSUER ring races with IORING_REGISTER_ENABLE_RINGS:

        CPU0                            CPU1
        ----                            ----
        io_activate_pollwq()
          submitter_task == NULL
                                        submitter_task = current
                                        wq_has_sleeper() == false
        poll_wait()

Neither side retries the activation.  The activation flag remains
clear, so completion and deferred task work paths skip poll_wq wakeups.

Cure this by registering the poll waiter before trying to activate
poll_wq.  The full barrier in poll_wait() pairs with the barrier in
wq_has_sleeper(), which ensures that either the poller observes
submitter_task or the ring enable path observes the waiter.

Tested in a 2-vCPU x86-64 KVM guest with a reproducer that races
EPOLL_CTL_ADD on a disabled ring against IORING_REGISTER_ENABLE_RINGS.
v7.4-rc5 missed the wakeup in each of three runs, at iterations 177,
505 and 26826.  With this patch, three runs of 100000 iterations passed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: bca39f390585 ("io_uring: add lazy poll_wq activation")
Cc: stable@vger.kernel.org
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Link: https://patch.msgid.link/20261204174710.131485-1-parri.andrea@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.12 has ctx->poll_activated rather than
IO_RING_F_POLL_ACTIVATED in ctx->int_flags]
---
 io_uring/io_uring.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 0ad03f222bf5..1f67e0596faf 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2910,13 +2910,14 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 	struct io_ring_ctx *ctx = file->private_data;
 	__poll_t mask = 0;
 
-	if (unlikely(!ctx->poll_activated))
-		io_activate_pollwq(ctx);
 	/*
-	 * provides mb() which pairs with barrier from wq_has_sleeper
-	 * call in io_commit_cqring
+	 * The poll_wait() barrier pairs with wq_has_sleeper() on the CQ
+	 * wakeup and ring enable paths.
 	 */
 	poll_wait(file, &ctx->poll_wq, wait);
+	/* A stale flag only causes a redundant activation attempt. */
+	if (unlikely(!ctx->poll_activated))
+		io_activate_pollwq(ctx);
 
 	if (!io_sqring_full(ctx))
 		mask |= EPOLLOUT | EPOLLWRNORM;
-- 
2.55.0

