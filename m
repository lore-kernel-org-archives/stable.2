Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512331;
	b=ZMBy4V8I32bVaipOKD/VWMOX3gtjxBbETuX6bn7aavWbSHLMxqtVvQZsLT78BABsezUY
	 e80hAYrhyrBnX8AXWgEbXRaRucljRNV0d+Cr4WWCxjfVzLks0Sqcr2ZKo95rZlmssXRIo
	 Ven9IHYqNJEXNq8Va0/IprvG3Hhq+otzAb7ty5q/t0MNKLIreFUujPSv4kn41cdApjZll
	 x90U1xFdVliiHnefJOyUesondFhvbln7iUKPurHCX80j+hJ/eJDGSREQve7N8tM4yyF6y
	 4svVZ2bJ2CUMZEfMoOZnPcYXo8m2UkX2ygCGCIC0zBLZh3a1BmeLNNXC+T65gbS56tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FsEVIxawJxIHtmQqo81eWscmyvyuxScrCTqMpVntt6A=;
	b=zyQTyjirnhwX88BrPjj2vxljdEzKtdGPdYOGcF0NNLfOEN9xbvyGkA5VAaM1ngVA3YS6
	 iLYwhGgHzkcTOHnoK6acJITbg2t+OLs8n/IEQvMfipC+K99gbzvP9Hth/ibSI1BzuZyHG
	 QWoF7LkPTMsfGooQ77k8fCjmUl9eroouGKpL2uM7v62+IP1QliMQ6u08+Aiu+bVuGb3vj
	 b4HQgZ9c+5Co41TvdpJruRylSGKH6URXFhuzOibHeuTfl9iXbSdXQxela7ISCP72UAIEl
	 QM6SfUkbH5qsKw+gL8gL7NhQdo70m8k9oHu5lUbYCI0eTPhyaBnmJ0VkSMEuIUi9nxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="HOVj/L0b";
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99287606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99287606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HOVj/L0b
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8629c7cc36eso1334638a34.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512330; x=1797117130; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsEVIxawJxIHtmQqo81eWscmyvyuxScrCTqMpVntt6A=;
        b=HOVj/L0b5+9n5QzXF+WzS0l7oYxJLKAAHMOcrSJlZm8YBdR2i7gjKOE6HIcBk0FIvl
         PZPYRcsLyXNxaNxrRSsjqvGGgoCm9hOuUjBbZTiHW1lL5TsONDR4Eog7wy8LLcgrHQ21
         r9vWQgYG21FtJrnBQXipRH7mOrNDqTO5eInA+lmfigCxcutXcTUkuX4Yma2rb0sgOOWy
         onMmuJ8od2+B9II2H+iuGPuTSlNoefDuh1O/09ztcTwGKp8c3u0e6SwUvpqiyUOCSh1I
         T0XJ0ADYwCRb6fUr0Jrles9PYAQ76726LtHU7NgA07hBTerC57KJD2Lf6zYjiXg8Nyt0
         4tyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512330; x=1797117130;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FsEVIxawJxIHtmQqo81eWscmyvyuxScrCTqMpVntt6A=;
        b=xCB+7h6SjWDwzbEbHXK3XcBuNcns1PXrIpGESBKpLp5OsSPO5FqikcXpJH1FVLKIZd
         okMmcvy0p5FwWwrRFJItEJG6in3VWGtlgN9cEnn+qw58vYeC0KZt7KtTg0Jjtd0v7I+i
         ZH3d/kPf9Q74sUNKknEwv3AigaSLoqApNlIKIWIHjhWHzCZNtxR5hu+tB8MMASfRvvaJ
         XggVWyrW47hGhB9K/2l6M93Av/iUvTixk3iqpDcbKadN/cbS9jf+bAUa1PVPmq3w784v
         kPOuFclub9C5idaZ1UV6IT1tYrs1TH8PwPGJShzZ7SRjtYyF7IKiHbcLCDjN0UsI049j
         pL7w==
X-Gm-Message-State: APuU4Z8MD6ZR7qBxDoiI4xw6pZkrCT0kRKjj5RGRd0m48X/AdybfApDE
	ibmv1wC0zCNgzcFy4wBS3IQBfdp7e9DNB6+YQCt+TWooWE/BYg44GYNk9YpFE8NW0he+Uu22BLZ
	0gMMG7E4=
X-Gm-Gg: AZFdTZfi7kB8ZJ0+eMbTfSIqD7nd24BfEgyRHpW8wJPxqSsW4Qd1Nv2/irgXBXLgz7I
	3DHF3meLIpcH0z9dFxXI1fJZjobWTNEkKg2n8SAwmW1T3b4LsPU18DyMwHg/AUBz+ONI0F+NxFL
	B39+qM+4vKm8+E90eOZiyFzVpnztLc3/TlcX0ZEsUbvCkZu34yOvQQSX2yewE3ai7gmHlYNXd3Z
	6ak5hhtgZpSUPZqHhgyamgf1UuXcXXH3MAcEODSyaFtLSvJAsbX8hKO7mY8b3dnekfoAxz6+iiV
	NQDzy9uT8UoH4C1KyQClp7WLGd/224mfAtc0SJXwMSP7pf81G/jAhVIrgWmes1lm5xwWxXQ3dWT
	K8hG5kNQj7tQhYxTU5AG2yLtou9ARvQfHdDw+xSK1Fe3mSaxqdu5pk28+f1aXWfxC3HlLMBnDFg
	W+PVTZyQvGKKypOKVrPXKp3ADb4oJ3Kgc3t8cbstcUWxG0WqbSq/PcSQ6ZTiL062rv1pmp5/O/L
	XcsdRjmP2FlgT8dXZB4aU03T7WfMf48e/eDfKxi+pOQJnrQYZ2AIirpoyyz7fEqeuibrOOmgskW
	l/uac3P7WDf+o3B/KO1UzrtWTodRtlyOtYlGXq+JxyZypG4wQJTwdD6sTYOPosXpghPJld8E4hG
	U3xNkYk+dFWIFZBCz92+bbFIUMaKPCbSMHI6f
X-Received: by 2002:a05:6808:2381:b0:53a:65aa:152e with SMTP id 5614622812f47-57f207f5cbbmr5839997b6e.35.1796512329719;
        Sat, 05 Dec 2026 15:12:09 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:08 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 10/14] io_uring/net: restore the cmsg buffer on recvmsg retry
Date: Sat,  5 Dec 2026 23:11:43 +0000
Message-ID: <20261205231147.4095031-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231147.4095031-1-axboe@kernel.dk>
References: <20261205231147.4095031-1-axboe@kernel.dk>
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

From: Chris Mason <mason@kernel.org>

Commit 437e79d6a2a7aba81d56c11198576a72574e6d52 upstream.

A single-shot IORING_OP_RECVMSG that is retried after -EAGAIN can report
the control messages of the failed attempt, and hide those that came
with the data. On an AF_UNIX stream socket with SO_PASSCRED, the caller
gets SCM_CREDENTIALS with pid, uid and gid 0, and never sees the
descriptors that an SCM_RIGHTS message installed.

io_recvmsg() passes the msghdr that was set up at prep to each attempt,
so a failed ->recvmsg() has to leave msg_control and msg_controllen as
they were. recvmsg(2) doesn't depend on that, since it copies the user's
msghdr for each call. unix_stream_read_generic() calls scm_recv_unix()
whatever its result is, with a zeroed scm_cookie if the queue was empty,
and put_cmsg() advances the control buffer. ____sys_recvmsg() then
counts the reported length from where its call started, but the caller
reads from the head of its buffer:

    msg_control = C, msg_controllen = 64

    first attempt, the queue is empty
      put_cmsg(SCM_CREDENTIALS {0, 0, 0}) at C
      msg_control = C + 32, msg_controllen = 32
      return -EAGAIN

    second attempt
      cmsg_ptr = C + 32
      put_cmsg(SCM_CREDENTIALS of the sender) at C + 32
      msg_control = C + 64, msg_controllen = 0
      put_user(msg_control - cmsg_ptr = 32, &umsg->msg_controllen)

The fix used here is to save the control buffer before each attempt, and
to restore it if the attempt fails with -EAGAIN and will be retried.

The tradeoff: with MSG_WAITALL, a retry whose control buffer the failed
attempts had used up went on after a short receive until the data buffer
was full. It now completes short, as every recvmsg with a control buffer
does since commit 78d0d2063bab ("io_uring/net: disable partial retries
for recvmsg with cmsg").

Fixes: e54937963fa2 ("net: remove cmsg restriction from io_uring based send/recvmsg calls")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 09ef15e0700e..476ae9b38b63 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1045,6 +1045,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished = true;
+	void __user *control;
+	size_t controllen;
 	int consumed = 0;
 	size_t len;
 
@@ -1082,6 +1084,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 
 	kmsg->msg.msg_get_inq = 1;
 	kmsg->msg.msg_inq = -1;
+	control = kmsg->msg.msg_control_user;
+	controllen = kmsg->msg.msg_controllen;
 	if (req->flags & REQ_F_APOLL_MULTISHOT) {
 		ret = io_recvmsg_multishot(sock, sr, kmsg, flags,
 					   &mshot_finished);
@@ -1106,6 +1110,12 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && force_nonblock) {
+			/*
+			 * Don't depend on the control buffer being untouched, a
+			 * protocol may post a cmsg before it finds no data.
+			 */
+			kmsg->msg.msg_control_user = control;
+			kmsg->msg.msg_controllen = controllen;
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-- 
2.55.0

