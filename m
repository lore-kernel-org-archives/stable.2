Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833839;
	b=0wvaDXjEHqobaRQRclru25h7gK+Tn18B5Xxif1MOz8WSLEOFV+/GF7BlPbI6H/Xc0Kah
	 ghNb+hzaNdqojy0OYa4ZdPkg1y39xilcNrN/CUrRQEPK4NBTPMCoCMy1sp8BATeXxzOe2
	 MibMWVuu4P0weu2ELHA//PSz9/AYGA9FE8lbtrNa4rgPGiFuccus/C4Mx+hyhu09ABr6a
	 WIohGPuXFePZrdQR9otzqsOodV/M5xVw8AXjI6BnOan8fDO3pyw9Q4X2FCfgb3DqcIaoA
	 7tVYbnc8LEoN5lkIp+tCmVuGcM3ATQ/ldBE9V/sxzdB2y76XAyv9RfU87sIwnAQRQsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cj+dhMBBDpIbt+wFwcYI0SGj6cSZklpoQBw4j3S1WJs=;
	b=3HoPvKNz1dGJFcD8yS/69wIq5B5/ZX4uS47ix1x7mY8l7BpvsPpq7AjgEcL1LrS2L81x
	 NU78ngqZFBTqzI2wKJ2+naHKTwMbVDXVfts5THRaqRqaXRwyabyg1lwUs9s10otcMXkIn
	 8hUg1bCKG3vpjgpXek6iZYYuLeIdqq79bfSYZhWJvt4tC6Y6mCcgxuJJ1lxoJnW+CsGVh
	 IYDSQ/pDbZa3GWT32TTPgPQnGaCMEijVqO6efpH2VeVOgVqeIcCkS5zOSeTobnB7R3cFE
	 leq6AZr08GJgF1TEb+nnoubcI+bWeN/SHMzUpX2FjCIBa6Hbc+0AH0z+EOOJbz+6MsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AmL3x5mK;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2DC606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2DC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AmL3x5mK
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-531c6579714so1021410fac.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833837; x=1799438637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cj+dhMBBDpIbt+wFwcYI0SGj6cSZklpoQBw4j3S1WJs=;
        b=AmL3x5mK5p7ZWrZPcN6SWHZCFerfCXYyK3TOvoBtXnAX8lwwWKWRFwl+Sc4emXkGXz
         fNaUjtpWbvj3NnodnCPBnLbYGkVzeqjFVBfoqt0hQUmGELiXezymn83TQBi8cPfTpzfV
         ybXoS4EODa+u9DjWhAjt7uo+2Xi1Y0Zi1kx0UZpH85iwRbP4W4zI+E8wDUfMN95brzaO
         zR47nke4GGJCJ+nhUT71HepeILwRSXK+DnWLItTCu7wZI3rLxKh1nqTIDc6SpX4S3iMg
         gcuznZjyg1QTr1nfPeKYqMD+Q9E3FPWa9xjhJ/nxBvB2FhkKvSbs94unmT2qo4AruM9V
         DPgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833837; x=1799438637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cj+dhMBBDpIbt+wFwcYI0SGj6cSZklpoQBw4j3S1WJs=;
        b=zYtLogpcvioxBzyJKEaYe/Yw/1CES7LvGgU55xFy36DI/PUgAj7HX0+GUnHO/vPaRn
         RB95P6mosf+W+DhQny9hmSAXrchuXA5CVLAGUBgLo+xstmIm0r9pMCzmCMMUk2QFW77P
         ORN3gShnlVT4ViLh0NMW47ZCRdotfieFtgsxIDudQuRqnFLKBbazW+5vBbp3PUoOzf/F
         b+sJBZwgNUcRJz7yOylcxUB5XI4L1NU/5PpgXTWK5UIdrbBckaJKnqmTS+uy4wGd67Jf
         ISUw+LPRD39YIhFrQnTF12Mrc+AgXrzfL8fGZixMdDhiEVlpfC90vtucHt31Pegi/l8X
         pbbA==
X-Gm-Message-State: AB4q+uHPLCNPror5nt2ILWoUfyWGcBB0ALPfF77Q37/cNw+lxaWlUWqz
	Yyk6HXkFIflZcizXhW/wfAZFdK6thLRAyjyV2gL/5jEQRYNckNVPc+f33xdNJ9hgynQcZZArQoh
	HMJZgPao=
X-Gm-Gg: AZFdTZd2usWwhK4YNFjRdsVBxjD4ssJ7gkTaqB0MRS20gCMidNhDnw3UsmJ/xI4ZUmg
	q5QXH1JYCybwyfw8LnaHs0456LRGKFCZEN0XRuOC3s/3dcv4//35g6oHjqqKXq/CguODmL4Pxh/
	chGYxWxh7ZdB3C7qaj4SmaOIpC8hYGIpPI+9ySy/Vf0JbCJN5jjARe4dGv3UAa2ZqIAWT7fy//c
	6vc7wL+lipj7OCVTHC7z8+5E2wMzbmjOiHBJf9CQ6KeflY4MJXdDDQE1ExtJ+XLKojcUZkXqCM1
	OToGEUfyPrreZgdWgG1T2pWrcAxWEXfKKkfibt+Bhh8R/CYJbQNdzfeiCi/AMd3aVZGflcJnFg5
	FNeYd8ndP3Ivu9NBYQ1XYHGVUsaaQDWCKfu71CZkvUwuZTKO14YMDeInUMUvrVeIA5pdy5tMyFA
	OiQ4H436/eh72lk2NESIh6mdCx5TPenllBqZActe0xROk0ywMikk1OvEs6/3DoRzQLINAKGmmIH
	p047SiFme46R76YkPvZpx+bSb3SAsvmEplpX8N9Q2TLGDIlZt+gAzw05HK+naMpwu/0o5RqmvEl
	raV8cHjlLJVHY8/94i/IovvuJo8e3nsf+EYVZCMvkTr4NQGPI6GBtb+V/kcDHIoo09G0/xkIbCh
	55gA9sYFVTmaD6hN6tRuJ4jb2M60eaITvfVnuhLyu3Ifg//5PgBnA2+Q6Lg==
X-Received: by 2002:a05:6870:e92:b0:51a:6184:fae1 with SMTP id 586e51a60fabf-51a76d28bfamr27025193fac.9.1798833837443;
        Fri, 01 Jan 2027 12:03:57 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:56 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 07/13] io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE
Date: Fri,  1 Jan 2027 20:03:34 +0000
Message-ID: <20270101200340.2877106-8-axboe@kernel.dk>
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

Commit a5734129720c2af321ead3eb5e8f06c61ca1d1a7 upstream.

IORING_RECVSEND_BUNDLE is documented and implemented to work only with
provided buffers (IOSQE_BUFFER_SELECT), but neither io_sendmsg_prep()
nor io_recvmsg_prep() rejected requests that set IORING_RECVSEND_BUNDLE
without REQ_F_BUFFER_SELECT.

Reject IORING_RECVSEND_BUNDLE with -EINVAL unless REQ_F_BUFFER_SELECT is
set.

Fixes: a05d1f625c7a ("io_uring/net: support bundles for send")
Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 776ef485a841..04f566d0e8fb 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -447,7 +447,8 @@ int io_sendmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 		sr->buf_group = req->buf_index;
 	sr->mshot_total_len = sr->mshot_len = 0;
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_SENDMSG)
+		if (req->opcode == IORING_OP_SENDMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 		sr->msg_flags |= MSG_WAITALL;
 		req->flags |= REQ_F_MULTISHOT;
@@ -861,7 +862,8 @@ int io_recvmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	}
 
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_RECVMSG)
+		if (req->opcode == IORING_OP_RECVMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 	}
 
-- 
2.55.0

