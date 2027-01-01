Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833925;
	b=JzphvNykPK7niHkmPrb/hpZtsV3m/XCWy2Z/ZBJHf1H2Axwne8n/6cbu2sO4EGVP5WQp
	 JNUZOUMEJZb2H5zskJ2linEpFfDpOfj2K+W0lHW46QhUBd/EvPLbxa+vTjehLyTwyzKo0
	 AfotSztDVfWcdU/UcekcuJzjKcy8/E0r8hcYQWI2KC1NBWZX/v5pUDechyF0Wmjg8B6lB
	 UQ52lWu4GWkuFLxxE7supfHrTjONAQ0uiiA4bBEQFt2cebk+upBauSVPGjCNIikkgHVza
	 mFGI/BC0Y1ub9FCfGMd7s9AfSLYm9BXtWG6WJ/4sDHIixZWxDLNY4ZmsCm8IhzQLcLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tB7A8+tVZyrYvipagFavWr/lWy0T/JcY8y2rEYGnB9o=;
	b=xbYu68CSYt4TwrqJHOqd4x7UcjDcSpQtPKLwmfVzbR/9S6sJ3bfiD0iBXzfCbiS88Cgg
	 PyqBqJPKNMWgMuNao2KwUSe4LA7s/YevFWcpueNVsQmKFdayj42yHmD+laZwswEhIHg6M
	 87VFLB5xg6S5nCEzK4Nv/9hTqCzAbI4O3n85LN8HNwsvsx/yrFoA1URYKyOyOcazKTqzq
	 5ZR5cYUFy7wOT3S+0uhKdfCAuUF6zQ4xItbnUo5X4s8BTRp3TSrlBDqJFSpAvLiZ9F7gw
	 g357i/GT8nD+b5RJ7fd9ad58ge/uRyCeTTpnZmXtHcbMK/LPjYapp+5AudN2zRDyecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GRBMx4+o;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291A0606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GRBMx4+o
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-4b28d9537bcso6191248b6e.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833924; x=1799438724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tB7A8+tVZyrYvipagFavWr/lWy0T/JcY8y2rEYGnB9o=;
        b=GRBMx4+oM7+39IYG/3/NT+gG2FyjY5Fhtc1C3EV6YM8v1bN+mSLyCQI5LBjEOu/BM4
         L/45BrBLyROpB3uobHXhnxUQKUT6fPceLebgIbswDPsgPc9Nh8eXKm4dB/VZ/j2axhet
         GWZRtZFQiFV2vCDYrA6A5u/hpdCXqokjXJdAaCQvbIPOvC8/H2sMoWvLdVT6BbUew6jj
         gfgmcqKRaHJI38pHCjdZiXLAsoinTPkVcrKMAXy3In5Ks4NuyDuKHZjGV+yaVwmlXjHM
         INfkTFmyx4u9ySpZ7vQrXFRcvsUzRIcFO7o8C/mIxmJifnEZ4Zmv4KLSZO+CaMfPEYaf
         5Lrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833924; x=1799438724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tB7A8+tVZyrYvipagFavWr/lWy0T/JcY8y2rEYGnB9o=;
        b=zANOIshCjn3/VNvE/NMAiIJ2WtNdbTaAkEm5he67MbUYN+62uBhWoXObak4NXCiycu
         AgdJpdql4U4m9+KLbZd8O91/uOI7JJshYgPpsk32OdTidvCbMHSOtD5rz8GT8e7/uGUU
         bL8VM+jELzeI17elZFUXMYgq6AEh5Yzkr1r479eEkyR60JtdNVUMuAqemB8IPf+uZabH
         RemVvUDgS7OP2SoQ7W/AU0wH/KgVKrFcSRIUL5ICzZdW0aOW0LLGF58/gBTeWdTKx/SU
         hljK6wD5LLjssGX9hz07cXRwUc7eL3mE254RLDWxJzXDAz0EOnN8n2P20LTf3Kve+GOB
         w1AQ==
X-Gm-Message-State: AB4q+uHBjJx1n3Th0512Ijjd6rYNpARIYrEIk/ia+zVj0CN7wur4abVH
	ZsG6fcWk+e5/sMfODlQFVAiLJOebQ93Nc+QdN54iJ3HfBc2DQXKzy/Ypp4Q7gaR5/LTN0KxaDj7
	t1jqs+jg=
X-Gm-Gg: AZFdTZck9n5Jpngteoy04qp80gBSfoLE46QCDa/QEy4jdKtGnRfE4mXn3vNgaDto/az
	n3KII3ObFndiOKf+KUOTZen5tNQXijNcQZdWPBRiDIsFBCKyfEQP5so6e3tZmyRaIdREd16iCxX
	cYo690hMRPQla0HwkVo2EP2sWJrcxJa9CiqpAk+cHvceyFk32oWsWgP4Ec/g5mQ2aB0Dl0yvx9e
	pd8B9BAa3aDvLIKMsj+cxEunZepRQxA7dbC19QSH8i64KKJx0+eWm01QlSOZdDisc/vG1ZBEss9
	tlTPNUms31IPoNbOxWJZYLpROM8Bt09EuXyuTcS9JH9pNNEHN8p7mVv94khZehCrprMd/yHtJth
	75ufUywfX0tRcAqe91hHnPiPtrTHXmSEtEksH7f+DLntMAYrQIpHKMDi+dW8BKZyEyvFAKEOZek
	pRXayaFjJGycO5jjxj1EI39908dL2bqNltrIs61RDVzUeMQqXqtkHsEM6EeFesUISo6PVGSlbSK
	LVQBh6OHP2n8hB2beWM9pOD8FiBZL/mzJih3/ONrDg92w5aMjDdbwhOJ4cnlmd4e0XPwK8bFMsj
	uqqM1vC1NshXKU8rYjPWjRO7CotTW+iNTnxjHgXe7hgk95BxGI6c8XEjEbR9rc0heENZ77RGt/R
	paOq4q/K7l95IgPLNSiRlH5wtjbbs9x6eM6aqU+YMDmZWGde1uH68un0vlQ==
X-Received: by 2002:a05:6808:e89:b0:56d:3258:bafe with SMTP id 5614622812f47-589299372f0mr20572714b6e.6.1798833924228;
        Fri, 01 Jan 2027 12:05:24 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 21/21] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
Date: Fri,  1 Jan 2027 20:04:46 +0000
Message-ID: <20270101200446.2885154-22-axboe@kernel.dk>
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

From: David Zhuang <i@dz.ax>

Commit eae26529a6c2d16296a5d0f4c0a6214a57c3ce7a upstream.

With MSG_TRUNC, TCP, MPTCP and SMC discard the data instead of copying it
and don't advance the iterator. If such a receive also has MSG_WAITALL set
and comes up short, the retry uses the iterator as it is and asks for the
full length again, not just for the missing bytes. It discards data beyond
the requested length, and if there isn't enough of that, the request
doesn't complete.

With 4 bytes queued, 6 more sent 50 ms later and a length of 8:

  recv(2)               returns 8, 2 bytes left in the socket
  IORING_OP_RECV        doesn't complete, 0 bytes left in the socket

Advance the iterator before the retry if the protocol didn't. This doesn't
change receives that copy the data, as the iterator is then already where
it should be. AF_UNIX and AF_VSOCK stream sockets do that even with
MSG_TRUNC.

IORING_OP_RECVMSG has had this problem since the retry was added.
IORING_OP_RECV got it when it began to keep the iterator across retries.
Before that, each retry set it up again with the remaining length.

No application is known to be affected.

The problem was found with the help of AI coding assistants (Claude Code
among them), which also wrote the reproducer, this patch and the
changelog, and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Fixes: 4a3223f7bfda ("io_uring/net: switch io_recv() to using io_async_msghdr")
Cc: stable@vger.kernel.org
Signed-off-by: David Zhuang <i@dz.ax>
Link: https://patch.msgid.link/20261229-iouring-waitall-v2-2-5f6509f55e4f@dz.ax
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index dcffd03444b9..f75e42a6e0ce 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -179,6 +179,19 @@ static bool io_net_recv_retry(struct socket *sock, int flags)
 	return sock->type == SOCK_STREAM;
 }
 
+/*
+ * With MSG_TRUNC, protocols like TCP discard the data rather than copy it, and
+ * leave the iter where it was. Advance it for them, so that a retry asks only
+ * for the bytes that are still missing.
+ */
+static void io_net_recv_advance(struct io_async_msghdr *kmsg, size_t missing)
+{
+	size_t count = iov_iter_count(&kmsg->msg.msg_iter);
+
+	if (count > missing)
+		iov_iter_advance(&kmsg->msg.msg_iter, count - missing);
+}
+
 static void io_netmsg_iovec_free(struct io_async_msghdr *kmsg)
 {
 	if (kmsg->vec.iovec)
@@ -1153,6 +1166,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
@@ -1326,6 +1340,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 			sr->len -= ret;
 			sr->buf += ret;
 			sr->done_io += ret;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
-- 
2.55.0

