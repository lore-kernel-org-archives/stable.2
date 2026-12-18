Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612462;
	b=vn0z6LD4FOLav/CuqNN/jEwUfzElYJQu5JJLZVdXZJXxPKP2r0RjFl5r8IB23ZDeY1Mc
	 4nPdEgO/+4fyhvDl0u9ni8FfpvDXsM3lT+og8tgcCzw20B19cvma9z2cmsldYgdkUeBTN
	 /r0DLO2XehaCz7n/rwqHtRt704OTYHdCiTpC/kpzkwH/ydDlbP6B8rlyunP4z4DiUkQUl
	 y4MjfwCuQtFCVzbt+OlZuqcTRe9YmxABt3YMypE3FY+a4nVHs320q5dU2wDq2LXYKHiaI
	 /ngSjCSZRIPQYQ86nnTaENShmB8mR8tw3Igfqs5fvy5ANbucce27lCuTiXsi3Gx2b5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Eg5tCZ+bzMBzI9nRSLiQPj05mf6Sglaa7gKeYaFjo/c=;
	b=KnKeHp8v7MmNhzZJG8a75ruNV0Rcb2EsOLeURUa9bzFQaojpD2PT+27nBHJ2R0IiwJcc
	 i+PkxtuGNMcJgu2pjtUoC8MTEkrrQk6WOP+hcRnz3xqfpMqg+K8z3a3Xg7bI69SuRseYY
	 XuaLzFmwzgRJ3pZZCXH3FyNkM5FAqiL6fvm8kYoZbVuMVCqbYSPwSKtjTKASC3c9ezGX/
	 +66ozSWnjJr6T1jlbyeB1yHleqdWIQifWdV7QyewH6xkf2rKIS71hE/21Rf/aB6Xf9XgK
	 dsPfRFdcXWxorIMfEui38EsEqGY+Fxd5huYeyoM0bjS7nnHkhGyxEW9qsU/mvp8fUOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZWSkl0JS;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5185D60A2606
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5185D60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZWSkl0JS
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-865799869e1so1391722a34.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797612457; x=1798217257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eg5tCZ+bzMBzI9nRSLiQPj05mf6Sglaa7gKeYaFjo/c=;
        b=ZWSkl0JSQj4WR6cjRFzGwBgYPwY9oB5yMSQ2DdcOEdajnMODDtWU3t6DAmyV893ft2
         i+x/mUUaVRZ/sO7jWhsPhFV3TD3R5Hgb7TQfIc7ZjkR5hMwk26RvjAqbni57npaXRtM+
         R1seMyilop5lCL38Xxwpd3Z7ylMvxDnCt+zQ/vHxhZRV85s4Or7lijX9jdFQtxpCpSmD
         HOaa2NdwwmX8jSoufB8W//cylv5q8xfC8XbFFS1tBlPXzR8Bz0eAQwPqprsjuQySSI0T
         ugXDnNAJ9J9mwFDIOrXIPckRmZz5BbAuxSV88rt+5iFU9/IkCWkXpaGoS9IzacOC3tzR
         SB1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612457; x=1798217257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eg5tCZ+bzMBzI9nRSLiQPj05mf6Sglaa7gKeYaFjo/c=;
        b=HuzsvkMed/QPIUe0IHWyg1Nfd3mAJSFbfP2ZMNgjyZsgQSH9ePZaGPNnJYUJWnoxgG
         M+mnAWzmBciqzGFxuBToI+FsaJwe1iVDc3vg/ni+TvHEap7wjTmMx681/jQ+GSYH2XgE
         NNJUBgltCKc6LbQUrf2AYtkl4KI+3MAbN1ipYPgLMIZse5EFsTijTWEbFsSpnFkEVfO5
         u+n7kHH4QxktnR0DybCj5t/5pApyJPyawxn5XU9LiRsB0UPUx8gwxXII+j2RdbS7buDQ
         TkRhe4oOuaV8Lf1lByVBUjzOOLj4De2xkxZ0kpf83eHslAdWAyp5z3oc9yABVctYd0VQ
         PVig==
X-Gm-Message-State: AB4q+uGIw9n4SkfYq4KNwUzoU1oQ6jzFNNC+Jl3nYt0TOkFikGHRQdXe
	Rk6uy27q4wJ6IDz9Uj5j0Lcq6UZmi9JxG2kNf+Dq9DYpEO7CKG0kIrnob4hRr59iT5dxNJPe9Oj
	7v3pd7bc=
X-Gm-Gg: AZFdTZc3QKZc1ByUGbPhB6boT0MRUMPaGNyq8rXwJu0vUGvQLcQS+Hdk2KUHqTrs33e
	hW9zwAonPkhKNuodtzGWhIdmvI/Om5vaJasx0cTKiIgPmHXEOQNuVPYTob/2sgb2XX5W+EcWElz
	+AoJ9+XUqwTecpLVkT5IJlR/9Wk4TEbid3AC+Q+llI0XhVKM02Fd0vQIcRbaJ1MChzaUvr6Aku6
	VmbSvNrdO96JrXVU7ZsRAYdKfhzh2XPfifM6ssBVLLpxxNNHHGHvWSfjeoC1LzarXlGdC899amK
	HJawheDFO1qtYR8RfB3MDyfhCGNRQEP5EXCjof5pAArw8pXD7gd9bYuTcP7rEIvCDfoQTRdUC4i
	581JELCheBFSt831palDsihE5LqEEl/9jNn5cuDlFNTmr6t0yEjemtv9fI2a4A5mZZhBnoQsczR
	xI/dKhToZTLifMSJfwO1FAOWsgeGQEOxLfhJXF79TvA+39InzPryh3MbB6IzH8KEViqFCclosRw
	pekpqgI3muFqavVPyRWLYUcSDModG0aJ6ovOEP6yhWOKelu6SN+kc901IQlCRM9vwBGvh2DPWuH
	MJ7BBoAokzG86RXklk6cJ6Ir0LdKLXJr8h4YcCfsNrdvmjXJ4oxE7TS0XUAGlMj3yKq1hMfkXhZ
	Tj0lc6BG4t4DWOa0IljAmRcVDc0M00E+jgDPkI23rZTOqJ/gfE7puaeU/GA==
X-Received: by 2002:a05:6809:22ca:10b0:583:6235:dafd with SMTP id 5614622812f47-5836235db94mr2201659b6e.28.1797612456990;
        Fri, 18 Dec 2026 08:47:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58424b8a72bsm1122885b6e.6.2026.12.18.08.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:47:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 0/1] io_uring fixes for 6.12-stable
Date: Fri, 18 Dec 2026 16:47:33 +0000
Message-ID: <20261218164734.4152225-1-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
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

Hi Greg,

Here is 1 io_uring fix for 6.12-stable. It went to Linus in
for-7.4/io_uring-20261021, merge commit fa899d500a0e ("Merge tag
'for-7.4/io_uring-20261021' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"), and is in
v7.4-rc1.

The patch applies on top of v6.12.122 plus queue-6.12 at stable-queue
commit 5a342d11117a. It also applies to v6.12.122 alone.

The patch needed no changes, it is the upstream commit as it is.

Testing: the liburing test suite (liburing-2.16-rc1-32-g7e11ed11) was
run in KVM guests with PROVE_LOCKING on two kernels: v6.12.122, and
v6.12.122 plus the io_uring patches in queue-6.12 and this one. The
patched kernel fails only tests that v6.12.122 fails too (napi-test
times out; buf-ring, io-wq-unused-exit, read-mshot, read-mshot-fuse,
recv-msgall-seqpacket, ringbuf-read, send-zerocopy and timestamp fail),
all from the test environment. v6.12.122 also fails sqpoll-exec and
waitid; the patched kernel passes both, and the waitid case is the one
this patch fixes. No WARNING, BUG, lockdep or KASAN report in dmesg on
either kernel. io_uring/ builds without warnings on v6.12.122 plus
queue-6.12 plus this patch.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/1 io_uring/waitid: return -EAGAIN for a non-blocking pidfd
      Wrong result code for the caller's own request, 0 instead of
      -EAGAIN. Nothing beyond that request is affected.

Nickolai Zeldovich (1):
  io_uring/waitid: return -EAGAIN for a non-blocking pidfd

 io_uring/waitid.c | 4 ++++
 1 file changed, 4 insertions(+)

-- 
2.55.0

