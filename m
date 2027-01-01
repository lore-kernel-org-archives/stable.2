Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833884;
	b=ek3SoTSu4+KxteRv5QXAN5nBa1nuhMQiKUJ+twxwtj7IPB/5ZtKVyqudoQY/xzrdT5X6
	 sFtPRTcDrgGr91pz6TIj1bKiJsTFVcC6MPsAN+3Wl1tNJts/8zNjuuqN2jjv5/dWWmcpa
	 hXJlwtt+vj2UJ21yHZnCtWWpj1P/bUgwR6pd45JajAU0wiMUlmogw0GKcMuTsb22yTcGA
	 DrstefEV6+u2fprHdSO0q8POwyDTO/hwWfZGZlpd62lO02TG/kA4G83qON4ASF5jP9kWK
	 uj4eBXAxegsqe2TbhZycEG3lc7vRFq+/JV32LNSXkMAxeSrG3K7Lg/kX9MQZvfZxSQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WQLPeY6upmy2i3riFUz5yyIjcu6zEb4XL0HLCbRJaBI=;
	b=YS8saYZmZK9dbaoG04hkdzQ3fQeXRokvf3BnLNQxV/gCKIqnCSzjZw51lssAWFpbZ7Xi
	 0X6e1NeL/djl2cdhEsPqtMzAIKsHyERHoDGoY9H4YiX8c7/Nn0DCcDF097/sClcw6DHnp
	 /pj1HRiY4PIy+CPr8eHSPOtjtybMI0VxRG0DQXa+1Qdt/isWpVGPS/E8Qw6bF9t8vPxWA
	 Ot1WSj71eoFWYIXYxz59nSJ+RCI4LqZh75DTk98GSvqMRcPbFJJXAoYTtOzizIRyUYYR4
	 x3HXj/A93+xpIquzrmsr/DKliuM+l7JF3q7goBg2kIO4K9a+Y56YXllxputALi9Gacw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vQfsPiry;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A62D606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A62D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vQfsPiry
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86653b3fa1aso3291529a34.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833883; x=1799438683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQLPeY6upmy2i3riFUz5yyIjcu6zEb4XL0HLCbRJaBI=;
        b=vQfsPiry7VlygrHgkF65lwizbPBq0IoNbTLGI0fmLTqMfJYRXPJgawYZVxvwA9E5ai
         odY6YH4BhErGdrSi/l99ZldN5mlJUignswMtzOw+/buL7zk3KZva5TZ6GxoevNppPeKO
         cZ3IkxaVwy3ZLt4WbH2Lk89OdxQ7Y8QEXR4xFTvfL3oeIx8JrGa4vKUdbfF3LizRUfVG
         IH5kOIVNbelau3VMvCp7o6uyRwT1GGn6oS97zLIPSVeuEntE97cKhSWtpLHfz35r35YR
         xQHX0PCwCASUxnxTuRGkBXxnwRNhch+fsANBQqiunrc+pd+3sHKRci31+J+FcrsMzcmM
         AoDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833883; x=1799438683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQLPeY6upmy2i3riFUz5yyIjcu6zEb4XL0HLCbRJaBI=;
        b=RXbvr8assKGy/aEPt0tpb6npQqemLUaGK6BXfUsGjcWVzyr0Unl+IemFuDjxdJ67rm
         c8NMtJIJ9YcCxZ9hsndM5u28POekb+pf6JaKi/IaLC2DaCi5gIB1ZH7ul+fl+5T5alNV
         en+b3QqHuEsn2BXN3bBnA3SIIWFvJ1N9zLPnjEd+maEfgkHEDKF7ml8h09WU4IA8G5fo
         lkFVvbW3aXraqLL/RNS31AA6I0vR6vpRQ3s0pU+3ud5XY+KD2kMZ5c1c9S7wQZRVJMhd
         5GrKb/ypbS++YmUMqn8I4RX+B94wy+NgfSMdeiRW2gyyed9/nYkl1uFOBn6ToCdsaCgs
         LPkA==
X-Gm-Message-State: AB4q+uHsdyPLe/Y8hv3u9QmafhvxxojdwI1C/gEK8IbXiVp6oOQZxjuD
	8zneCxD+nLcKMLvvs3RAueNuTk1IFgghw3Vk6BEtGbJ749WAut2f+jbu5bAWTVBkDq0o9pN221t
	oW//YsA4=
X-Gm-Gg: AZFdTZdMAXtqBaoPx7VVfK74mfLOKLjPI4snfqSKDg7OVyv+Sx1k2VZTo7IC70gJQkJ
	hYmS0URk86V8dFYsbqllXL1suF4/EKO0myTT12l+vGeaBSXwIOghMDx7kjy/HRVfMW0KArlH/6A
	GeDVF9d2B2eJl8i63QqZhM/HvSz/zPIPFovINSDNXHP9hE+1XpO4RScKehVCL3NCkswyg+wNH5/
	kd7pXdQjDFxnU8KphmEl3ye+9lBRjWX2MxSaec5SjHL6BwPplINmrK40iL5o63Ee9fTmrji8xG9
	vLic9rb9GJoRa62KjhDu5YtvZ7LcWwWuxWcjqdoNV3rM3NZeVCEo5+s07uagb3GXG5AaUlO9C/J
	s1HHSdtWAXBXcpZcTx0iUgtQOsvUKuVVJBX2by4RYqz7gv/Rc+kvQnshlYnZj4AkFgZD3Lkh2M/
	nsH1DrIOzs0GFpzumbJ8B2mQuH4y9P14KkokN/UGUUzf6jmf/bafhitRnNxRgHylacf3Ect533j
	qJ3UT0jcAAIk8Z4jb4NxyBam3+S3+I0ueCAaYuOb3qRdSs8hfpZWz2jlqFewHWMz7oAkt8FRCMv
	GpHV/y4OSnaxw3kfqIsARdpRMmijUDl4tvHC3IwU9pp4V5iikNAOtTOdx+q1gTI0ekvEvLML3f0
	Xg23OHGdiNvh0O65svGvZjIIVVWjeTsSnSqb8mivRrUtifVMHKnHIiutqvQ==
X-Received: by 2002:a05:6830:680e:b0:868:8a66:7e87 with SMTP id 46e09a7af769-8688a6684bdmr6453820a34.16.1798833883361;
        Fri, 01 Jan 2027 12:04:43 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 18/18] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
Date: Fri,  1 Jan 2027 20:04:10 +0000
Message-ID: <20270101200410.2880912-19-axboe@kernel.dk>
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
index 577fe7921ab7..9d23e78f904d 100644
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

