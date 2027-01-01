Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833863;
	b=mB+tiMx8GDUSafJMEVK974wx9u37KqRbIo3kmJdkYkS/XonN0Dt3m2gdtGfCf+ZwM54E
	 uBqPGLl3wB9X9+uNZxj9BISksl33Zz6AkzeVPh31d4J4+u6mnYB1PmOPAc8CYnnpO89rT
	 M1A66RCtYynb4358zY5KC7NH7powSxIScK3gdXt4BmmwwpkOvVVYMWw+aVNwmN5bgt0/+
	 LrR32VBMlmIEnB/4KsxkspGF/wuzNnoWYPV0LCdzRRsBp5ZHyCu672r7BTtkiLjzIq0Q4
	 jBPw81icVXW8cm8AJdym8s0S+3QzsDBIuUYSK2NMvwfrSl+ZhTwdefnf+XnucgvcgXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
	b=HBqJ+EBXv4ekLJHRXRg4WDk3y0zvMYlg0xeONlTqy/yuTj+GGJ/XCN3hFHtmbe/cLKya
	 S9AEoFtwhbJCujIRERmC4/FNDJs07pPyQEHfxEZ8Isw/vskyGN8ur2CXtvxSDBo7aEBFV
	 dESjM0Q1b1nkTDlnegM+GNv8Vb0QApa/zUhlFgq4ig5u8pWnVibwFR8dGgJlXjBNfnp5D
	 tkktnJ+nzz9sItgCRQO5nRshhqbNK3i/juvWCHcCAlGHOm7rwL7raT3LZa1gIgggRdapZ
	 YMn+CjrJm6m/56yxOeUS1+V6rL69yPXkGKYxPMSLRC6g/FmbgMg1GQa1vm//YdJtT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="bpi2/brT";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1E6606A689
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1E6606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bpi2/brT
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866709790c8so5069885a34.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833862; x=1799438662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
        b=bpi2/brTILlht8C/1GhvHZc7YnaMiovscV11ZMcSaLUD74yARuIuS36r+woFDmop+y
         w1UwlC7hHP/O5Ep7RWc4ZfwjoiHhANI32/g+NK0AnupiHWYVjWhUWUwLsKEzcRZlSELv
         bU4xiAxN7eM2hN65yj5gbtJy2YVpVsnb4f9ldQ+krsJpVk1lU5LqcBg/Yy33BWX9pxS0
         7cMfsPkWYWJspKVfRk4fP7036BzTtzxayuh6jsG7mCD3Ny4gKNOCPorYAKj3+HfeKyh5
         /4swuINrXFJmGYmBG43LGfSYCiC2LRrsfyD1nc/gfXaujxKTG+YsCBfiThvapsUM7uuF
         /NNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833862; x=1799438662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
        b=uehsf81zCAo/NeHBS6nVugJ+xIINu1UbojmHfEw6djwd8gd+tdMNgcHtgxnnm7hDdx
         +juqei+OA9AaVaEdp5OTnz4KXDek6bQ5ywDL6yHF6RWYRcRSxxE96TGvWs/qFEXMg2+T
         gK4XGZheSq+BSINzKYP2rJ+Y7LZ16JBpWlrGq4E3ozL6txSfN587MF2K4rT1M/I0ZblI
         Zt3NiJ6vcAbq02xedIrBRU7lK9lDXGL+SrK8mSdBVM071HOiFuZNwttso4oLQL0w5ios
         EZQHoNuvYBYOgZydbjK5c6zq9X+8xvtaROh8igZ9crQyuGhjcgdguGswevnZNzwEs98x
         GLBg==
X-Gm-Message-State: AB4q+uHpgkhIR7bsR4Ux48BovSkBbCJWk41xHLAenovNFSVdr21t6NHO
	g4BLP4LGG62H2rq/kxU6YQbjM8iI/eyWS8SP0UwsEwjAppAoS9rHAyCIzG3NeFKljuqDtZgoQ5p
	xu40SGG0=
X-Gm-Gg: AZFdTZdADRbpAtr0nVumlKRRZShA1VbDoapY+yY/9i3jaYwhf5lRoKBp+w3VUb80GOW
	0//olSULa32NqM9Sg6OOllLUBHfp866kRnVUhx73y5v2BTFJ2KJrFfJmU6RUDa/WrVjSYHIxTsZ
	dRwnTYY/MuoS46t8uvn6JVyndNBo1bf5iKUPWUstRqIiHPPBTI5jMZ78B6J+Frw13UXFh24gAZN
	7GRs1eSYMWyOTAczmwD/lPqlKZRzm6JKpgZBVwhRrOw2qkh5RufE2Hyu9jpdD8++4SKEEThQovd
	B+MSUNlI/eq04n+SVPllNd/1+yJZNpQZYbqSbzJshpC5B1Jz7DCFrXnw3GCNWTF824G2EUMtL0Q
	GBEE6l+PnTQZDvvR/IDCYVBXqT+H+3JXeoy+L4YamFsiGhlz6H7IXOtX0clmJ3gFUnzLsat0eRD
	XC1e42XPq6hG5lKVNVeC3FmaCZo7ZW9bmpPGb89TECbAz6NIyGf1B+R/Jc2aOTS131yO60SfIwU
	+UEBRi1f1ueL7CLflCClyN8U6nEPcwpFLH2C89I+2Nr9xPEryJlX0d4SewzF4rAJSHEw0OrD9sg
	4ActByH6ovySEa/fqnenksTbzQYS5Dsast+Zr5TVX93Ds+fme9UdUs5+Q3nPb38Th1RRKfmCKp5
	QJ1QJi7jBJOj5GQZ39QIOjIzwuQF0YT1IR7lQNrhE35fbLewqpfp/L2BHLg==
X-Received: by 2002:a05:6830:4104:b0:868:8373:1572 with SMTP id 46e09a7af769-8688373172cmr8072905a34.16.1798833862606;
        Fri, 01 Jan 2027 12:04:22 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 06/18] io_uring/loop: check task_work_pending() before sleeping in io_loop_wait()
Date: Fri,  1 Jan 2027 20:03:58 +0000
Message-ID: <20270101200410.2880912-7-axboe@kernel.dk>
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

From: Yun Wang <arsenova@a7snv.com>

Commit ef3a640da41c54572874f94a7a69a41d8df9cb51 upstream.

Unlike io_cqring_wait_schedule(), io_loop_wait() does not check
task_work_pending(current) before entering TASK_INTERRUPTIBLE sleep,
even though __io_run_loop() only runs pending task_work after
io_loop_wait() returns.

Requests submitted by loop_step() can queue TWA_RESUME task_work on
current (for example, ____fput from IORING_OP_CLOSE, fixed-file
teardown, or deferred fput() on io_uring files). Because TWA_RESUME
only sets TIF_NOTIFY_RESUME, which doesn't interrupt a
TASK_INTERRUPTIBLE sleep, schedule() blocks with the work still
pending. If the awaited completion depends on that deferred work (such
as a pipe write-end close delivering EOF to a reader), io_loop_wait()
sleeps until a signal or an unrelated wakeup arrives.

This was pointed out by an LLM while testing a change that defers the
release of bpf_link files to task_work.

Return early from io_loop_wait() when task_work_pending(current) is set
so __io_run_loop() runs the pending task_work before sleeping. While at
it, move the misplaced closing parenthesis of unlikely() to cover the
full condition (non-functional branch-hint cleanup).

Fixes: 033af2b3eb19 ("io_uring: introduce callback driven main loop")
Cc: stable@vger.kernel.org
Assisted-by: DeepSeek:deepseek-v4.1-flash-1214
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://patch.msgid.link/20261219034738.2729132-2-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/loop.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/io_uring/loop.c b/io_uring/loop.c
index 2340459164a1..c1a4cebda7cf 100644
--- a/io_uring/loop.c
+++ b/io_uring/loop.c
@@ -22,8 +22,9 @@ static void io_loop_wait(struct io_ring_ctx *ctx, struct iou_loop_params *lp,
 	io_cq_wait_arm(ctx, nr_wait);
 
 	if (unlikely(io_local_work_pending(ctx) ||
-		     io_loop_nr_cqes(ctx, lp) <= 0) ||
-		     READ_ONCE(ctx->check_cq)) {
+		     io_loop_nr_cqes(ctx, lp) <= 0 ||
+		     READ_ONCE(ctx->check_cq) ||
+		     task_work_pending(current))) {
 		io_loop_wait_finish(ctx);
 		return;
 	}
-- 
2.55.0

