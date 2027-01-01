Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833802;
	b=D+qQp/NMiXK/1G9qLzMzN40uvxrNuZzD/09RQPY3mkev5RMaEeJBLdkS/pnYwhnKmX9C
	 5iM5dEdh8mDSbNTckrZdp77SGHhEDWh+tkVc7+r3E9uTA0syOxKZptWdPQx6/zSkdyNx1
	 gF7MfyGraMOZTKOCC7XLA0LOCCfIVzXnEF/hHl7qfcL/AWJKWVJazUlxrHuoD9ylEcAMi
	 lza77ISmp5lnyN84ZpACHyVAPECsYFeY40oTzC0RARn/dqBiBKzV60ZPuZVhtnWym4I2P
	 LH2s4zaFeQVD2kojsXIentDQze0OsPavSVkzbOD9jFGOKptZpIC/2DsvZJ6bMjZ2zaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qFy3VMpkDKXYZdteo3RbixVWKVibilqrcxUtXJabtB8=;
	b=24efjjdj3tgZ6EFKhEDXvqm5HIsrXsGvrqIlkO0RzBALomJwpfRoswV00BtB3XqDzJL/
	 A5e2s7pguykVZTpyBiW//TbDkMxcxFqRRSKmhNDEkVKrTfzKsUflteeH2GbdfwRJAOjI6
	 otwGN/GaeWfPVotyp5SOhse9uD9YxRg293/msL6tNKyFPdJPeoPic9BJPJsSb21Da/EHH
	 ouWF9hle6k7eH6cZeO0u3IituIJzo/p7u+zvCM1HiBFJAleEGcd2Se03H/cCC2W9JQTJL
	 l67KQN6TED+ZUVCTnRc3rrVR2EChFEUkRKZ4O6tkkasVAr7dWjuSiWKwwBDDe+MN/6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jFgumhvJ;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AEF606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67AEF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jFgumhvJ
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57ed36fe509so4699605b6e.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833801; x=1799438601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qFy3VMpkDKXYZdteo3RbixVWKVibilqrcxUtXJabtB8=;
        b=jFgumhvJCh8eMEAd76twHIPF5wA8nwmt5i8UQK8u06U4oVQEAsNDQnkoshF3XVGsAM
         tK/Fbu6SIpjdqtwD/WrYkCZtZuwav0ai81wymZ0fD5pG0ayN3OrCYriPCqJbNg7VQ88X
         EKW6LyBep1f+pmrY54goFFD5ZpeETA9wGRsNhX10Jt6qnPg0KUqmmcoo3XSYjQpjmUyJ
         RxHtHsvJNyixCf6TyMurVcn6z2jXdpVSZWxOcQwSXK2ADpg3w52NwzDQoNjo5/yNfkQf
         k6XHkeFJcZ4diEizbiXKPq7/GBEWfv2N/iB72MhMl1i0eIEX1dXN1EpRZ9alZUoaCqDU
         7svQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833801; x=1799438601;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qFy3VMpkDKXYZdteo3RbixVWKVibilqrcxUtXJabtB8=;
        b=IbROeQPhT3JIbv4YvtZlfYfDz16vLCNt3U2LEExQ27xFJEYL9BAdN1tyDmI3bLn3Nl
         aeQ/FBP5Dv0Oe8Rdrnv93sezev3LuUelakbjIuTHT44Y6PoQHqeozRiI6ses2Rh5GI/F
         dvuvDHO9ZDsACXy45MAeqsrzGywZ7320ZpcLadRgYSgsrGZJHOAwxosLnSgcwzE1PruI
         85aTrsSrN4hAu+uL8HK0nsMwGJvjHomBNbvuD+oSivTeDDaROTKZba2zKqqNDODHX2ZA
         bzUigw7u5G7oh8AFN4E7VfSBbygL1psf+kH6mMP+XJNZpPa/TEKWsfnZx+ZTSYa9uv9o
         y6FA==
X-Gm-Message-State: AB4q+uHDPnM4emLIJJeJIngfFr/f0Aq9ZFS8HRPtLovZXiIcdwKwVFZL
	ZV6EbPZgscL4mnJWm3u5rndw94lzvxf/ietd9LUp6QF0qeaFhhVnDRCSXnxvkQSYMsbUZtGGvtB
	NBatN+So=
X-Gm-Gg: AZFdTZfRkMzNcn44FkUBuycSOogjt49RJrDpv7ganPjEqRfZHHgW/xZ+rTb29cwfkDI
	R1oy1fLX4XXvjFNqHHm+suOH/eaVY4iaq3qA8sLSKzUAvQ4BjhO+mbuMb3INdRShiZqcgX/HkU9
	RBtVkGu6wkTwbKNl/6j1bevdEBhwYTnCcjDIpmY4QYisj8bJgp2Novg/+2whKg+NrtVSyWQHzEx
	WTnbwmLX6O444wKbbY7kkJ8MAwuLVbDTOQ9TH+4kq2C/CRFHbueLVmNxyw8npAFSc1UAlrjLjl3
	mSRX/8THYbIwbKrSF6WpwjJQ0za2osalpjrwPfO182c5/G3W4oc4sSWs9GYfLPPWSQoBrkFhCuD
	miZIOs46tK/3V+O6EQPQn0Oj3Pc8Cg99RjDiTProdcAvLBUQzaEY701dIGkVe0lG4sQ6cJwhvwx
	33sSXFftMoEJN9jwZvbUTZXye261O5ttptljEDL72koJhYzeWX3JAMELmeP1z+2wlBI8NAcMnNY
	nlVoNZENhrhxQrctJydT7LHKRcb5eSnQiMMIko4MtSKqN+U7v00FVfnSgnE0T9kXq4drxPZU8xw
	Um2m9m7/GNlgYF9lvcNsYJGXxpN1E4zDebdIoSgwKH1Dn46I9qISQysSV4l5BkrDNUX+gUYt/dP
	PBN68iUjVzA5wdcFfi+OELk3A6gifuFJjX8+O071FsJfMrpRyVfEZIZnz2Q==
X-Received: by 2002:a05:6808:6716:b0:53a:ff9f:4d84 with SMTP id 5614622812f47-5899b685016mr27559803b6e.2.1798833801361;
        Fri, 01 Jan 2027 12:03:21 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 00/10] io_uring fixes for 6.12-stable
Date: Fri,  1 Jan 2027 20:03:08 +0000
Message-ID: <20270101200318.2874063-1-axboe@kernel.dk>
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

Here are 10 io_uring patches for 6.12-stable. They all went to Linus
with io_uring-7.5-20261230, merge commit a30bcfcd6b82 ("Merge tag
'io_uring-7.5-20261230' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v6.12.124 plus queue-6.12 at stable-queue
commit f7c7d333fc. It doesn't apply to v6.12.124 alone: patch 9 depends
on "io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET",
which is in queue-6.12.

Patches 1, 5 and 7 needed changes for 6.12; the [axboe: ...] note at the
end of each says what was changed. The other patches are the upstream
commits as they are.

Testing: the liburing test suite (liburing-2.16-5-g9739fd2e) was run in
KVM guests with PROVE_LOCKING on two kernels: v6.12.124, and v6.12.124
plus this series and the 14 patches of mine that queue-6.12 has already.
The patched kernel fails only tests that v6.12.124 fails too
(io-wq-unused-exit, napi-test, read-mshot, read-mshot-fuse,
ringbuf-read, send-zerocopy and timestamp), all from the test
environment, and min-timeout-wait, which missed a 12 msec time bound
once with the host under load, and passes 100 of 100 reruns on both
kernels. v6.12.124 also fails accept-cancel-wake, buf-ring,
link-timeout, recv-msgall-seqpacket and waitid; the patched kernel
passes them. No WARNING, BUG or lockdep report in dmesg on either
kernel. io_uring/ builds without warnings on v6.12.124 plus queue-6.12
plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/10 io_uring/net: send a blocking connect() that got -EAGAIN straight
       to io-wq
       A blocking connect that gets -EAGAIN is retried from task_work up
       to 127 times, and a cancel can miss it meanwhile. The retries are
       counted, and it is the caller's own request.
  2/10 io_uring/net: pass on the wakeup when a polled accept fails
       A connection stays in the backlog until the next one arrives,
       because the accept that failed took the only wakeup. A missed
       wakeup on the caller's own listener.
  3/10 io_uring/poll: don't claim a wakeup without getting ownership
       A missed wakeup: io_poll_wake() returned 1 without owning the
       request, so no other exclusive waiter was woken.
  4/10 io_uring/net: require IOSQE_BUFFER_SELECT for
       IORING_RECVSEND_BUNDLE
       A bundle without provided buffers runs as a plain send or receive
       on the caller's buffer. The length is still checked, nothing is
       overrun.
  5/10 io_uring/poll: don't reissue a request that is still queued
       A request ends with -EAGAIN after 127 wakeups that had no event
       for it. The retries are counted, and it is the caller's own
       request.
  6/10 io_uring/net: keep waiting when a connect retry gets -EALREADY
       A connect completes with -EALREADY while the connection is still
       being set up. Only the caller sees the wrong result.
  7/10 io_uring: start a linked timeout before the first attempt in
       io-wq
       The linked timeout isn't armed, so the caller's own request waits
       without one. It can still be cancelled and ends with the ring.
  8/10 io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
       32-bit only: an idle SQPOLL thread spins for the first five
       minutes after boot. The loop calls cond_resched(), and the thread
       exits with the ring.
  9/10 io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
       The retry copies the peeked data again, within the length of the
       caller's own buffer. The application gets wrong data.
  10/10 io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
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

Jens Axboe (3):
  io_uring/net: send a blocking connect() that got -EAGAIN straight to
    io-wq
  io_uring/net: pass on the wakeup when a polled accept fails
  io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE

Kavish Sathia (1):
  io_uring/poll: don't claim a wakeup without getting ownership

 include/linux/io_uring_types.h |  3 ++
 io_uring/io_uring.c            | 12 +++++++
 io_uring/net.c                 | 63 +++++++++++++++++++++++++++++++---
 io_uring/net.h                 |  1 +
 io_uring/opdef.c               |  3 ++
 io_uring/poll.c                | 26 +++++++++++---
 io_uring/sqpoll.c              |  2 +-
 7 files changed, 101 insertions(+), 9 deletions(-)

-- 
2.55.0

