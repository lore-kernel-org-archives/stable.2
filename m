Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833875;
	b=qb7fEStSgJt6BjnexrQplB75Wgl5ztwJJDzYoNylBIZAIVc4kdAbXA/LeZvWSzBEbVuq
	 jEg/Fs2fSZ/KTXi1QWnBdcSGzmbVQQCxEKc89dqjWjkpon0xbNUe8tECZlFjVekUsCcGr
	 O7ViEPBfwZq0Q/ByKHbm0i2hudH5HUuXAMbb0Po314Gqlvn9AZ2ahFIRkKb/cvfTQEmNl
	 MgN5cHTcV9J7B+UVnfEzCHn47QcwwRuyo35xHE7BAJTBZwzMVtjkAsaeRkBNYA84Lv2z2
	 wJEjQqxYFiXYMDyiPTYNHZV4oEu3jIp5wvfiyUqh4qIRNnBtElM9qjJimUmbW61Z83g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wq4iuFq7neVgnMND9Ej4I7vr35KPNMIoBYEjN5xoPos=;
	b=ZZEWRGEXJn9HObxnSBPbuVMhm3n/ZgQnch98CMVUmt6I2o91ed+gahjbRAmIxupTijNC
	 Hj5gDS1yxB+34m1Y8DvYxllmH/uksENid99lrfIGKnqkRLqIVCtgxHH51hf1Yw+AGpj6V
	 cSrQWLD3T0cQ5zhJPaqB03Ch1wwrC9mqHKcpot+4eMx4Oc5YGj60hB56xT7WDV+SvD+Hf
	 jtprrkJQPydER/6CIbiRcdtnxW9JFE8MqjIn64xa+JUrfbUIYMt3nJLt3JvJYeVZDI548
	 5ux3nV3bGK7c6kcTEEMPL4lVNOj3VAZ8LGaOCuGRxRj+q7g7vqMRCjKB9TJMV8VqnxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IO5LMdFk;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0165606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0165606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IO5LMdFk
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8661bde0190so6330686a34.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833874; x=1799438674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wq4iuFq7neVgnMND9Ej4I7vr35KPNMIoBYEjN5xoPos=;
        b=IO5LMdFkF6M9J+SA98fAiCFFHYAkNX/z7VURJKOCiVJU8sI3EfTiUWgCuhVYy1S5aJ
         smc/Ilzfh+uKvxXcLpJEAdUNwG5RbqMXEEwNW6LB4VU41MkouwNtNviEGJg4vv0ZrPHC
         9kBTywDcjDErhGdOqlmdoHAAnuZxPHe9DM+Ie8p5tt2w8DgP6w5e99mBRW38l0E7Ud2K
         TcWq01zRgUWK2fqT2jz3j3R7v9vAKzRFlLNC0oTrfyGKk3LRvOz2uScuqSA4aR1GbAxC
         SpqrCx1WQDHJHQA23Y272VIVlcJ1hxymqD8a87op4v9+XH6EWvHNveDL+NKAA6kJNiGd
         /Blw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833874; x=1799438674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wq4iuFq7neVgnMND9Ej4I7vr35KPNMIoBYEjN5xoPos=;
        b=IdXa4OIZEByGdwLWK1YHL1sq9/UUcbhhH2U3YjEUe2EFQ6X8hkHmtyqII2gcKRRdW3
         ueIEsiBjFeyZ1eCCpeuI8OjdVV5ZI77A0FLRAhMt9hZCgMVUppD7atUOfqJZysoy9eyR
         lX/48sAskiINYAk5tNpA5jkUhesmKGf2HimGiL0R6C5t519dIFZRdt9fvyAfcMuaAxby
         PotUL98wHuMguBpf1ubIAJOjxE1qRtWicev9oCHwrnfmPicylwfldlfnbAHVdTrjPZGz
         pf/FkrKA9y8caU4HOYviQLqq2FVDabJ+VEVBmdin0Dud4J4281icx8IqvMUSkXzTZb2d
         uzTg==
X-Gm-Message-State: AB4q+uGmNSjZ6XQADNhxwQh+g6dN0WW6PpCAet/snZGxcPBgaEXOJkFy
	+xek6YuB7pDoiTyjpt4bOvYLtuTp2WP9RQO9gvMvRhqqMtGfT8gZQqXWdNNIngHKzrNEj191Z6b
	kf+hlS+I=
X-Gm-Gg: AZFdTZdTBglAUrjuuficdyBQmbrtMUYzLySpd3sp4ZtZ5aWOMDgmyou8fyrKEGI4X9c
	1mVkJkueWYzJoZ6wYWokIgS+Eap+M5b4tnhYn7vMYEUzxEeTELTHsv1xDbT9/DKPATCbaipdske
	WuIvlRspnbR6A0eUX1FOw4RvuYeX/hiecF01Dvwk4Eb5Jkz6tzv5EzWOI0Pe1JHfIvL0QJJtp7F
	bIQb6bXWTwjNaLI1N0avX7r8fKjQtyrnSEHMaiwF9w+Yyffa2+i7mwCHs1kNe9+v4xNSPL9dCFq
	V63CZA/uDcHklekU2VKRVyDs0Cs8E2yZZL/pyC5N/WiHLVZD1pZCF0PgV/qVdIZAp+7lCMu8wzw
	vvLzYWpgwpCAn4LXByB/QQDYYZXJC6stvhslNCbzA6dhC9flbkV/M3E5L9zqtanN+rYdmn1EKPV
	xZLJwvx8IwKGuNRsDBmmRR2hAtOUN8VRz3RKCLk4zD46I4U4mmN+rY1V50+NfwmPcFgWUGBEMdN
	ERUmK4gMs8VYyMgB38CSKcaogTv/kxUAGbooE9eUYEkO9hpLcpLgFruEkEL2EUox07724szDLik
	rCxJhk/n7+ossBO21XfqZf8IxOEwg7hWf67TJ8jdW0EjCI2B+UTAm9F16Hi4Zz5WyJtl4tv4gAP
	W1HPMzbwK4ReoFVdkL86X5YA/v2zyMfhBbkBWLQoVWGkA04zv519cMv8qPg==
X-Received: by 2002:a05:6820:a294:10b0:71d:fe7a:6236 with SMTP id 006d021491bc7-73ac74eae28mr16435006eaf.67.1798833873762;
        Fri, 01 Jan 2027 12:04:33 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 12/18] io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE
Date: Fri,  1 Jan 2027 20:04:04 +0000
Message-ID: <20270101200410.2880912-13-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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
index 10543a431d9c..de216a30d045 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -429,7 +429,8 @@ int io_sendmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 		sr->buf_group = req->buf_index;
 	sr->mshot_total_len = sr->mshot_len = 0;
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_SENDMSG)
+		if (req->opcode == IORING_OP_SENDMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 		sr->msg_flags |= MSG_WAITALL;
 		req->flags |= REQ_F_MULTISHOT;
@@ -863,7 +864,8 @@ int io_recvmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	}
 
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_RECVMSG)
+		if (req->opcode == IORING_OP_RECVMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 	}
 
-- 
2.55.0

