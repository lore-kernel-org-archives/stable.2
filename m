Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512294;
	b=VxDDrt0/+9tqg89nFDxq5Pz6obbOES4hD92t798d3kES/8tKRpSzBHAbRJBa2bkHv7Zj
	 taslKcYMAvs7KC9G+OIS5GX1IWCXy7rzNKwPn83yh2NislnmRvDKyMr2e59lE1zrFbHsH
	 ZniDW91uqgAhxOSGWVP/db3SIsKFjVX2r72OZKGCXBY+NkeftFZmr74rozY+1sQFr5Q9q
	 muTlnz3Fc2wi+0UoEg027UPpmGpe7VdGCxXqXYy+5L0AqA9LgvkOEI4r598Df4E5JgBIy
	 9Gd0u8U7dq7bfrZaxwcd9iMi7r3SMRGrvg8KJiBFEj0FFt4tz4DCeXY5CGKWFeyNXkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QLtjQePMDqeqc3AidtONfLMrb0rblYKp2IZ+MyPrvMs=;
	b=QkPw9j2LrpXOrk6HIHw51n5cTdRRp97oq9RWuAnsddWE78EPbO9Bov/dEDrL4STkRWVx
	 HuwoH8Jaa0q1NXTgpqLx4amnJagdMubx5vifFovT9NOKlNdx8Ww6uilzSWI5TUXgdeAVr
	 nxDENyGE2O91QWXpHERuJzxknezKpJF6KWXI/PzD1/sJ3bY2hBLlXlQEYttbaf11e21kA
	 yF6SeVluPB3h+Ibk4pW7mrI2KZwehh3hhNrwfsNb4y+sgTDcnkeF4B+SdhzQUqh5x16Qt
	 p/5eZZ8e42UEXkSqamRJyHAv/jo4nV3+1ovZaK/n1up8Ch4vpvvwurAthamfW/p1PDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fhZ14ANf;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C54606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C54606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fhZ14ANf
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4a76f63b243so2640689fac.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512293; x=1797117093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLtjQePMDqeqc3AidtONfLMrb0rblYKp2IZ+MyPrvMs=;
        b=fhZ14ANfVuNzUTijB/tmyvnuhLoO3/IZJAJqPFn965PAo8EysixxyybEzS7sm7ZrZ3
         1pF9hP2qvUI+rXoF7fzCOCeoTNQiwaXP3rPLFJByBrwo2T3mA/H6MDcNbqMWCikcDtcl
         GkSWoRk3tTPYe2xqKYL1B4rFOX2GNTCJU7IlSME30uJtgwffwtOL7pyJWsY7qpFPOphX
         DqrbE4LAGvKiTcKAyy2Gni07tpNYoVnXyPZvL8grUzAN91TMhg28Jfh8plo/b2V/zQ+i
         QqRo/0jVkBsYmmeLbNgNFjPvWZuYjKj2t6FaJpVP2KvjCYCL33ElzGuXFnnAg1hZkmoU
         iDBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512293; x=1797117093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLtjQePMDqeqc3AidtONfLMrb0rblYKp2IZ+MyPrvMs=;
        b=j4okK1wgykdmxIkXae3XH15TtqUI/emLBVaznkUeqgYITSNZzJXSJO85CGWtU7RPsk
         IfHmBJdRcTpx4Hq6ZCa5hrgzJCrZU9ykZrsTGD3VzFE5m3fRkqJo82R48U1aDLT/IWvG
         0G8KRA6qCLKOBwXTCc80xcVb7sOAwy8/9BYdYmsdbaNBsJDAyYjPTh3XccZS4nq5/sk2
         mMOK7xBl2EJI1LBs3iBeNoST0ZxmxjCItdGfeGuwWtXqJRDZN9Ea/M9cydR9r8SPRvyc
         quPbB1GBJOaa7ZS9ppuofWZ3qE3BVOZ8KrO0A/r7akolmtOkNL7zW1+Ad+zHAsj//pYl
         wDag==
X-Gm-Message-State: APuU4Z9ngZ3eZdHHt8ZxaBqhqPAwt1erZZQxdAPpw21EQ6XL0Fqijnmj
	pvdSWpWyk8T1noGgeNWny7iJoLjVojIg3voElBzY/q6nC8VvX6nZFbedJp/Hg1RvkJCv5GADhqV
	51jrQ8fg=
X-Gm-Gg: AZFdTZc/NA0akvjYyOYwERs8EOI9yTjwVtrZDyN7sCiQxaTA90ZaAzGOCKFD2K9jRVF
	niBMJMARCWrOvh2EPQkxqQgypMiy7dtQ2dX/vsYtxrHyxl0SyxXPxQtOgRNxBCAvzcjzppqYNoK
	CZ1p110cU4jL7GNLCq/x4hCeK4NDMTMFQCOJGV5oBIHAj9Q4i1E3e+0NJHpPJXxbF3h5+OVC4+h
	uxMHHO0BilG3jj+3cqxKhpcICoRJqHPqkc/WAE4fD+UbRjuyJyru4gHKHN3/btH4uQZnLeaTEIB
	zGS/dRYewghHp/ZxNK6gbuYVb2zz3rrqg8ylQjWAnNrpcyuQsalTlEHxqvYKqA1303/L8IOulhQ
	oSarMoVC4fUYbNsdQvt1PBrDfsoxr+7IKd9bos9Hri8v/n/s7kv7bRcFZ+6Yo8b+VLCrjYVxs3w
	tdIU4NZsX07T4olphEW3fFB3AlZTzDgVqVBrENs05s4LxwRSICUgFrfA3LvweZJRn9vkn9SYV7n
	wVj8SSEbmJh/C254Swrc6KZQ36XQrBvH4hOL/1ULNN9kbzn5lLDa7PV7K7uSeZvpcPJFfmnEkat
	fTyq4jXtR/CJT1IkGj9bH+zhfQ7WxTe6UuI/e/8wBOiypWvjRs4VXUsL5vhDbUajCWsA50E92uC
	wSAzdHbuj8TKdH8znkYoygiJMenfNWLt62D1N
X-Received: by 2002:a05:6808:50ac:b0:4d6:9133:cff6 with SMTP id 5614622812f47-57f2081b0d3mr4572521b6e.29.1796512292698;
        Sat, 05 Dec 2026 15:11:32 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm4163964b6e.6.2026.12.05.15.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 12/15] io_uring/net: restore the cmsg buffer on recvmsg retry
Date: Sat,  5 Dec 2026 23:11:04 +0000
Message-ID: <20261205231107.4023506-13-axboe@kernel.dk>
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
index 01a3ad67474b..6564d24e49c2 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1037,6 +1037,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished = true;
+	void __user *control;
+	size_t controllen;
 	int consumed = 0;
 	size_t len;
 
@@ -1074,6 +1076,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 
 	kmsg->msg.msg_get_inq = 1;
 	kmsg->msg.msg_inq = -1;
+	control = kmsg->msg.msg_control_user;
+	controllen = kmsg->msg.msg_controllen;
 	if (req->flags & REQ_F_APOLL_MULTISHOT) {
 		ret = io_recvmsg_multishot(sock, sr, kmsg, flags,
 					   &mshot_finished);
@@ -1098,6 +1102,12 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && force_nonblock) {
+			/*
+			 * Don't depend on the control buffer being untouched, a
+			 * protocol may post a cmsg before it finds no data.
+			 */
+			kmsg->msg.msg_control_user = control;
+			kmsg->msg.msg_controllen = controllen;
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			if (issue_flags & IO_URING_F_MULTISHOT)
 				return IOU_ISSUE_SKIP_COMPLETE;
-- 
2.55.0

