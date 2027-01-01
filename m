Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833879;
	b=IXApA3xKkkVNqfCC3wPTYhWBJ6rt7XfQzkEz0QIA4/eH21E/w9PSwQZk9om8S6JgGSTT
	 RDwH5+26QjQSXVM4mQRbDHbvSK8tGd5g2J7fENzaNMtlRklMGqugdLLW+g2DUvihu0ePh
	 viWpirRRblVMkaxHbwhzUvqP6WCW7o+0+/QvD1Nns8q/WmKuGGlzooRhOlU5AGFju8vP3
	 KpN5qdcfTEqLFd2JjxiS2LEnpTySEDUj2mLgWvtfVFA0VazK6HbLP/udkZg8PdqfNml/I
	 GEd6+kVTt0JeJD8M0qYO6ikON/1V3+Omdbupo/hp9ggxG/DO2Kl13Q4WgAj71zU1A3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KCBqdwPdQ8UaHzlLtai4zMjZsKTt9MEecqz5gbDNR64=;
	b=EQYCAHkjnF1/Ays/IN04+CerZKeUK/zwd+Y7f7dFRdzkh0uucCbC53TzzUO0Ii9S4i7e
	 vjnPRNkbM75wr6DquVP83CvsWAeqWwrM8bFe0TT1IDcEbQhVyL+lR3c1MU2przo/wSJ7P
	 X5U2raZ7beKZTM3Ud04HRhpGrcLeoW6Y3yxvh6+kAWMXoxntyiyvpVMXI8wXMZJtDLBYi
	 r4hie9dlBH7KcR6Wo3QTQpadmZ0HTZkTuxo8rmfQrei2XdTVSzmpTrwKO9b5gZppzGofC
	 B9pNFQfTNCqEAXDWgy0GDwHfP6a5fbA0E9Dfj285JCZmsTOvESZIhB4VPByo6XXoimA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YFtTv0uk;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D920606A687
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D920606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YFtTv0uk
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-866668b9765so4463058a34.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833878; x=1799438678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KCBqdwPdQ8UaHzlLtai4zMjZsKTt9MEecqz5gbDNR64=;
        b=YFtTv0ukV7ScF5XWva5WTqCktCJ4/x94vII58cdNwivKEtThqSpZTNbBvMGFrZI6SC
         fJTsfWT2PdszX9GQsa3Te6lfe21iq5zrLsal/Tpr5A8qEM2oXKZyk92hNzqSTRXYVFn7
         Owp8mUAdM0DciH0HXzgNXaenOWMN4tmD90IdPpwoGFpqibnXWqU7EAwbInqZrLj2Dqqq
         0H+A3Jy+P3YRijL0pZHVj4TsBnXt0gp5tzuHQKwRihJxjkmj1Q8dCuFaou7uOYpUjdtB
         SiQtrLG99JDYUZ7CLvueTuw2k8eG/uDrS0v65XRd2a5Z4iQ3WWQwYjvltHMiB+aijZXw
         aV2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833878; x=1799438678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KCBqdwPdQ8UaHzlLtai4zMjZsKTt9MEecqz5gbDNR64=;
        b=w5G4LnebxUxoZBs/Du/WEWdwsd9pxH+gN8+sWrpjIQwIJP9V7mWDEDx7S9+pqiTVNa
         AduoG3RG+ay0ilU48eTuE9vMkeHXprEhoxcrt8VwRDJ5s06fvUwc93JgQ1G10J7zt7JC
         JvmFXHvaMNNP8IAvioiJ4bxk6lITonySpWGH/sgHfeBAOBhUPCpxi4Fn2IEkD3BHB8ie
         0Cf2eWlTmqw+tGnokn5srVaKi61sxrLhUYjjYU2wtMQydjCbam+Rjytl/wkH7FyU9NzL
         LCYuX33wMLFlAasoiKlAIxSCSAd3tRShtkGWJkEJ/WmgV4146pWhmB3dtABA3XzSYqBs
         kNqA==
X-Gm-Message-State: AB4q+uFu35Vv3IqZ3thctISZO1Qv+i62MmqbQYkpu8MFQtV2fsTY5H6C
	WTgYhAMsw33Nw2Jy7hnnnqcESXk9dMrOkhZ4OoCBiCzGbVpHuwjFM+/sKyBhRkKXJ6+jnlFm/nO
	PPrnDOUk=
X-Gm-Gg: AZFdTZf3dMSBOieILrGTkWN70Avv17sy9JdiY3nWdcljXIk2y5C/YYfQ+muR7HjZ4at
	+iGj82h9mTj63BQy0hc/SBCzF0SJEXSJ68OxPzWil/7H1ITOFZfKOhR8qcFZGFAl1a2y0Ydotpo
	mNG34KGId9wWKM7J/MV0/8l9mwYUjDwjaik3R/0afxY766q59PiFkFuYhfPqZVUxBCuJ9Q/lS59
	redVHZmRvyG1qZByAvHB1/AXxN9ZRQf6288QhWtDVtF9tl0s6eWphI/jyPzGdfUAvFvkVNYOY6I
	Xqopy7rFnBt90Zj5IM4Tg1r6GcyocdAMA5tEqlIRFxLKW1pMb9oKuTqRcWmK9Rf8NWseZwAUkMV
	1kRTjkjoAeA1YCheyFusH+QYE1QRwrAF5UPffYkqS/V8vDEEsoBVn+ewsNgQXz3/PZYBq8XWHBI
	3jRgr5xaHMMZe0+m793VECeD7nM6qtACaTt8fygU2WBV+jmurPMIvK9N4eT8Gg7jITUHr77mStv
	a3r0s2neSRFqxheyNVTNeu7A+h2f6FOa/1rtwTLttidBiiuwuEXIF3e4hctcJCWa7VfNzHJsetv
	7+Xug0VI4DepK4MZMK2xLkyAc1frTKTO4isQDlhsKFA0mbw/e0GWf3s8cGrTMf2k7WLZF1UrLDA
	HcRvDGi4+Zai1jp43m65L9ggBBX7s/sJPmq0Ez7UipxbcuHtUTghqUWqNOg==
X-Received: by 2002:a05:6830:4c01:b0:866:6c79:fb41 with SMTP id 46e09a7af769-86684019d4bmr30759915a34.12.1798833878306;
        Fri, 01 Jan 2027 12:04:38 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 15/18] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:04:07 +0000
Message-ID: <20270101200410.2880912-16-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit 2604d657a316a4966d12a531133a0dcf69cf87be upstream.

A linked timeout never fires if the first attempt of its request is made by
an io-wq worker and that attempt blocks or only arms poll. Neither the
request nor the timeout completes. Three kinds of requests are affected:

- opcodes that always run in io-wq, such as a splice from an empty pipe,
  and an IOSQE_ASYNC open of a FIFO
- a request that follows another one in a link, if the worker that finished
  the first one goes on with it, such as a read from an empty pipe after an
  fsync
- an IOSQE_ASYNC multishot accept or recv, for which io_wq_submit_work()
  arms poll without calling io_issue_sqe()

io_wq_submit_work() used to start the timeout before it issued the request.
Since the commit below, __io_issue_sqe() prepares the timeout and queues it
only after def->issue() returns, which is too late for the first two kinds
and is not reached for the third.

Start the timeout in io_wq_submit_work() again. __io_issue_sqe() then finds
REQ_F_ARM_LTIMEOUT cleared, and nothing changes for requests that are first
issued inline.

Fixes: b53e523261bf ("io_uring: always arm linked timeouts prior to issue")
Cc: stable@vger.kernel.org
Suggested-by: Jens Axboe <axboe@kernel.dk>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Tested-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261229184643.98541-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index b712c1fdbbb5..b0b0fd71b6e9 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1611,6 +1611,18 @@ void io_wq_submit_work(struct io_wq_work *work)
 		goto fail;
 	}
 
+	/*
+	 * The first issue attempt may block, or may only arm poll for a
+	 * multishot request and never get to __io_issue_sqe(). Start a
+	 * linked timeout before either.
+	 */
+	if (req->flags & REQ_F_ARM_LTIMEOUT) {
+		struct io_kiocb *link = __io_prep_linked_timeout(req);
+
+		if (link)
+			io_queue_linked_timeout(link);
+	}
+
 	/*
 	 * If DEFER_TASKRUN is set, it's only allowed to post CQEs from the
 	 * submitter task context. Final request completions are handed to the
-- 
2.55.0

