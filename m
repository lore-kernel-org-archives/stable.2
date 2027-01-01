Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833880;
	b=NL2pEyBJllSWgfidGEhmr/rb9IXA7rDzex0gm7ilDdEopo05yCOj+HSi05nz7fTI3/Xz
	 NvHbJzZzU6b/fpxkFsmUB7W9N8xdgPqLcU6LfU8dFK/O5WC9CWHf3z5LYRSMcFkx7XBaU
	 lQ4SK+gspGaEy1osbj4iqXMueZ4AO9hzUtjhhMYRf+0nb7RFtlfpD27EH7BVItMEw2cyH
	 MmIXNtXtG2SOk1AvTvT9yLOFyeyyh1c+Kb8VQItPZSQbkhVT2jV5d40uc+3tI+OwckNv5
	 jeWw8Y9TUV7mJUZ7YIiwAkd+zGl7YAsI6HOQw2cm3Tc2KVxUEOCVf1Qf/Wq6/CXFXIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
	b=eNWgGU4o0WxdJAzGlkrUa+IUCyxbu1sTI6ZiwkxMl8vDOsBAL0Jw+AHsh/R0NfUu/MHF
	 LaU52nCfLD/u0xgD3LHzCBCBNnmc2p8ITACKseyF/Hc6w4upNKr6pWyd2FYPtKyeukwPu
	 bJg/ZOXHUMF8ZWrp2WWkWfDKrfRKrIXqmaxo4TqKGnvUkGhhqMaH7fmFxm2ZyPtSwqlom
	 /kF4LULPTYrfsoxbw71bKzq8IiffGRwvclsvfn9FOf4tGqao3usKLlukAj8EhYpFVbCn3
	 TyZyxVZZz3n7kL/GcJIZK06ZJdG4LuuYeqyB30sFzWlSQffv54aTRBBE+MCl8yv9NPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AVBX6mfz;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9A8606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9A8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AVBX6mfz
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8664d69383eso6358307a34.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833879; x=1799438679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
        b=AVBX6mfzHU8Ce7HCl5oaCXAHr3mG/ifBd4PR1YYebgid+K/9prSCkn9HlflQkkgfLP
         ujw0jOK6r/pWJnMHR+iN2wAu/FYb24+9JjgMFxKNH9XDRb080e3Ww1YqOrCEFRK64Uzh
         dRlzG/YJf8q9AZK9CEuCMxhXWP4wgiFk9cSNPcGbJf6swUciv9pIF8ZJ8hqW3nLmCO58
         n578ji7OHA9AyyxY83blDTrDzCWSA4/ZsXjwimjS+Lig6u91tryjxq0d52W6wowQsK1o
         yFPJS1vo+fZZ8yQNqgd9loLwe2P676rdZcEW4dmIoOD3NBiS6iMTex6JYxcvZBfyB7vy
         PyMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833879; x=1799438679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
        b=xkHaxuKhikJL7a9Js45Ch0I3Syp0EfeO1wOlRHriaT9mSvglDryTs4YV9mrRnERms9
         oMOgW4xSNmvmS2XE1H/iZ+xIt8val1NGiWH4SnaVbsMxeNAH9lJj2XbdLeBltI5GPrkm
         S73o/mCJvPDVtLnbxim4l6ioak7vsPo2p9xQ2n8zTI2Jhzn63RlFPY7QtpmoQJtNMk39
         Ut/LAbqDPxnUlWNynbNtk8msuymAm56r5ebmXqQDsb008F17UGlwAPNy3W4YjFkjQNSr
         TP8JmRfoMW9EmfYjQICGoN3nBKFwV52O+cfybxEpzy45aUMY/LCQMfNJUiSpSUMlhUke
         QQng==
X-Gm-Message-State: AB4q+uGE2pHMH2IAkhx/IarUy1femC4NObSRHobUhMNqIdHO2p325f6B
	S+SIgMyQ1iNllNLyyR+2RpK4fyxUL53NNokodk4K5RUr0zuM+T9Y1fx+VG4Kd6OA1hUpfqJ2JJg
	2ePlOq6A=
X-Gm-Gg: AZFdTZcKnh75tfh1JXgeExP8GsYuR/CiuWDB/dLEcOqxWdKN+1TcDSbCIbbk2Ub++eF
	h+L1KFOb7r+5dFT8/9HnIRkIF/38zuQgGnG4CI41yT6+BcqKJPaUNsDC22gs/BHqi7BB16P/AwL
	4C1BRCqb+uMEkufwbu0v5lXpek5AN4GRFw6U7lS0jdAxypp1GDzLSHLnkBC4PR/FslqQMM8UQLK
	WXrnuiR86h5T13RukNeWdsipULpMVDc98gSWNV7wvvSTTKrbCCmEPd5Dfp++LRzQvbUh1M6KA5x
	DcVY8TV1EenVl1/PCGu6VPF6xR/Q5OiprZVAB6hdHd1FM4p1cz63fom1CJW0cdM+q0nLyd1UVHc
	GILzNxp4bIiXidDgREPCwBxqhliTka5zU3pYt3yCgyMxLJ5pO1Tw5xQoCmFZoe1geOC1wVcOvrG
	rk4dUY2V2Om0Epf+QX+NJgv7llY2VIGXH3FJoRH4KSNzHfXtNPucjlrrC1xC8z3Zl5OXbfNaaYU
	NnBcPlfTTueG423YvdwD1wP5Vjg7JyqfY7HNlPdEJu8Xz5O1ZCVkEc2x87/9BP3f0lDyqjeOYQ0
	nha4I0wnLQ6/A5J4Wmha1ifx3p8/CWX2wl2ZDL934jzb+LlGDA2rkaj5OCgJv8EYCNp62U7Da1b
	ELEYpedo0SoYpZBNFx3+uqs+E4dWLnI/zNt74WBJToYgmsRjEGcgjsC8vUg==
X-Received: by 2002:a05:6820:16a9:b0:764:ee42:b934 with SMTP id 006d021491bc7-764ee42bad4mr2649377eaf.4.1798833879433;
        Fri, 01 Jan 2027 12:04:39 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 16/18] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:04:08 +0000
Message-ID: <20270101200410.2880912-17-axboe@kernel.dk>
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
index 144688e08225..61778ae843ec 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -304,7 +304,7 @@ static int io_sq_thread(void *data)
 {
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies - 1;
 	char buf[TASK_COMM_LEN] = {};
 	DEFINE_WAIT(wait);
 
-- 
2.55.0

