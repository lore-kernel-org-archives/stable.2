Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798100856;
	b=E9hHbaZR8bNP9+07WTxxj2cfVCUMwuooaEbeCKHvB0jP+jDZ2HHJpcy82ltIbKgfnuhG
	 7yy7FpninNJJz9dUBMMhmY51/DY9DoojoG3nuPoNCAI1yU6rVAAnbYbGkazm998/HdxXf
	 SAgvad1l02bk4grWsrqCe0YCwZyN1+PDUUrGXkUo9qTZLDXJ7egbiAMjrJQgdE648gIJ7
	 HO6vYKXHpog1p6eff0hYTStbnyJTQbMr103AdxkRLj+isLKE66bfYmvn88qdkLKeIjy1o
	 lqSNduUxcs/ylmPhDxHXcRUsrhVYBca4rZonURAeTxhz6tLpDpw3taQ7y4kypzZrZig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100856;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EeFLRPSfNCqFMLT22/GJ8odGuYTthKforlq12UlKXbg=;
	b=A4GkEpMh6AOUlkXSK/Qtmzos/zjKwbARJC2+rW7/MJJDgo/7xCVHQfAu34uRUG0cpkad
	 mC2ZCV6g+ypwoFGxzWy0wLnfBa9IVrpC10whZuc9wqguJylu4t4WRcAlPiGBkFpvxRqER
	 M7gM9tC+83LlCrIXKqSGxs3bBdHsHB/76A94GWSEissrtTQwKn/+LvSrFcM5YLIyosN8U
	 oeJsQ4P2TfFmYrkn7sTG2dyJ99Yr59gqnEGcVactwTqFf1ICOq6BPQpfTthjvv9khH/uf
	 FtYjNUO40t66B9m7aPZIuljqs5/q0t1fZXngnglbGMR39iD0XT79ZXBmBQEyjXGE6Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ikuyo.dev;
	spf=pass smtp.mailfrom=ikuyo.dev;
	dkim=pass header.d=ikuyo.dev header.i=@ikuyo.dev header.a=rsa-sha256 header.s=s1 header.b=aJRoiyeW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BBC606A31A;
	Thu, 24 Dec 2026 08:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7BBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ikuyo.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikuyo.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikuyo.dev header.i=@ikuyo.dev header.a=rsa-sha256 header.s=s1 header.b=aJRoiyeW
ARC-Seal: i=1; a=rsa-sha256; t=1798100845; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=NhU6dzv7I5Ao7F3q7XKhjatcECaorYYOpcu/ipPpadwa6KxUHPhWnohckjFoNNYg3cFoR5JR68MlcmhER5lHl2aqyfe3W7zGo2Zx+6SEJZxieXF5l5OP5hbjFkNzHFyq82S9wl8N3e5Goy2hTpdcNgVFEUFUYeCBgMr1E4D3kBM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798100845; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=EeFLRPSfNCqFMLT22/GJ8odGuYTthKforlq12UlKXbg=; 
	b=IpeRiakf02mFKlIK9DEjuvCNkzri6BvOdlWDWBxlM1/ql66VELPSgDh6lwSyOIqCEmSoCtCk1WqxWTVbLjBgX+OVq4pYgXnWeKvV+eJIPeGEaTn9jbnI57lsmoeQOrKTdmZYsfLixk6oRMzgPqRxLj8iBjP19rK8Sb4curBq0uc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=ikuyo.dev;
	spf=pass  smtp.mailfrom=eritque-arcus@ikuyo.dev;
	dmarc=pass header.from=<eritque-arcus@ikuyo.dev>
DKIM-Signature: a=rsa-sha256; b=aJRoiyeWOwWC/zNUWcbAPcbd5N3vHU6B3PuaBHTZzmBgt5NLJCB8TuBuU7x5GECdEO6s8XFGJE8v21HDqM6xfAa1UZ/oZPk16KPwwlssExsqvUcqvB+X1GJ/23uCyh2fjM9x0Y118kKUtjm8Wqud/7+4Cv5C0k8C/85bCZk5RBkf2AkA4WgJnMxPAXA01zvKSSqD/Mtw2N2Gigy0K8RYYDdzva88Z/axvqu6IMh9m09QogaNnE5k6U6PenEbzQAShEFaKdoiXCP4p5fJyIc+BFHoIN5V7BNYbEylLuWQ0VM7IjyfVyfe98qwGnWfJJYv9MulyF0j7TpO4p31G9T5Cw==; c=relaxed/relaxed; s=s1; d=ikuyo.dev; v=1; bh=EeFLRPSfNCqFMLT22/GJ8odGuYTthKforlq12UlKXbg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17981008432261014.9040894104041;
	Thu, 24 Dec 2026 00:27:23 -0800 (PST)
From: Cygnus Qiu <eritque-arcus@ikuyo.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	axboe@kernel.dk,
	asml.silence@gmail.com,
	io-uring@vger.kernel.org
Subject: [PATCH 6.12.y 2/2] io_uring: silence false positive warnings
Date: Thu, 24 Dec 2026 03:27:20 -0500
Message-ID: <20261224082720.40000-2-eritque-arcus@ikuyo.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224082720.40000-1-eritque-arcus@ikuyo.dev>
References: <20261224082720.40000-1-eritque-arcus@ikuyo.dev>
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

From: Pavel Begunkov <asml.silence@gmail.com>

commit 60495b08cf7a6920035c5172a22655ca2001270b upstream.

If we kill a ring and then immediately exit the task, we'll get
cancellattion running by the task and a kthread in io_ring_exit_work.
For DEFER_TASKRUN, we do want to limit it to only one entity executing
it, however it's currently not an issue as it's protected by uring_lock.

Silence lockdep assertions for now, we'll return to it later.

Reported-by: syzbot+1bcb75613069ad4957fc@syzkaller.appspotmail.com
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://lore.kernel.org/r/7e5f68281acb0f081f65fde435833c68a3b7e02f.1736257837.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[ On 6.12 the previous patch brings in the change of
  io_lockdep_assert_cq_locked() that this one corrects. ]
Signed-off-by: Cygnus Qiu <eritque-arcus@ikuyo.dev>
---
 io_uring/io_uring.h | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index 730e32b06b6c..26f281997248 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -121,6 +121,9 @@ static inline void io_lockdep_assert_cq_locked(struct io_ring_ctx *ctx)
 #if defined(CONFIG_PROVE_LOCKING)
 	lockdep_assert(in_task());
 
+	if (ctx->flags & IORING_SETUP_DEFER_TASKRUN)
+		lockdep_assert_held(&ctx->uring_lock);
+
 	if (ctx->flags & IORING_SETUP_IOPOLL) {
 		lockdep_assert_held(&ctx->uring_lock);
 	} else if (!ctx->task_complete) {
@@ -132,9 +135,7 @@ static inline void io_lockdep_assert_cq_locked(struct io_ring_ctx *ctx)
 		 * Not from an SQE, as those cannot be submitted, but via
 		 * updating tagged resources.
 		 */
-		if (percpu_ref_is_dying(&ctx->refs))
-			lockdep_assert(current_work());
-		else
+		if (!percpu_ref_is_dying(&ctx->refs))
 			lockdep_assert(current == ctx->submitter_task);
 	}
 #endif
-- 
2.56.1

