Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254953;
	b=CoKqfZEz74Mc2ps/fy9XaB8SIWkxbs5izvu6YtO9VIf86m+j4ZQRZ1gu+vxAHj4ww44T
	 ffoFwYVt5gb7IeLY1N8GA0V45WoiW0//woUKdU8X5bx/B9UydPjbGGNPEnnuOe7K3+Np6
	 qW2y75JkWhdevY57PtQTna09KoNYH75iPONjMFl0JGUmlG9Es++JvEDVcXlrhTFxQkud2
	 wTrX7gyIlpNMiyw0r2U+MEz0Pw9Dy7FLND4rV8gKTYNe4EXNx72KLy7c9TTTJhwY8g7ze
	 GJBk5CyQzbzYXNEYis1/10IOrdX3rTpt1oGkxvoZTDmdP0j2EF6C7XVavrxNvlM6Xfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nQMRBxFiZG0OD+hjE6n2DB53XhSmIVWxBHVPL49FASw=;
	b=KjplFuvcgCKP8Z3+2nXGQ7BmzoCBzeYVk5TDq2vvWcxpzf/OiRXXI1wHHdQK1AWd/WwF
	 F4PtROYMYGT74vPUYNDNYWMx8tKIYavW8RHYfA74Gi2aSigq53yideJ/knmV5J3V9SH1X
	 lLf/dg+lQeBySl8I+fMS/miurT7Ixhdwj0US16BUCH/el40AN7DOB6YBH/l++qXWwbdtH
	 VlVTjreVICy4/Z6e10XKYU5Fkz2xlSwGkZ0fiKm7wC94nNfKW4N0AZnDWIF53D56vuXng
	 wc52MZV6b/l+Ftwnw9Jwc68N+YcCBIzOD9HAf2Ezbh8ETN2oh7p9dBAJb6OVGe/rkEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mtky8BVc;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57994606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57994606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mtky8BVc
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-49429181ce9so2188790fac.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254952; x=1798859752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nQMRBxFiZG0OD+hjE6n2DB53XhSmIVWxBHVPL49FASw=;
        b=mtky8BVcKUlEGwQFWyygaQdxHgnoLtQf/5LTNc+nDTuWupX+cKDNdojRngBq1xgYno
         QzdvOhyEw/ybElrmzXgWzkVZ4eNOacTGrXzWtmpVy0E5r5TwiH/1G33+ugo4YE59dJcB
         MEk9ZGlNt8bFDppvaoW8y9OPX6yR5fnr8mc8YAgOCWrnsMIoQXjCz2o42DwgqW2NaUWC
         rrTdbneSRn8m6jb6bfW/9JvZ2Mbz513QYA6xhA47PFNrY885bCZEdxParLQ2fvpAzqdB
         HT+0vGrzMd8+ssIcn604O/c/vQXMO6wxnPPSCtqatSY3BTQ25ZpdaqB1smKpScqGS4yw
         vEag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254952; x=1798859752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nQMRBxFiZG0OD+hjE6n2DB53XhSmIVWxBHVPL49FASw=;
        b=ia9jHi6sGILT+fYA2A20XnFZoOTkR1WIE/wadrSOLjSdyNZWHPKSRdGe9gADYpojA3
         dPMJjtKRCvLQAJWlegX1HW0IYb1RxCIwyyW9zk7x2VHxeqR6gvfrRYtVrT6G92GfZS43
         JQBpcHPQzOE1uZQ8g86lRMvAAm0AXbwDoYCpbfs0PAHCeiw+tySA51ckuFjWPo2LQUqY
         q9MUiVOS5qC5ndIWcYp5XT37HL3DtR1i0pJz8Q4NVIuDwHbqFs4KMYnqM1srPTIZduPk
         Zp6W6szAquvVJg4u6fP2LlJvbok+3vAjis7L1Og0GrsFmL/Ynptpmno3UZ3NHe3gLiuR
         sNCA==
X-Gm-Message-State: AB4q+uERuZkxSgOqgzjC9jeE3ESlqjqkm2NdOuaLelPzTf+GmSqg76pH
	P1xOA5ow/JJmqhWWaUDOs1H/kG9vlVHhcajX6joN0w4N+Pv80nxTDJu7MU+eKnoSPzTBF3ee/3R
	Ly9eYDhc=
X-Gm-Gg: AZFdTZcf5TjH9V+bVqdb0OV/lPLedsQZx8CE3ZdzSmbW32TtRNrFVR5bstuqNw3dAru
	lzk3NoMGENRPwDc8YCPOCqtV8pnZUBKY4yJx+Wh89biRmjfUP2ExpWpQHDivizbZ/AWChMPq3Yc
	QAqFdylmrF61XiAo2PWSxXvA2hmYgmqJGcYn/vkwyg7Aistt8Z89bNgMg+SJmXrfl4+HQrzM3EH
	qH4lDt+srXi7tC6Eh/yrjtkr++Jo3X26bH10FQrjEsZAMn/+BBfjJQglIqKcWPtm55d7EBimDlH
	V4aJU2yMLIax2h8m/b4fkljGAD9WP2VqhesV1mZeSx9GTOMbolBwnFYXbQUp+7yzXA4yr6wmn/A
	dFYymN2lYtyd6wBr3PVGJn6kMhhBEUZRAAalAguZ92AdqrzGzl1URURGww5gLlT142Oycg16G1e
	NhwwMyXTlBVFnngR4pzfzZ4qXQEu+imMS94tgBwM9n8DrRAMGRNBYIjYVlGsk+1iFSneJQK0877
	f8M5NKb4eF7EDfvBQZct2QHyFqp8GU4r9wTpNJnkxWzDpRKpJdDr/XQs4QNzRSW7zwGcp/2VNxs
	HKQASxv8V5XJqs0wuGKeVfYQC8Kc37SC6qYCb9iDCaxLCpoGAb3UtMt4R/YpbAm1XE5GOYjMUP1
	EoVfogXzB7uiWNpxBz3PJqjqDIk3wBI9b9g49miAlkGMWvuOPppXyQCNgBw==
X-Received: by 2002:a05:6871:5305:b0:485:d1ab:793e with SMTP id 586e51a60fabf-51a7702c97dmr10974328fac.31.1798254952349;
        Fri, 25 Dec 2026 19:15:52 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 12/17] io_uring/net: cap a non-bundle multishot recv per invocation
Date: Sat, 26 Dec 2026 03:15:14 +0000
Message-ID: <20261226031519.3145372-13-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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
index 7ea1d6242d95..0dfb17f2a8da 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1240,6 +1240,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0, consumed = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished;
+	unsigned int mshot_bytes = 0;
 	size_t len = 0;
 
 	if (!(req->flags & REQ_F_POLLED) &&
@@ -1254,6 +1255,9 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	if (force_nonblock)
 		flags |= MSG_DONTWAIT;
 
+	/* the cap is per invocation, the last one may have left it set */
+	sr->flags &= ~IORING_RECV_MSHOT_CAP;
+
 retry_multishot:
 	sel.buf_list = NULL;
 	len = sr->len;
@@ -1314,6 +1318,13 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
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

