Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833798;
	b=XAAtUgH/Y/cTh6xfuY0WH3qU8T28U1AZFFbt2oNnDSJ1KseQKMJEuixIodYfGC9PxiY0
	 1ktOvvHEsusUDBKie32C1Nmm0QBA6lsDzsd7tkKSxVPuTQAuDBc4yWv11kO3HpCupHpDD
	 obQxGyn3ObAHUApSY7Bx4H6OLnmU0EGGTSwTDV8ewa0ezk8TBH5JHi9O8KCcwY/eH76Sg
	 SP6QdMjThtd3boLHCxo38qqbIkH0UJrBpwAayHULoZ9tCnmngp7jsMaBB6czqYg7RUJF4
	 epYl5YjgckRsae8SwyRTXBQHl4H5dPceps8sydHrXCRVyb6U5/QkJeqX4q5E1+tU4zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=67ArBJ/UMRKKw8XL+qjK/F6tRLUg1lpgxFVqP0V9Tfs=;
	b=prUbqCxmC9ZQXcugC4ZiVSwNeDQONQ+GSWPqj0IFbXO0QnQAMjNX6JB1G2czeD9lwhCm
	 LkfXr3lmp+l9vnzrAo3v7l9tGK2CU4INP0VeLkiEa3N5tvlslmNv6ZcCHBMVBzD98yQ4S
	 jO9RY+F4SoeTtN6garllATBAP9n2KR7uTRuYqmEd0c3OLQ8gwSTPYsRRDp+WlonoMnhWu
	 VVcSrlgxTy3tQgPiqpJ2bO2PTmV5WKczcOYzh5+WNurSgjY2jSOcBsCMYRsj5pew/3ksW
	 8VahRy8g0K3tb8jkOgyM/Y/8hZOJpAvSVUDU+SLH+DwedFE935EcNgYfiJzdqRhREzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="sWOmyB9/";
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9EA606A686
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E9EA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sWOmyB9/
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866c0001811so4027562a34.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833796; x=1799438596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67ArBJ/UMRKKw8XL+qjK/F6tRLUg1lpgxFVqP0V9Tfs=;
        b=sWOmyB9/DweuKMZ0E33jZ2p55sRcEQexiwjkx4e8P57uLxHa/gb+Xi+KH+5mBqUSqG
         Nx0bRlYnvqtp+lcHeoBAhhHOyvit12eOGYnjzpFp9Q5w7P35bnQo657A3nGJSvqsoUBZ
         byHqmq4kP353wBcN5dAY6TGhaGElCQxPECFJ8jnyH9nAb58ldqH3b1xJn5xwUEG9FDWI
         0/tit3RzW6Rr9eAQll/RBcFt0QSlABrvmBg1hrjTF/48zMxDRS0lrg0R/JX/qBe/oiXo
         y2te2cDeXIhYrvk/4k8fXavAtsqnJvEnSTGKX+W7q7r9mRZ5uO9A5Ped/9HtnjcE0XWJ
         YRDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833796; x=1799438596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67ArBJ/UMRKKw8XL+qjK/F6tRLUg1lpgxFVqP0V9Tfs=;
        b=vnMhvs6y/IxvybLF00esvvEcj/kFOXhKJAuKO0VUcMnfxsgQ6XOgWl0mI1iwqfFHL4
         9ZXonBzYrCXZ/3RfhT/MtpphPf2cxxL21aj4j97tUHpbKId6+XUkuzotcopU+FFRfoq3
         lsKLglq6C+2pIv7oTc66ACeSSVm1sNeQinXDdYRodVptWjClTaCI+SThjvT+XUPrTRx8
         8LmattOzIY9NL6/hnzrvYtAY0GpWOdKWLZ9ZdCpzkDjtQivPro8wy69c6WREyYB+IGiL
         W8GRgC/ZiTiSGca+00nc7DoCAp5nXa3kAey/wA8xdECqzIPjXQOsrbc+l6XkdeGSIEzO
         j6zg==
X-Gm-Message-State: AB4q+uFHbH8XIRpEB8EuguTYp88DOU93meEZmXFrcf0efKObCBkG0Cjk
	AYqBNCZL7wE1/oTCM85CiVOTJwpg/wVs/QoFdtrFGgbRj8G4UaoFL9Nkt8Mk9pvIh9LPqA1hk66
	C5gcSPAs=
X-Gm-Gg: AZFdTZeTdgcIzxI1oUvQ9Vs6JfiSg0QSQ1WRHtg2w2AhHfWkySAJ/mouAYe4sEC40r4
	CRKbN2d9F2CzAZZu8omYShB5qEzXGIxU2V44JZgZjvjL7RYruX62UsVHWtwrMeXXMV6hhPtPK0a
	qhjGaRBId/J6fwPhAW57yhr09TewO4s5DNuAgAnqpY3xfpPOMoBn7m7Yb9uULm4yEoP8GR60uoM
	9AgMiBEUpT9i5HwyfHIhxzqNPrzH5i51CD4PwqmmXf1VtzzJcXoldZ/YimTdrctTr7gTuCNPXRx
	4K2C7krYmI/gj7jw2BG9zHt8FLKc0T+0NOQdkUxyUd+/RfgI41KNgbGYg7j1dcjQQeghlHc5eH9
	s7RvBV2TTCxzvkInjQ55ou4VqamNbm+/WSlUsbDXTUKtycLFYoT8cimlYnKfUUAo+iKwXyT5vhO
	cVVKGf7M7pgAuexkjiCaN7vLyU6cuOQFjFea6p0DSHxqF6vu43IrP4eTx6y9XvuesUnmk3kOfpe
	/DwItxLKkXx3YwjTXsxzLvGNPZE3fiBF8npm8s5do0bZ9DcS/hbK705cL/gMkMk/0UfOuzOWk7N
	d87Nr0uN4pcIt5hhuXYdY9tQKxEOh2KhgHv0NGTdPqRGG2dgD4QraaIvpmqWs5A4I1IVaSCK8A0
	V5bu46ZkHCbO3dbmC5iUJ29FYBD23+Cc/mYsbtUBCFwUKQQ5Gh/oDcQ6rOw==
X-Received: by 2002:a05:6830:4103:b0:868:8373:155f with SMTP id 46e09a7af769-868837315c0mr9433376a34.23.1798833796693;
        Fri, 01 Jan 2027 12:03:16 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 10/10] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
Date: Fri,  1 Jan 2027 20:02:57 +0000
Message-ID: <20270101200257.2871077-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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
[axboe: only io_recvmsg() needs it on 6.6. io_recv() has no
io_async_msghdr, it sets up the iter with the remaining length on every
retry]
---
 io_uring/net.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 9dfda4745428..6c253f2b6933 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -148,6 +148,19 @@ static bool io_net_recv_retry(struct socket *sock, int flags)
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
 static void io_netmsg_recycle(struct io_kiocb *req, unsigned int issue_flags)
 {
 	struct io_async_msghdr *hdr = req->async_data;
@@ -936,6 +949,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			io_net_kbuf_recyle(req);
 			return io_setup_async_msg(req, kmsg, issue_flags);
 		}
-- 
2.55.0

