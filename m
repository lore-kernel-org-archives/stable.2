Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254973;
	b=YclEFjKD29+ugr0PWOxCSi7M6P72jSDdon3qEGHMO6X7/mvSLEuyTowaCuOraDTEgC+I
	 PiBYFiMzsUSHVsFxwgiBYQ723rzRgbbf0qHoisTGDZ35yHwCBjIeU2vPLL8r92XqUPvLo
	 GRl7wJdVjB7osn4/qBgsU6/HS60tG0r/V2tSEMWMYApQafeFQn3QrFYZuuFxEpaalRvLD
	 tSevhUiWtTJOAV4FAN9Kp+0F77AmswIgGp/lA0qwzAwiarMTIRfulS05IqAyKSrizuNyf
	 /PReUnmiSL2SFI2Lg0Y95XhbOoNl6iYeIWD8fdoiAbwEIBt72Ssnd/FkQei7fMM0Vkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dXbALSNdg4LE8VCg3aRlyB+HHWAyTQSt4Rir6evuOJk=;
	b=xD8atjcmlqdb16Bubz4eyopKTWo5vTiP2C6obVSx2OeltfvzsicFfwbaRn3Ftl63C4ZQ
	 xBrq/lKCR3M2v4JqM6oKWMVml2g3WTa3MT83owWGfWa75M3NIOSFmyQgkeY1UmH8lHCmc
	 Vol2XS/FK8g9Mwjh1fXFSHacIJ4j5JoEHCuI3Qpvhokk8A82uuK0m7frLEwd9SSmeCnNX
	 uwj80J1Ydep6weKxE9ZJ7lOy2gJvyG1EpSh3UUHfWt3slSaIjSJo4Lb3lUcoeOiRub7uG
	 UzRQtDgePsARa+8UsYYkoJOCfwz8IjDnDZ/zqnJO6cg7WSKuHTygBR5HRDt5V32nZdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZPGg8Q+D;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EDB606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZPGg8Q+D
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86667bee4d4so2232234a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254972; x=1798859772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dXbALSNdg4LE8VCg3aRlyB+HHWAyTQSt4Rir6evuOJk=;
        b=ZPGg8Q+DE05AJjzTaj2zWOkTclAldvY1ii2MC76jR/9zU1cT73DYnrro5y0Cp1Wi2r
         POH+T0OwelXZA0jkrK6nS8roDzN6KsAT1bSG0T6GO5Bb55lK3WJUi+rW3p6jRqOrUQyO
         n79Ud9Jy8wWw/fGIYygLEB27EtHgzQb7eYw0xmaAtX0ZlBgw9WUld7MZReiFWpU8emgY
         zw09bsZRwsB5XixIiWbPQakRSCpiI7vsorm/wdCa9mz4Bb4YF3j5xD1Avne6ST5TqiCJ
         +ixnqA+TAA3+XZdO3zk2XjhJmeNoSuUbSWdyWl2Cfv260OqvK+uDxydsxDYW8P9NazPv
         1azg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254972; x=1798859772;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dXbALSNdg4LE8VCg3aRlyB+HHWAyTQSt4Rir6evuOJk=;
        b=pSXEkfOdXFXEGIodVOoFWjRaAOYI1GSnLoAiKI0N+1j9wYDNy6S/tOsQhxY7iig4aq
         L0HdIsWUqG2AwdmTOCVj9k7MA896B0HsidwwBU7sYWrbMZjzwG2AgxFDfJ41pQdbbnw9
         EgfqLeUW7Wt/lx5rip8cEKmIMJF/rBrDFPpKAyy4Ra2E5ALCtpzf/uZHRcqonftoJrZy
         83YZYZ8bBz9VQjNHPPltGSnGLkrQQJYk/fEH+ziazW5YOOZqS/X1hdaK9b80pp2iPSvD
         GC94ekaIcTfRo1r4VNpFYUk4FxgukNzN+S6x3T3557YngA2ut1wbB+wPoJzDLo3Yozbm
         pRHA==
X-Gm-Message-State: AB4q+uE/rUN1wUf0UpIscRuBXdAdjIj8/DTSrOAZp6k9psWl6Tr4EjRj
	pBz+22xHQ27da7+5nJJt+h4izgWHr4FyQIZQ7I1qAKKOIAhSHI/cABY3dEu7ThmaKxHGa1JMo9P
	Zo+aTLs4=
X-Gm-Gg: AZFdTZf5g4mKIATyvONUUrLduFmyD8dzhgZUBnNyqGuC4Y8968F1ZTK4bwAT2Ubsr5t
	BDu6fS6FtvK+HxkVWKHHyZdC9JIHQUoa91h2mes9TengCwVkVdb7xZmLg1MKRs21/iW/6JRuqg/
	pMwdPzbI61yDBmi5pvNfMj1WLtzcEx/VazxKHD9i2/T9DziBStgh2UdgauGOXTCFuLKUeZft6TU
	L7Brs5Fyp5bGTEwEnMiXLx8u9iPWTy3mGp7YCcXVrjq8xL5tQ/Y0yzOdn1u+xg8MVckzppLaozq
	gF7mpuYG593v110ICtegCfJMNjMVZjO+mcbIxxoYrqn4wrI8QaU8bDB6p0rHESboV05Il0SAru/
	q6uhEehNyyekPJnRiquZJAIpu3xHL+vgFu5BU1fGYobg2GawaDzSgH9IeKZa/37xxzHp6P9aUag
	SnB+CaD/APL/VdJ1GGFy3IMnSFuIR9aeIu3y9IfnwvZKPY0kGPCW0Jhtw5fsMgCPA83eSvqKQeh
	zcCJH/gSkwHA1H9NHLRftcXgfzFXQhaEUpwlWA2WXId2SOFg1JTVtIDWsoFCX9HZ3uwGaIR8FI8
	VstPdni8wv0pXrT3To6rjNCCPp/VRp0G9PtK67R6p9eOZ4iscfHMvTrxwVuX6KC+oIgQNRNlJur
	lag5996wASvAhJ04i+VatyE9k2ZTigY783VpGoYINTBYGrpT7Sc+EUxnbKQ==
X-Received: by 2002:a05:6830:680e:b0:866:9034:3acd with SMTP id 46e09a7af769-86690343f66mr10610997a34.30.1798254971925;
        Fri, 25 Dec 2026 19:16:11 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 00/13] io_uring fixes for 6.12-stable
Date: Sat, 26 Dec 2026 03:15:56 +0000
Message-ID: <20261226031609.3146085-1-axboe@kernel.dk>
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

Here are 13 io_uring patches for 6.12-stable. Patches 3-7 and 9-13 went
to Linus in the 7.5 merge window pull, for-7.5/io_uring-20261221, merge
commit 902b6b938e50 ("Merge tag 'for-7.5/io_uring-20261221' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

Patches 1 and 2 are older, both from the 6.13 cycle: patch 1 came with
for-6.13/io_uring-20241118, merge commit 8350142a4b4c ("Merge tag
'for-6.13/io_uring-20241118' of git://git.kernel.dk/linux"), and patch 2
with io_uring-6.13-20250111, merge commit 52a5a22d8afe ("Merge tag
'io_uring-6.13-20250111' of git://git.kernel.dk/linux"). Upstream, patch
1 was a cleanup. In 6.12 it fixes a use-after-free and a NULL pointer
dereference: when a DEFER_TASKRUN ring is torn down, a pending MSG_RING
completion is requeued as task_work through the io_uring context of the
ring's submitter task, and an exec of that task frees that context
without waiting for it. With the patch, the ring's teardown hands such
work to the fallback work instead. Patch 2 adjusts the lockdep assertion
that patch 1 changes, which otherwise triggers falsely on PROVE_LOCKING
kernels. Please take patches 1 and 2 together. A backport of these two
was also posted to the stable list on December 24 by Cygnus Qiu; the
code changes here are the same.

Patch 8 isn't an io_uring patch. It is commit d1fd97291423 ("ktime: Add
us_to_ktime()") from v6.14, which only adds that helper. Patch 9 uses
it. Please take patches 8 and 9 together.

The series applies on top of v6.12.123 plus queue-6.12 at stable-queue
commit d3463d4c1919. It also applies to v6.12.123 alone.

Patches 4, 5, 9 and 10 needed changes for 6.12; the [axboe: ...] note at
the end of each says what was changed. The other patches are the
upstream commits as they are.

Testing: the liburing test suite (liburing-2.16-rc1-34-geda5038d) was
run in KVM guests with PROVE_LOCKING on two kernels: v6.12.123, and
v6.12.123 plus these patches, the io_uring patch that queue-6.12 has
already, and three more io_uring fixes that are not in Linus's tree yet.
The patched kernel fails only tests that v6.12.123 fails too (napi-test
times out; io-wq-unused-exit, read-mshot, read-mshot-fuse, ringbuf-read,
send-zerocopy and timestamp fail), all from the test environment.
v6.12.123 also fails accept-cancel-wake, buf-ring, recv-msgall-seqpacket
and waitid; the patched kernel passes them. No WARNING, BUG, lockdep or
KASAN report in dmesg on either kernel. io_uring/ builds without
warnings on v6.12.123 plus queue-6.12 plus this series.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  1/13 io_uring: avoid normal tw intermediate fallback

Should not get a CVE:
  2/13 io_uring: silence false positive warnings
       Only changes a lockdep assertion. It removes a false positive
       that 1/13 would otherwise bring to PROVE_LOCKING kernels.
  3/13 io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
       CPU hotplug changes the affinity of the task's own io-wq workers.
       The cpuset is still applied to every new worker.
  4/13 io_uring/net: restore msg_controllen on compat sendmsg retry
       A retried compat sendmsg fails with -EINVAL. The cmsg conversion
       only reads the caller's own memory.
  5/13 io_uring/futex: don't fail a cancelled futexv wait that got woken
       The links of a woken futexv wait are cancelled. Only the caller's
       own requests are affected.
  6/13 io_uring/kbuf: keep ring buffer selection length within
       MAX_RW_COUNT
       The same provided buffer is handed out twice. It is the caller's
       own memory and its length is still checked.
  7/13 io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
       polling
       32-bit only: the busy poll wait spins past its deadline. It ends
       on any signal or completion, so the task stays killable.
  8/13 ktime: Add us_to_ktime()
       prep for 9/13
  9/13 io_uring: avoid 32-bit overflow of min_wait_usec in
       io_get_ext_arg()
       On 32-bit, a min wait of 4.3 seconds or more wraps and the wait
       returns early.
  10/13 io_uring/waitid: don't copy siginfo on cancellation
        Needs a ring shared by two processes. 24 zero bytes land in the
        canceller's own memory, no kernel memory is involved.
  11/13 io_uring/memmap: give ring mappings the kernel's cache colour
        The rings don't work on CPUs with aliasing data caches. A
        functional bug in the caller's own ring mapping.
  12/13 io_uring/net: recheck buffer exhaustion before continuing
        bundled sends
        A bundle send stops early, without IORING_CQE_F_MORE. Only the
        application sees it.
  13/13 io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
        Records are merged or cut short in the caller's own receive, or
        the request waits for one more record.

Colton Pawielski (1):
  io_uring/memmap: give ring mappings the kernel's cache colour

David Howells (1):
  ktime: Add us_to_ktime()

Forest Huang (1):
  io_uring/net: recheck buffer exhaustion before continuing bundled
    sends

Hang Zhengyang (4):
  io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
  io_uring/net: restore msg_controllen on compat sendmsg retry
  io_uring/futex: don't fail a cancelled futexv wait that got woken
  io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT

Jingyi Sun (2):
  io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
    polling
  io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()

Pavel Begunkov (2):
  io_uring: avoid normal tw intermediate fallback
  io_uring: silence false positive warnings

Samridh (1):
  io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET

Tomás Senart (1):
  io_uring/waitid: don't copy siginfo on cancellation

 include/linux/ktime.h |  5 ++++
 io_uring/futex.c      |  4 ++-
 io_uring/io-wq.c      | 68 -------------------------------------------
 io_uring/io_uring.c   | 23 +++++++--------
 io_uring/io_uring.h   |  7 +++--
 io_uring/kbuf.c       |  2 ++
 io_uring/memmap.c     |  3 +-
 io_uring/napi.c       | 11 ++-----
 io_uring/net.c        | 27 +++++++++++++++--
 io_uring/waitid.c     | 19 ++++++------
 10 files changed, 61 insertions(+), 108 deletions(-)

-- 
2.55.0

