Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254931;
	b=yYI0V+FF99gEYcijuThzbmwDhse7FB5Oq3oqKm+KgaxPasOB5HVMzRIgh60pasbVUFWf
	 auuXaBTNlOzVj2mCDFVfxF0EYqAJzK5SkFQR06B0r+mEO2Efis2MstM/lqhgiqwRmACpI
	 HJf/sguonRmib9IfqvZKjMyO/m40qwVO8bqa0kw8a54aJWNzqoj03Rp1ywyej/SOkdhe0
	 fwhH5m/HGM+47Q4u5k1ADVrhMsMIw0fMc/oMG3h8jyYlaXFA45QrJGuukL6Zwu79MoVrq
	 Z3DgvhUAHIxoP2JXhze5bK7VcYpbtafAlh9YKk2paXz4jlI08AysstjyaPjyfyy5dtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cCpOe+RKYT8fxN0otAePhTwY+INyflEJVjUXbMqt/7g=;
	b=5VEKL80qvpyMraoxG5G/ukvnYshotms1Q6QYafW5viBkMNqBanw/sDrjK4p2aUCtQYoP
	 4NW4GgBLH+HB1OQzUuWgU6p5JAi3YJruft4RrFM0hs0ffuP5PRv9vG4gG5FXgHrMSaOK/
	 Hx0SV9jjhCoJQqEcdWWa3yOqbHxp3Ko1aI58v6ETOH2LPCPJwXlWjI1ZMQxkX3b2/WfP6
	 nN5I/cOObu054FZv9YSh5dc97Xby4lE1wu6ewmw5HIkG/02cNJAYV+ilUmfHTsc5w7Tlw
	 nyQUefhCwa5ToJGsfygMbWt7ZbbeED9j71Gpy6AjtO+GJCmay/82tG/5ycPAOnCOZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MOhRVbua;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35ADA606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35ADA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MOhRVbua
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866bde3393eso1183130a34.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254930; x=1798859730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cCpOe+RKYT8fxN0otAePhTwY+INyflEJVjUXbMqt/7g=;
        b=MOhRVbuaFEXqgXTAIcvqzPnz2k3Hzww5kYQyDS9Ii/I9eTE02wGBj0h/aEl3KjCvS1
         Ef6GT8YnL58PJRbFES23bAJT8wVXvEhsJ6SIb/Owcoiv94g2O3Na9CpF9hP1CtoSGPA+
         UlZxhdaOFqzSmmEKlIHv1p59WsTYVmCqUML5uvXHLDCh6y00APyCauqoCPNbH2k7+3Ch
         K0QGMYZEnnxN6qqRAobaci/qkIxrJ/9V48iJfGH8G9zV2I6vYliES0a1HWKNjDZFk8II
         eLGIzIdD3vc/iTHMS5Q4nNC3vIMxMzs432wtPE2foiBdB80o3Ral9wMLyDPLi2tuad4U
         h4qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254930; x=1798859730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cCpOe+RKYT8fxN0otAePhTwY+INyflEJVjUXbMqt/7g=;
        b=B2tdELue3mU4k6oUZxuR+8UWfyR+9nb4SJnDt4p52NbRRXY13+EVMay6mpxKMD66SF
         FN9O+ey8uNvH4nNxAGA4cCsUbYMukJEXZZuuAPknWfy9Pyexkh5NU5mDl/acxj94jIDW
         nISga/qKByEtgBuvtoq7vYY90AyqUZLGLiwu7MTRYj23ffKOLC4OMi5HZj1TI2hQUr+r
         xajtkbmt0ORRFIi0X/0PTropwhNV2m1AvBgFGE3+9qDmvXmra4RMB2RJfI2IX7BV7sgZ
         8bPB6ryVwuQjGR7oGmLMTnyXzR1h+VZKxSgEOtxzchuys6VNFNNqrJ21+kZymh0QZyNs
         +U/w==
X-Gm-Message-State: AB4q+uHvWJrOCazysGp8AAW5j1vWRnCdODirj2yvdit4uTI3rnEElfJ4
	/zKPSa7KpXRxHG60JtFK+TheEpjqpSYovSVa3F/pJWxRy1d1vSkyEkQhqU6rjpdWs9IbDTrkMiB
	94Am/pqE=
X-Gm-Gg: AZFdTZf7AGZuhjET0An3ksIJ5vohzxUUbN2kKtWu5r5Bn15NeaWv3tmPeFUmnI5Zaq5
	QXE02exlxbFquocbMq3GkH1zpWfjGvPafXHtMjs6uLGta3qdxdeaO2CHPCojCl7nWHc5izt4xzJ
	Iyy3hQn/yhoSyiRTpfHvRDk8MU9wMuVyM04HFKN9Ok0h6JxMJO3u2yXBtKICGup8q+GlpenCGoa
	WnZKnltic+fbmA2woNsVlTkDiVFLCOJG0etmVAJxtw9QJ0r/KG7xR0opHsINX+1i4XTyJqGEA1c
	0QGTUkqWMQJXfP6hh+9tW7uzlROY0eEmGPayYSvW2A0tUV3a4sQxx2y/ugKphcOsT1ho7achpmq
	CYycldqOeDM8EMEFSem3bQwybRvvlARB83HmHciLL4m05kjlB4cn9flFg1dz3MDQKlyoEeY6l9O
	sD5900pqZXsYLga9brBbb0UPn6lpt6S4RbJbN20JGMIRtFUGt0/PR1EqNxv8nb9TdEoItMDu/uy
	u/CFGhLJnyKgYH3/fAopNKd7PnpmzKW68SkqWHNLY71SaL9sP2eBZqSBdjbmBvE79SCWajVmGsj
	rjRJxla5Ec2OhOsYQVytaZPbWThLvzJhSq6EP/O7l5zgPdnBD4owTeN//ocwL6CB/L/XhsEfkRO
	HUoQvaHOrw86n1kClz+x+DaHNuzET/lcrZZOzlBBGbEKWY1yKKHwKAR4XJw==
X-Received: by 2002:a05:6820:161f:b0:716:d48a:ee93 with SMTP id 006d021491bc7-73ac696224amr10413613eaf.61.1798254930271;
        Fri, 25 Dec 2026 19:15:30 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:28 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 03/17] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Sat, 26 Dec 2026 03:15:05 +0000
Message-ID: <20261226031519.3145372-4-axboe@kernel.dk>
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

Commit 0ec58253028f932b478a218298e02808f5aac8db upstream.

Commit 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a
wait") marks the request failed in __io_futex_cancel(). Since
commit 7faaa6812aba ("io_uring/futex: ensure partial wakes are
appropriately dequeued"), a wakeup of a FUTEX_WAITV can still mark one
of its futexes woken after the cancel has claimed the request, and
io_futexv_complete() then replaces -ECANCELED with the index of that
futex. The request completes with that index but is still marked
failed: its links are cancelled, and with IOSQE_CQE_SKIP_SUCCESS the
success CQE is posted while the CQEs of the links are not.

Mark the request failed when it completes, based on the final result.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a wait")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Reviewed-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
Link: https://patch.msgid.link/20261206042101.2023015-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/futex.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 25fa32ab10f1..de16b23368c0 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -43,7 +43,12 @@ void io_futex_cache_free(struct io_ring_ctx *ctx)
 
 static void __io_futex_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 {
-	hlist_del_init(&tw_req.req->hash_node);
+	struct io_kiocb *req = tw_req.req;
+
+	/* a cancelled futexv may still complete as woken */
+	if (req->cqe.res < 0)
+		req_set_fail(req);
+	hlist_del_init(&req->hash_node);
 	io_req_task_complete(tw_req, tw);
 }
 
@@ -104,7 +109,6 @@ static bool __io_futex_cancel(struct io_kiocb *req)
 	}
 
 	hlist_del_init(&req->hash_node);
-	req_set_fail(req);
 	io_req_set_res(req, -ECANCELED, 0);
 	io_req_task_work_add(req);
 	return true;
-- 
2.55.0

