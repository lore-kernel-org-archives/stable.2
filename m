Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820942;
	b=FLHlDMTFH0onWkxVhoKEg+hx+lDC2J/y6NxFVIYFczXhCs5KvlZlF30PTWldoFj3Yxt/
	 G635kE+HwJCA7P2BQCZGkDx+AUf3vPzSf+cMM88GdVh3cbToqEXWtkZXvtf2v7e34vjdB
	 MkN24B+gukKHqoIQ/2SHridmaBwqPiZBe9kwu/lZZLEz1nStzEJC14UKMruFfUyM9hWvJ
	 LihUrZcw9f79kG6UCJZGKmGID6VBCbBVHP9h+gwK2kp4v6HpZVQ6CyGaJY5CGwyhR0odF
	 iENWxCoALyG44T2/c6od2L+dVGUW5sywoWGGXYnMe30kiWOOZWdXAXI/yHeafdg9P5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820942;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+ovgyboBZyOOjRmDPCyboV2NObecXrDaBDXbP8DHElU=;
	b=NLeghp9WubEQ3liWCUJ7ujpeM/8r1LdrGPljiDVCE5AcodWnn8xlB21ZCGTe1ckVdeou
	 i13lAqqYEhpnHxCewn2uLbfSqzoP3+8U9w6HZ3u+bowajIJi3UkbvnA/EuBcaKQvNl0nI
	 RQn/umhh5+vEUKiy0kMw8V5XPGd1iigl5R32wZrEidLNO1vyD7WZJZuc+zexmHZR+Db8A
	 fjKCwH9ewLJQ/WRz9KnkXcnywODr0o5r79xEnMifeJo04yIRhDw2EnVceJIuxo2wGutWX
	 lM1fGFC+h27C/AVTYrRsYQ6QmBYLxZxiHpjIdQ1exbRy6cWZrLS2XBhqNkG/VwLrNNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ixGR+LMy;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD87606A32D;
	Wed,  9 Dec 2026 12:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD87606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ixGR+LMy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796820931; bh=+ovgyboBZyOOjRmDPCyboV2NObecXrDaBDXbP8DHElU=;
	h=From:To:Cc:Subject:Date;
	b=ixGR+LMyq+WfUvRpYBQeQcpASsishl9IXWk98xU5MNIff6Efl5yNo10+z6paEJ0to
	 LG5h63RhDFTUkg2xnzjm3B0R7naq0YTAEc5yEmR86fXa3ZA0lcHYFCN7zFi1UPfzZ3
	 2bgfvk9sXJfp4IEmtcgXIBlWAJxMeUwd+mX/kXvk=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id DD884E6A; Wed, 09 Dec 2026 20:55:24 +0800
X-QQ-mid: xmsmtpt1796820924twaelp5lc
Message-ID: <tencent_7E0A0621177867B4CA1680D37BF741DDE607@qq.com>
X-QQ-XMAILINFO: NKDEJ657lpu+q/W/U1BXs4bQ6hqcQJd1NEa+n30UA0UrivOb6ZSQgNyZBIWk2x
	 KX5N/tpWj14n/+uGCClRMOr7AhYhyXpIZ8tqMsGVDSt4SKIghQpZl30lg7G3ZtUqz/qJvsrvpfhB
	 vQNq7BVFKi1uAO4zA315YMIBwB0ub7K8cHVzkKv5zO7P7AAwu2ohyQnE3+9Fao24q4GV6vH/7R5u
	 DWq+ZFjLJ5Dt35mKWpgxjXSv2SuCL9tDdvFmCw9zDBHHqyD8L2CG8BwT06E0DFMZRMibSj018qEd
	 OerjCO/DCmveYuXMY989Brf2Q1eHnUb4E/fYmvVXuQlnBEd/YKuRBGRtpuaK+Ku51XrTqBGzPqjE
	 FlUS3AH1DZE0dw+vD+vDvCSDWtRru5MeZSul7YGN2mdt/ghHgz7LOWDqfSyGPSEd4gBb1VkmsCVo
	 4KW97dNbyvRtGNqZQi3xmzGpb/Fw6kqejHoCTiwtBKRKCZi6FuzqmOCQPnY37L8758QCDQP43eyz
	 evkqmMMhUETNuLQ9COmJjoC3FcYhE+4B/N1MQpgzuNicNYA75qNTjiBWE7qZuok+LVOH7BBt/Y1C
	 5WoSdN4JW8wvFR/BWpfi+ZLlm6gUylvHCzTYxo773HZSdTueZafdaAnWQOSIRg+vjXllMEqGHMV5
	 bWWRgIx3QiKrjoEMX+OHVc5Glg0NquS7A8cgJlXV4+Hf7ZMSg/mDNa5ewmSc8BHTiKfmYjSBQv+W
	 8ihyCvjboHC+oHup/DjP7PUtCoBqtrnV4jXJ9ctZzUC3KpMsPCQChP3JSwZj9kF5EGnI2R4tYII3
	 J0A2j6nP9bh/xoJ8eY35UzmKjSEenC8DcOXhOT4xSYI0qZFnl6tY4IiEamHN7d4sxS9uAeNGPouC
	 NhFizy5DabM7ZSYwwhAaxR1OxYe/cr3D4Hi0s3qpa9SYIOxentAQLPGNjB8aVViTuQ4Vx3jPCo1X
	 oqLjPVa2wbLaU7rH2Lq2uUMpfFtMqwzBSdkxKe5HlFSCc++PtiY772alsd08JbMBJ/I2a0vhs3Kf
	 1ANtq6GEPPpBhUJ17OfBCTZLTslJJENv3Uv+S04bKiONynCfu9OH4Z47XFw/A=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Jingyi Sun <1045704958@qq.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
Date: Wed,  9 Dec 2026 20:55:21 +0800
X-OQ-MSGID: <20261209125521.414-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In io_uring/napi.c, net_to_ktime() converts the unsigned long value
returned by busy_loop_current_time() back into a ktime_t via:

    return ns_to_ktime(t << 10);

On 32-bit architectures, unsigned long is 32 bits wide, so `t << 10`
truncates the top 10 bits of `t` and wraps back to 0 every 2^32 ns
(~4.29 seconds). Meanwhile, io_napi_blocking_busy_loop() computes the
absolute 64-bit deadline:

    iowq->napi_busy_poll_end = ktime_add(now, iowq->napi_busy_poll_dt);

Because ktime_t is 64-bit, whenever `now + napi_busy_poll_dt` crosses
the 2^32 ns boundary, `napi_busy_poll_end` exceeds 0xfffffc00 while
net_to_ktime(busy_loop_current_time()) can never exceed 0xfffffc00.
As a result, io_napi_busy_loop_timeout() permanently returns false,
causing io_napi_blocking_busy_loop() to spin indefinitely inside its
RCU read-side critical section until a signal or work arrives.

Even with a 64-bit cast `(u64)t << 10`, busy_loop_current_time() itself
truncates to 32-bit unsigned long and would still wrap every ~73 minutes
on 32-bit kernels. Since net_to_ktime() is now only called on
busy_loop_current_time() (which derives from ktime_get_ns()), remove
net_to_ktime() and call ktime_get() directly.

Verified on QEMU ARM32 (multi_v7): across the 4.29s boundary
(t_before=0x3fff00 -> now=4294705152 ns, dt=200000 ns,
end=4294905152 ns), net_to_ktime(0x400100) wrapped to 262144 ns with
ktime_after() == 0; with ktime_get(), io_napi_busy_loop_timeout()
reliably expires past 4.29s and matches ARM64.

Fixes: 342b2e395d5f ("io_uring/napi: use ktime in busy polling")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 io_uring/napi.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/io_uring/napi.c b/io_uring/napi.c
index 0724c608777d..0d6877a4d924 100644
--- a/io_uring/napi.c
+++ b/io_uring/napi.c
@@ -32,12 +32,6 @@ static struct io_napi_entry *io_napi_hash_find(struct hlist_head *hash_list,
 	return NULL;
 }
 
-static inline ktime_t net_to_ktime(unsigned long t)
-{
-	/* napi approximating usecs, reverse busy_loop_current_time */
-	return ns_to_ktime(t << 10);
-}
-
 int __io_napi_add_id(struct io_ring_ctx *ctx, unsigned int napi_id,
 		     unsigned int mode)
 {
@@ -132,8 +126,7 @@ static inline bool io_napi_busy_loop_timeout(struct io_wait_queue *iowq)
 {
 	if (!iowq->napi_busy_poll_dt)
 		return true;
-	return ktime_after(net_to_ktime(busy_loop_current_time()),
-			   iowq->napi_busy_poll_end);
+	return ktime_after(ktime_get(), iowq->napi_busy_poll_end);
 }
 
 /* Uses an absolute deadline, so the napi loop can be re-entered */
@@ -204,7 +197,7 @@ __io_napi_do_busy_loop(struct io_ring_ctx *ctx,
 static void io_napi_blocking_busy_loop(struct io_ring_ctx *ctx,
 				       struct io_wait_queue *iowq)
 {
-	ktime_t now = net_to_ktime(busy_loop_current_time());
+	ktime_t now = ktime_get();
 	bool (*loop_end)(void *, unsigned long) = NULL;
 	void *loop_end_arg = NULL;
 	bool is_stale = false;
-- 
2.43.0

