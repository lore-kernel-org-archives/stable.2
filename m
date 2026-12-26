Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254924;
	b=mB7hVum1Y2k8quABlsaY8B2K1dX8F4YVrKqrPb1RxHPIfPuWEZtLpiN9+rOP0h5ih9JJ
	 V4ypDAObq+WIVVBOXTm+P7bLBTK65FEkD3FtfaitH4fZyG2i6+gocQKzrWEZ/DUBFVB1v
	 xLTDsfKiJm8UBY6FtEkhvPF+38/0AXKN2R/YoXCv0i6cTW2qjW5ebu6lq/QkkLr936wEc
	 qGMUbeCwLp71bl6TbQkR2dUTO4udazKmlJ38uZd9LWo4ZTs2UxdeuNAFh3g3/Z3RWeLr1
	 eli+7d8Xo5fNDSRG0aINwZhEKE937S7c/seQ9NgmXR+j9XWQZSOK6O9K0GIjnEOPpsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IqI47FQsnnUU+oS7YRdIXopCqefb+6xdNC1RprelWvY=;
	b=BQljkmMPqdlCc/iH2lqzvYcA9nrtX4Xn6OUEDnHHEB/cziEwF69HLMN44k2OgAC/FWhQ
	 lCflh5uUvtyOWC0EHWImDXAbvJJyUCJKV1fa+5vzX7LtF//2H3EgRiEIv97QRW8ZF052c
	 n2SkJ5FTJnp4ELGwnRDQavUzvYyzKH+1sQUqkApBwMbAv5NGQeqTslasxUcN9IVdg/9wf
	 SmAawW2DQp4/OPw3ABvWjv6OeDs8vShQ7DLmek7LPNC8RNM+24lsKRHDgGxDnOJgAS3if
	 mmW6s/B6hF1U1ns7fEG0iox3zEqmxropDhJuuLThBF77E+tPZ8jXSuD+kQ9ws1cNDdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="k/uELOlj";
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0511D606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0511D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k/uELOlj
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-48ed0b68895so2429859fac.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254923; x=1798859723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqI47FQsnnUU+oS7YRdIXopCqefb+6xdNC1RprelWvY=;
        b=k/uELOljd/c/qPdH/RWNIy+zjgnRGwM8wU/fFeXIJ3iNRr+wxnw/L6sASzwxq1zDVD
         BigcAW0Jt4ijXXzcuaAfnzXzfLz5FihPHE+tqKu9gskSte1XEyFBTMvbbr9XbbBSdICf
         MrtSIWfMOUDTXcwOI4WWaoNGhzfkoOOINAdGDtDyCcOTZtoooNVEKrlx47mxm3N5u/AZ
         x4M/MDr9r00xseX0/vGAgq1bQ0pPIB8sVk6ZePRMc8lrpfcLA2nL1LttJVnCRgT5UoWl
         jbNvHWWY4oN/mWDNxGK86z0cCKxlz8wq3JXJdeuHmvTcZ65qclU3EQ4BvmFSpPTH+36Q
         rIxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254923; x=1798859723;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IqI47FQsnnUU+oS7YRdIXopCqefb+6xdNC1RprelWvY=;
        b=qqvDso7mQ2Qpnqql+cPKZwHdiPamFdxJtXVI0zXszBLnNtc7nk6oo6eWzAedVd2Y1r
         ZUhJrQ7oYHUyDJVuKvd6ZNB3MdZKrvExaUH8GC2dUzDlco0pLyxtganVmGcVa3gSDwny
         bXkMQyv04ZZ0bh9vgt4GYebZUmLLxqXD96FUo5Gs86fKbvMIwUcIhDWTH93kMcpgrCSy
         kYlZuE8560TECTfYupZkpmq+NmeWOx8RRAa5p/ZE6UYUMU68E9I2QJj7qHM0UIJnX+2f
         O2b8rmeHpvDIid6ikilZpruyhu56VW9TBmblYC7QWWmDZ27qOyq0bQmeWo9qXbL73YFW
         K3Qw==
X-Gm-Message-State: AB4q+uEI9uirNCgfvxPWpEd07AFWkz/aNR1yswBG+0p2IsOuzVAGa4KK
	moDJ02N0sD+2FHF53/JJa8Xk4NctEoOHa6z5W/Pu93qeaaEF9FEJxYfEhw/YWOEo3UM5dtifeaQ
	k3cEpWvA=
X-Gm-Gg: AZFdTZcKkR9e7YgH3gI4nXZDmfWgGwN3vPfATY0PF8+3bEYYKIr8De4EZj+whrA7c5R
	incf9t14Ipz7ohQv/5dmiMI4P6ffQBphv7e/V4RTDmyNVyyklpgkQSx3inQtswADs3pb7o6tDew
	VA8CK3ObpWgtzlUolHq30Wg1MitZOZWqG+3z1zp1GH9+2jwYxUW/+vnCP4YNubQxBzd2ARcYj/i
	DCiRmYCdY5E9x3Ml/isdhGn+Uk2ko9wErgj/VRB2jNMrh/T+mEIKWJKcZqesGHUHH/OXNtPod3B
	wHhgcdfaxpaGXQ6XCyZzTEPnOLZ8LBIIxXeiH2XkEN5o+zQM2KO0Tkzk7Ziq9i9bl62k/kHLMZR
	/gV0aOIRdejeSWxAbIQ+reLC14iPm4UdgVgqIRhI6OzXT9GOgkVJ4TKUL7edtzcmiwUBWud1FEi
	WaslaGRGdkB80fwLcbjGD9I/G4DHTm4hLdtib2oNiBcW/I3d6tqvqQqz018jIZedEVYCHxcFnsT
	vKq4NOmG6hbG4InCVJQio2YJVuYwr9cKDa35hPdH3qPaexnRNLb6ucdAH5tUQSe/yvMTjuwHRkw
	bcH4NnPo7VmoDb3FH3KHnZQDCLgMS2GDlKBRuCsQhBOujZCjSF1MKGMNcXABqVU4s3BYHvhGHss
	58ufJSCRprD1zeulef4d5+kyQ40JDx59cpaW77r2Ti+c/tjBhiHIxzwJOhKXAoHe+zIfCnss9bs
	HkLXE=
X-Received: by 2002:a05:6870:2f0a:b0:519:c621:4eea with SMTP id 586e51a60fabf-51a7702c7f4mr11117206fac.30.1798254922968;
        Fri, 25 Dec 2026 19:15:22 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 00/17] io_uring fixes for 6.18-stable
Date: Sat, 26 Dec 2026 03:15:02 +0000
Message-ID: <20261226031519.3145372-1-axboe@kernel.dk>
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

Here are 17 io_uring patches for 6.18-stable. They all went to Linus in
the 7.5 merge window pull, for-7.5/io_uring-20261221, merge commit
902b6b938e50 ("Merge tag 'for-7.5/io_uring-20261221' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v6.18.71 plus queue-6.18 at stable-queue
commit c658a41e171a. It also applies to v6.18.71 alone.

Patches 2, 13, 14 and 15 needed changes for 6.18; the [axboe: ...] note
at the end of each says what was changed. The other patches are the
upstream commits as they are.

Please take patches 13 and 14 together, they fix the same reissue loop.

Testing: the liburing test suite (liburing-2.16-rc1-34-geda5038d) was
run in KVM guests with PROVE_LOCKING on two kernels: v6.18.71, and
v6.18.71 plus these patches and three more io_uring fixes that are not
in Linus's tree yet. The patched kernel fails only tests that v6.18.71
fails too (napi-test times out; read-mshot, read-mshot-fuse,
ringbuf-read, send-zerocopy, timestamp and vec-regbuf fail), all from
the test environment. v6.18.71 also fails accept-cancel-wake, buf-ring,
recv-msgall-seqpacket, recv-mshot-fair and recv-mshot-limit; the patched
kernel passes them. No WARNING, BUG, lockdep or KASAN report in dmesg on
either kernel. io_uring/ builds without warnings on v6.18.71 plus
queue-6.18 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/17 io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
       CPU hotplug changes the affinity of the task's own io-wq workers.
       The cpuset is still applied to every new worker.
  2/17 io_uring/net: restore msg_controllen on compat sendmsg retry
       A retried compat sendmsg fails with -EINVAL. The cmsg conversion
       only reads the caller's own memory.
  3/17 io_uring/futex: don't fail a cancelled futexv wait that got woken
       The links of a woken futexv wait are cancelled. Only the caller's
       own requests are affected.
  4/17 io_uring/kbuf: keep ring buffer selection length within
       MAX_RW_COUNT
       The same provided buffer is handed out twice. It is the caller's
       own memory and its length is still checked.
  5/17 io_uring/net: cap a non-bundle multishot recv at the remaining
       limit
       A multishot receive goes over the byte limit that the application
       set, into the application's own buffer.
  6/17 io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
       polling
       32-bit only: the busy poll wait spins past its deadline. It ends
       on any signal or completion, so the task stays killable.
  7/17 io_uring: avoid 32-bit overflow of min_wait_usec in
       io_get_ext_arg()
       On 32-bit, a min wait of 4.3 seconds or more wraps and the wait
       returns early.
  8/17 io_uring/waitid: don't copy siginfo on cancellation
       Needs a ring shared by two processes. 24 zero bytes land in the
       canceller's own memory, no kernel memory is involved.
  9/17 io_uring/memmap: give ring mappings the kernel's cache colour
       The rings don't work on CPUs with aliasing data caches. A
       functional bug in the caller's own ring mapping.
  10/17 io_uring: restore fixed files when pipe setup fails
        The caller's own fixed file slots are left empty after a failed
        IORING_OP_PIPE. The references stay balanced.
  11/17 io_uring: flush deferred completions in io_req_post_cqe32()
        CQEs of one ring can be posted out of order.
  12/17 io_uring/net: cap a non-bundle multishot recv per invocation
        Fairness between the application's own sockets. Nothing stalls.
  13/17 io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
        With IOSQE_ASYNC, a failing read or write is still retried. Each
        retry waits for a new completion, nothing spins.
  14/17 io_uring/rw: don't reissue requests that were issued blocking
        A read or write is retried while the lower layer keeps failing
        it. Each retry waits for a new completion, nothing spins.
  15/17 io_uring/wait: clamp min_events as unsigned
        The wait returns early for a min_complete above INT_MAX.
  16/17 io_uring/net: recheck buffer exhaustion before continuing
        bundled sends
        A bundle send stops early, without IORING_CQE_F_MORE. Only the
        application sees it.
  17/17 io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
        Records are merged or cut short in the caller's own receive, or
        the request waits for one more record.

Colton Pawielski (1):
  io_uring/memmap: give ring mappings the kernel's cache colour

Forest Huang (1):
  io_uring/net: recheck buffer exhaustion before continuing bundled
    sends

Hang Zhengyang (6):
  io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
  io_uring/net: restore msg_controllen on compat sendmsg retry
  io_uring/futex: don't fail a cancelled futexv wait that got woken
  io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
  io_uring/net: cap a non-bundle multishot recv at the remaining limit
  io_uring/net: cap a non-bundle multishot recv per invocation

Jens Axboe (1):
  io_uring: flush deferred completions in io_req_post_cqe32()

Jingyi Sun (2):
  io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
    polling
  io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()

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

 io_uring/futex.c     |  8 ++++--
 io_uring/io-wq.c     | 68 --------------------------------------------
 io_uring/io_uring.c  | 15 ++++++----
 io_uring/kbuf.c      |  2 ++
 io_uring/memmap.c    |  3 +-
 io_uring/napi.c      | 11 ++-----
 io_uring/net.c       | 41 ++++++++++++++++++++++++--
 io_uring/openclose.c | 37 +++++++++++++++++++++---
 io_uring/rw.c        |  5 ++--
 io_uring/waitid.c    | 28 ++++++------------
 10 files changed, 103 insertions(+), 115 deletions(-)

-- 
2.55.0

