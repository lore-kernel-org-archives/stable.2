Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256557;
	b=xXxYcL8mvUgoIDsk5owPkXpdwRPjgVBYATdc19dWFN8i61TuWZ9ov0aC951OtdqIreP7
	 sP4clGJNwKn8JYjsn7UKMqM06PgKrFpQjFK7mDU7fh3mke3rBHokfOlAtvYZ8LCIvvSko
	 dAmUtXrDeNyUMQIrZ8hSiG7a8bl8QVciYCUh2Swf2ow5ESpBIHGIYcYdjROENxL8g1juH
	 OaKl1EYy+oR5FLQTLrcEngS8QKZFKwRV/yM2IKPPmZVtr/VsXd9WIcwAoS8E31MWmFdW/
	 Nxm1l1EdOGSU7IgBjYCM394xPqaQundOXiAFu1KtKTmjCRHToxTUHTo1D/8SivfCatQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u/EF0B6SXumWPqnStrhd+VPhb47MvS3d+qeky1UAEag=;
	b=AK9exXuzJlkWKRI1YN1gEPhMi5/OCuNun+pOHq9y1G1z4nCYDTtPKxnZBGLsr+WnPFyG
	 t5zEWpBO8FKC5qkDjYnDNHb9rfJqlLPY5lLcv2tgRmoLx3kHhjpKSjEYBHpBRHEID5mHX
	 yFEcQezFP2lvUw77bLk0NILzv82M8wIbpcC2X4WRRXVEPrWmyZXtZVM8xJ+mQUxAkcKxg
	 vcSGb4YsxHw4qTRZpgcBpACpox/cxAqG0wN9hmtWKlSD9jOO3ySkn6gMEi7uBSxORtKeE
	 46NoVpCoFKH3qcbtiRBzh7EDtGSxFDVRhCaTmhcTQti8BXb05AUhfux5RDsGC1L7Eaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PSXbNI0o;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D20606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PSXbNI0o
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86662cef137so1967805a34.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256555; x=1798861355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/EF0B6SXumWPqnStrhd+VPhb47MvS3d+qeky1UAEag=;
        b=PSXbNI0oFD8PZPglgV8ZY0m2CaG9yuz8U/kxlg0U7wvOKDDLt+neuOAeBbQGaHZHfl
         /67TeZ6TnEtsgAhKAQdbXP66y2ZLIoifWnWQsJz36fw+wVfJSST34JtScfKqaP1aA+cG
         eV3NJMTLKKZrIFse6u59k81NtNbDsnfB4baFefKZUbnB/pxOcXrG1zFSLcuiacEDCVPt
         Tqi8FZI4J+alzhndfxeoJ25fAkQpDXXtA08+K/Xf0Spk6EMeFVBltUO85fRZ34W91wN3
         4U1Ntdne24/pH2Mo5cL1VKVLzrYHPQ0L5G1kf5PTKeQFePryppki9iud4q8vLpOGrElM
         Y5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256555; x=1798861355;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u/EF0B6SXumWPqnStrhd+VPhb47MvS3d+qeky1UAEag=;
        b=aJ6lquLDi7wCwZb9HhO72YEJ1NyAtZscCREY75lhbrHc+cVbwC7Pe7ri3XQ5Xq7BAF
         jPVyMUTvd7U93bVcrCH+E3LqNLr+4ZjruPhp8VOJKWcSFXwv4SVcj3OFLC60lcqRvhj5
         TxbdfojUpXEtyenpTyrRLEG7t/F++9NcrsHUzxP7RudMJ31c4fwjtDWYo7rkua2E+n2e
         oSDHy6A/WTHuq5TkIpmqwK/HIwTQyjT1xraQF5+8z7L/LnTMkM38KZb/TdzL3v4gTAF1
         bz8TDxO6x/f0C4PNOkeH05EweexLhdov/WzmX4VUICZbC9Uq6IZwJkQX0PFjO1HY7TwB
         vpQA==
X-Gm-Message-State: AB4q+uELv32yKM3larmBf1TIfAveCuHAZVbjwBCMXry8+krl0OLK5EcO
	vIjAKllDsG7YyTlyOL5ssVK6TJ9MR55+6mKoru7esFrsn2jzMyoG+1z1FayhiqH7lNihWaNW8Eb
	bqx5Pu5A=
X-Gm-Gg: AZFdTZdcAK9lTuB1SckoJfJH4K9EQcg02o2M+AoNB7mCWhhLK45CIjieYCOGy66WMZe
	kLW4PKfjM+zQVIwaa5kvx27iNZfGFnaSWLc9XzrXUNHJZqMabKV3mLyNnQkkBU1unqIHsDMGuVN
	lTYjEw0rj2Vh1+p3d78UJzvml/btr6GcEDWDLdnfAiqFMOCQuY0xFtInmVfsFeXCD6Qxcu/wdDc
	bSvNJtF8A6gxj4vTn5rYhmFPx0EFkTBBIOzlxRyKbr+1MsyHcs5jWdKvczePik1csycqvKT9v9c
	F/LiMBQwH1oKm83+Gj5dUMW4ig0H/4jcpvs+Q9+PGN4M0ebKcpLhIuemVTJ2RF9IjNnjeLZtL5k
	l2k43k+KNGXalHnO6kZpnHiQloCBZkVdjK9mCFAkWXnXfJk4o+R+3h8Q+i6j1I0IgtfAN2qcMs4
	c2rs/qFMc9Aek1waIUR8yVNlXEBs9fnZthkZD6py4M/seU5ZsHB+zGRGdG15BWR5m3CyNqcWuaG
	XXTTd1VDno8L80D5VLNMHSw0LAlA6ZhzA1KvKMXLMYUXeYtNqV6WvQ+pFdSnZFtlSOSoNMKU/y9
	p4A/YaTKVQRcBr5qchSNLetyWpHVeEA0NYtd2LZlHydOP40BWK3RU71atj4dUFMuffyheled+ke
	8ut511vlgUt3IZ0jEADcWatEO59KOAYeG7Z0n7wUm4yA4Uh2af/gJd0+mlA==
X-Received: by 2002:a05:6830:7182:b0:821:a094:b26d with SMTP id 46e09a7af769-8668405491dmr11778890a34.13.1798256555172;
        Fri, 25 Dec 2026 19:42:35 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 00/24] io_uring fixes for 7.4-stable
Date: Sat, 26 Dec 2026 03:42:07 +0000
Message-ID: <20261226034232.3326424-1-axboe@kernel.dk>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Greg,

Here are 24 io_uring patches for 7.4-stable. They all went to Linus in
the 7.5 merge window pull, for-7.5/io_uring-20261221, merge commit
902b6b938e50 ("Merge tag 'for-7.5/io_uring-20261221' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v7.4 plus queue-7.4 at stable-queue commit
56908054c73e. It also applies to v7.4 alone.

Patch 18 needed changes for 7.4; the [axboe: ...] note at its end says
what was changed. The other patches are the upstream commits as they
are.

Please take patches 18 and 19 together, they fix the same reissue loop.

Testing: the liburing test suite (liburing-2.16-rc1-41-g16b26efb) was
run in KVM guests with PROVE_LOCKING on two kernels: v7.4, and v7.4 plus
these patches and eight more io_uring fixes that are not in Linus's tree
yet. The patched kernel fails only tests that v7.4 fails too (napi-test
times out; cbpf_filter, read-mshot, read-mshot-fuse, ringbuf-read,
send-zerocopy, timestamp, vec-regbuf and zcrx fail), all from the test
environment. v7.4 also fails accept-cancel-wake, buf-ring, futex,
recv-msgall-seqpacket, recv-mshot-fair and recv-mshot-limit; the patched
kernel passes them. A stress test of waitid requests by pid (3000
children, with cancellation and ring exit) passes on both kernels and on
a KASAN build of the patched one. No WARNING, BUG, lockdep or KASAN
report in dmesg on either kernel. io_uring/ builds without warnings on
v7.4 plus queue-7.4 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/24 io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
       CPU hotplug changes the affinity of the task's own io-wq workers.
       The cpuset is still applied to every new worker.
  2/24 io_uring/net: restore msg_controllen on compat sendmsg retry
       A retried compat sendmsg fails with -EINVAL. The cmsg conversion
       only reads the caller's own memory.
  3/24 io_uring/fdinfo: don't skip the SQE after a 128-byte one
       fdinfo skips an SQE and shows stale entries of the caller's own
       SQ ring.
  4/24 io_uring/futex: don't fail a cancelled futexv wait that got woken
       The links of a woken futexv wait are cancelled. Only the caller's
       own requests are affected.
  5/24 io_uring/kbuf: keep ring buffer selection length within
       MAX_RW_COUNT
       The same provided buffer is handed out twice. It is the caller's
       own memory and its length is still checked.
  6/24 io_uring/net: cap a non-bundle multishot recv at the remaining
       limit
       A multishot receive goes over the byte limit that the application
       set, into the application's own buffer.
  7/24 io_uring/zcrx: reclaim returned fallback buffers before ENOMEM
       Copy fallback fails with -ENOMEM although buffers are waiting in
       the refill ring. zcrx needs CAP_NET_ADMIN.
  8/24 io_uring/zcrx: check the DMA address alignment of large rx
       buffers
       A misaligned area is accepted for large rx buffers. Registering a
       zcrx area needs CAP_NET_ADMIN.
  9/24 io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
       polling
       32-bit only: the busy poll wait spins past its deadline. It ends
       on any signal or completion, so the task stays killable.
  10/24 io_uring/cancel: skip SQPOLL in group-exit scan
        A group exit waits for the lock of a busy SQPOLL ring. It is
        delayed, not stuck.
  11/24 io_uring: avoid 32-bit overflow of min_wait_usec in
        io_get_ext_arg()
        On 32-bit, a min wait of 4.3 seconds or more wraps and the wait
        returns early.
  12/24 io_uring/waitid: don't copy siginfo on cancellation
        Needs a ring shared by two processes. 24 zero bytes land in the
        canceller's own memory, no kernel memory is involved.
  13/24 io_uring/memmap: give ring mappings the kernel's cache colour
        The rings don't work on CPUs with aliasing data caches. A
        functional bug in the caller's own ring mapping.
  14/24 io_uring: restore fixed files when pipe setup fails
        The caller's own fixed file slots are left empty after a failed
        IORING_OP_PIPE. The references stay balanced.
  15/24 io_uring/waitid: hash requests that wait for a specific pid
        Performance: every child exit ran the callback of every pending
        request. Requests that aren't by pid still work that way.
  16/24 io_uring: flush deferred completions in io_req_post_cqe32()
        CQEs of one ring can be posted out of order.
  17/24 io_uring/net: cap a non-bundle multishot recv per invocation
        Fairness between the application's own sockets. Nothing stalls.
  18/24 io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
        With IOSQE_ASYNC, a failing read or write is still retried. Each
        retry waits for a new completion, nothing spins.
  19/24 io_uring/rw: don't reissue requests that were issued blocking
        A read or write is retried while the lower layer keeps failing
        it. Each retry waits for a new completion, nothing spins.
  20/24 io_uring/wait: clamp min_events as unsigned
        The wait returns early for a min_complete above INT_MAX.
  21/24 io_uring/net: recheck buffer exhaustion before continuing
        bundled sends
        A bundle send stops early, without IORING_CQE_F_MORE. Only the
        application sees it.
  22/24 io_uring/cancel: don't miss the last completion
        An exiting thread can sleep forever after a race on a shared
        IOPOLL ring. No CPU is burned, nobody else is affected.
  23/24 io_uring/cancel: let io-wq finish bounded work on process exit
        Queued writes are cancelled instead of finished when the process
        exits. The caller's own I/O.
  24/24 io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
        Records are merged or cut short in the caller's own receive, or
        the request waits for one more record.

Colton Pawielski (1):
  io_uring/memmap: give ring mappings the kernel's cache colour

Forest Huang (1):
  io_uring/net: recheck buffer exhaustion before continuing bundled
    sends

Hang Zhengyang (8):
  io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
  io_uring/net: restore msg_controllen on compat sendmsg retry
  io_uring/fdinfo: don't skip the SQE after a 128-byte one
  io_uring/futex: don't fail a cancelled futexv wait that got woken
  io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
  io_uring/net: cap a non-bundle multishot recv at the remaining limit
  io_uring/zcrx: check the DMA address alignment of large rx buffers
  io_uring/net: cap a non-bundle multishot recv per invocation

Jens Axboe (3):
  io_uring/waitid: hash requests that wait for a specific pid
  io_uring: flush deferred completions in io_req_post_cqe32()
  io_uring/cancel: let io-wq finish bounded work on process exit

Jingyi Sun (2):
  io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
    polling
  io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()

Josef Bacik (1):
  io_uring/cancel: don't miss the last completion

Juanlu Herrero (1):
  io_uring/zcrx: reclaim returned fallback buffers before ENOMEM

Samridh (1):
  io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET

Shawn Shao (1):
  io_uring: restore fixed files when pipe setup fails

Tomás Senart (1):
  io_uring/waitid: don't copy siginfo on cancellation

Yichong Chen (1):
  io_uring/wait: clamp min_events as unsigned

Yun Wang (2):
  io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
  io_uring/rw: don't reissue requests that were issued blocking

Zhao Gongyi (1):
  io_uring/cancel: skip SQPOLL in group-exit scan

 include/linux/io_uring_types.h |   1 +
 io_uring/cancel.c              |  14 +-
 io_uring/fdinfo.c              |   1 -
 io_uring/futex.c               |   8 +-
 io_uring/io-wq.c               |  74 +---------
 io_uring/io-wq.h               |   1 +
 io_uring/io_uring.c            |  10 +-
 io_uring/kbuf.c                |   2 +
 io_uring/memmap.c              |   3 +-
 io_uring/napi.c                |  11 +-
 io_uring/net.c                 |  41 +++++-
 io_uring/openclose.c           |  37 ++++-
 io_uring/rw.c                  |   5 +-
 io_uring/wait.c                |   4 +-
 io_uring/wait.h                |   2 +-
 io_uring/waitid.c              | 247 ++++++++++++++++++++++++++++-----
 io_uring/zcrx.c                |  41 ++++--
 17 files changed, 352 insertions(+), 150 deletions(-)

-- 
2.55.0

