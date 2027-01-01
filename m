Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833825;
	b=kvlYFpPGhTXn4MpIY+ZS71MdWbHYbMc8bJ4HUiFwPCtBfEXDC0o5czJEvw+FNIEM4FEq
	 egypHQ7HVoX4bpBLTjfZmuKAIDuNflfx7hCFETrFtxSwygpp4nl6CbCnx2IhK8vp3QNk9
	 mUxhURbdy9HReGxdCwOOhSfAlYuacllsoQeZolrfVkmU8ipoE/O9U+wzcXQvnpXT/Tq/B
	 ghOaX8bQiEUVQ4240ceHbvRlnEz0dXm+InwKZ9Z3oLsikWmAZaFaCc/PtX35Zuzk+/asr
	 4V4/Wf+jlv7tutSHNhdbSLjrn/iW33EwDkHaV0yOsAm1ASmbwNPy7+IRVzCHUX4okKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IyQpD0VStAklQYgTujZ0/QtFgbJeJE8yiHiYmMQrkJ8=;
	b=pNxQi8DU8TRBUrhHxz9uOoxD9wWcgi6QGalgzoNS/NNWmRWhDY0Fco+5jOHPKxjY79xU
	 uSKs00x7/MCVFz0bGsK1qF6/niyC+ltjNPA8Bi/bRLWYPGNlHrjzuvJgIY32qrX3Pn5pM
	 OXx677DuxAtA52JVq2wX+5coAyJbyUid+kJJGuT3TEg5NMlnJfPEnT0CwOdwKzzd5Pt3p
	 OyYlPMJLRQSVLu17jfIV6qAFBVoEYXwE5VLN+N5GQK3hh807HfgbZ3hMEc/5VwgBu7Yk2
	 w+j2xAMJUB+k0ZuKcoSoP+/zBtKQNlLKtSnqHqMtDnv+SfYf+M8BfkpyPBfcXj26Buw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PfShsz3f;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BFC606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PfShsz3f
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-866146dc791so6931645a34.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833823; x=1799438623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IyQpD0VStAklQYgTujZ0/QtFgbJeJE8yiHiYmMQrkJ8=;
        b=PfShsz3fU2Dx298OGJsI8zr6LBcl5Zkbc4PCzg36ES3/6qL/4w4IQMfPVK3ellLOqd
         v01OSGu9bGsNci0weM+Sy2zSruRPvU4fpmJo/R/0cP0zWcEwqGgB4XGQWZZ8GiF/KGEJ
         62z/Cb6a0KnCYKbV3Zj7Ar64A5TPDrW07YbsYFcfFmYkHq8Rqy6wrwRoE85fFpMD5vqA
         Iqqq7tKGS2Kb+p1EoVNaEA7wyuppNiORhvORtGkj7HMKOSZV2FVW9iX4xPJ08SZS/FNd
         Emi2woX91g6jMJcLc/uglOmQALPgQ62SYW104i2dX6Ju1s7NHoxYjfzYSR3+mgqD9Ch9
         9Rhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833823; x=1799438623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IyQpD0VStAklQYgTujZ0/QtFgbJeJE8yiHiYmMQrkJ8=;
        b=PSkYANk7HAfqtmuErBx6a6JsvnvnStXFrctbm4bealJ3dsdF4NHlHvzpMcXids583C
         07DP9Pm2C5vJHB33WaFjCLY2pQBpLrYe9JKmXNyEYFSjtJaBNvYiXYHcFH80/Wp22qqq
         C7TbXzIhedvyZbPzC44qi6V3rHTjHvIo2jgUATJNzmHRBW1v5IUHNbDRzOPjfDzJQsfQ
         tEt2WlNXyvbUEMS4N1fSpQ4wfJ9rapnRRU5q/l5704ytQUAKLzorTf/uR1Fq7+bdMyM+
         jeuS6UegONhv2rfzDlQeBIVTFQ5gY3HPpBwDCy/ZKSySrHYn9l3aMO/0c6Vci6bjjVpk
         oAPg==
X-Gm-Message-State: AB4q+uHjNtaWjS+FqfUiK1ECP4Th1FALnmdikFuwuCuO0Wu93ae2w6RZ
	yFVbbpISoW0ngygXjfheQKaA16J3SnJGyWBLn7gpkJuTkCqDarKc4CavyKBAjaxlG3a2n9U0NPo
	14FSVxpk=
X-Gm-Gg: AZFdTZcEP/D4bOqCRwwoZNnh8G1b+RgwFThaIQqk1XqAlSb0i6+CatYjhkpalrOi1ae
	nAzRvTt9hkyThOpANvXJsAILN/5le0V3Owt6/1/8rh2vuX1KjtLgZSGTW231dl7Zln3dElagZGG
	5s0ctQot+89sJpOSLQ4iPekTt6ITuqkGaxKV75xRbuUe6U5S7NJs5Q73C6839DWu6ZqnqnmceC1
	AzOKDOr0kMjYw1zz1sts0dO02/cJz6iGNwKE6bDRFjxpYJaO87fQiAK2gaeKeqFHx9uVNPPixir
	rXPsjiG/dw+FUI9hJiWNEYQlBZkgIsXd9Zo+G/cjQydPYBmiWxKikWMJvDwruQVuE2txDHtwZ2E
	WpYo7PoS91p77lNc0xLRTaggcd/NE8RrQ4PQ6rVtYpVmK6OSGHzg/5aShFn91TMlYomtkWX9C77
	WB0L1lKiWyKGh/PeaL7/3QXVNs0H3y51iWqPKkU0mBtrd2x2Wqibdy2vKO+eTavXj14C8UuXumc
	tQ9a9ZwyjUYWW8aMW0bK7sXHMZHCYAM5yjBOffcvElIcKc5FVEa3tjMwzq3MlC5GMvwJNc0RpkL
	2yOBKEMnyaBuQELa4zbTaz4UWmdvcEUpe9B/bmnb3BlNZLYpN5MFB4LSSxIC+oYzQv0JJLCtn4X
	16hUMdrlHMNz9daVK7HmYid5EnA4+qI2VfIHLn8ke4AfSbajjug4XX/5q4g==
X-Received: by 2002:a05:6820:a646:20b0:71a:cfce:5675 with SMTP id 006d021491bc7-7396e678a02mr15946154eaf.62.1798833823121;
        Fri, 01 Jan 2027 12:03:43 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 00/13] io_uring fixes for 6.18-stable
Date: Fri,  1 Jan 2027 20:03:27 +0000
Message-ID: <20270101200340.2877106-1-axboe@kernel.dk>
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

Here are 13 io_uring patches for 6.18-stable. All but patch 4 went to
Linus with io_uring-7.5-20261230, merge commit a30bcfcd6b82 ("Merge tag
'io_uring-7.5-20261230' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

Patch 4 is an older fix, which went to Linus with io_uring-7.2-20260710,
merge commit 596d603126e4 ("Merge tag 'io_uring-7.2-20260710' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"). It has no
stable tag, and 6.18.y doesn't have it yet. Patch 5 changes the function
it adds, please take patches 4 and 5 together.

The series applies on top of v6.18.71 plus queue-6.18 at stable-queue
commit f7c7d333fc. It doesn't apply to v6.18.71 alone: patch 12 depends
on "io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET",
which is in queue-6.18.

Patches 1, 4 and 8 needed changes for 6.18; the [axboe: ...] note at the
end of each says what was changed. The other patches are the upstream
commits as they are.

Testing: the liburing test suite (liburing-2.16-5-g9739fd2e) was run in
KVM guests with PROVE_LOCKING on two kernels: v6.18.71, and v6.18.71
plus this series and the 17 patches of mine that queue-6.18 has already.
The patched kernel fails only tests that v6.18.71 fails too (napi-test,
read-mshot, read-mshot-fuse, ringbuf-read, send-zerocopy, timestamp and
vec-regbuf), all from the test environment. v6.18.71 also fails
accept-cancel-wake, buf-ring, link-timeout, recv-msgall-seqpacket,
recv-mshot-fair and recv-mshot-limit; the patched kernel passes them. No
WARNING, BUG or lockdep report in dmesg on either kernel. io_uring/
builds without warnings on v6.18.71 plus queue-6.18 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/13 io_uring/net: send a blocking connect() that got -EAGAIN straight
       to io-wq
       A blocking connect that gets -EAGAIN is retried from task_work up
       to 127 times, and a cancel can miss it meanwhile. The retries are
       counted, and it is the caller's own request.
  2/13 io_uring/net: pass on the wakeup when a polled accept fails
       A connection stays in the backlog until the next one arrives,
       because the accept that failed took the only wakeup. A missed
       wakeup on the caller's own listener.
  3/13 io_uring/poll: don't claim a wakeup without getting ownership
       A missed wakeup: io_poll_wake() returned 1 without owning the
       request, so no other exclusive waiter was woken.
  4/13 io_uring/msg_ring: reject CQE32 flag pass-through to normal rings
       Needs an fd for the target ring. The 16 extra bytes are zeroes
       and go to the next CQ entry, which io_cqe_cache_refill() made
       sure is free. The target only sees a flag it doesn't expect.
  5/13 io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
       Needs an fd for the target ring. The flag makes liburing in the
       target skip one of its CQEs. The kernel's side of the CQ ring is
       right.
  6/13 io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED
       ring
       A CQE_MIXED ring with 2 CQ entries stops posting completions.
       Only that ring is affected, and waiters return to userspace
       rather than spin.
  7/13 io_uring/net: require IOSQE_BUFFER_SELECT for
       IORING_RECVSEND_BUNDLE
       A bundle without provided buffers runs as a plain send or receive
       on the caller's buffer. The length is still checked, nothing is
       overrun.
  8/13 io_uring/poll: don't reissue a request that is still queued
       A request ends with -EAGAIN after 127 wakeups that had no event
       for it. The retries are counted, and it is the caller's own
       request.
  9/13 io_uring/net: keep waiting when a connect retry gets -EALREADY
       A connect completes with -EALREADY while the connection is still
       being set up. Only the caller sees the wrong result.
  10/13 io_uring: start a linked timeout before the first attempt in
        io-wq
        The linked timeout isn't armed, so the caller's own request
        waits without one. It can still be cancelled and ends with the
        ring.
  11/13 io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
        32-bit only: an idle SQPOLL thread spins for the first five
        minutes after boot. The loop calls cond_resched(), and the
        thread exits with the ring.
  12/13 io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
        The retry copies the peeked data again, within the length of the
        caller's own buffer. The application gets wrong data.
  13/13 io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
        The retry discards more data of the caller's own socket than was
        asked for, or the request waits until it is cancelled.

Ardit Dulemata (1):
  io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit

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

Melbin K Mathew (1):
  io_uring/msg_ring: reject CQE32 flag pass-through to normal rings

Sidong Yang (1):
  io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring

 include/linux/io_uring_types.h |  3 ++
 io_uring/io_uring.c            | 21 ++++++++++--
 io_uring/msg_ring.c            | 42 +++++++++++++++++++----
 io_uring/net.c                 | 63 +++++++++++++++++++++++++++++++---
 io_uring/net.h                 |  1 +
 io_uring/opdef.c               |  3 ++
 io_uring/poll.c                | 26 +++++++++++---
 io_uring/sqpoll.c              |  2 +-
 8 files changed, 143 insertions(+), 18 deletions(-)

-- 
2.55.0

