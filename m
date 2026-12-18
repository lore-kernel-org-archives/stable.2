Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613106;
	b=tDw3JwfDVwlwpntVEeTLEHTJbWLg63yGV+d5f9YV5Iql9j/CEqZSMRH+uyzhTQjxrrkM
	 diB5EybdsCyU1FrevFgQOA2urszM2/EC+gQYk20JvjsbYYtyGhFYQ5pIwdj3R5k2iOI15
	 a5EnxdtexcAe+XO5Vtl6KLZdOyVZ0vDVfbn9BOcq9lp6jiRbJwrMggGMYAdy87NVOoZyz
	 xWR3/D9zUL2xfy194JWxzS1uG7yyYap4jyHhtY4nt+AKow1M+AyMRUvIQJJHMcZOlzPPA
	 VRUJA+7/RiuPTaZUC2IQxFulDv57mlH/Tfz9HKFMp6GruL7VF6tfXSdQByN+WZe68wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DdD1MM+hqr/r4pg1WV883IVBNUxlz7IT0pa7mlNteAc=;
	b=f8/so9nq9jYMoH/xiXQzmaV5hA7hnrOy2Soel0VeQRejsOsXrXp2CWFSVRvFkvKaCYEB
	 dsf6aMi9lNsHFwQL75CHctUSgPbSIVeT9oIz5cDM5UlyLllTizEnK+bOXTUxMbqqF/Vz8
	 A+PXTa37IUv+hihgkdD4uutoHs7w5ad9lWPVygXP0+NXqCkPgsrY+Bk7DnqggunI7vIQ8
	 4QovokwyGEvyyPF0/Vw0n+xPzjPk94UTz2sUO/2Fg28td671MmWkZiQcjCyb1FslWXTR7
	 SUtiybmNV99KAzbnfHGJgjuL8D6MxCdNN5lP1XGWzEjMsZxojdDwADSgn5iBiVcM2dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Nv44ouja;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D97606A33C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D97606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Nv44ouja
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-48ed0b68895so1470566fac.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613104; x=1798217904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdD1MM+hqr/r4pg1WV883IVBNUxlz7IT0pa7mlNteAc=;
        b=Nv44ouja/yyRMOUeXZ1IGBVFsx1yH7zNsPThMOlTkSWio+ML5ICN9Qv+slst2njZvP
         FS6g9HpVJU706FAP2lD1d7VJlSo80SjuHEXwc6CnaOEnL3NaxdISsH1Uu5EH2Xi1xHlA
         Xj/8x6VAbgFyu+yFykinfprluZ/+tBuPD1aXiTz7fMfOSTvdcz6lumFZmZysumvxI8Gr
         4M2U8vkie34I5uXgaz/WH97MFQu8CCp/0YMZceC6phmd8A+tvH/n7wOIDt3vqHEXKaq7
         ZX2aLBH1qgbko/NvLn7hulkqrAsQK9kHNkgflJmW/FzavZ8kQdFdPoHBVVAkSn92lF8m
         b6KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613104; x=1798217904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdD1MM+hqr/r4pg1WV883IVBNUxlz7IT0pa7mlNteAc=;
        b=Mgq9AMYufd/1TvJ47nCC3FJjbpzVzZaHKSwPk+LW3Ju3qtUdFsu8HAiRzqkt3YOVZW
         rsWc+CcJIIFfkIP9wtPZ+W0BBPnJhvXeSX7z4a/UDHdZVNJISO0/TtO70oVt8VUC5Pvn
         GM8MV6MuaFfBkcAn+sPbg0pq7MtjdBMJJHM+288DGqiZilmNYdnaiQOObGvPFswkkv2q
         mw6sPNJ+6IY3bCC6nyDojWCCuft9V9TOh1pV2r+4EAXpmLsbb6neKaWn9U4STiofT455
         TgEpNNygXryWtRP8s7m3JVNPG9asGHp2Q+wrgoZFNS0W+YVEsacVjk0tfjqfLWWBDxbN
         EkGA==
X-Gm-Message-State: AB4q+uGItPHoPkAuDX5Ex0bn+zcHxPNHy5a2XEoA9jrw0MfO7xm9wLWI
	dZslDbk6RjtXm0YuETjnKJR4eATddw4oyAPdGUUfa3YBbbQ0tpKmL8pviY2gaJBZFiOHlyJcTP+
	Tw9Ylnqs=
X-Gm-Gg: AZFdTZcLvpytnr3A6/bua4BDJzZhY4sJLUommMcKNIeTjc14sCbNlToioYkcaL5M//t
	pm/HrS0+R4iqcc97yVexjFgg8S1wAYukEj9rJfFdMpLQEjTtOV98U/Q8M7bqf+dgHKUyx2g1U9t
	mQ3shEQjdVp7cexZ9Mx+HSQnfPPXyOn9xUTMnAu5Xc6DQEErc3jck1hJBVEP3S4ZJRFFgGRsBDK
	JHlEHZae7yjlcVyNVJ6w0GNqp/sGnLVzq2qXIbwExbBa4WeFtzP5xuCqFfBTmxOeA2hzs6wMiEZ
	AoniUwKZYFnWAHxWLZ9xIOEn51j83f+TKgwenY5ZprvdGmdE6hQr1sKqOj79cM328cwaHdRmG+x
	Z8MiaiKEueAMRTSWhZjU+pxbWt6o6ecTACpc05xStkxozfiMaMeQ7XFU3cdGI6M0XDIbChAg9Ff
	vgZxMRMS6ZKxAw3hfKEcY+OBfv1leebDFVA7Viq3wRyiQUNFrlu3UcL8ZLybvtD76a8mJCi5nVu
	JjXVgfNCbMaL6banIUgxqr+U4FrDJTGteGjeY5mhhVcj4SV+CpFR2Gpb4oUyxtY5iwUlGl+qj7p
	RQYIGSplVy3UOJ68s8ygJVS3jHHRTPLRy7VvXOZmy1FRdKoKarE/6A/zbfeeol5+/kKJxF9jsLn
	wG1B0qJw7UE0DkdwQIH+J54skpf094pLx+cUIum4+4+R9OWIS1awRR2wC3CgmuVwlkBKGwBV/5w
	OApkg=
X-Received: by 2002:a05:6808:2389:b0:4f5:eaac:5173 with SMTP id 5614622812f47-58272349257mr4360241b6e.57.1797613104384;
        Fri, 18 Dec 2026 08:58:24 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 0/7] io_uring fixes for 6.18-stable
Date: Fri, 18 Dec 2026 16:58:14 +0000
Message-ID: <20261218165821.1683067-1-axboe@kernel.dk>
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

Here are 7 io_uring patches for 6.18-stable, all older mainline commits
that 6.18 is missing:

- Patch 1 went to Linus in io_uring-7.1-20260515, merge commit
  ee7226b2ae3b ("Merge tag 'io_uring-7.1-20260515' of
  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"), v7.1-rc4.
- Patches 2-4 went in with io_uring-7.3-20261002, merge commit
  3f1fe48a36b0 ("Merge tag 'io_uring-7.3-20261002' of
  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").
- Patches 5-7 went in with for-7.4/io_uring-20261021, merge commit
  fa899d500a0e ("Merge tag 'for-7.4/io_uring-20261021' of
  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"),
  v7.4-rc1.

Patch 1 is here because patch 5 uses the io_cqring_queued() helper that
it adds. The busy loop its commit message describes can't happen on
6.18.y, which already has commit 34f5a664c34d ("io_uring/wait: don't
spin on a stuck overflow list").

The series applies on top of v6.18.68 plus queue-6.18 at stable-queue
commit 5a342d11117a. It also applies to v6.18.68 alone.

No patch needed changes, all seven are the upstream commits as they
are.

Please take patches 1-5 together, in this order: they all change
io_cqe_cache_refill() and build on each other.

Testing: the liburing test suite (liburing-2.16-rc1-32-g7e11ed11) was
run in KVM guests with PROVE_LOCKING on two kernels: v6.18.68, and
v6.18.68 plus the io_uring patches in queue-6.18 and these. The patched
kernel fails only tests that v6.18.68 fails too (napi-test times out;
buf-ring, read-mshot, read-mshot-fuse, recv-msgall-seqpacket,
recv-mshot-fair, recv-mshot-limit, ringbuf-read, send-zerocopy,
timestamp and vec-regbuf fail), all from the test environment. v6.18.68
also fails waitid; the patched kernel passes it, that is patch 6. No
WARNING, BUG, lockdep or KASAN report in dmesg on either kernel.
io_uring/ builds without warnings on v6.18.68 plus queue-6.18 plus this
series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/7 io_uring: validate user-controlled cq.head in
      io_cqe_cache_refill()
      prep for 5/7
  2/7 io_uring: only post the dummy skip CQE on CQE_MIXED rings
      A misplaced dummy CQE inside the caller's own CQ ring. No
      kernel memory is read or written outside of it.
  3/7 io_uring: fix free entry check for 32b CQEs on CQE32 rings
      A CQE goes to the overflow list one entry early, and is still
      delivered.
  4/7 io_uring: zero big_cqe for aux CQEs on CQE32 rings
      The stale bytes are what the same CQ ring slot held before,
      which the application could read anyway.
  5/7 io_uring: check for room before posting the dummy skip CQE
      One wasted CQ slot before a CQE overflows. Nothing is lost.
  6/7 io_uring/waitid: return -EAGAIN for a non-blocking pidfd
      Wrong result code for the caller's own request, 0 instead of
      -EAGAIN. Nothing beyond that request is affected.
  7/7 io_uring/futex: return a wait's data to the cache when it
      fails to arm
      Performance only: failed waits allocate from slab instead of
      the ring's cache. Nothing leaks.

Austin Schuh (1):
  io_uring/futex: return a wait's data to the cache when it fails to arm

Hui Peng (4):
  io_uring: only post the dummy skip CQE on CQE_MIXED rings
  io_uring: fix free entry check for 32b CQEs on CQE32 rings
  io_uring: zero big_cqe for aux CQEs on CQE32 rings
  io_uring: check for room before posting the dummy skip CQE

Nickolai Zeldovich (1):
  io_uring/waitid: return -EAGAIN for a non-blocking pidfd

Zizhi Wo (1):
  io_uring: validate user-controlled cq.head in io_cqe_cache_refill()

 io_uring/futex.c    |  6 +++++-
 io_uring/io_uring.c | 37 +++++++++++++++++++++++++++----------
 io_uring/waitid.c   |  4 ++++
 3 files changed, 36 insertions(+), 11 deletions(-)

-- 
2.55.0

