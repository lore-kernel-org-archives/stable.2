Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833760;
	b=ZOB648u0hVovJJYhN9PbdyVUDsVkS0yKR8o5xuYhgc6KIu1lIVbjzIdPl5fh93f2B45e
	 3eMVzfjFM3a98l7i++u5bSh2kW3A0xEZo9kFukPTewsPX03TUKz+uNFzSfjuk10z3PHYu
	 KMCsTdWKnqj7nrv7f1PH2QD9d4fYMOj2YnKi5CYpnHRGrvUMjwQrFadidnUIIPyNM10R/
	 lhYn6dg0Z5c6ffEgmf4JA3TSfXfBRTutZGbyx6pRXMvL+3JOYnQ46Yi+OyFuXRAq7v96l
	 w0WiaYp0Y82716NKEwkj2o4v/1DMGNrWj/Poig/AuOJwerlcyykHNKlI3UXE0EnJNzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SQveO/nUEE1VrLzBIKgB5vgQff7yeoanCPAuaa8ZUGM=;
	b=x9Gl1AdcZC4m1cWvwgnxnRE0I0JeW49wDe66UIY02SmiOYmYt9bzhEoEZNrMvQ1dnqrT
	 P8rxv3/FcvDeN+tJ2SZClP21lPtMKOocfPCsLz/tf4TDNzXFOsjxai8xey5iQHc5iAbHN
	 sWiwClVjUjl6WvZ85x6bexo7Rj88bBBPEUFF5+pSKvTu/cheFZwYgZz7y4y9YLKQFJ97O
	 E0EvEL2AR/EfocPVgU3Vx3/boKavmCPl0VYVnAFakTfDb3nqO82tBZZo0IKEKNI6ABU9e
	 RDTYJoDtV+SEzxBBRGHqgpnaD8xOdmJtBcwqiFLqUvsz5Fw9TV78WjwYfJmOBdaeRsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="eO/BAEIi";
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756A2606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756A2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eO/BAEIi
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-51ac98da823so7914002fac.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833758; x=1799438558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQveO/nUEE1VrLzBIKgB5vgQff7yeoanCPAuaa8ZUGM=;
        b=eO/BAEIiJUvAiph/+imk8H6OUKy4I2+jR/odSyAGEILGqoixh+n20JY4ZmrXDJzUug
         jLzGt/tiTw8JwiCOsx3P1YjGzy5V0NQtzLnzIQWU/iPh3WeOkO5eDBxwSUf4FIRL3iY6
         3m8fDEY2MxNTfOj05Px7/TAa+Eh70FkyVIjhhG3EtAApzfnmN6ufAAN+0h5dhvsx4fxM
         1Bd1EZ0aPsppP2GhwKg+nOtrBaDA8pPALV4S8bf9HEDrr12l6gCi2cwxVYGayTajTXyE
         ocg/vzeIGRz/yf7LH+wVee0Lc0pwISTk4TDA1bpgnO7fFAWeViBozXXCYZo6zoZfcmyp
         oQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833758; x=1799438558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQveO/nUEE1VrLzBIKgB5vgQff7yeoanCPAuaa8ZUGM=;
        b=l/bzExbUdbBQmXwVq6kI3sDvW/kqjCUibWDgFt+VEoDNCbfAl0QsgMzzHYIGJPqfWl
         Bh0C5GxOBXxVQx3mW77L6QfDtPOdTferiUEqh0+t0uKwIO3WuwAxhixCyFESlwuBj8k5
         p8QKX8+XAPp9efgJswUTGl8skA36QAN9pxTQFRonYWnbXNTpSzTq3Xv+BYdvlOzXuu0N
         w1ZB0j0/eSxDCGGuizRlQQRyYJFRl6DTQr4+UFA+f7VYxCG70d7DzlWlb5LCVElCCS6T
         i1KOyWrnpmpAlaXshC9HvytkENEba2hPhc+o0vXerpb+QSCX8dfk/CR8cr2VrCVJeTKu
         85cA==
X-Gm-Message-State: AB4q+uEqaC/rZKF+0trY8TxLhJ7yGelTUmX+Eq/cmgak5+huFwzSaqPT
	0L4WRJ6LcKFAjs/U0CwGg/LrkRJhi5NMGtvMoQ68ULw8AxDswVIlFpkDHWJCRf1PQpVtfwQSN4U
	SIqYnpJs=
X-Gm-Gg: AZFdTZc6uVLVJGcreXEKkzBuEioIe+gf37+POnNQB5Y7TdNTsGDYt0iqV/vol1gkmOE
	SYtY8a/BrbE3WgjXwW6BRl4I9H1gfwFWGv+bpNfG25l+IPQQEdu/0Hn8lRQzZQZ83GWzoM3QjMh
	j4KLN6DgaCGGIMgZqGW5VeTXx/FHZoHsu3jv+U3FlQ5WDLIfAbGQ6Erxz5eEz9bOc0Q4yOVr3+x
	aAM4L8W0+BAMzQSCO1m2XTbSSJAa1w8iHFreEntoTNM7OwZd5Cc/x+eiGU1Y2HNhVxOOD29d3Lz
	MQ8Ou0ciCGHAgOi5b/FvCk3EEQd5U53/mHAOoC8AOwwdU5q1o9PxtUBcp9STeLzwVYDfQ1dplAI
	LNnYrbQ2qVVvQ0SREInWBlH230fUl9EKCtGmXPV/2gJnoJltsWuyMY/OyQv6FvD/F53vYdNXwNN
	lbrHh99KrPHntcgj0r4LZOgETCefLe8huYPuwbhrXcmTMCI9tozrSOJd93PD+uFooB1YDH61ejV
	nIrIjBjyW/AAt5n6R4eXQwbtzxjW49NmqWM/wzd9dGgjmhy1n+ekA9rbehouI66+ZAP+tstRk44
	SHwuRtjetPGSM2uLgUIoMqJZxMmfEi8tKxflqREQ0ZOn5/ywgO5HrZnz8qvnVJYXCYXfjZwUtmM
	DqdO71Tp02cJBVwXGCtE9QuxDXrJmNF+w7MSiuJVgKt2h9WfHc1oonk7+JA==
X-Received: by 2002:a05:6870:b150:b0:49e:cbe:9968 with SMTP id 586e51a60fabf-519824a2c70mr20798494fac.28.1798833758319;
        Fri, 01 Jan 2027 12:02:38 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 0/9] io_uring fixes for 6.1-stable
Date: Fri,  1 Jan 2027 20:02:26 +0000
Message-ID: <20270101200235.2868480-1-axboe@kernel.dk>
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

Here are 9 io_uring patches for 6.1-stable. Patches 2-9 went to Linus
with io_uring-7.5-20261230, merge commit a30bcfcd6b82 ("Merge tag
'io_uring-7.5-20261230' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

Patch 1 is an older fix, which went to Linus for 6.10 with
for-6.10/io_uring-20240511, merge commit 9961a7859446 ("Merge tag
'for-6.10/io_uring-20240511' of git://git.kernel.dk/linux"). It has a
Fixes tag for a 5.18 commit but no stable tag. 6.6.y already has it,
6.1.y doesn't.

The series applies on top of v6.1.197 plus queue-6.1 at stable-queue
commit f7c7d333fc. It doesn't apply to v6.1.197 alone: patch 8 depends
on "io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET",
which is in queue-6.1.

Patches 1, 2, 4, 6 and 9 needed changes for 6.1; the [axboe: ...] note
at the end of each says what was changed. The other patches are the
upstream commits as they are.

Testing: the liburing test suite (liburing-2.16-5-g9739fd2e) was run in
KVM guests with PROVE_LOCKING on two kernels: v6.1.197, and v6.1.197
plus this series and the 3 patches of mine that queue-6.1 has already.
The patched kernel fails only tests that v6.1.197 fails too
(cancel-fd-userdata, io-wq-unused-exit, napi-test, poll,
poll-mshot-wake, send-zerocopy and timestamp), all from the test
environment. v6.1.197 also fails accept-cancel-wake, link-timeout and
recv-msgall-seqpacket; the patched kernel passes them. No WARNING, BUG
or lockdep report in dmesg on either kernel. io_uring/ builds without
warnings on v6.1.197 plus queue-6.1 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/9 io-wq: write next_work before dropping acct_lock
      A cancel that comes just as a worker picks up the request returns
      -ENOENT, and the request keeps running. Only the caller's own
      requests are affected, and there is no bad memory access.
  2/9 io_uring/net: pass on the wakeup when a polled accept fails
      A connection stays in the backlog until the next one arrives,
      because the accept that failed took the only wakeup. A missed
      wakeup on the caller's own listener.
  3/9 io_uring/poll: don't claim a wakeup without getting ownership
      A missed wakeup: io_poll_wake() returned 1 without owning the
      request, so no other exclusive waiter was woken.
  4/9 io_uring/poll: don't reissue a request that is still queued
      A request ends with -EAGAIN after 127 wakeups that had no event
      for it. The retries are counted, and it is the caller's own
      request.
  5/9 io_uring/net: keep waiting when a connect retry gets -EALREADY
      A connect completes with -EALREADY while the connection is still
      being set up. Only the caller sees the wrong result.
  6/9 io_uring: start a linked timeout before the first attempt in io-wq
      The linked timeout isn't armed, so the caller's own request waits
      without one. It can still be cancelled and ends with the ring.
  7/9 io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
      32-bit only: an idle SQPOLL thread spins for the first five
      minutes after boot. The loop calls cond_resched(), and the thread
      exits with the ring.
  8/9 io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
      The retry copies the peeked data again, within the length of the
      caller's own buffer. The application gets wrong data.
  9/9 io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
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

Gabriel Krisman Bertazi (1):
  io-wq: write next_work before dropping acct_lock

Jens Axboe (1):
  io_uring/net: pass on the wakeup when a polled accept fails

Kavish Sathia (1):
  io_uring/poll: don't claim a wakeup without getting ownership

 io_uring/io-wq.c    | 13 +++++++-----
 io_uring/io_uring.c | 11 ++++++++++
 io_uring/net.c      | 50 +++++++++++++++++++++++++++++++++++++++++++--
 io_uring/net.h      |  1 +
 io_uring/opdef.c    |  1 +
 io_uring/poll.c     | 24 +++++++++++++++++++---
 io_uring/sqpoll.c   |  2 +-
 7 files changed, 91 insertions(+), 11 deletions(-)

-- 
2.55.0

