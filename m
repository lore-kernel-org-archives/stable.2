Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833902;
	b=UHvXDbHJP87qEjN3lpGYYtQO0fTpwmbLt3gaoFkHGWnwiD1HabRvSs7g3qoZfXwE13tg
	 Yw+Xl0h1n8E0lgNCA/t+Gdm3p6uMxopEagGTTOvpCOz/oP7M+s9b1eseiizwuhf6a0sMt
	 fzpi3ZvjFWWAeMFd7Ut1szKwpx3/+2PqZhoR/vtWaL+R+/4P39USM+lJcM+GbdgCpZDgS
	 lHrbLpqGtEchgwrIQFZRjwEdFS0tektP8QG2sA2zyu++r2ZbRypFnKQig6/bgQJUI/zk2
	 HJUL38QY29UUvuaIP5IXrW4mVtoZfkaOab+FfVDcCJlaQTLD34zuPwstW3pezv+FrqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E+mWafkwjpPQTeWi/wBkHhc0b94R0oc2Xzecv0QyRnA=;
	b=d38ZTSgUn8SrrgvVfcQlGYZDACi8823ZkHEWa46stEGtSG9tbswduhlK7B6AH8ZP0/l2
	 o1XKhA+WeXbo0xqlp32AJz+2fb9EMseIBh6UWVINP/v9CQ6su3zooBS7VS9khtYAq3Ops
	 0knsFY6owAFDyknXJEO22CJzTP4ITISzi3lB3yEci/02zzkqyNkfufgoouG63MQ0YB/+Y
	 9k/fjd2zAudQAOnTF4N5ZLY7rcI1vd1GaGiTH5QiL9QZvrE0Pm45sUxVYc0+HxOfB4Knm
	 l8aYlA36DqeUjShl+Y77M9IZYTU8gUHvlUBegnCsDv5ZioS2M0KRnaVRO2b5gmDNQ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L+QGdmSy;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAE4606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FAE4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L+QGdmSy
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-53dbe9b8d6eso6314365b6e.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833901; x=1799438701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+mWafkwjpPQTeWi/wBkHhc0b94R0oc2Xzecv0QyRnA=;
        b=L+QGdmSyXpK+WBS+ze1DcA7W21QZResONeFR/TfaUF92Gsmbkv8WSGjNtkCbPkik8+
         539VLcyRP5oONrnQU9IeK3fJhWIsIfvcKirpZ8G970jE1MBpiB+/Y+LnrsACS+p1xjXF
         YtqbRC+rzQSughgrAVWkkMYgpgMSMTjh+97JdJTnZN9KJZG7ApVUGDIO15VAO4NvrjfX
         jpT2F/OkAR6Se/o0gq3+kBGMbNZjUfuoIb+uCzuPPvkL3pc+czfKoHz4y8+gi6bK/5Np
         qrqjPePU83V2Dwj/OVFsi8SyucAg/DspudMGbY6rIGfRoEeGRXz01ChzBlJTaZowBjt8
         bDdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833901; x=1799438701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+mWafkwjpPQTeWi/wBkHhc0b94R0oc2Xzecv0QyRnA=;
        b=yZY9+0k2toG4cxgw2ZStrRmrWmiF1DXfizQspTv/2+LZHImpGcZHPFNtNZddQUps+C
         C4qXamBtXVobq0dm8QpsDiRBbafEzdSXHeIQ1zUM5dqxSa/qAr9ALMJ+BIDcabq8u3uq
         EJzxAUUthvxtwEWX6qAYjbkpQVJ+pT3MXVbdEoiEaU3HBJiuYeP+OOuf3cjuAw1PPqaQ
         6c9SR+DdYPhgXOClFzYMqAQigUs7vxuRFBBTSoLG+J+mxMpT6b8obC3+CJ6Qok1y5iyD
         fpfrS0CGopEeCEwPJ9qMRphUwUiHZsN1XoIRsOGPc6cIfxe4bEPufm6Twc3hyhPU8nMX
         hstA==
X-Gm-Message-State: AB4q+uFfJ3R1Wl4KePvtxezZ0p0HRIrFLvKYdMe4mD7twnqW+jOnbcN/
	x5dt++93KacGJnlNf8sy6ALGQytVUWu/niQY4FlQDOOqIODgtgiIjfMfUxKttoMpor7MRNRsIaH
	rkPf6Ni0=
X-Gm-Gg: AZFdTZfg14/Tf7F7fF72j0dsFHZxXvGzMCUj5hZJIN4JpSkfji/g0Tsc1hxAcP9cAlz
	CcDIK/TnLCJuhCDkpKzdYOvuFa2mEmXv5gltCRDeGVR7mRW0qdpQ1JgxGLwXyO17UpdDYiRZgtY
	skH9OmX/dtmVQbX2nIaLFiStbT/1oGaO24f+tatbeqbAjYEksTQFWZSDR02PmeBEgkcm2gndGcO
	48QLhBFFt7NF/vA4e0VXDZfyj0lklewpliZ13HiBvhmjo2Fqwf3xrSOZB5iPRrzTfT0xeYPB+cF
	bdY2JbX+ni/VAU3r0fke7YSIKvKa00UTFQMBe6FoK6GCDzyehbMZnWRMK4fkyUJd42H/AElXQWJ
	7NoBKetq5rZ7Wx3hLyzKQGqGX3LFDHpJ3xYN8QysMiwjotANZmQ3mwgY/fD/xj3LLt533T7IfEV
	vucZw0JlZxJ46zUxCfMBjzojD4BbaUufGhEAxWZyb+1MxCpcOELsdwhcIxJ2ppM0fesnyrJ/d1U
	pojqgjgW1uKyprG+VE8A/IWZTFkETc3BaqiS2S0BjvS+NwskbBJyAmBOoTihZx/OW1wlqPv8AJy
	9iH/VMPuq2F/Jbo2PkBKmgn8J/dd57QG9gMidPEoS5KYA5/+XXONHmc+SrBJ79G8aIW1yu3RqF4
	4iydJNyb6l/nts79LeYIw8KGqypdMMmpKhyqtveZEOAIJFduSTiBncD2AuA==
X-Received: by 2002:a05:6808:640e:b0:564:3fe1:2f9a with SMTP id 5614622812f47-589a2d37fd5mr19791860b6e.17.1798833901362;
        Fri, 01 Jan 2027 12:05:01 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 07/21] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:04:32 +0000
Message-ID: <20270101200446.2885154-8-axboe@kernel.dk>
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

From: Kavish Sathia <kavishwer2301@gmail.com>

Commit 956777df0039358d52c33697e426effef25dd127 upstream.

io_poll_wake() returns 1 even if it didn't get ownership of the request.
That tells the wait queue that an exclusive waiter was woken, so it
doesn't wake another one. But the owner may be about to end the request
without handling the event, and then the wakeup is lost.

With two accepts on one socket, this happens if a client connects after
one is cancelled, but before the task work for the cancel has run. It
also happens if a multishot accept ends with -EMFILE while a second
client connects. The other accept is never woken, even though a
connection is waiting.

Return 0 if we didn't get ownership, so that the next waiter is woken.

A busy multishot accept can now cause one extra waiter to be woken. If
that one finds no connection it re-arms, which counts towards
APOLL_MAX_RETRY.

This doesn't fix the case where a request gets ownership from a wakeup,
and is then cancelled before the task work for that wakeup has run. The
wakeup is still lost there.

Cc: stable@vger.kernel.org
Fixes: aa43477b0402 ("io_uring: poll rework")
Reported-by: Syed Ali (GitHub: xuckless)
Link: https://github.com/axboe/liburing/issues/1704
Assisted-by: LLM
Signed-off-by: Kavish Sathia <kavishwer2301@gmail.com>
Link: https://patch.msgid.link/20261219122836.62140-1-kavishwer2301@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/poll.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 84a103e8dada..829c95ccf714 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -453,8 +453,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				req->flags &= ~REQ_F_SINGLE_POLL;
 		}
 		__io_poll_execute(req, mask, IOU_F_TWQ_IN_WAKE);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */
-- 
2.55.0

