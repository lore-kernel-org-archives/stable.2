Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900346;
	b=m229/GELaJy77mmoEirTz1PlMaBFiI9GAyl+/+7iLTToysx6kMKC4bviN/ggD2txVbwR
	 Svi5TA5lm7IHwF/e48uip+dbGbkBsJ6HEs3JTvn17H87h3eCRMHzMOYRCTEwuA43X3C7f
	 QKLTk02/VVMTAwTNoc4TZUREJB1v6Xh0FFzViFheep/FjfbTBHHJV1rzzJjB9cJors3UT
	 N1QzukXOoxiO4YxTRg7JmKFTxHWPYZMuHgtHCPW9JL+ffidHUTguhgMQZhm0bmWSZ8nz2
	 rQI9BtV57SLeeaaG1rkpZS28/h7jBeQSx8VUJFJMDeADsgOiobXJr3ANhvOs+VlLoig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=r4MoUuT/MzhuoxPRdzK3k8VXPzVHjqeKuMX5sbv59ck=;
	b=oX+Zs1qQnJ4BxZaNBLcgxNwrpxM2ID1VuU5M6JNmUp7+TlX14wnfpFHiGms2cQeK/UCk
	 Bx4Ge8YrWpG9AhFx1opoL8dkJyBGagSEXNA36rvH4AIIbo1dh1In4zfR5rQT1TVKq5gjM
	 2o5+WLKuzpykbcrJ/0NAFvGvuN3sEg1kwyrKeHCzj8zQ4OgEXFq2eyRTZcqjFwEc6sVsv
	 OckUwjqDbXVWtsQOlid3pGizHDbh9o297lQjE4hvwSdijR8rruhcS837MC/eNfvhQsAJ0
	 KzxqvvtZ2h6WFeWBU5SCl79CqgVUj8MpSM9faV4U6T92QTEk4EsXc50qsHuxZhtm7jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=QFNuk6oN;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69E4606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E69E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=QFNuk6oN
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso582923eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796900345; x=1797505145; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r4MoUuT/MzhuoxPRdzK3k8VXPzVHjqeKuMX5sbv59ck=;
        b=QFNuk6oN+QcwtPjwY5OdqAWCDX2gZ/VrHDpmlSNDRQolUftrYt0lW5aJ4AQIE32BQs
         UirWhkVKtQT+GotXdL3FeuymaxzAZGqiPQtU8uXSVTW4aA2baks5p1+WWgYZ7Zz0Gv1U
         dkSwX6WYf61jCWRHqyEh3kOar2joQ1Ji7izwFNhm2C6yYjQWcFL+djheQDqi6Hjb4rgZ
         gu7JY4qiBa0YhjVzASDB86qdBoBeu1xaSuLwPUjVcwki76DzhK0T/fP55SYgR8IDrHWP
         FYp01SpUXc1FrrbYCsBbjG1ElZkKznCiMr5dgNNI0G+kERLd5hb6MIBGO7sI2d4d2jIc
         uHMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900345; x=1797505145;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4MoUuT/MzhuoxPRdzK3k8VXPzVHjqeKuMX5sbv59ck=;
        b=tPwzMEFIMYVAu8361zL6wiGo+LCocfSE78mNPCHSll5azkzl4uarbth4tDjBeEJGp6
         /213uQmQPW7IpwfJHg/GPsctswSUYclOVPg7SpoVKv77hw76cKP50clqeCz8ucuBl8oU
         0aJf+QMkpcPr0SYAMtzWnFsmJmCHleLbE9h7W2wnZ+ZYh8doScNURczuHIwet0+yPBNk
         ZPhNMDJo6A+nFgPRhGCJjG9rDD9ubDcFXlCqJodLINBe6ZzL2stSLBtfsL5Lx45axn70
         nY/yYpj7OpOU84czrADy36Z/JK5ppEi32mMAo224fxBw0n2rA/IXksg17BK66JFrF+xV
         r8pw==
X-Gm-Message-State: AB4q+uH/Xq0M79GlPhvX4UKGmxZ2ImaCV3zwhOwzGc8gPLNgeU+4nFAQ
	RYHNBpXL42GSbimTD19TUdFgw5somCz0cuOJUUdwaEGkLZ+yeZMQdSD2F7J5dUwugO0yR7aeeoK
	VU1xl
X-Gm-Gg: AZFdTZf/163yVhuzLQ53TQexr1bNQnIHavgX3tuz1MMzmPjob5e+XvEtC2S+otTwTTN
	dDnINFKP6pADI+sVpPEMddhuEM9sVMg0/jSVf0CdyihIRIUqYLPSf6p9oBKnZf9Rw8nkkglihIJ
	U3+tG8Jqy2PxCgh/oPLLzNaoNOM2WofglzcuWbswcy5yqJDiiSn8PR/jLRCMnLqfxN9LUnZkGrz
	m7nW8L1P1uJJOFkhBzw8vPmBa0HACHhpUl+jG5MG95wLqpr/2OUKKnV+EXnwUGKG1FpjsSICn9U
	YKkgjp0nH2XyCw7A5F46yJwvqRB0VlUuvUKgHLIA8Vm+Wovfg9z1anmPBxjY1B64Aevhz3RCkoz
	BglxydctJuuOHh5nBZQDnEkU7biU3FIwGuYqpFMyPjFYd0kAgwPhuVblj+ClsaJU/61MD7bx4eO
	8vyXW08K9FryzIkGt6tpPqir8M4os4UhwA9rERZy5KpTE6w6P55R9Nm3W8XL9AVkZGkM0FBxljy
	Yuc/2fhFRL8TIIrppp6APWwIY50wXV2bx3ifERlycIMl6f+1UkLZvxRaB+KWVByWBLuYv5cNZSJ
	uh1tNslqcfZUTvQxC0Nt9v2lZBjHj27zjc/TNRLqEo8=
X-Received: by 2002:a05:7300:fc18:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-389bc54e97cmr4799636eec.12.1796900344816;
        Thu, 10 Dec 2026 02:59:04 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm21469024eec.22.2026.12.10.02.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:59:04 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: [REGRESSION] stable-rc/linux-6.6.y: (build)variable has incomplete
 type
 'struct cb_notify_lock_args' in fs/nfs...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 10:59:04 -0000
Message-ID: <179690034380.31678.10450974684117625986@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.6.y:

---
variable has incomplete type 'struct cb_notify_lock_args' in fs/nfs/nfs4proc.o (fs/nfs/nfs4proc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/fs/nfs/nfs4proc.c:7110:30: error: variable has incomplete type 'struct cb_notify_lock_args'
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^
/tmp/kci/linux/fs/nfs/nfs4proc.c:7110:10: note: forward declaration of 'struct cb_notify_lock_args'
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^
/tmp/kci/linux/fs/nfs/nfs4proc.c:7114:19: error: no member named 'cl_lock_waitq' in 'struct nfs_client'
 7114 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                            ~~~  ^
2 errors generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:609950c07f0fe293e41c0e1994e88ed9879290df
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  baa25dd74d71ce28c19ed211b0d337ff947b3d85

# Builds where the incident occurred:

## x86_64_defconfig on (x86_64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a82c71849c4b872e66c39

#kernelci issue maestro:609950c07f0fe293e41c0e1994e88ed9879290df

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
