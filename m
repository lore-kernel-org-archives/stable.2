Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833854;
	b=HYwPknu1UX6I2fAuTmlCtwFvD/XYzkTz1aRiE1RwKCRC+1l3CGnYQdJ/BBAtXyk3JqMv
	 3Asg1hY+Nqln6asD1n8bp9TmwBOjUdNdVltQhrpWLBHe6Nvc0owR0MqQCssEwQ2kkUHm0
	 Ulz385ECHU8ydzek9N4wnAEGqotX0hpI9QL9Ft19/MkYV5n5w8s4sPVY/l+46VKGXypMO
	 P7vY1MBeyfX2MdNTPhxL95OHqotObPYTq2iL3uBdLkNPC4gXUWWZV5lFCYvgesyE3bVBF
	 zpJC7fcs2YVucc3x8y+w15FiVvPevVRtOCWell5w63eZn6/c8QD47jOzM/W+dP8GH0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W3fFZRtStiOAUxuu1gBs7ke1p6GknNOdB7W98/2RVXk=;
	b=xSCgXOrzKCPjzSYcSAFnXPhW8l2X4x1g3POh6IGLra4yaYsGXQEgH/vdnKwknzkgszrq
	 nHkunWyXTFieFcwxCzqQFoDTSGGDvK3sjUYKGzxLz+TvZvkBKXHnB1nxGB2ZpvxHIkbcC
	 hBpN9Zy7rKOR+SFaU0MPp4yRvo68U403oxrUd2Qz21mh/Pn/Wkl/bI02eTDunE5yrT4u2
	 qHWd10S/5XBI9DvyK8Lt0wEkroaDPINs1M6wkr0meB1c/UUt2gG5Ml6ynEQX2mpdcd0wb
	 Xvdctfhi/VBUGIga10YKJDPpMxS6a4DPoHViLSBJn648Dh99CVCP/B3PmHww7zisLbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=loRxRS0N;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EBB606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EBB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=loRxRS0N
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8685a472b9bso3108461a34.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833852; x=1799438652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3fFZRtStiOAUxuu1gBs7ke1p6GknNOdB7W98/2RVXk=;
        b=loRxRS0NvlbROA5ZU7sjyXVmOuVFXMKJ1a/aDgoXpk1d+jyhIBl+V2FpV+DyfMMIcH
         pImNwHcAKJSWUhMXMVUciS0uYcbAhFqDnXEDEuX1uA3DeMYRRZ6mQDQLXbo/EKxCT2PV
         2g5QoSFGzhvq8mfuitK7eBqvydtX6csxszHn+dC5Qb/UU68LCsiv+RdnIxlqpwzBIuUB
         6+oZ+oZSJ2Z8U8B+EmPnvMNIgEwvVq41AfxYSF9YDel8LaNp1Jcz9F4+ICxcPV8o8yRF
         LKru0fR9IyjgA1pb2IBmFX3Bplm5cwPjcKwcTooi3Yt0ivrZAuB6BWOY1zwSIWUGymlG
         EvXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833852; x=1799438652;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3fFZRtStiOAUxuu1gBs7ke1p6GknNOdB7W98/2RVXk=;
        b=KWZ/SghYkilYiM/koYxhrmWGzBx6nt4MOS3AlTruWNmtehe8z036TwvCYO/8mavQxz
         wjVrdHFk5C7tPdlJE/U/5B/oDuiPauusXKFKknIAAb4uvTjMjb5HDT3tvPf/ln6VnJy6
         hPSD/WbDvAZJpsL391dxx19bXMf+K0HZl2rtRQlRYf/zio+AXOGVq8Mja7IQkuPVylv+
         /Ht+R+uZ3V0WhfHP5aRyESmo8tyKOTklp4kMaJXk24ngui975IRIRO/EIy9OF8wUmOMP
         oYSIVABxakri8Ncjjz2aJ77YArrQVVlTCD6k29vS5hoB5gsfZ/IVSDjCNnR4n7muq8lH
         Dipg==
X-Gm-Message-State: AB4q+uEJJm3VWnKA6GQ6+boPd2TintRWAY7jy49CkenVeycsY1JnZRtp
	2A+GXp+sYPgshQ/uJ2UHfO3xHK++bUSYDiQSU7HupJd2vxz3175FcrSmHYYYomrHahC0lkccp/f
	FNwqugbY=
X-Gm-Gg: AZFdTZduRlReHfTJMnWFglfofUa0gVpSIM4EwFBwZDYGIhcUPG7jNKalnJu/kIyg93/
	qnChtGynRyB27j+Q544VoCx0ANxxuSxDpKIRA21X0iAJ6mfLshBg5ieRN38LvGV4WUbATyYGvIJ
	Yola6kHiuuhf5pOP+FLe5NxS044nECPvylfrFv3sGFGq2B0wlBn0ngAVHy6sr4v3EYiEy5gvaXo
	xbwUosXTfz2Ybvp3bw7qV4kdiPNXX7ZnkpmGV0Tp4N5oMXQs7mfXRgx6okScFTm05bKiVL9PKhg
	0sAccByG5wcLrKBeIfcK/n3DM6I0XBo2NKaLQ+mxxRvITFPlUj8wjUsnGpHdl2W26zOkZfshT82
	kvHpuSaTn5j19UYkw5/9bBFo5GUYvFvTPfUJydoZP3u4WwCNQVzb4titmXOHu5jI0y+Xq1QwwsY
	+Qp5+U8LC7rO+RZ0hgkfeuBfKf/atM8Aj/M7on3OsQOXeHVRBE2SuVrM7BhZgeSzULmEycS2JBH
	jlkiNhk3eO91VB83dkaO5iItdRC/oRZW6Am5t0GusKkcJynf0Y7c2RwzsHVK+e6tOdj7vgLxrvb
	rE1f3VBVACs/6GsGshuEfQkK+/gFcxio4rqUHns8u7iZk7e373U8qu0CRYgfgTANRDi+1poMDsU
	X+fqkae04CUh83XIuICdaMgHYXw25edQdPIqf1eQ9Bmaqr/XDiXq050d00VtvNyhvjGGnjcujnB
	3L9Sc=
X-Received: by 2002:a05:6830:2642:b0:866:61fa:ec06 with SMTP id 46e09a7af769-86683fe2312mr30589011a34.7.1798833852580;
        Fri, 01 Jan 2027 12:04:12 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 00/18] io_uring fixes for 7.3-stable
Date: Fri,  1 Jan 2027 20:03:52 +0000
Message-ID: <20270101200410.2880912-1-axboe@kernel.dk>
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

Here are 18 io_uring patches for 7.3-stable. They all went to Linus with
io_uring-7.5-20261230, merge commit a30bcfcd6b82 ("Merge tag
'io_uring-7.5-20261230' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v7.3.11 plus queue-7.3 at stable-queue
commit f7c7d333fc. It doesn't apply to v7.3.11 alone: patch 17 depends
on "io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET",
which is in queue-7.3.

Patches 2 and 11 needed changes for 7.3; the [axboe: ...] note at the
end of each says what was changed. The other patches are the upstream
commits as they are.

Patches 10 and 11 are speedups for rings with many timeouts armed, with
Fixes tags. Patch 11 needs patch 10.

Testing: the liburing test suite (liburing-2.16-5-g9739fd2e) was run in
KVM guests with PROVE_LOCKING on two kernels: v7.3.11, and v7.3.11 plus
this series and the 19 patches of mine that queue-7.3 has already. The
patched kernel fails only tests that v7.3.11 fails too (cbpf_filter,
napi-test, read-mshot, read-mshot-fuse, ringbuf-read, send-zerocopy,
timestamp, vec-regbuf and zcrx), all from the test environment. v7.3.11
also fails accept-cancel-wake, buf-ring, futex, link-timeout,
recv-msgall-seqpacket, recv-mshot-fair and recv-mshot-limit; the patched
kernel passes them. A test of timeout find, cancel, update and flush
order with sequence, pure and multishot timeouts armed together gives
the same output on both. No WARNING, BUG or lockdep report in dmesg on
either kernel. io_uring/ builds without warnings on v7.3.11 plus
queue-7.3 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/18 io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
       The use-after-free isn't reachable on 7.3: the ring is freed with
       kfree_rcu(), and mutex_unlock() finishes with preemption off.
       Attaching the struct_ops needs CAP_BPF as well.
  2/18 io_uring/net: send a blocking connect() that got -EAGAIN straight
       to io-wq
       A blocking connect that gets -EAGAIN is retried from task_work up
       to 127 times, and a cancel can miss it meanwhile. The retries are
       counted, and it is the caller's own request.
  3/18 io_uring/net: pass on the wakeup when a polled accept fails
       A connection stays in the backlog until the next one arrives,
       because the accept that failed took the only wakeup. A missed
       wakeup on the caller's own listener.
  4/18 io_uring: retry running local task_work when a push gets in the
       way
       Completions of the caller's own DEFER_TASKRUN ring are delayed
       until something else wakes the task. A stall, nothing is shared.
  5/18 io_uring: announce the local task_work that a run leaves behind
       There is no eventfd signal for task_work that a capped run left
       behind, so an application that waits on the eventfd stalls. Its
       own ring only.
  6/18 io_uring/loop: check task_work_pending() before sleeping in
       io_loop_wait()
       A BPF loop wait sleeps with task_work pending until a signal
       arrives. The sleep is interruptible, and attaching the ops needs
       CAP_BPF.
  7/18 io_uring/poll: don't claim a wakeup without getting ownership
       A missed wakeup: io_poll_wake() returned 1 without owning the
       request, so no other exclusive waiter was woken.
  8/18 io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
       Needs an fd for the target ring. The flag makes liburing in the
       target skip one of its CQEs. The kernel's side of the CQ ring is
       right.
  9/18 io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED
       ring
       A CQE_MIXED ring with 2 CQ entries stops posting completions.
       Only that ring is affected, and waiters return to userspace
       rather than spin.
  10/18 io_uring/timeout: avoid double list scan in io_timeout_update()
        Performance: a timeout update walked the ring's own timeout list
        twice under timeout_lock.
  11/18 io_uring/timeout: split non-sequence timeouts into separate list
        Performance: inserting a sequence timeout walked past every pure
        timeout of the same ring, about 80 usec for 4096 of them.
  12/18 io_uring/net: require IOSQE_BUFFER_SELECT for
        IORING_RECVSEND_BUNDLE
        A bundle without provided buffers runs as a plain send or
        receive on the caller's buffer. The length is still checked,
        nothing is overrun.
  13/18 io_uring/poll: don't reissue a request that is still queued
        A request ends with -EAGAIN after 127 wakeups that had no event
        for it. The retries are counted, and it is the caller's own
        request.
  14/18 io_uring/net: keep waiting when a connect retry gets -EALREADY
        A connect completes with -EALREADY while the connection is still
        being set up. Only the caller sees the wrong result.
  15/18 io_uring: start a linked timeout before the first attempt in
        io-wq
        The linked timeout isn't armed, so the caller's own request
        waits without one. It can still be cancelled and ends with the
        ring.
  16/18 io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
        32-bit only: an idle SQPOLL thread spins for the first five
        minutes after boot. The loop calls cond_resched(), and the
        thread exits with the ring.
  17/18 io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
        The retry copies the peeked data again, within the length of the
        caller's own buffer. The application gets wrong data.
  18/18 io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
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

Jens Axboe (4):
  io_uring/net: send a blocking connect() that got -EAGAIN straight to
    io-wq
  io_uring/net: pass on the wakeup when a polled accept fails
  io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
  io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE

Kavish Sathia (1):
  io_uring/poll: don't claim a wakeup without getting ownership

Matyas Hurtik (2):
  io_uring: retry running local task_work when a push gets in the way
  io_uring: announce the local task_work that a run leaves behind

Pavee Zheng (1):
  io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown

Sidong Yang (1):
  io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring

Yun Wang (1):
  io_uring/loop: check task_work_pending() before sleeping in
    io_loop_wait()

 include/linux/io_uring_types.h |  8 +++-
 io_uring/bpf-ops.c             | 36 ++++++++++-------
 io_uring/io_uring.c            | 22 ++++++++++-
 io_uring/loop.c                |  5 ++-
 io_uring/msg_ring.c            | 14 +++++--
 io_uring/net.c                 | 63 +++++++++++++++++++++++++++--
 io_uring/net.h                 |  1 +
 io_uring/opdef.c               |  3 ++
 io_uring/poll.c                | 26 ++++++++++--
 io_uring/sqpoll.c              |  2 +-
 io_uring/timeout.c             | 72 +++++++++++++++++++++-------------
 io_uring/tw.c                  | 24 +++++++-----
 12 files changed, 207 insertions(+), 69 deletions(-)

-- 
2.55.0

