Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833849;
	b=rZ2pOIQtkYYPq5anb26PIo2qW/EJt0BzVLK2s9FOlqVndT3urq8HWuGwk/RVf+kzADD1
	 ZfpzRIrNMPSmOznPRD/VCmxTnULZAiX9hBGpyok2zk9g6z5mc9Rt/XZdH/slj7GzWTtXj
	 VD3LiZcVSALtSPiNuwbX0NrCMHxpn0hTXIRlraVFeOhoD/grUd0Xteb9vhUQGK/g9fjCR
	 Mb99JuCfLuUmc7mwYgKV1WtvXXr4NjXI24uSmvyzYnaOXQOqRgoSoHYsikcEBrc/a2Sj5
	 26okf0sNUPYAXn99VCCEPXDklCrrj3W+iNoY4m2CdxM4UEfTc8NZcJV0cxubfQoFxjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JAEK+ZsjWuQfVxMFEL4ufTA0GYzcyZIpV9FmPgDEw0A=;
	b=y88SQH/V8E+jqC6LnhTv/cbBOsrlOUMGV1AvNdM+ux8/gqiP/bz5qt8r1BhWGirxIjpv
	 756UAVo0ZvLBdsFUyGDVPnPQt949sV5O1tUuqcKYesM+OctNK0kRg4V1dEFLzQSCMDidO
	 nfekTZULPUyxO18LbIrbRgLcBXACmXHqU44nji8yNobIxczz+O05JeFuwQAJNI2QOP4jr
	 IU1mssvt5YuendvN/olwYCTOR2/wnaVmzM7HXP7DfW6exmm4No7e0RllFiTCoJ4NcGNd+
	 GkHLFp8s+5JAbGoeDqR5zxgxIyqy+z5kYLckBCAjQYueQoA2P/fNY8SNk+0gx4nQdoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HXiXpHZa;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A891E606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A891E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HXiXpHZa
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-51ac98da823so7914486fac.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833847; x=1799438647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JAEK+ZsjWuQfVxMFEL4ufTA0GYzcyZIpV9FmPgDEw0A=;
        b=HXiXpHZaI3fD/0n8Bj/2Bk77173xLShu6GvHUeHtLDniEfzLDNGwSOcdoDinMk9wN0
         mpQaz9NlDo5xyYftoAjFDQVebVAbblI0XZUFvwPxUUvwQAbY7dhJhYb+YHNjphtZvVPv
         Zx8f1VdGG3C+HZsqHydVAtefwfCqzQq6YuKRY8wXObgVy8ihczi+tt6XnPkAWoqAvhYq
         sv9ZFs8mfr3ruelXzVXOXkmif0DOnl9eqCH22lm311v/0cQI6yi0qu1fSnxmHeAT9Sas
         Eb2Dxe2VxeR3w+Kbiw2iPPzDe4dhSLtvabTGehqGAPQjUxDz/Ek3LtDW9XMR7UWj/Epx
         1iJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833847; x=1799438647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JAEK+ZsjWuQfVxMFEL4ufTA0GYzcyZIpV9FmPgDEw0A=;
        b=vOEMGbMvwt9QBu0Z1LBXXnGLufMRjjgwxWL93fmsiWXOVWbh/321VwdOo2yPanc+sI
         6/1FDPs6FyMdfZnTQvWwe1ayg0ubBSAfmTWpNiElMEMDXw182f+2fYVVMVahTSWowpb9
         dg8xUkN5gHEsoo415N1hXXTgBsMgR3RKKPzAwDy6NNfE/P9qRUl2tbnQJyY5g+393De6
         ue/gA6XmICKuLDG6ufocqodcvB6sOFfkKOhSZe9gGUhByHydDzdzEL6eixOxUyCu54V6
         meI5SPaRk9S6qW0PH8Dx7MZ3Fnjfmxa4g91JIIUJRq/U7lwsvbt+rQqpOjRhimVCu+00
         BKtA==
X-Gm-Message-State: AB4q+uEmciWykj34Y8DSw/N/amE+RLajx+Rk3aSolOXpGIAhqZK1+za+
	5tAkSnwtphCUElP1K3aEywBPUniVTZJiTcei6CKlCc+FR9D2zRNT7xo7Q1mKzkmNS7seZYD8npl
	u+Tua2Lg=
X-Gm-Gg: AZFdTZdhSwbH9WTeJmvWrZGulcQq5LCzKzDGE4Yh7mqBTdVNBz4vyzL8ol/zMOvUuXV
	LwC7t62HrfFV1D4gXrU8HmyT5Cc35ENeKfdzY8+xn4WXK/Ch0Eb0xeDSktXHkyURaJFm1IDsdpg
	iqp9/pkJ7yYoseVSwxxEXoMzTGeiREFTnj7Ya5kPje8kHYc0qgmCLpx6z1JKE7U0VKNtv/HLB7j
	PHYXTHTPkLEQ6J4jPL6OfdRu9khtHjnSzz9qRPFBRxvr7377pUIrdJLmRD1qRc/9wmj7u99Jvoz
	LaIv6y/8JJhzT1glDPGSgPp2RVqlD4EHoQxZrQBWWeV+M/6h9HCIMmmWfxMJiUnnG4v6UYpEXgm
	f9hzrz8wuoOskqlF9gUmePfxotsLq/aRVnSXeTItna79+BMz7slZrrGTzmJ0ERcthW/r1G6U126
	vn7xu+AGvRF+AnCGfafbBXSYCzjIoQhPUuOotTCR2Br+v9LgsrdtHEQrCM4dYXnjHthHLFck+b2
	tPFzeJqIy1kLt74Km4ztu6l9wW4lOhYBBeyPl/9sj8nYNeQEvYs1ukG3+lFVDbQQ1qn7CukobTW
	aNUEbECGUnnmpoBZIrQ8v84d99BV9PX3UBGoe21SR2jzo4/oNRbFb4pFtDeQ9Epgkz4UqCOkXYu
	LPf2fI7F0gGA1VbcULzUXLmvtTs6hH3t94Avad41+xDyn6bD9b1QHv7XnOiNom1g8Ncsqw8CCgw
	FUR0g=
X-Received: by 2002:a05:6870:a414:b0:4fa:6207:bc6d with SMTP id 586e51a60fabf-51982ba9987mr22089860fac.32.1798833847665;
        Fri, 01 Jan 2027 12:04:07 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:06 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 13/13] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
Date: Fri,  1 Jan 2027 20:03:40 +0000
Message-ID: <20270101200340.2877106-14-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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
index 72d0914708a0..bf8eec118d52 100644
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
@@ -1151,6 +1164,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
@@ -1312,6 +1326,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 			sr->len -= ret;
 			sr->buf += ret;
 			sr->done_io += ret;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
-- 
2.55.0

