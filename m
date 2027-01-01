Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833795;
	b=Egu9pI2MoaQDsgWCgxQ84/OaKQ6B4x61HN8dxjfz4zO+78yvnevVO0o+cCexqwd9yND0
	 vo1tDjoTwC5mWh6U9mp66C57GthxS9sjxfBtHGY5uUGx1QWYMSw5B4EKL4g7j2V6KsJv+
	 4gTV7Nz/igL9D/AzsZkgXtUqlY6WgvtrUCoRkfb09TYJkBx9Yo8hoc8BVY4Geu14hrcrA
	 GsE1zF+i9Gg/OgLF2AAxmm9QSt8SEkqjPtFoXJdE5EojWaSH8BXxw1/BhX+mhid6gkqrr
	 QeuCVHE8R1w8wL4k2qj3auJbVYlDdflUkhjmlFADyCr0tR3nV2Wvfu2Gad6Uisc1B6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QVyG5ePgMvNdMkjkUtl2pRATOsbBLR2udfhgu7fA2JI=;
	b=QI4sL3cJW8jzvr1e68xRFavpM4OvcsiOpZ4TDJ3sWHBDTrGk566o+aZk3WKFhjwp0ZCW
	 lNc+URVveGmfmAz+uCSf4ZmyO5LbyITD98RXiRIILUBez/U9AuZiAFG37wjIASK2kZiXd
	 sllG03H0DZ5CNx7YzjqCokI/ho4SmJJowiDc3AV9xYKvfYbb9wGnuDIrXuBTuo9ggeIqM
	 8sa/wVD1X8q+nr7ZfrZBvDcOHSdPfg9UmzONqBA+zId9ee07+OOczAIzucknVpbmudwWS
	 JMGrfg2qHhImBM4wyo6yz+HIL1IWZR4/2N8OmITlSjRXZ05LOzuRsjqCcH7FGL+AQzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f7pNXfE5;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33A2606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33A2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f7pNXfE5
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86652a70a63so5903407a34.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833794; x=1799438594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVyG5ePgMvNdMkjkUtl2pRATOsbBLR2udfhgu7fA2JI=;
        b=f7pNXfE5B69eYOUU9/mcRvDa8j1smsU15NU7KGpwL0LWBGwLJbfUq0+mAH1CqQgNgR
         4Obmc2ey1KqUGAK9pDuaeZa4Ujy+V84Vqx84y96Cxbsi1TLM+cdK/nqW1koL4GYL1uQM
         QmuDKS2HI9lIjjpg8Cw5d7Z4eV0088GxJT9eX5OaE1UNlOxQ+0joyfB4GDizo/FXZVwP
         mhPCt6/gN8nNvxpxRYlJrmikb3iff2XiRWnqF3C/RFea/8FjT+pnsJLnq4uqaS5YEd35
         nfDJ0fgTfyX1Awj7GZg1+fabjlLUzRHSAhO05o5frPgRPXUOJuuY4UXIF5HVWKYkWV3U
         y7LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833794; x=1799438594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QVyG5ePgMvNdMkjkUtl2pRATOsbBLR2udfhgu7fA2JI=;
        b=o/hmH2Xf8prwPGI/SomChf3rBh+auALPz20ppRLuyxFAnILInmMNSwk6P7DAh39cW0
         TgmQjAnlvcdabjdi52KVh5mAC9SlW9IwOVZ3mrLFhccTW6MYU42RsQrnO/VystLAhNVc
         zi7iQ9rvMe/56n23+zDVZGKj5sa6zjzNWXNYj0YIi9FssZen8zTkoauQ9OpyXxSwcIMb
         FzsNfk0iMAzmhZecQS5s3CHKN5lXoEqiqXz9sAcevicwZDfxLuXSjorZsqtMft014Lgs
         l3RmJmHUW8F0H2VuHZmE8C1UPJ/75KYJWuSLxb9i7qysGVzMrloJHiBx0G5WpYA/L/Ut
         Q45g==
X-Gm-Message-State: AB4q+uGp7EK64fukx/Svi+jlExQ94ygWSYunjR8CEEgxx9rrqhev8+Pl
	gQA+B6PaYgrlg7ygQsBziWFJ85XmaffT8CrwfUfRxRpbLxyrvvicfROt/5F7vihTRZx/Xq7nSRy
	56usSXVo=
X-Gm-Gg: AZFdTZem8lRTU1GqYRJg/mSOKXR1X/d8D3du2PfBm1y0VbupHLQ72VLelmCpgNlIH2L
	OXZvXMFe/EbgzSprCFxBfGAkgZA50qWC34kcoU+KFW1Mp5+uQNb3H1jEGc3PKNfalMDc1gOjraq
	G/8BLUYLqPtyUox785FSagerm3RXrO4MYkBMnW0biBH57g+mbleCELql1/DOnMF2neXDJcf6OlA
	43Z8tykzzNhDUuCPzR20KAwoGk/0X6sCBkzwLhGCfjgVBiI0g7xM29Bq0K3v7ekDTZxKJ3/CJhl
	s8RVsI4RXRhB06YHG96zSZAcx26GapIl6p3ZKeuFFuA1b+YJjpvmyqQYqstixrSEop4vAW5KQHe
	JTlDoSgeH+SkEO8Gb2LsooJFxt2b54x96D6f0FA57fZFeoweGZj06twF1cr3kknaryELY9g8KDX
	3JFDMkKI94+HVG11i9gXmLmILryE6ZkI5YspwOplSyqSfPw+AzkAF0Sn8jXmmzExJK4dXpItCp+
	lIcGUvhzuhKBNtlOn0DHg2pLpLWuwAbK5SepzaxNeqZzLXx8nU9KadqL3/Xgpj9rncH/xHTAmfa
	XNvdDX89Tmy3e0XKoU/kxSemgg/3ze8PQ825lYwQDpDp7wUYXusAqyQ+SE/DDxbHal9PivQWtjN
	TKVAlkmqbLb5dNqQjsZo6IUeeDjQ2PTWV/SwwW7EMZ97pD9gP4Gbj9nrnaXXM3ZMhOV5tAiPnuE
	hXXR4=
X-Received: by 2002:a05:6830:901:b0:868:707d:f36 with SMTP id 46e09a7af769-868707d114amr11714130a34.17.1798833793727;
        Fri, 01 Jan 2027 12:03:13 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 08/10] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:02:55 +0000
Message-ID: <20270101200257.2871077-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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

From: Ardit Dulemata <a.dulemata@endian.com>

Commit 7608734c1361e30b96e21a0d55cb599f4c7abd6a upstream.

io_sq_thread() starts with timeout = 0 and only sleeps once jiffies is
past it. On 32-bit, jiffies starts 300 seconds before it wraps to 0, so
an unused SQPOLL thread spins until then. Start with jiffies - 1 instead.

Fixes: 7d41e8543d80 ("io_uring: remove indirect ctx into sqo injection")
Cc: stable@vger.kernel.org
Signed-off-by: Ardit Dulemata <a.dulemata@endian.com>
Link: https://patch.msgid.link/20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/sqpoll.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 8a61597e79be..a90ae5563b0b 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -275,7 +275,7 @@ static int io_sq_thread(void *data)
 	struct llist_node *retry_list = NULL;
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies - 1;
 	char buf[TASK_COMM_LEN];
 	DEFINE_WAIT(wait);
 
-- 
2.55.0

