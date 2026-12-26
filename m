Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256595;
	b=UYw71m1Io/QcgKyc8y76ZFjWHV5K14ufvaCxD/nBP9qxSjbj+Hv5h9HtAXtSZtZhSUjc
	 dtgs+Tsa1n/VXoVq7bI84SP1JYxMWV+lgkHphr3TKRVTwTisALCmTLZ6hsuJXYi9V3y/x
	 kzHFzeYvwCTJFIUZgtgu2as8I/RB99YWwIOcBSyTzS5TUp2qzWs8ldgm60nZQLE8GKal7
	 GBHJAkjIR6vDv7m/aWNlun6ErKk+p4QlL7wMDqQr9swGuhEL/bHfkHCNcQvRiCP2E22H6
	 TA7My8PD+7V2x8miYhcZsJnB5jTVlufk4zGk1QUH9XNRT76wJiF2jl1kOwl7dp6F56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+8Fm1PgHSYV3c8z/ZQcUE7ywvinNZDH0AFPZvitH+eU=;
	b=CjJ680V3lX74ZusbIo8N/iTs4TZPMofsCwETi0a8SqIGbv+u3wfcMVZGIRec3xEFyZKx
	 7RMuLZ5jjeaXWJ5dwpVyH9jLBAMjrRWSSr9TeJqcVj+K7EUTlqwGdZS2HyMqTAAN6jeoD
	 Tt97K4GWWufFjoHAfoowbUx7sJLSVGlgtBZ2zyG2l8raCM4Y35NY2FbDPZ3kRgMfqSKGS
	 +RXnmOP8VFGIhfwjhZKeHpIhYxxC2muDoypx0eDJKYjDGOAUXGw0Lo8J4z2fUodTevorm
	 JU4X+0WTrktUrLSfz8v743ECVOhrji7eW/oI1BWIvCAqQMgcliKSJXqnsYwdNPiNctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="V/FO0nzD";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B69606A324
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B69606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=V/FO0nzD
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8665dbe1d36so2487102a34.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256594; x=1798861394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8Fm1PgHSYV3c8z/ZQcUE7ywvinNZDH0AFPZvitH+eU=;
        b=V/FO0nzDGkLPkbLPyYvCnqzYQlI6WLiT8TnAU7VFz/zZZzCpwT9g4AD5rj4Ad5Pf2c
         AOxr0FAhUHRscvz2Pp4NFT3OnqtD1WAA5PbPqhHfMAUvPc9eTS2rHziPswqmESmIAd0V
         wh/FvphWYvheaaYK/k3QOaMCye49x9rKE/4eDG3Vow3Bzw9OVvhObwpi28Q75N/dCv+K
         x8WYW+cDdsy18bqsDpqq3zW2KNh/ZiEnV5aKszoB36EvVPeUac9Bd9d1RzDcXAMYJypL
         yYDg//pc7bJiujZ6X0Xu0PxOuEPnkcLF9jymAUq8MSeiU6TxJzpfqPYwPbQ124ChkVHU
         Qt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256594; x=1798861394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8Fm1PgHSYV3c8z/ZQcUE7ywvinNZDH0AFPZvitH+eU=;
        b=h45jI/+lMkViqNzY7BWJ6Md1yDbUbm/FcyZxqH+S+p0sxezLDjhKMJeA8tORJ/eCtP
         jLc5Rapb5fLlv0eT7RoGfxgw+kmD9s9ikwUZcGqTuT6zn0QiIxbWQxXhJpk0SdaOLPIu
         8xITYAE8xtMDkqzGFqEWQNdChxN8HjNjBxD75SYwSEkO5J3Zl60ikJ96TH2vaM0KygTF
         EGbMEww0PwY3REaB0klEp4fK6C0S0Y8/UTJBTpVi7oUHX1Y4szuCjG3jXB+hzmNDv8q0
         APl+LkV1r1c/3s/4uhlbXhiBUDCngf2O0LnlJS2SvOwZIMdrUA4A3XLuBaHEvVGaFEUq
         M+MQ==
X-Gm-Message-State: AB4q+uG3wwTRjZdE3uPmi/1kIRUVu3H11nGvv2/bxOuJpvHDf/Ddrmh3
	ol4bXJBe8lXgAmvpSANTlgxxeX9WCJY1oGzKLqrvUY2MLUkDWJWFsmvTrANosCdyNGi9goqqPZS
	TbMfmswI=
X-Gm-Gg: AZFdTZcOn+u5K/I0eVybjsDwFebcShluUqCBPBXUt0ASpkLzDmEZEl+YY/F2uZU0547
	rWisc5831tQM938lKTeU7XRWNAntxCiBa7hu1yNOQJI9A0NBDCVMWcns1Stao2OMKTQO84obxhz
	ByO8zSPZ0h+ij/kNPpn/comM3SOx0KSmHjMk8pU1XHzqXftBnkMxMu2WLcq9iyX4vNErahOtCfj
	aNKoXC0MHAWMYdch+t0qQwBNNEDoACHQnPtDliSDQEiqGo3l10ZQRMbdxZsmxY/xRUHPLMQo/6i
	87oz8EEcc2sDFEZ3M4qUnMtSgPwfkbatrSx6iAB4sYmDZmrUvJkky37yild9cptDIdX2bAk5F12
	6TEi/rfVuKFDtuNlIyGBvZeNtudyXkwnn5f98RYzJet6udddHqXVYxpwtpmC3zos35MpuDg6ToS
	6ZbSJusWXnWtEizvBOnmBAnUzP0yArMeF15aB2z716/g1rUHmVNbycmiRwODQ8i+Hut1gS40Rdh
	FvOQvggQJXC4zMphQuvttFQryAJYao9Fr/yl03RXQyoPgNSH5H2jZvO32Viqxhul1vHs7mYWASK
	F4ntdHFfV9b+m0OtWGxr82Kl9Pwoh8Uxgh4hfyk8Z/sm8YrOkvd2aJwVyHj8C5Or2SwiBhP5h2c
	TqDazGv/95ToPKSVKdwNF2sn2UZbFkRZbqtYDjJ5eFH73xmPjIbuK5bpy1B5Izd0fZNkUouHIEO
	b58csZ
X-Received: by 2002:a05:6830:7185:b0:866:5d64:1a19 with SMTP id 46e09a7af769-86683ff6f6fmr11518730a34.15.1798256594083;
        Fri, 25 Dec 2026 19:43:14 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 21/24] io_uring/net: recheck buffer exhaustion before continuing bundled sends
Date: Sat, 26 Dec 2026 03:42:28 +0000
Message-ID: <20261226034232.3326424-22-axboe@kernel.dk>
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

From: Forest Huang <foresthhys@163.com>

Commit 9d846c814d90a97e98cc3e20e9b2b1be00293ac9 upstream.

A bundle send that stops at sr->len in the middle of an incremental
buffer has REQ_F_BL_EMPTY set by io_ring_buffers_peek(), even though
the commit leaves that buffer at the head of the ring with bytes left.
io_send_finish() trusts the hint and ends the bundle after the first
chunk, without IORING_CQE_F_MORE.

Validate the hint against the committed head with io_kbuf_is_empty(),
as io_recv_finish() already does.

Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Forest Huang <foresthhys@163.com>
Link: https://patch.msgid.link/20261217080740.1878908-1-foresthhys@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 2ae1e6590b94..e166da2d6433 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -524,7 +524,8 @@ static inline bool io_send_finish(struct io_kiocb *req,
 	 * Don't start new bundles if the buffer list is empty, or if the
 	 * current operation needed to go through polling to complete.
 	 */
-	if (bundle_finished || req->flags & (REQ_F_BL_EMPTY | REQ_F_POLLED))
+	if (bundle_finished || io_kbuf_is_empty(req, sel->buf_list) ||
+	    req->flags & REQ_F_POLLED)
 		goto finish;
 
 	/*
-- 
2.55.0

