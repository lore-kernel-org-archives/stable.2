Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254988;
	b=0b4bfqfEDdd1lfPs7cEPvhhIM0hHMW65ADrqWS+xgIK2yird4QDmc31G9M9/5RcZzMZJ
	 djW8dmpJ/C6tYfkFPODtCPbhWtY5UdMdUnF8jyuPo6HVvKN8lTc481UI5y9yHDBOPKVog
	 IwsAhdmtFEjUWn+pFwfG2Ptiw7e0W6IA3rjYUC2GtUffWA5pb12GgKLfkwmlU5MnZhPgq
	 RlMeuCTwEPMh5m0gwzZo55maBINnirafVEjXyAj6FYgWatVnEY9xNISJB2lg/ScaAGGvd
	 JEkTRT8pIVobeZ53ot0HO+m/nJqisxczZuZ3iasIWB4eQ4rZ6RlmBcka6cj7gSmoYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4ZiVcyj/F5+KfGQt6s4ZxxWYhWLujnQQlSdtOfc6Qco=;
	b=BpriQcodgm345UoVKDIKBo0ErlBKEPlsHY2FHma2rABeL2Qtcf4d+GECqeKzUlJCuwtr
	 TWdL73r41T5vmtgOcYS+IQhRV0tDPfoZcTOR56QlPP/QA5KA0T5Oy0XEIHfxBX0t8FQns
	 0+75bZX29uFlPDbIUd3KKox1TN8ZB2GSI51YN4zJ5mmzxKUj5Wlcvubqpfh0JNVBgR4Te
	 aP8DQdCeyjv1JeazHv9hFnf2LmCDU/3ck6jEDwAqKQ0ifdFoA8oEbnOK/o7x4a4P6PNAK
	 zu70qXbQnNzjMxr8GqjCggA0GL55rCo6ZXq/9D1J4QAiyj+6jkLzvLm1ynqSnMBKiLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Xq+n1VuA;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1C4606A326
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1C4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Xq+n1VuA
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-865e37abe77so2716171a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254987; x=1798859787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ZiVcyj/F5+KfGQt6s4ZxxWYhWLujnQQlSdtOfc6Qco=;
        b=Xq+n1VuAgxSXiLbLvzQR+vqx7Ya63wUt9sZOjZqI2OJ5brCjsU9DoScocLTKQAFRWn
         +yhTdu7r/yK1D9cTwNpCsDXy7zD3UpgNhM5Z26x70j3kNW2tx249a5CiLi7kbj0HGZ8E
         NOz1Ev8896G9u6TQqYic7X2Z/kmVWhEODzIBa0tp+ogg3U0cquibGEKJ5Eup3rIIcXJP
         HxAsBbDqnOGN0ZaBKJAKYol5CKpuwBP252iTyv6uMrwN2qTTEy7a/axIGnsF5IYNdqPf
         9vYM1rd6MiDh+AZS9KOe8xtteZYRJiMkuNisAKY5h0/cnRPWlCj7HeBDtLD+lJ66kCrj
         CQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254987; x=1798859787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ZiVcyj/F5+KfGQt6s4ZxxWYhWLujnQQlSdtOfc6Qco=;
        b=uKdReiuEAJHuiupl4PAlW/30UVm8c+/smV9m89rkXl1atDTd1635snULLSN1tkjdVr
         y/FGk0fIqxWYHIvXsf8LlCjnYADWy7rTTjwVgDu4xVCqiVMXWx1JZvgDdVXVmYIOxKH3
         MaRzSYpCoUbyL+XfXIZzkUGtKZ85OuLQuNasnRCIgEkm3WdJF2TYhyQGHuAc/lw0gRLC
         +IfKjCpeCyBt+h9BwWCPEPsi/8eW2ILOQWz9x4ALZTPcrQJLdptSvC5TWrp2hfUqFnoE
         rNi4FTuTrX4296o7TrIRxDRXjzRCZwYTt8ViRvANL6jr5I13PLDZqvRCzmhDi3gFEoCH
         VjYw==
X-Gm-Message-State: AB4q+uHASJ8vNfzVR/WQiun0nDJPu968VkBDksmP9gb6eyf2SDmeJX4t
	CMTJcJuRZLJYgcVP57RsuUEWk1C8mh0acYuAQWjp+vdWlborXcQaq5NPQXmZJyneWkXripG+BF3
	/nvIDreg=
X-Gm-Gg: AZFdTZdbPvCbxGC4bpfvNHpmkhNe5vBNV1pQ5XJUUa00gUPTOSbYRnPv3r6gAudGpzl
	bxaHesXNqPZFvtDXcxMBDPiFdqY3aRTprY3ZPosvDuAHAQwy730A1HGSJ+7uijWQ/05RhL07OYF
	ckgKJlEJJuI5+NEd21RB6hhe/CEMaH2UTFhRjOelXTm4ApyU1rNoEqI4PsuAfQSGqQZZY+pByXU
	h727SSX2OAyG5uRCzqwCc2ZI0z6S+GzCM/2cSeEaouajEtsWA9nI1zwdwWgndGO0/pAu5lfZvn4
	gA5mohPRcrcFtZzE1fpqNw1ipDnJ8HnPPUHPCsPlrEs+9MyPGEZwTrdOtYjqM1Q2QVv4nU2ddDb
	HASJxQk2TfkYyFmqHSOFCmo5PTkDjI8qWZYggRzx2bsyzZyJOkIGUk2fr6Yzm/gbzmnFqkfP3Zp
	UZxACas0NSEwdxqOGGJn/n+jw4HYwiqnDqT6Kf7mCnsTftkW76CWnaBZzqxs2afvVzwBpJ++2P/
	Mx/fnzgf4mcdos7T3tKApaW2lqE6uaZB8E85ert/LW0B1EjR5lxF2JzfaZgKFPPOVOrU1WQLkOR
	bkWWqeU+d9ZlX8eliV8VS+QCtWXeHRBS/YIi87qZaNqEsZFCNJy6bsUb3N6hoBlRCt24BLz3EkP
	JfU0CXl5dOCGkjYl2HTxnJt+LzhwryK0Z2J2DJKRTce2wh3Zl+wTIUXKPQw38a+9Mi9KNS+N7wr
	a/5tk=
X-Received: by 2002:a05:6830:3146:b0:864:49db:888d with SMTP id 46e09a7af769-86683ee2a37mr11171788a34.4.1798254987309;
        Fri, 25 Dec 2026 19:16:27 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 09/13] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
Date: Sat, 26 Dec 2026 03:16:05 +0000
Message-ID: <20261226031609.3146085-10-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

From: Jingyi Sun <1045704958@qq.com>

Commit ffec39621f40c5a13e94e504f80e515ed4ada6f2 upstream.

In io_get_ext_arg(), min_wait_usec is a __u32 value supplied from user
space and NSEC_PER_USEC is 1000L.  On 32-bit architectures where long is
32 bits, multiplying min_wait_usec by NSEC_PER_USEC is evaluated in
32-bit arithmetic before widening to ktime_t (s64).

For any min_wait_usec >= 4294968 (~4.295 seconds), the product silently
wraps modulo 2^32.  For example, passing min_wait_usec = 4295000 with
ts = NULL on an unmodified 32-bit ARM kernel wraps min_time to 32704 ns
and causes io_uring_enter() to return -ETIME after ~1 ms instead of
waiting ~4295 ms (verified on QEMU arm vs arm64: 1 ms vs 4298 ms).

Use us_to_ktime(), which widens the microsecond argument to u64 before
multiplying by NSEC_PER_USEC, in both the registered-wait and normal
ext_arg paths.

Cc: stable@vger.kernel.org
Fixes: 7ed9e09e2d13 ("io_uring: wire up min batch wake timeout")
Fixes: aa00f67adc2c ("io_uring: add support for fixed wait regions")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Reviewed-by: Li Zetao <lizetao1@huawei.com>
Link: https://patch.msgid.link/tencent_7BF8BA57151B424BF0CC689D2D57A7E7EE08@qq.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.12 has no registered wait regions (IORING_ENTER_EXT_ARG_REG),
only the normal ext_arg conversion is changed]
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index c47cf938682e..eef5965bf473 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3395,7 +3395,7 @@ static int io_get_ext_arg(unsigned flags, const void __user *argp,
 		return -EINVAL;
 	if (copy_from_user(&arg, argp, sizeof(arg)))
 		return -EFAULT;
-	ext_arg->min_time = arg.min_wait_usec * NSEC_PER_USEC;
+	ext_arg->min_time = us_to_ktime(arg.min_wait_usec);
 	ext_arg->sig = u64_to_user_ptr(arg.sigmask);
 	ext_arg->argsz = arg.sigmask_sz;
 	ext_arg->ts = u64_to_user_ptr(arg.ts);
-- 
2.55.0

