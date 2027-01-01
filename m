Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833909;
	b=o6sjuAbcK3YOIQ08/SI0nrtFnXgYDkK/pnM0azn5NLRAjxt39F9cV5IAEbHC/3qOFoWS
	 VknQ5W4luqeKNvGshWtNdwnH4M3RYeUlI3isQpQSib+tz6nTUxZQOfq5Z8F0oflGahNU3
	 sq1b54EnyUHMKcE/8zKqvJxxL4eJBj96ZEysg8ShjvQlbjTa9B49/7vbUo/F2VquhwiST
	 4BjTJvEU+YqjNvh12qSNAGJZe75V20nPZufueafdQGwx1ul4r2hqtfkB+YWxOaOKRa+MP
	 kv2Dzmw6zRgqYwjD02VHTMw4iPIyv0zlKYiVlbYMsoRCQYQVgyiZ145E+d9t6tAFAyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ick7F81Z1Rku/uUfvacngQDnYVBMpqwTIOlrNYpXqZk=;
	b=y5wIkonFzIcH12eDdiigslUQO+wmPZn5LEwdpzegbEMveG0gpRQcwsRIsxRAmvB/fOb5
	 K835ciFPak2OmZHjqxxDQUvi0gS6ldeLWuY98Xpr0hAj341qZiCsgO/O2yMY8yhSubSEX
	 JXI+ls/0N+WvXGFJ9UMHEATlPcrkPoKhGNMotW4yuhFpTTEWDDMsQsyyHwVd/QWhtQ8y8
	 DDbUjq691JSF1asOqjK9b5oBapFmM8fujNW9eA9Q6ubGig6aH2BB002+1GoxuX3SlVf1M
	 mPyTJ71C7gJyn/fvXWj4AufGrC+gtXCjfaTyfGRRgE7P2rRKQhFFWyggckuazMJNyWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=x9PHR95R;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051B7606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 051B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=x9PHR95R
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-5248f2df372so3783012fac.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833908; x=1799438708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ick7F81Z1Rku/uUfvacngQDnYVBMpqwTIOlrNYpXqZk=;
        b=x9PHR95ReGftYO7wmA8UgGvq06wpQzZKVoG7GjI9OJ1g+J6ritNI4VjYVcvqEr/oKY
         ZnSkDOClp8p4YPrq+vcShNPVuM09cSaWs6IUwIxlDP+qGoP8bKUtip0xGsmD1AcCcDYK
         H4E4eYPuXeCyiTGdysP5R+4ITXa2SVUmlIMBi7uR29RhAt7qI/70mryXY9arR/p/RzRT
         ay2K6j/7W5EL1iXCU/r57Eyyye9cR5szSFAeI1MD1uBV3fcl/o4ccvu9s7guq1r0dMty
         1Q/GKogCrkA/zwUCK+0/lKifwWK16UfKPWzhoyiul3VZOgCOHb90U+SxHqjsX3SWjz8s
         qscA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833908; x=1799438708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ick7F81Z1Rku/uUfvacngQDnYVBMpqwTIOlrNYpXqZk=;
        b=CYVMjWF4K5x6/KcOf29+aAtneQoNWV+ixAm2f8U7Cft2O/yzmsMITfZ7DbWSJjT4OG
         GycjtKrbgaF8hEsj1074+mwPOypimvzesUMFJsGbzOeUPiUdscNDh8v/8tlgKIH24txQ
         BvSb6NdmUdAZZ/ieaPA/EVnkMNAUwVByAoyjj/yjuX9El99sjipR6gv3nAA0W5k1e7wA
         j7+CTjeC2sEZIDenai7dA+njTZPXafqJkTqMXZ0Q/63f5HP5SrX8hqOEPG+hmoXbuzyZ
         FZbqRjH/o3EpdvykvAOFCCTjNi+6OCJCHq8u5qk5dS+orZlquiiOxTMtQ27pFPYwFLMF
         qkSg==
X-Gm-Message-State: AB4q+uEuw5Hd3hw1npa5jDNz5uX1HLV6AkKUg3vk4QcvdJ+GeLhpWTgU
	ZSj0/Sksy9rEmCjs1kH0M4+llCh3yCwcpDnWqe8ZA08TthXcWJFXzrieQS447BUwXNKdyGo7KwV
	EqQRgoq0=
X-Gm-Gg: AZFdTZfG+aUmK09m+ptRwSGI9WZfKIzdK5za++aB16RJ0H5N3HX7EBGxh26HdWbL/rh
	fVgq3UPvYSiFkbmyarEEt+9cKEHrTPj6CbW5vnTbz4lYrq/Zbej1aDaoDIwPFdqBECfqGm5jeuS
	RRMFLHgFTWYN3tpAO7p1ncmmFGrlhoFzvu6/AmI8W9M/D0tnjOYFN4ITJt4LS9mvuLBaGDrTvbf
	7MpHD5ge113+Ig8V+LAmcRVAh2qIZyRumbiENvjqbSNYasw0aN7JI3kMkNkFziOnYFXlzdV0mHj
	822U4maCvKx8f2n5EFpovH3elaZLNN/caV3vCwnny9wV2Pe9tarNG1MzdL9qPg3s+PTVJytHtGf
	z/U+nqzYe3K5VE1ntpxNYdrWLJBTDsbk3ccYDYDZX5cqYv5WGoMfD+a0m/aAJ4hkOYNIuN1ZnpV
	ygrY/26K/OkM2uRLFtV/VsQRupDDEpJn3vzqCpehsp0RHa88CeKjPO0wZc5M7wNMy5RTxBQqtyk
	inlmFdtI8b+KJdN6PJjVTzcc91HMpR2A5WLSag4xfQ7aGHGU8Dn71wVAXv3+1yyVYzOuGScwMyF
	KtWLH97+5eIiJgA8L0tM/a3jPY6a7JR/KJOAAeBOF0F21JQAnQ/04XD49ObHaTW6NhzWTe7FaMp
	VUVqJJBU1r+mYFoPIA2RjmGWtqL37OKb94A/4v4o8XKeCd3iJ76jAA+urVw==
X-Received: by 2002:a05:6808:4f6b:b0:585:f66b:4d5 with SMTP id 5614622812f47-5899ebd3b06mr26094694b6e.63.1798833908085;
        Fri, 01 Jan 2027 12:05:08 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:07 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 11/21] io_uring/timeout: post the CQE before starting the next link
Date: Fri,  1 Jan 2027 20:04:36 +0000
Message-ID: <20270101200446.2885154-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

From: Sidong Yang <sidong.yang@furiosa.ai>

Commit d59d080b706162750e685b1c94bbedec2396fed7 upstream.

If a linked timeout fires, it takes a reference to the request that it
times out, and holds it until io_req_task_link_timeout() has run. If that
request completes in the meantime, io_req_task_complete() sees the
additional reference and leaves the completion to the last put. For a
linked timeout that is io_put_req(), which starts the next link first and
only then has io_free_req() complete the request.

With a chain of A -> LINK_TIMEOUT -> B, B can hence be issued, and its CQE
posted, before the CQE of A. For NOPs with a timeout that expires while
the completion of A is pending, the CQEs come in as LINK_TIMEOUT, B, A.

io_wq_put_work() deals with the same case by checking REQ_F_CQE_SKIP, which
is set if the CQE has been posted already. Do the same in io_put_req(). If
the CQE is still pending, the next link is started when the request is
freed after posting it.

Fixes: 5530a5102e3c ("io_uring: post io-wq completions from the last request reference")
Cc: stable@vger.kernel.org # 7.4
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
Link: https://patch.msgid.link/20261225032131.1539912-2-sidong.yang@furiosa.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/timeout.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 46c01704b58f..e9890d81db19 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -88,7 +88,13 @@ static inline bool io_is_timeout_noseq(struct io_kiocb *req)
 static inline void io_put_req(struct io_kiocb *req)
 {
 	if (req_ref_put_and_test(req)) {
-		io_queue_next(req);
+		/*
+		 * Only continue the link from here if the completion has been
+		 * posted. If not, io_free_req() completes the request, and the
+		 * next link follows after the CQE.
+		 */
+		if (req->flags & REQ_F_CQE_SKIP)
+			io_queue_next(req);
 		io_free_req(req);
 	}
 }
-- 
2.55.0

