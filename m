Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798538312;
	b=oSOTelaQHbOMVMFl/yH5NJg+kSSdWOAE6cIeJUXFkCcKuL6Zp0hQx1NfwEWJqyWPjxrl
	 7eb7vpxEwd9pQQe/fA2jvHk3xent2haQL2YaM5e0GNTVWAAY9al67Ez6Q1Vw3c4uKXdjM
	 eOELqqKLLdlKLqO54aqFXbsSCdvzrAAP7dOz8167J7iW9pTzGntE1N18k/5P6Js/AVJX4
	 6vY/AaXFb/LSumVP4FdUcgi2qulzMXXVZKy4C7MiURHlZ8k5pB93Em+BokHZcJQZwx4Hv
	 fvOfBOEcchod2jCZ6yzPXJmktWBgb7kSBy5UpF1yYKsgKg7ficOTuYPKpPcp5U3F2UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538312;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KgZBTO+XM8DY0aGfvbgAmWXkrK3PbCWusqby6mT+OVE=;
	b=iQc5vwHZLIpt3EgBFJ+HA+vumOjvvSv4+jOu6oqmdJjsigkW4UqFtCmyQ+8wg8D8Az2I
	 bwaT+uFyW3DqdrtEgHLuU3YEtiDkrq/z5flp7Ewy0S+UXFQkvSG2vANbkZqxKsYKrRAlE
	 zw4rfGVGQ/9OKOR1cqpVCsgCqTZrig3Y0FrpBomf4+NbmePoY+McpYJU+fBaSR0isJkLm
	 R+tAruAsSqQGXj5kbkj9sY3ErCP/N5PnVKU1iL+eJc9/1pZrgJ6GWte1EPVQaN8Vlz9f/
	 bp37O2IUG5TXg8oHU6w7hudDJVA9vZKtsVBAWz4St++CkSkLiIsGv4bm0obU1ueYcYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YLg/vWnS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E30606A31F;
	Tue, 29 Dec 2026 09:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLg/vWnS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798538311;
	b=QZPYoR/a0xkXRdy0Cv4ZGJ4jLZ+C0gIzZWFzSOh+XCMjVPc6tSQUoNLOODzE8H3a2FU4
	 tFSo9/laItA1w7hNGkBnESW7UT1aFyE5nOuDPctLyW+eaTWorNOMpNZIit5Imtpa3H6TB
	 4AVfm6wYnfoTvpQsAOEbaTj2juBydQ/KgujQpI4cNYFyDg1oJ7VinX0iDYW7CffTWTyB4
	 dRjiYgqWlJ3/bGI7p5cSLWJGJWzLpA8PeoJzSuKeCzfMHYFyN1CpzKFHZNkeB2MxES550
	 m3Xn2GFzRyK2oSFQ0a2izNlW6sanCGAq0Kvxz6EYK1sD3wyr4l2YQCkRsJ/xPMHq+rA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798538311;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KgZBTO+XM8DY0aGfvbgAmWXkrK3PbCWusqby6mT+OVE=;
	b=2d73+lIstKVF1xXrALPoDMauXT//YdQj4YFt3ZJBfZujrhN7LlQIbYZPRR52fdOjNNoQ
	 PWbXbCNTPYWrllk+LwZfQzKBqfwphuhOHy47QBbBVbCtun7Ba9Tt3KORB/PfhJHbLhrGE
	 T5hnovXeP5+K8y9R1AgaTppiE3Liqogp7eEKyOvBu9R6M09ROJ3BshEdztNrduzCQY2Xx
	 RPPRYvkpHgttqFVn3HQdo02ibnUgyxuBy9Si+EDZ/xzLCoAeanMQrPG25MGbzFaz0kzju
	 ukD4wFQt1ey6Lsf7lqQABXpj4sWU50hW1fLtgK63Slln8tH4SxsGaYyfSqDdiXecwqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 227341F000D9;
	Tue, 29 Dec 2026 09:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798538311;
	bh=KgZBTO+XM8DY0aGfvbgAmWXkrK3PbCWusqby6mT+OVE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YLg/vWnSP6YnAPuVCS1WFcmv+HiyACyNbM1NqaXkIwBhAAMWTEykLdf05q2jwXxr7
	 wz+rDaP8Vp5wIPzss3Pc43oF7Gg0EwZWCnxwUmNlmNN84S6xAsQDtoOl8GFjUpak8M
	 08S15xcf1QaZShRm9T7NWo0xBUhmgnKg2wusnILUZiCqywf3vaX2GWf+Bc6ZnMMo26
	 Rn3B0wFGHks4RdikmkrdRVWZbCyLMwQpky/po3Zs3caZor/LVPru9vWrY+UCEKbiT4
	 t3wN9AMj+OcthJCxJfXMir6FV1ohFl4jd7QpxwBdqCMO70GACvGuV7HkY9G2h8PkRl
	 ez/0NOJMpZ87g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B8F5585F6;
	Tue, 29 Dec 2026 09:58:30 +0000 (UTC)
From: Ardit Dulemata via B4 Relay <devnull+a.dulemata.endian.com@kernel.org>
Date: Tue, 29 Dec 2026 10:58:19 +0100
Subject: [PATCH] io_uring/sqpoll: fix unused SQPOLL thread spinning on
 32-bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-sqpoll-32bit-spin-v1-1-b84c0852c5f4@endian.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1gaaiIJepbhQJ9YUGacTWwTx7
 o52+Rb/72ASVQyabIcoPzVdfALlGQxT51+C6pKBH1wRc432Ccs8Y8G9rmhBPRJRJ+zGypUlpC5
 EGXW7n8/2b/v2bxnWawTHcQIRIZbzdQAAAA==
X-Change-ID: 20261229-sqpoll-32bit-spin-111ae2df6d55
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org, 
 Ardit Dulemata <a.dulemata@endian.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798538310; l=2851;
 i=a.dulemata@endian.com; s=20261229; h=from:subject:message-id;
 bh=6IjkvDe33j4CRpYDZcBwoYrzJgYl6YmQaOvqhuR8q/4=;
 b=RBNRLlvmYpGDv97C6KQkWcWxXswT95Zrmi2yzsN01UF4A8EsjI/8vcUiG3kDL0+H3Rh0ah+OT
 7aimdFHRFWOCBu0jpl5dN1TTaQpZOwJiqrG8+Vq/Q87FzHC7OsutaIE
X-Developer-Key: i=a.dulemata@endian.com; a=ed25519;
 pk=4iHuIIZA5p/nOXAozNIc6mjZwVRwjMCLWIXMfo8oS+Y=
X-Endpoint-Received: by B4 Relay for a.dulemata@endian.com/20261229 with
 auth_id=2036
X-Original-From: Ardit Dulemata <a.dulemata@endian.com>
Reply-To: a.dulemata@endian.com
Content-Transfer-Encoding: 7bit

From: Ardit Dulemata <a.dulemata@endian.com>

On 32-bit, an SQPOLL thread created in the first five minutes after boot
uses 100% of a CPU until those five minutes are over, unless it gets work.

io_sq_thread() starts with timeout = 0 and only sleeps once jiffies is
past it. On 32-bit, jiffies starts 300 seconds before it wraps to 0, so
0 is still in the future. The same happens again to threads created after
2^31 ticks (248 days at HZ=100).

Start with the current time instead, so that a new thread without work
can sleep right away, as it already does on 64-bit. Adding sq_thread_idle
would only make it spin for that time first, with nothing to do.

This is a regression. Commit 7d41e8543d80 ("io_uring: remove indirect ctx
into sqo injection") removed the code that set the timeout for a new ctx:
v5.11 is good, v5.12 is bad. In 6.6.y it shows since 6.6.164, which has
the backport of commit af5d68f8892f ("io_uring/sqpoll: manage task_work
privately"). Before that, unrelated task_work from the scheduler happened
to end the loop.

Found by our kernel regression test framework, which compares devices
before and after a kernel update, here from 6.6.108 to 6.6.166. On small
x86 boards running a 32-bit kernel (AMD GX-210UA, 2 cores, 2 GB RAM,
HZ=100), four idle SQPOLL threads kept both cores busy for the first five
minutes after every boot. With this change they use no CPU time (confirmed
multiple times).

Then reproduced in a 32-bit x86 VM on v7.4, with a program that only sets
up an SQPOLL ring: the thread used 298 s of CPU time, and 0 s with this
change (three boots each).

NOTICE : I used AI to help with the patch.

Fixes: 7d41e8543d80 ("io_uring: remove indirect ctx into sqo injection")
Fixes: af5d68f8892f ("io_uring/sqpoll: manage task_work privately")
Cc: stable@vger.kernel.org
Signed-off-by: Ardit Dulemata <a.dulemata@endian.com>
---
To reproduce, run this as root on 32-bit within five minutes of boot and
look at the CPU time of the iou-sqp thread in "top -H":

	struct io_uring_params p = {
		.flags = IORING_SETUP_SQPOLL,
		.sq_thread_idle = 100,
	};

	syscall(__NR_io_uring_setup, 8, &p);
	pause();

6.18.y and older need a small context change, I can send backports.
---
 io_uring/sqpoll.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 4e31474121..8a3a6c5dc0 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -304,7 +304,7 @@ static int io_sq_thread(void *data)
 {
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies;
 	char buf[TASK_COMM_LEN] = {};
 	DEFINE_WAIT(wait);
 

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261229-sqpoll-32bit-spin-111ae2df6d55

Best regards,
--  
Ardit Dulemata <a.dulemata@endian.com>


