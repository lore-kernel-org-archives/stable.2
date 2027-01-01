Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833890;
	b=zWz0fKS2vvkYQq1d4xmqUDVst85wHgWwUw/TmSomjvncnFOwGDx3D7vcmrMtRMxL0fmY
	 1vSJF4OXzg+YvBg5WjvvnvfaQAbkDqUe+xf7D00hrxtvhEocDcAnukWtQlS+p1zry/wr1
	 /eUUn5aSq0GVobKnC3BHimuN+jhAsPdLbJRRKZQ/pFwAhcVkcaiJb1rbd5MMMCrV2gjgm
	 jTV+tvuyrPoDfMg4YY+vWuASGNg7q6AOYUcXMSHdgC+B1nnGSpFaAbjWv7RKY7mfgCBdU
	 qKdClswYCpSL14gDPO32isgWJ1Z1F6imjo5plryyKyhJRvII0rhSiRj6/595Sz77YgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=s+E2JpYJbk+wUYI3Y99rTI9POvNHSiSw3enR8JPQduE=;
	b=TlvvGQHWobB2XbL9ElM/VorNh8Be/5SWzfeC3xa428Bm929SYX0a+e5W0ObtPLNIctig
	 GQ+BwmcUjvJPxTudUP30TtelGi9AI28RkDsEJb+0HivQEGQ3w7n63LL/DbB78jyySGqzd
	 NzEG50BXpSBDnrgVyBSusnkdJBy0bt5wWN7jKCw6wUPr/+jcvtRuJmC1GOnNklIsMoYSp
	 GLn+8NHKQj7PVvYC0bcaoTMBTyp2Qc0FqhDGzXda5v/OTPRDmukoRn/uv7nE8JbDoHL8a
	 u8wN6hTssPf+bQqlY5/LGkNZUXNyupeBZvjf6/AqjM+5+KSP68D1C/53XqestZCXSKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rHDXImt7;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF221606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF221606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rHDXImt7
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-4c5d8c7f326so3443324b6e.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833888; x=1799438688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+E2JpYJbk+wUYI3Y99rTI9POvNHSiSw3enR8JPQduE=;
        b=rHDXImt7MB/h9Pe9gY7UEfltlFG0YWUbDFTyS7VhhDhxauifj6+Y9Vv4/LpWua3Xv6
         MxGAo0Z9ttPr9oXuisdf1adMUM9E0WehvO01jhBZbgv/3ed4ho7H7PB1WZgfyTmSXuCm
         ticOA58pl2Zd7ZHKmwM5PUtM426gg3FScbRCLx7CsMkkj5qgqRrtSU6k2/LD49O4JmHR
         /CiBIedn5WsQSJridC5+ffHii7HDXKSZstiT1o6rYBD0dGFqN1CLuDFiK6nO0kN8vK+k
         BRGG0amaqR0CyXQiKzyC9boNU4+VhOS5AwqDR8nyw9ZBjc/I6c5H7VgKc7eeA2JJrOi/
         UuIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833888; x=1799438688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+E2JpYJbk+wUYI3Y99rTI9POvNHSiSw3enR8JPQduE=;
        b=JGQYtynNsO68DyWQsORkvg3cYgl/hhGzg/G7XcKlZIFAmNqKzMqc7ZTymGn5WbysX+
         jjWvHlZeVf8ThlNugd7hV5384Rb8A5Nl5KUdbDwrBHyQatTlaSYoqLcj0diVqq4E5Tc9
         nHOWQj5bn4IhYEHoGBh9QK/5VWlmwg7uPhp76tZd7zXNSRdeeNCa6OoSK24dcYgrmSD/
         064geatqjw6BKFCoEps135u/yqG0ZnZK+Ij1CBV5uFPscFmuwF0AL+uSEiY6Al6IOP6C
         qodK15aBvUp/Ubi4YO7tAOdUrl+TtyFGaPI0+bCSBfDZYegOvZLuEU1gyPHKXTsMbzRI
         W3kA==
X-Gm-Message-State: AB4q+uGvGWYPitjQmWOMH4f0np2I+MmR3a6lf7h0SyHAqskBKLqA9sox
	mxWyYmV+CifHHACHppnslE2IJbltMSAdaHfQtCvFR3jIvw+WYYjLHNJnw24w0jfK7ql1mFrw3oh
	1PPGWvOo=
X-Gm-Gg: AZFdTZcxZ/obiS15VAKELqzJm6HC9prqvRpEHjjiD3cQ1rvpF5RrLuGClcWhOxu8ZO1
	lxphanWj/LpKB+et+2211JzRnNHZLd6B/Tm5m6T9zT7YWyDOBuZZaZCVQxZ9aCotcWKeZW/pul1
	8QZj8vBSBj3r8zWUD9GFCHPbIICUABbvlt+hLVHhSWKQauK0kbJ21e3GkwiMaKKeOkR469bopT/
	JaK26K+welKlckLNGACvIyrqu+j2nyFir404yCeGBtcf3W5XCpaWXlHHJqz+ShwgUCn4Rc+6EgJ
	mVSqxUqi3QVCSRYMTm+WoDUZbXRTa9hrICF4eZId7WofmZ9oCZEpFm5TAujHrj9NJYFNY0sHthC
	zo9J+GXoaarqDeV6H+HPApKu9iGQ8yL99na7OLrGLH4TV5ohmIYVdJ1HpBMycMvt4X1q82OKuiw
	sqOeuqT3/CkzeCKNJ+BV1g4mM0OkvcrrGOIkseR32HYkHs6a7Z+U1C/Wv095y2sDI+XMikTA/HF
	fNlIXofE3VO8EFW6flxbjhhwjb6C14UQf0BYl1vROSDTQdjIe+kuRKYeKINd9IWKw+0E2je4psO
	WEpElLkBMX/rMt6KZgr7dbhW3IT524Rxkz0/oruhcErFTLl/S2iRm6yui3QhjWnzcif1j8tkoUr
	/4rGkuQnZkuAmlklkGIupXJ/ZZdgFysKjeqflIE1rO/O3wUw3oC4SW1GF/g==
X-Received: by 2002:a05:6808:1a05:b0:59a:c6ee:9b78 with SMTP id 5614622812f47-59ac6eeb3b8mr2504614b6e.28.1798833888595;
        Fri, 01 Jan 2027 12:04:48 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:47 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 00/21] io_uring fixes for 7.4-stable
Date: Fri,  1 Jan 2027 20:04:25 +0000
Message-ID: <20270101200446.2885154-1-axboe@kernel.dk>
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

Here are 21 io_uring patches for 7.4-stable. They all went to Linus with
io_uring-7.5-20261230, merge commit a30bcfcd6b82 ("Merge tag
'io_uring-7.5-20261230' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v7.4 plus queue-7.4 at stable-queue commit
f7c7d333fc. It doesn't apply to v7.4 alone: patch 20 depends on
"io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET",
which is in queue-7.4.

Patches 2 and 8 needed changes for 7.4; the [axboe: ...] note at the end
of each says what was changed. The other patches are the upstream
commits as they are.

Patches 12 and 13 are speedups for rings with many timeouts armed, with
Fixes tags. Patch 13 needs patch 12. Please take patches 3 and 17
together: patch 17 fixes a crash that patch 3 introduces on 7.4.

Testing: the liburing test suite (liburing-2.16-5-g9739fd2e) was run in
KVM guests with PROVE_LOCKING on two kernels: v7.4, and v7.4 plus this
series and the 24 patches of mine that queue-7.4 has already. The
patched kernel fails only tests that v7.4 fails too (cbpf_filter,
napi-test, read-mshot, read-mshot-fuse, ringbuf-read, send-zerocopy,
timestamp, vec-regbuf and zcrx), all from the test environment. v7.4
also fails accept-cancel-wake, buf-ring, futex, link-timeout,
recv-msgall-seqpacket, recv-mshot-fair and recv-mshot-limit; the patched
kernel passes them. No WARNING, BUG or lockdep report in dmesg on either
kernel. io_uring/ builds without warnings on v7.4 plus queue-7.4 plus
this series.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  1/21 io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
       Needs CAP_BPF to attach the struct_ops. Ring teardown can then
       free the ring while bpf_io_unreg() is still inside mutex_unlock()
       on its uring_lock, a use-after-free.

Should not get a CVE:
  2/21 io_uring/net: send a blocking connect() that got -EAGAIN straight
       to io-wq
       A blocking connect that gets -EAGAIN is retried from task_work up
       to 127 times, and a cancel can miss it meanwhile. The retries are
       counted, and it is the caller's own request.
  3/21 io_uring/net: pass on the wakeup when a polled accept fails
       A connection stays in the backlog until the next one arrives,
       because the accept that failed took the only wakeup. A missed
       wakeup on the caller's own listener.
  4/21 io_uring: retry running local task_work when a push gets in the
       way
       Completions of the caller's own DEFER_TASKRUN ring are delayed
       until something else wakes the task. A stall, nothing is shared.
  5/21 io_uring: announce the local task_work that a run leaves behind
       There is no eventfd signal for task_work that a capped run left
       behind, so an application that waits on the eventfd stalls. Its
       own ring only.
  6/21 io_uring/loop: check task_work_pending() before sleeping in
       io_loop_wait()
       A BPF loop wait sleeps with task_work pending until a signal
       arrives. The sleep is interruptible, and attaching the ops needs
       CAP_BPF.
  7/21 io_uring/poll: don't claim a wakeup without getting ownership
       A missed wakeup: io_poll_wake() returned 1 without owning the
       request, so no other exclusive waiter was woken.
  8/21 io_uring: defer request file release for task completions
       A FUSE server that shares a ring with a client of its own mount
       deadlocks on its own uring_lock in ->release(). It blocks only
       itself, like a server that stops answering.
  9/21 io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
       Needs an fd for the target ring. The flag makes liburing in the
       target skip one of its CQEs. The kernel's side of the CQ ring is
       right.
  10/21 io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED
        ring
        A CQE_MIXED ring with 2 CQ entries stops posting completions.
        Only that ring is affected, and waiters return to userspace
        rather than spin.
  11/21 io_uring/timeout: post the CQE before starting the next link
        The CQEs of a link with a linked timeout are posted out of
        order. Only the application sees it.
  12/21 io_uring/timeout: avoid double list scan in io_timeout_update()
        Performance: a timeout update walked the ring's own timeout list
        twice under timeout_lock.
  13/21 io_uring/timeout: split non-sequence timeouts into separate list
        Performance: inserting a sequence timeout walked past every pure
        timeout of the same ring, about 80 usec for 4096 of them.
  14/21 io_uring/net: require IOSQE_BUFFER_SELECT for
        IORING_RECVSEND_BUNDLE
        A bundle without provided buffers runs as a plain send or
        receive on the caller's buffer. The length is still checked,
        nothing is overrun.
  15/21 io_uring/poll: don't reissue a request that is still queued
        A request ends with -EAGAIN after 127 wakeups that had no event
        for it. The retries are counted, and it is the caller's own
        request.
  16/21 io_uring/net: keep waiting when a connect retry gets -EALREADY
        A connect completes with -EALREADY while the connection is still
        being set up. Only the caller sees the wrong result.
  17/21 io_uring: keep the file of a polled request until ->fail() has
        run
        Fixes a NULL pointer dereference that 3/21 introduces on 7.4. No
        release has it.
  18/21 io_uring: start a linked timeout before the first attempt in
        io-wq
        The linked timeout isn't armed, so the caller's own request
        waits without one. It can still be cancelled and ends with the
        ring.
  19/21 io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
        32-bit only: an idle SQPOLL thread spins for the first five
        minutes after boot. The loop calls cond_resched(), and the
        thread exits with the ring.
  20/21 io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
        The retry copies the peeked data again, within the length of the
        caller's own buffer. The application gets wrong data.
  21/21 io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
        The retry discards more data of the caller's own socket than was
        asked for, or the request waits until it is cancelled.

Ardit Dulemata (1):
  io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit

Cao Kai (2):
  io_uring/timeout: avoid double list scan in io_timeout_update()
  io_uring/timeout: split non-sequence timeouts into separate list

David Zhuang (2):
  io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
  io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC

Dominik Frisch (3):
  io_uring/poll: don't reissue a request that is still queued
  io_uring/net: keep waiting when a connect retry gets -EALREADY
  io_uring: start a linked timeout before the first attempt in io-wq

Jens Axboe (5):
  io_uring/net: send a blocking connect() that got -EAGAIN straight to
    io-wq
  io_uring/net: pass on the wakeup when a polled accept fails
  io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
  io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE
  io_uring: keep the file of a polled request until ->fail() has run

Kavish Sathia (1):
  io_uring/poll: don't claim a wakeup without getting ownership

Matyas Hurtik (2):
  io_uring: retry running local task_work when a push gets in the way
  io_uring: announce the local task_work that a run leaves behind

Pavee Zheng (1):
  io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown

Ruofan Zhu (1):
  io_uring: defer request file release for task completions

Sidong Yang (2):
  io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
  io_uring/timeout: post the CQE before starting the next link

Yun Wang (1):
  io_uring/loop: check task_work_pending() before sleeping in
    io_loop_wait()

 include/linux/io_uring_types.h |   8 ++-
 io_uring/bpf-ops.c             |  36 +++++++-----
 io_uring/io_uring.c            |  53 +++++++++++++----
 io_uring/loop.c                |   5 +-
 io_uring/msg_ring.c            |  14 ++++-
 io_uring/net.c                 |  63 +++++++++++++++++++--
 io_uring/net.h                 |   1 +
 io_uring/opdef.c               |   3 +
 io_uring/poll.c                |  26 +++++++--
 io_uring/sqpoll.c              |   2 +-
 io_uring/timeout.c             | 100 ++++++++++++++++++++++-----------
 io_uring/tw.c                  |  24 ++++----
 12 files changed, 251 insertions(+), 84 deletions(-)

-- 
2.55.0

