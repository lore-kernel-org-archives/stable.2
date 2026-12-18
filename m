Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612464;
	b=u44HnH9xsUV0JgHGQpvV1BNWBAdEYRNBnCrv9iGso1Naw2sB0hPeDkXFM/HBxnhDPN4a
	 skJg4ER2d+vg1vp19PDo/v1RSNz2A4PfsNrSwfgeIIF725jRiUZ+oseRPqhHJZQ/iRI86
	 8Nikcs1qIkAWVAWIW4NKFg63qh9rAnFXDDqEtvXjKRGyZg5TOknFrqTm0s3XVURPK4iRu
	 7SJgo7vmM7isX3Vx3CqFUEUIN5ZheJyg0IxpqbtRxHxG05xHgBrmWR5vFw+ugCRQnv0XP
	 GwfGSpXwZOHAwav+CTUaF2V1wu0KzT6HjY7w0p29k5d9TF+V4aeTVFFGwzfhWG2ph+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nto7UC4Us1JaN+qQRk4YlJcWodukQn1yp3THkz5PiUE=;
	b=gfbdTdtt/LgIgOoMJR+Ug9pQkGMuRTMU2vTZBSgtgCKmY66Jg5OPwKGQn0/AH6lUqTpw
	 jbsxSCYCaQdlqypiqkhyjtSNd43qdW2AWnIjlkv8hdS8t5afGMBnwi/9YxFf+q1z7JOXV
	 1WauVXPa/p1OfVUCt9fVfBYAFRbEesCnW+06iomqyVVDe9llPypCR287UzjyN6T93Eohw
	 awFzQ6dOKaRRoPsTCoAU9Gnm+P8wJ5/WOCmi/AybuQw7Fp9nixZZIW72Mx12Fr9HgCs14
	 sIpPwvwGjJa4ss4Yu2hOEPyyf3knkjbawvRGCcMftyTovSr8+BfDFwCEhK12eNo6ymQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Q2CiFenk;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90A7606A6B7
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90A7606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Q2CiFenk
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-580417d2c44so1270972b6e.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797612459; x=1798217259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nto7UC4Us1JaN+qQRk4YlJcWodukQn1yp3THkz5PiUE=;
        b=Q2CiFenk25aER1i7fUIkuZtoWldHKoQtvWePLU3J7NDoR9OEw+sPYfKFv8uCi3Grou
         21F+k3jA8vQ0yILQOP5VDUPepLLSTJBDcKTI46hmlBeFOeOpA0CSdDWUH7bOBVl87Fkk
         MVQbLA+QVjis+UWu/gawhwrvwJRx88YX4+aZ0JlGeJhLf7w/lfhwJq7T7Tz4cvjT9DWw
         x4AX+dp/hTsg1EYbDTGaajxM01c2sb/1shcRPdfMpCeRMnkyyKmVspxkLeO9bgftacff
         4RsyPQLmb6NhOYY3Qn0isdPUc1QbWnTMhv4FOlJYMq5IiI3FUIlMh7SB7dWa7zHwLydq
         cX2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612459; x=1798217259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nto7UC4Us1JaN+qQRk4YlJcWodukQn1yp3THkz5PiUE=;
        b=afuM7DMxxGRabwPtZax24IhScwoLAjLhoCQJOYeT0s3WHZCsP6MiFW8zMkGTHlcTLZ
         f5DGAG19bRnpjkJtt/6kG05SiEUlfzgSykJ0NPi9cp6o9uKIWlb/0c1wdXfi+CPrnSbZ
         2hc9jt5bDvQIF6XKEWl6ZWuHjU255uFYqhH4PM/VYNKBbUrINHQcIrnjnkfYSxCu3AN1
         w7MTqIfsWgO0DZL8z5c5dgKM0aKdYyQRealazoGUDPRP47wuOQLMC+gO6Gw/4+QnLkmN
         2eWq5A+/SO1aJvQlijJT17cPuPQFBSJY9Gb7xbOce0OOsqL5sssf2nJRYuURVjMBirjy
         dorw==
X-Gm-Message-State: AB4q+uHI5nXy0LcUazRQUBmZkEKzXAgEaJG1ICb3T8aj/1LOKXZ4JSNi
	Qcq7lmLU/5Le0UwibV6ERtjLMB3hf0qh6hVBowVdgPki7Q8O9KVQZ+umQk10gs/vzmOsaTNTwHT
	4kjOGqcs=
X-Gm-Gg: AZFdTZdvcTtrWAbmG3plZX0MouNOG4QuOPr1fVpNLQdmKRN7xoURwV69MOozyfxPhVq
	rMStZa9IVA6KcRFpI42LiwY9c8cWxFBJIT9xvHeFXatcGKnhrMeo1I+ftl5y5lg2el8p25glWKK
	S1c3okqbUEUvseq/GTUcoyNsV18gEUspMjdehEJoi2/V+0qB11ZWIHHm023MECJTCCLqrepbQeT
	+seBYhg+P5NT2y5895BYsZwBc9CcOfIq/6KzVZnzwpAnCpFr3YF6cEOdzhosDF39eAdnDFrESIh
	13HYWtHSSDSU757HA9b+SdY/HLcikA3wICbJU8qgHYzl5iA0w+MdktiUbZ7vqkQfNmkD4WlS6NC
	9FS/xeKTsOZhLPgjVdX/6q6h/pTAkPOYwwXhmbfKQS/ygIYJZv8J97U6/V9OkmE8/1NwspnlzL3
	caWFCEZOXSqWf7DndJdruIcsx8mPb8fPcdh4oQzEod2kwjjbc2edKKqR6useCFfZ5hh/jvxHFsL
	Oko3uXu+40I9uhKrfe+4dLHQ/zTE5AgW58aI3mDEAf9mxCcx6w/RkvP+IyA3lHthcqjg9GwaT+X
	9cloLEorslpzeE3g0Y6rqOsJXw+fN2FNqaW9CGMVs/GL3+fNz/6xrDIubNotiwNqb/fLhhSD7VX
	47k0GS1Q5bFqOSQ0krzWcqgTjfspDYEyB9tzI0kqG/enwpZWx2qG+l+Uxuw==
X-Received: by 2002:a05:6808:13c4:b0:580:506f:9702 with SMTP id 5614622812f47-582730c4188mr4892480b6e.39.1797612458632;
        Fri, 18 Dec 2026 08:47:38 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58424b8a72bsm1122885b6e.6.2026.12.18.08.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:47:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 1/1] io_uring/waitid: return -EAGAIN for a non-blocking pidfd
Date: Fri, 18 Dec 2026 16:47:34 +0000
Message-ID: <20261218164734.4152225-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218164734.4152225-1-axboe@kernel.dk>
References: <20261218164734.4152225-1-axboe@kernel.dk>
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
index 197b831c5e79..f783ca1b4c19 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -10,6 +10,7 @@
 #include <linux/io_uring.h>
 
 #include <uapi/linux/io_uring.h>
+#include <uapi/linux/wait.h>
 
 #include "io_uring.h"
 #include "cancel.h"
@@ -399,6 +400,9 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
+	/* a non-blocking pidfd implies WNOHANG, report it as waitid(2) does */
+	if (!ret && !(iw->options & WNOHANG) && (iwa->wo.wo_flags & WNOHANG))
+		ret = -EAGAIN;
 	ret = io_waitid_finish(req, ret);
 
 	io_ring_submit_unlock(ctx, issue_flags);
-- 
2.55.0

