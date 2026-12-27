Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394805;
	b=O+fZ+DHZJdNWYcMwjw3FcGJJ1v7fshKEhBotY9OEWe+uKSFOh83wa6Z0+UAyV2wzljHq
	 BCQ+IW9SKMd0jynXAZQf1ppN0rasP9fMHBymf+bcDdQFpPG1edV2CTrC5gIsbh8Bbp3lE
	 7bAbmedluZfGKLkfTS6tHuIS4AJKC8xPZA3lDJU5dtIcCJOEx1lRg91xXHTc17Cdc3iqI
	 XUEjewtMyl7bX+j6WGoQMFIbu4WuXsGhzu8gLkYflNKoKL0RKTzKpyxGYwLSA7i69j/ai
	 sFecyHjjLuwUnWDKfd8qc8yQMcr1tfyMl3CYsRXmyx28ktjHxOwurmS2rhSxXPjrduQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394805;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=WdxNQYoCtdRYVotz6Ho/srs8q+3TsBEpfTLFP75zcr8=;
	b=akA416lEiSfJCSP3ubIBUmjO7Rn587iM2XszA25QA326uc6mCc8pJE+ULR2v94UPFsg9
	 sPrrg7UtIwnqBBqCOsGRunx+eL4uhnwCcseEQGfpUSncuSlodjvpCkmQ6InUB+jbo9Oos
	 vDn2KHnhcWjQHgMDfZeTtvlt/K5u1IoVfGB2bKs+kGuSpxFwDzgeoSRye8KyiW3TwNp0L
	 BYIWUmZ+Vp1iUrw/Qvt//WpTtCW3MIEDSQIA4YetV8Yz26GPHdFi/CKyP0iZ0+ITAN+mM
	 NH051vs9e21+VrmD1On+ybC1UjFGyyTI1+6Z9sVIDZNKmX6kwNAEsvil5rWjJs3E6+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=GcHxiXM6;
	arc=none smtp.remote-ip=57.103.79.117
Received: from outbound.st.icloud.com (st-2005j-snip4-4.eps.apple.com [57.103.79.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478D1606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 18:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=GcHxiXM6
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPS id 8CB93180028F;
	Sun, 27 Dec 2026 18:06:42 +0000 (UTC)
X-ICL-RepId: 01a2b8ae-f13a-7417-a35a-baae65be4c4e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798394803; x=1829930803; bh=WdxNQYoCtdRYVotz6Ho/srs8q+3TsBEpfTLFP75zcr8=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=GcHxiXM6DAyjCrM7r1zUHfjX2FZZ5/kvoUiHK4TXw5kNbn25QoNZy74D3hfArInvc+Az0iDPTivid/Qlj/uGHZdpJ4iMBtTv7OrvOBfSkI2qOPvQTxDqUWCryPg38lkjIT/uyOo/O9Z2b2ycE5PMaE3FtGrzzohZVnaTmm1xXRcccqmyI2VkpZ+E6pPkxdb9FAVF+DDfVrY6YSrMCcD/O9HuDsby1glphk61DnUpSvNeKCEW0auEqPgJIF7Tsu9bSXdUhk//MNiW8CcnjHdir5Rsi7jQobl+Mq9i8JeyJfZuK5LwKyoEvXxvPXkxXmBe/X2tQYUGndKPPRNMfZ0oiA==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPSA id 1E0141800159;
	Sun, 27 Dec 2026 18:06:41 +0000 (UTC)
From: Dominik Frisch <dominik.a.frisch@icloud.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Dominik Frisch <dominik.a.frisch@icloud.com>
Subject: [PATCH] io_uring: start a linked timeout before a blocking io-wq attempt
Date: Sun, 27 Dec 2026 19:06:29 +0100
Message-ID: <20261227180629.76244-1-dominik.a.frisch@icloud.com>
X-Mailer: git-send-email 2.54.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3MiBTYWx0ZWRfX5r1dxr5vT5Lq
 0jPk5JNz8BZy6s4ySL9vuaQd2x8bFMdGcb/n9jyuvYTPJQSIMhladLmUqqn9sK/II/w9SnrQQd6
 k8NyBmHQekn3Zhsdmsx3CIzyQkLenJslFq9kzqxxCsNNWkrNdr/IhK5eiV9oZd7mpK79tF0xCZn
 WZPD+L7zyJQ90/By07DhkrwRJknrX2JNrypVVdy+G0brKGt5v3RmOjgePAcWwETnK7CTHkY73nU
 aHHs2Drda9ZesHU0XOYfRJKil1CsfF/4q2sO1eD/H1QI4Vv2HjQsbYDQ5RtPge3yvMTXFdFUQIu
 i7f2Fa5bbvehyvFaM7ZkzeckT+TN868UhGnDem8aXQ1THPJdFRIeIFsFhCu09I=
X-Authority-Info-Out: v=2.4 cv=KJTPn1Fo c=1 sm=1 tr=0 ts=6b3153b2
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0kMCx4jyGeMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=VVJ28YZw67JHBSQwrKnE:22 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8
 a=qRBN1ryAo0hCJOArMOAA:9
X-Proofpoint-GUID: 2b65KVsrYjwK73MsthWjPlWd8W9JefNX
X-Proofpoint-ORIG-GUID: 2b65KVsrYjwK73MsthWjPlWd8W9JefNX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3MiBTYWx0ZWRfXwMdRADztQ5Jh
 Qoc3aMOd56BwHfHUMUE2GbExCVI4pwqlkxnnsfaBqqaZXSPlV25Q7gLT2AxwAK2WpD1tfJXSIv0
 mxC9qR52/h9CkKLag9DOXm2qvbt1ZbI=
X-JNJ: AAAAAAABU048QLhrz1u/JR76l3CdVwXdxxGBkI/ZVtOeVLbENjx1d5cc89JEuO+9kGsx8j
 9i8xXoMmPZNkwrqHmySC7LndnuUTcr4lgMt/uA78TvKeGE0k5FPtAcihIB/nxrAHE5qW3k
 t7VtbuKARLoN7MWLoWSnbjGJ8Z/QM0qn/bIfvsdk7DsftEuGAq9pmr/DzscSlZ5w+lnhV0
 WPDCGlTJXCFJKtJaldpFD1cu1ZJjxJij8au/VlKZN7usu+bqKbK3ZthB4q0HbCFwJThydn
 v8k4siRm+5ahCOOYLss6uTtSaEyPrEHwHntfyhoZRqz+ameY2JGseE+2PwMjFXA/nZ59V7
 HP7C2370hg25Z0s35n6UTDR4eBKNtSgtxk8+zjwuunkNoYi+6ozJLEy+Tn8/zWu9WAzOV1
 +smnCP7o2fa1B3jGdiaFqZXYY6cacP+b3pc3z5UzG7thVPt6KhUEWda8ec5MrmQhAqkb1c
 gj9kIruAU2UsQVBBBVyq3jTn7Jcuqu0Wp7zS+dxd2mdXTfH/nZyHVx30Q7GymT5sJcTQUb
 GCAerBqRc2AkFKr7SAx+CH6vpQVX6L5J7WRlA4bxlHqZFhdO4N60GcTQUvgzXgtkQJdFzI
 riOU7i2YFUhCDQVUlNKluYWuMnJq0jSi5T4Ptza7wOR9/0vLBV+jT98pTRepjeqDohh05F
 KOlD9JdYNQmkX4f1phUs3x9k93u8EhRcgYGTm6YBPLbzUZbF/FN/w9vb74j/sIYSqPyWLS
 mjd8BjMDadTVW6HQVT0vwSc7nYeGeDjAeJ3DHOj8du7pmo4/2x3uskyIDZwcnEHiGpu0ls
 Fs6ZgiN5Fe56TkZe3tFvQb5W53yZdB9ZT7HyIJV/Z+S/4VZ0xecqeWgMVVK14CoSxpKrCV
 qOZot7xuwkES78f0aDputt9AeEaPcO/16gGUBKe12N86m816hqhg9lhcY8T5+IU9EMwM2H
 r+czz/W3kKEGnNpI4qwxDiNXev7ePQIb2qqy3vYpULggPX3uA2DNV1MW1y8r07wdOci/5j
 iTLvbxe4qc7xaHPvP2JITCUm06QiB7/BF3o0ws74n43rPyaeWfD+0WuOzdeSNR3HA/fT2E
 fFRJjCKe7uRDJJx9z5WZB78rfSrVz/KxkB/7my9MxSFBSML4Js4O+gggt2+N8DJmHn7E

A linked timeout has no effect on a request whose first attempt already
blocks in an io-wq worker, such as a splice from an empty pipe. Neither the
request nor the timeout completes.

io_wq_submit_work() and io_queue_iowq() used to start the timeout without
waiting for the attempt to return. Since the commit below, __io_issue_sqe()
prepares it before def->issue() and queues it only after that call returns.
For an opcode that is always forced to io-wq, the call is the blocking
operation itself, so the timer starts when there is nothing left to time
out.

Queue the timeout before the call if the attempt comes from io-wq and may
block. All other attempts keep the current order.

A splice from an empty pipe with a linked timeout of 100 ms, three runs
on each kernel, x86-64:

  parent of the commit below   both complete after 100 ms
  the commit below             nothing completes within 2 s
  current master               nothing completes within 2 s
  master with this patch       both complete after 100 ms

As before that commit, the timeout itself completes with -ENOENT.

The bug was found, and this patch and its description were written, with
Claude Code, an AI coding tool.

Fixes: b53e523261bf ("io_uring: always arm linked timeouts prior to issue")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
---
The test program follows as a reply.

 io_uring/io_uring.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index ce264b385..5926fdd49 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1540,6 +1540,15 @@ static inline int __io_issue_sqe(struct io_kiocb *req,
 			creds = override_creds(req->creds);
 		if (req->flags & REQ_F_ARM_LTIMEOUT)
 			link = __io_prep_linked_timeout(req);
+		/*
+		 * A blocking attempt from io-wq may not return before the
+		 * timeout should have fired, so start it first.
+		 */
+		if (link && (issue_flags & (IO_URING_F_IOWQ | IO_URING_F_NONBLOCK)) ==
+		    IO_URING_F_IOWQ) {
+			io_queue_linked_timeout(link);
+			link = NULL;
+		}
 	}
 
 	if (!def->audit_skip)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
