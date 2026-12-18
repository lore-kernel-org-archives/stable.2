Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613092;
	b=0NZeHiMa8K0I1icUczZpkB//8+JLs2BIh5mbAgk0hr6PbsAYfmPhFhM8fS4p5EnNTsao
	 CLtPmxr55EIFzNxmUfK/hPpl1pmSg/bRiTRAQ6oa7TYNYjNM2Th/REgKmuLP596iM5ypa
	 9S4a5yvHWeGcqvVA282dzEpboytB+G+Fs3Cx3iBBrrbjAMMxRzEpI/8XdzhXMAPGaCu5M
	 EHHu7qUQ31/qegzCzuMMr/uzzSVAlSzfhUtgrvuQNhYYtNhMux9Xd/07ZptFlVRVc77xG
	 hwouazJxBdUCR9ce4FLkBU2FnAP+IjWlSJP5QaJ7gpaOPaLyhIioegkXkyoiFHfBUxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+plIulRKrZZ78jSXPG1Vpj5ChcWhwTRKSg/dhGcZOig=;
	b=fbLLQiw50LVo6q11/eSgWtiKwlJIHXGmumRF1x1dxKVOOaBZuZYraRk4kxJrdgwL7huB
	 9vPB4ySIXV8M308PAh4HzPcmJrWnZ5y4uvxcXlloNwF4HGLQU5wK/S9NWBYnO7nnkRmgO
	 SyI5RIJlcGfppoafi29HFaOo89e1V9+fJxRWIWRZTdMWo3Y3Setd/BS5hvzlxKbpkuGhm
	 fs5FPcPeYMe/xzbWLZLpC1tSHMFHxHM7a3I/Of9zahK02IufqOFhncg29UbenxPkU5wuS
	 6fuAmNuaSY2uj9sDKULSs1K0SpHKsoCp2Ku0btPnWQ8wz+9gsKMhoArbnQlJ4c51SMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wo6lavOZ;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61708606A339
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61708606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wo6lavOZ
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6d290b10a35so863406eaf.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613091; x=1798217891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+plIulRKrZZ78jSXPG1Vpj5ChcWhwTRKSg/dhGcZOig=;
        b=Wo6lavOZ+2byGm6k2BU97UZvs/GzdXcl2xsCc6Ug0eXuWXe21LW/G9sv99oNL1TshN
         U4DVS7lJMSJl4psZuQjXjPQUDbtOSVRNpD8Q45NAlui6RJ5TFDLzXUhpJS7Ak8rWesKq
         IQcZPjJ0BYyslY0lxMWVTDoQEypyuJJH794bqjDU6RNGVVvgyLz5iCuDvRzl2Vn48hau
         S2ikRuMt88TVu7WsAZerUiZTqtAzuacoxyz7PqA5B+YMlWK3oAmp1UqWPacBIrxxIuL8
         F20bqNFJg5k6Q82Gp8ln19h99EcbEdE827Bi9uoGPRbG7QY7ziCEyNpqibCyekjBC7J3
         tc4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613091; x=1798217891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+plIulRKrZZ78jSXPG1Vpj5ChcWhwTRKSg/dhGcZOig=;
        b=LjnYBCqEslEHvu61+KZuQMq+4uRD02WngzvglHCiiC5mQ+0ne8IfqQAhT5ToCe0EIx
         nLwLaScQDU+P22Xc3kMz0iOKnYbvFE/tExcKFhZBUe+IwEYmKLT1RdPl9Sub4xXP+RTN
         oOfQYF118w5YgsyTqXHX80qxitWol2cx5Mv1/mL8f8nbZ20W1/tFNP/xI2ovd69r7viV
         TqiTiKtnaiLM8KrX2HD+wMF6Nccruk/NNsnGTaG/4vFs2AMAwceTaImexYivN0otyjWA
         ztz1n7AvWuFJv/EnvaEGPvoY+8kMMadl2EmL5rBE8A9NRDvkHBJvO/O5THdzMxZcnjrc
         q0xg==
X-Gm-Message-State: AB4q+uH3bWLb1rpnxm1h6XA3E9miK4XMKeBp3bGM31Oolf5QkHVZonN6
	QN7NI18nZUBPkiZ2xu9fpropwxC/fkkByz2f0A8fJFb9EZhUz/D78x6916UC/ZlaJO/f6iYSL/G
	iLV8oSxU=
X-Gm-Gg: AZFdTZdpBd1KSBNQNPp8N/hOVvrMjoePFaRjyYcHRX1Q9d5tK7+5D82GFHOvfqUmzb1
	p5Tni9y7Xa6rvFXYJ73SrU5jh6oE2bdGCo956i05W8JD0TMOxMBBz95ZuVWtrQjqxhS/633GOl6
	C6AyYhjmBYHzmw8lB92FaMfxlEE20k9oExFz4+jXvRZfi2rmBw+uDNKpyFqNZCXMMQoMLIiVvCE
	3x9nrzUZqTQ0LKWYzaBDyejDyF6lFr4OBhoC2bqqfW1Qcgv40ujGO4uX0+bQVp2aQxYAB+qCfUn
	CIQ4sUFzQFsbVOT3D1whnm7vuhO1dxioUImll0AFkbqag79i+AZoLQQ8peBn/TZ8in7zMhppAod
	mrme2IM0sT2xnVUT+fKeF1GisO98vsS+y/mQbaz4JclXWXxNz3/Iez9PFuGxqpNYBIUDdT7MMYx
	pCCcAwiq04jDFp5wKeFoACvYrMFVYUPUkAFNJegeZQowLhm7dTNCdl8B7yy3JZAbf0TeT7vibcA
	PNAgKxa/79FsqhCbV13cnwtqnSDQyvVqVU23HxaNtWImV5czFZJC69xpPK1s393qvad72ILJ8OS
	qIjeeHdMuc7bt25/lu6zySFhOwh0XTKZnx6Vc5rZvE2lZ6Qb6Xc6AAwT+79KkQjeINu+lXhhmCf
	nLqex2PB1BsAAfbCnS5xK6gZNxfzxXVdYrTYd6zHkb1LLEatPVPzpk9Y6sQeeTvNV6tZHPQoxlq
	B4r9U=
X-Received: by 2002:a4a:e915:0:b0:71a:eef9:f9ce with SMTP id 006d021491bc7-725cd414aa9mr4360031eaf.8.1797613091374;
        Fri, 18 Dec 2026 08:58:11 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa146602sm11042072eaf.1.2026.12.18.08.58.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 3/4] io_uring/waitid: return -EAGAIN for a non-blocking pidfd
Date: Fri, 18 Dec 2026 16:58:03 +0000
Message-ID: <20261218165804.1625064-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165804.1625064-1-axboe@kernel.dk>
References: <20261218165804.1625064-1-axboe@kernel.dk>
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

From: Nickolai Zeldovich <nickolai@csail.mit.edu>

Commit c82621eb2c9a00b514a459951609e04843d467bb upstream.

IORING_OP_WAITID on a pidfd opened with PIDFD_NONBLOCK completes at
once with res 0 and an all-zero siginfo when the child has not changed
state, although WNOHANG was not requested. waitid(2) with the same
arguments fails with -EAGAIN. An application that submits the same
request it would pass to waitid(2) and treats res 0 as "the child
changed state" sees si_signo 0 and si_pid 0 instead.

kernel_waitid_prepare() turns an O_NONBLOCK pidfd into WNOHANG in
wo->wo_flags. kernel_waitid() then maps the resulting 0 return to
-EAGAIN when the caller did not ask for WNOHANG itself, as added in
commit ba7d25f3dff6 ("exit: support non-blocking pidfds").
io_waitid() uses kernel_waitid_prepare() and __do_wait() directly and
does not do that mapping.

Do the same check in io_waitid() before completing the request. Only
the inline path needs it: with WNOHANG set, __do_wait() never returns
-ERESTARTSYS, so such a request is never armed on the wait queue.

Reproduced on x86_64 under QEMU: with a PIDFD_NONBLOCK pidfd of a
running child and options = WEXITED, waitid(2) fails with -EAGAIN and
IORING_OP_WAITID completed with res 0 before the change; it completes
with res -EAGAIN after it.

Fixes: f31ecf671ddc ("io_uring: add IORING_OP_WAITID support")
Assisted-by: LLM
Signed-off-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Link: https://patch.msgid.link/20261018025824.799245-1-nickolai@csail.mit.edu
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/waitid.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 172cf770b29b..986fb46639e8 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -10,6 +10,7 @@
 #include <linux/io_uring.h>
 
 #include <uapi/linux/io_uring.h>
+#include <uapi/linux/wait.h>
 
 #include "io_uring.h"
 #include "cancel.h"
@@ -368,6 +369,9 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
+	/* a non-blocking pidfd implies WNOHANG, report it as waitid(2) does */
+	if (!ret && !(iw->options & WNOHANG) && (iwa->wo.wo_flags & WNOHANG))
+		ret = -EAGAIN;
 	ret = io_waitid_finish(req, ret);
 
 	io_ring_submit_unlock(ctx, issue_flags);
-- 
2.55.0

