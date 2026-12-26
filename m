Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256588;
	b=uuWeu1bIDE9TvPPbjVS5AsgAXjN/RF+9F3lXjW9tctPBCKVeAzNiaz4LNrZeD9/jLY7b
	 +M3OkRHSnrdL5u19UT0gylK+Bq66HmbB8bRaqhq1wJXUszZovQqQ5ooQcYKypypM1wO6+
	 dvnH4bp2lr4e/ovnnpzaRZvuIBiDD9Wo7SvpdX+SelgRBph/vsA+by4xs3i++R/U6Bnrz
	 40JUl52NYJxtFdnaFh2knW4Z7FXIxg28t+X5XEipoYERmimNi7tzoBJQ3oji/29IIuMHp
	 xPxe6lyf+nrL13oE76GXwO3wvQYhNEOScN2bruJWN+pGhVS7RttV6NdAo1OnqmFVYHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wtTrueR6c2lFZIL83tv1DXWaVFpDSZBEPnPHwDSkxQY=;
	b=Ej7mbT+TqrqQwFi9PfY8g8VncpZLT/vAxki8uAjkbXr71gKaxY484pI+OdPX2kpKoLtR
	 ufZb0Fy86+eWwXy5PflUB4+e10i+5L3vRSpZDZnIMb9VFBNIgygOW1tNqwEpdhJBYw5qp
	 kALUkaDAIxTZy8DDGKKV6ZDXNrxOOonC2pVS8UC4z8WU5DObJxjRZXjV94/wd28xnKw1U
	 VbfpjfuQWUcYkGwU3OW3Uy1eU7k9vhls87wAsOS3Hq+n52GjeftHskDSjq20alx/OfDsS
	 ddZVMlk3bR0UYR/+Ah5kcM0/OxZxotD6lgTL/pKUlva9NaVRNAC6PRpfjx5AQ/BNXbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=s8hMhv3l;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15445606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15445606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=s8hMhv3l
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-486f013db83so1309022fac.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256587; x=1798861387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wtTrueR6c2lFZIL83tv1DXWaVFpDSZBEPnPHwDSkxQY=;
        b=s8hMhv3lEoHwHxV/doFF5qeiMjV/Q+jDDXTh2XWCmMWZmgYgCEaVwMqLw9tLrmuiyR
         n6ZmdgLAlEKZqMuqK4jGz8OfceUtN+WFtax+FEl9B310498FdMOBF0GCKe0y5GomkAfj
         KgbDeKw7zUzJ3LK8zzgmRci4751IXG2giWacA+/LoN/Hdiarp7DIeTtVritKZZD5l5N1
         zLCxPOy4SHMj2cwXa6a84hDIZu3kb4QZadn5byUziaS0HULcrgjHwC0VSVsfAE/peE4S
         0EF3eP68W68kCyATEEx/6Gem1HSEG5o2esqdAzRTzVniYSLXw837KwemPlFAhWYJ4FH/
         uqEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256587; x=1798861387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wtTrueR6c2lFZIL83tv1DXWaVFpDSZBEPnPHwDSkxQY=;
        b=SceGfp7XnYswmpWv4nDCVC4XqSi+ufoMEyGPLPXgeHIJhoU5cEdmjXk2g9blq+NPX+
         e6xVUG3MBfhpCASrh9cHbqUQNGsmhFM2iUF3Giv7iJfIOEb+TWEH2Sek3//4q3Cm9HiE
         ESEHWeUsMCmOx+CfKk1myvHYLNT6qdFyzhfUxgT53I68ZyYs4wKapOb0Kh1+rw3hR+/N
         rIJDCd8FECrD4x85P8fSzR3RQcksnK4ucU66L9+XIs3tyVHet5Jxr4MD/VqlSUh79Nkw
         dZXmNtmjMBHS9iG1rkMfxZZGkCAfSDeuIuUx6HT5TpThEqpN+v89zYLaq8VqxXnZhCoJ
         0ZMA==
X-Gm-Message-State: AB4q+uGcAQzHA1GWFsI1nBBErZ//zldaAX0wiT/P4OvCD/87bPE8ARjO
	4eiu31Vu/12U4iiym84Q0eR1KEx5Oh4mD80e1agYBKQ0YZVx/jPYGL6L2wRfLHkU5z6eOPWJYVI
	5fkyDSFU=
X-Gm-Gg: AZFdTZcvahPo7vYqpJtTa+jeLWK836O9migG/gV4kWsf+t5vN+94p5Xi3KwEbeT/tki
	hqrULtkcKOgDvS5vA4h8dWymxCRn0qMqwasddQcJH101lnQ+VPijYXcNzSQwe5hNKZax0W4gokz
	S4EZyq1LNwyIreSpqvg6LBNEKpxgXtoPHXrpSmps2ROPHyKTANWC0/9dLVHE3k5YohSZZuhZIiR
	H7NY8+R6r5D7Ewxkp93HLyXR6fUj/CuhuKwUqIHRdFOV6EYjtEcMQPyhpOSjuh2wXF38rlBKvSe
	iq8fErd96cJ3Nj7UeFWLrdavbfGH1cSzaaPpkCdiq9tbyJYUI9+nBF0hyb/ZQPRrtj/sxBYuunI
	IhTy3gFpaxpydNiPWhgn5sZnYCN5T/1FJDH+E7hEF1mrtG3zKAsHkM3pow/shIcVEA/Sg5oRa3B
	xO+EevqxrsUifsYN3Krj8EnJGPNimsmyY8C7j9SedFJ5VqCnd2SwffJB2IG5Nti3ZT6TDFZ/BUb
	iYSJqxFVRR5TtYr9ObgeqNRi1tnGlpjIWBB4l/oIMLiVIIsrF6a4Hc3ACASZ2Ap4uPW6ICu7mll
	h+vdDieLwDtyiMoJxDoh9O2B+xBIgFuwSyz/e/SMSxDiwtny/5Ywn0oKFHUTrX2RwhsbCbG/RZR
	xIhpgabOSbnKr/T+fzNIrmEBAK31TGraAlK6oaFWNEizhqu9IkbHGJHWF6WA=
X-Received: by 2002:a05:6820:6ac3:b0:734:fbc3:57d3 with SMTP id 006d021491bc7-73ac658263bmr11532306eaf.53.1798256587141;
        Fri, 25 Dec 2026 19:43:07 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:06 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 17/24] io_uring/net: cap a non-bundle multishot recv per invocation
Date: Sat, 26 Dec 2026 03:42:24 +0000
Message-ID: <20261226034232.3326424-18-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 9a5e16fbd705578606d123f576ac8e5c9731594d upstream.

A non-zero sqe->len caps how much a multishot IORING_OP_RECV receives
per invocation, but only the bundle path sets IORING_RECV_MSHOT_CAP to
requeue the request once the cap is reached. Without bundles, the
request keeps retrying while the socket has data, up to
MULTISHOT_MAX_RETRY times. With sqe->len 1024, 4096-byte buffers and
four TCP sockets with data queued, each socket gets 33792 bytes in a
row before the next one gets any.

Count what the invocation has received on the non-bundle path and set
the flag once that reaches sqe->len; one receive fills one buffer, which
may be smaller than sqe->len. Also clear the flag when an invocation
starts, as io_recv_finish() leaves it set when the cap is reached just
as the socket runs empty.

Fixes: 6a8afb9fff64 ("io_uring/net: allow multishot receive per-invocation cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261207063659.2460527-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 0500e324360e..2ae1e6590b94 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1242,6 +1242,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0, consumed = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished;
+	unsigned int mshot_bytes = 0;
 	size_t len = 0;
 
 	sock = sock_from_file(req->file);
@@ -1256,6 +1257,9 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	if (force_nonblock)
 		flags |= MSG_DONTWAIT;
 
+	/* the cap is per invocation, the last one may have left it set */
+	sr->flags &= ~IORING_RECV_MSHOT_CAP;
+
 	if (req->flags & REQ_F_IMPORT_BUFFER) {
 		ret = io_import_reg_buf(req, &kmsg->msg.msg_iter,
 					(u64)(uintptr_t)sr->buf, sr->len,
@@ -1328,6 +1332,13 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	else
 		io_kbuf_recycle(req, sel.buf_list, issue_flags);
 
+	/* a non-bundle receive fills one buffer, which may be below the cap */
+	if (sr->mshot_len && ret > 0 && !(sr->flags & IORING_RECVSEND_BUNDLE)) {
+		mshot_bytes += ret;
+		if (mshot_bytes >= sr->mshot_len)
+			sr->flags |= IORING_RECV_MSHOT_CAP;
+	}
+
 	sel.val = ret;
 	if (!io_recv_finish(req, kmsg, &sel, mshot_finished, issue_flags, consumed))
 		goto retry_multishot;
-- 
2.55.0

