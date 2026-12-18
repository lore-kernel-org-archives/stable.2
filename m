Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613088;
	b=lDAxT6Xa6SPOhZZx9Ow4GGNTLBYqEY6eoHBtLbjw3DC90yCpT6BChwySgTj0+D6bwH4t
	 eOqS+cIguQ7zmllMU5hlCrS3GDFLgD7F8cig2h6SIBqhQyDgXHd2IjEBrGAlsflOsmr1z
	 ib7f7tHU4VLnUgylymg8R/aoefcdqDnu7dVw5Tepu/aDGlZl3V2RJ0jlIMgXLORgenYwe
	 TWMQjN1DikRWrt24Zz6HdMnEARc56vo2ziFKvLouewyWgeYd3U8EbzY2tjua2PpV8TzRk
	 HAQGE3RxRonVOb2htj8CHT7N1owHaxnX59LGf2pZh7QTmS3uwcRsItR/iUrWZd0pMvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ly1d3oxBGxjfIpOhOlge1hSMa4ubW5C4ajYSrLpzJj8=;
	b=nIpqTkaGOHJ8aREkRmEt6D5itTCwO7LpmDy3Mlx1P95hvfZ0LR8SBSgUxo3ezjeOuT+/
	 UlGd4qXibD77kpuUydKFWutzhKNkfg2BAeZB5JLhBSV12CRNY0Dlb00a76x0RXwgRkPIh
	 zKMrKkcnuaQ2Sh9kfc49B1/5g2wlhxAZZdF05GWTC0T3+pxgGAU8R6cuHoGcnR42V6/i6
	 /+Ub+b0iIu9EXXJ1o0dZnKtbGQTX2pLEVPBPrO0zzekh7tVDedH4zvusTTfdwaFihSI4N
	 4htjtJ3z+lCG8ikjUAPZJ/Twp21DhAcLgvst/pyRKtaxEtEJQuUFjVRN1C89P/3LA+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mUPmm4Lc;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D51D606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D51D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mUPmm4Lc
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-70059e4dab6so1132550eaf.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613086; x=1798217886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ly1d3oxBGxjfIpOhOlge1hSMa4ubW5C4ajYSrLpzJj8=;
        b=mUPmm4LcaaKqapZ368VxVg4ZmXg8CnPsdCk1D68V8Plw3McwoOr7BZF0SH/pCOrAYN
         mFEU5NLvwNI0Gc2wknfaeJGlzypbKK4jpu+AWXug8gk9N0kHAjjgkDX76SWTdpeKOh7K
         im+PxudXF+oSY0emAMlVpFx5ujqaqv8P+RFzhs2J2eRKoO0g+p7Z5xDgP4DR/gPlbbPj
         FPYHNsI7UPnBOvUqqYTxPfSem8JBELPN04KjPHF2PfEEB2fPIL2LbqAI4j2j2JQMbdqq
         S8nxq4DU2L3p3I2WFSRS3uT+LBKHq1OYq/z6A3YsZ0bPlz53mXFuynGxPMhQG8olcwHl
         7DAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613086; x=1798217886;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ly1d3oxBGxjfIpOhOlge1hSMa4ubW5C4ajYSrLpzJj8=;
        b=J/ldgm/gq28rOThP2d0WSx9qRU+QDpA+EeITeR37LF1A90f6lwO+2hP2UNlDi00mEE
         8rJN32+O7MteMWa7e8VAR5SxTmaTH8+i28YzJlAoJ/0y2t0F0Fw8XCWZKNcly0bk3NI6
         agJy1C2fixim879CNLSpvElqxAyaQmuoZWeXLMIWcCs2OYrnib08ZME/L+CpSPRB1zJV
         OOjWUbvCNM1hG1ImNnB8GkO9sft42v8+7EQBKBS1DvUPyK2zr4ajuecyXzrYyCwsCTLq
         y/Dzi5S5WOcb4hMJqnUNL9OENX2BbBa2ozVksunO9Dh7SI5GlC/ZoivTKYpLnjxj4Jjr
         388A==
X-Gm-Message-State: AB4q+uGAUG98o5tsBFrQilm4KW7rvNj9ByOX7O8+bngwgj6niruzZuKo
	0LqUv4mONzSQS340N6rv+EpFsT8OaViEq+zA3kzqaES2ARx5QegUYCqzTb+1OrYaz8PxLxRiJYt
	rbxnTcfs=
X-Gm-Gg: AZFdTZfXayDk99WStNfVKidSgvY4aFSIkn871guZ5QmFyxeil/tWDZaLbvdJq6o/Ab5
	gTgdCLDGewVaJQALm9dfPgFozySQj1bY9XKl9Xfcoih6ZNKQ5pp5EjA1VHY8DaTYmVmP6kdS0Pl
	aQiY/qB5JF1rrm41oJyYQrLl/b4+/FBI7kvY77auDIOqSMjhYXs3bMh32p9mODlGwn25OxaZeZO
	OXWRk9mSJJJHiEYsRvgdTXZSEAlNfPn5FrGd5EBk54mODYWXqKT/gABowjlSD76qJQ/oIvSM2vU
	ju52RzylbTln9KjEQBktS9vYZdDOHZk0t6shvGjLIZMiiSspFHReUXHWeG8TPcRNlZN+uO62jgG
	/QT7lpN6qhRq9lcL6XHBi7XE84mZY9To1cHV9b5oV98CBYqoycUdqvPfWdfxZn4O3G9O+H6i+gv
	Ub/GW9wmczdPZz5J7J79rbb9CCW0aiUB2CZPgx8PMA4Fxv2Tc6DPbObAZx4ex5d2jJkvSmeYD7b
	C341xYWx/qEW1OcD29HathN1An279nK47x5Qf+F7EzoUxYaSgov3t83VgwvdQdEbiXGqMiqBvgA
	hsu/6EExDtKwqFkgl/ZKxI1rdp5h68Cyr19ir7IyaDdIFloxrQ/hui+XgyVq9h365PWYGN7zcrY
	fv6e+GKUbXE0Yv/VG1GShhgclE1GUiDJyT1FpfQjuOCvuh9sNCOONIWW2jg==
X-Received: by 2002:a05:6820:4de7:b0:71b:7a02:9597 with SMTP id 006d021491bc7-72a2b31e07amr1692858eaf.50.1797613086357;
        Fri, 18 Dec 2026 08:58:06 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa146602sm11042072eaf.1.2026.12.18.08.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 0/4] io_uring fixes for 7.3-stable
Date: Fri, 18 Dec 2026 16:58:00 +0000
Message-ID: <20261218165804.1625064-1-axboe@kernel.dk>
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

Here are 4 io_uring fixes for 7.3-stable. They went to Linus in
for-7.4/io_uring-20261021, merge commit fa899d500a0e ("Merge tag
'for-7.4/io_uring-20261021' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"), and are in
v7.4-rc1. They have Fixes: tags but no stable tag, which is why they
are missing from 7.3.y.

The series applies on top of v7.3.9 plus queue-7.3 at stable-queue
commit 5a342d11117a. It also applies to v7.3.9 alone.

No patch needed changes, all four are the upstream commits as they are.

The patches are independent of each other.

Testing: the liburing test suite (liburing-2.16-rc1-32-g7e11ed11) was
run in KVM guests with PROVE_LOCKING on two kernels: v7.3.9, and v7.3.9
plus the io_uring patches in queue-7.3, these, and one more io_uring
fix that is not in mainline yet. Both kernels time out in napi-test and
fail buf-ring, cbpf_filter, futex, read-mshot, read-mshot-fuse,
recv-msgall-seqpacket, recv-mshot-fair, recv-mshot-limit, ringbuf-read,
send-zerocopy, timestamp, vec-regbuf and zcrx, all from the test
environment or from tests for fixes that 7.3 doesn't have yet. v7.3.9
also fails bpf-ops-link and waitid; the patched kernel passes both
(waitid is patch 3). The patched kernel failed iowait once in the suite
run; that test is flaky here, and in 100 runs each it failed 55 times
on v7.3.9 and twice on the patched kernel. No WARNING, BUG, lockdep or
KASAN report in dmesg on either kernel. io_uring/ builds without
warnings on v7.3.9 plus queue-7.3 plus this series.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  2/4 io_uring/rsrc: fix accounting for cloned buffers with huge
      pages

Should not get a CVE:
  1/4 io_uring: check for room before posting the dummy skip CQE
      One wasted CQ slot before a CQE overflows. Nothing is lost.
  3/4 io_uring/waitid: return -EAGAIN for a non-blocking pidfd
      Wrong result code for the caller's own request, 0 instead of
      -EAGAIN. Nothing beyond that request is affected.
  4/4 io_uring/futex: return a wait's data to the cache when it
      fails to arm
      Performance only: failed waits allocate from slab instead of
      the ring's cache. Nothing leaks.

Austin Schuh (1):
  io_uring/futex: return a wait's data to the cache when it fails to arm

Hui Peng (2):
  io_uring: check for room before posting the dummy skip CQE
  io_uring/rsrc: fix accounting for cloned buffers with huge pages

Nickolai Zeldovich (1):
  io_uring/waitid: return -EAGAIN for a non-blocking pidfd

 io_uring/futex.c    |  6 +++++-
 io_uring/io_uring.c |  3 +++
 io_uring/rsrc.c     | 42 ++++++++++++++++++++++++++++++++----------
 io_uring/waitid.c   |  4 ++++
 4 files changed, 44 insertions(+), 11 deletions(-)

-- 
2.55.0

