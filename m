Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199438;
	b=CHMmaB1Azm05TjHUpwsoMjd7CZj+xsYhwe4Yf/rv+sNNWQnzYoOkHX5bKXMA+w8+dDbI
	 khmSzt88CEcL9HfMgP0S+23kgkmKf85ZG0N+wiZwQtQwQaxMBJBMELrF3ATxxLQPb59bp
	 gTlR9L0xRirsG8T+jQFv26PfFCsciWq0sHJP1iwR2fAtgUPC6r4oxljDQH0RKyOkxABHe
	 ZwtGcKB8Q1b/S7c+DHPkwoVIwcqa9Tai2tgsP6tljeqPyzA9lXGTI/vSrIrH8yytTar/e
	 N4dGVYLbgfh1KOAEaU55aQZg0/Dx9uzHb59XFCQWvSRRWBBV4+Ksz8U070HsM6gu9UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aRGiOEvjHxfwdpVkw4Mo2jCyZZfELSyvRVz9rjcMNLc=;
	b=fWpK5XQuI3Q7X1YOVoZ8zRCK0YoZ2maUmKrCJFUpXk5QpgSKL0kES4uWKCceCT9c0Aof
	 9i2gw8/uWAN4XwH03ios0MWlnWjISz+qbZx6rmLRlYt3DMKx9aCJ/pkm9mOpUhPdAgK3j
	 q0OnnF7nd7Plnl8bKhYngnSXgnYsT6F8lmOvat2EOkrI/e4YMb7Bk81JXph9I/V+/PcmD
	 Ja9o2OZdyAWelV9jii0ivGV4K9Sie1a0lx7eJUdl/2VNP7if+CttcMHSxAnQsWMX3pVje
	 tbHqxu23x4TiGsaGh1S6vC+7/xGdxn+OSsmWG3EApR4hB+0PO2sVJKmU3mMeUNLbC9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HwoFalQW;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68F5606A32C
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68F5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HwoFalQW
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-716c0217635so3649080eaf.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199437; x=1797804237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aRGiOEvjHxfwdpVkw4Mo2jCyZZfELSyvRVz9rjcMNLc=;
        b=HwoFalQWT0Idghcr6HwEog3Hiu/C+0nLvhGabKgSYvFDNM4ylf78OHwXTdgvE6M+QD
         AxpQo1WD1AIfxjKnyS/uC60ISudIAU9bj2S7Xpz1PWqeotZtgDOguydMestW9O6b1zLp
         nZGa8DkOUZ48CsAect/vg7/jXdfdQrs3AwyWqekL2uAYSy7CKWqcYi/CrkUuIYJlLnrh
         thq/Rc2SonORmEhP45+SvcE/LIDpLrYYcT0haIXxR1RreXO37xV8rl4RPsq21gqE5Cxx
         UiwhKmGEyAROccNiKDtX5Whch/RaWB6JFlUC+d14meYtsQjfJKNNyY7iTKUPuWlMKhXk
         A0Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199437; x=1797804237;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aRGiOEvjHxfwdpVkw4Mo2jCyZZfELSyvRVz9rjcMNLc=;
        b=2T5oxyWlDuyyRZf8x4g6XiBe3mfH1inVQO5tA5FDG06ZpiMUv5aWEx1qHUDZJSjx62
         qd3aW1gBJYDe7Cis+1ixODEOSn8CB77gewKty/IkPeC/1JKwDCHuOd6qO8LX08BRLXt1
         lIfaT8c6EDRgEVT/EaJ0AqlZlQihjG/n6/FckqT2OBWbzqQ7tG5IiukgtMZIyyDi33MN
         H3vYm8KRFVvUNMv5VUj+2Vc9hdhUP2mIX8USYb/LhADQE5dTX6TwCJ0ydNvy1Ru8D5p3
         wOGhn9Ynk5FvC81ckkH2ECKWI12vc2sQOJMZ/3gb35xpAphdIHJQLujLrh6g62+Vujad
         9uBQ==
X-Gm-Message-State: APuU4Z8SPvQhGyn4dw3L7PqiMtrTKaGIGC7za6e9KX+fz8aNGIl9tlqp
	JczaYiguGubce7JQhezVx7ybP5b+60GB8vzkevtqjXNd6ohYN3J40757MPj0VXjm2tAZ7A1wZUD
	Xvcje8i0=
X-Gm-Gg: AZFdTZf0cCS/n1hV1fBAJ8mlQJEwKOeu+A8KJURB1/c3zyARkTyLUZexDCOEH8YhlI9
	G+pdy/qxyl5G8m40pcX8INcsNr+0eiA1c7C5j6EPWUQV1V/x5MBhWkhNhwb3Buh8ZLYZAZiBZPB
	orps2d+zOBQsvJCFbFYIk8IM86maGxVQcHVMC20r2YPCRzQ+LK7JZVaEvEVzSHErEHPD0tJapLp
	6CugXwMbsqDRwfZly8Ijz/IpsTgjNZpxvl31ZSBwf97vyLpWCM6w11JEu+Rb3a33/qH5YvLNjO0
	Ne7KBrIPm3TcRnmLIQeE2Ug/vhFwOVR+D8pdv0s9o11mcYeDqOLUhN0FJD0rqU4dFurbBMwPQX0
	1i2kaN1YFZwcwa3khuwe0A324l0LB4BA27RBoLR9MJpceZY3dTA2qyotvSCsgK8IBX7YiFzhlFw
	Qe9MZg1k6GDIXLwhxol4IhIAyRh54thrkL927FKwzcjTHo/9peJn298Hdm7dinyPdz8DfHVG6sE
	c/l1QmrVGbqOoOkdz+GuAvW/8buSSaMIbupkfV7pcaCixIn3xThAEAFLyJxnR+h93LkWXexK/jj
	nC58Bq0zFpDtFBBbouCwlxtOiIVmhT/hVDTknfPNz8vPzeZsIm9qrBCgMw8QwDBrrmDU4QNrs6d
	gZkUN8yvvtBn2rTZMzzv6CgZFGCJRnUuETDGL2TszAP/GPf3FaLjQLK83Iw==
X-Received: by 2002:a05:6820:80c4:b0:719:d9b:d750 with SMTP id 006d021491bc7-71c5bf7ea24mr4113408eaf.38.1797199436797;
        Sun, 13 Dec 2026 14:03:56 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc3fa77sm5871865eaf.10.2026.12.13.14.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:55 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 0/4] io_uring fixes for 7.3-stable
Date: Sun, 13 Dec 2026 22:03:50 +0000
Message-ID: <20261213220354.2621924-1-axboe@kernel.dk>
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

Here are 4 io_uring fixes for 7.3-stable. They went to Linus in
io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
'io_uring-7.4-20261210' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v7.3.8 plus queue-7.3 at stable-queue
commit 9b23eebc5a2d. It also applies to v7.3.8 alone.

No patch needed changes, they are the upstream commits as they are.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING and DEBUG_INFO_BTF (so that bpf-ops.c
is built) on two kernels: v7.3.8, and v7.3.8 plus the io_uring patches
in queue-7.3 and these. The patched kernel fails the tests that v7.3.8
fails (napi-test times out; buf-ring, cbpf_filter, futex, read-mshot,
read-mshot-fuse, recv-mshot-limit, ringbuf-read, send-zerocopy,
timestamp, vec-regbuf, waitid and zcrx fail), all from the test
environment, and iowait, which is flaky on 7.3: run 100 times on each
kernel it failed 71 times on v7.3.8 and 58 times on the patched kernel.
No WARNING, BUG, lockdep or KASAN report in dmesg on either kernel.
io_uring/ builds without warnings on v7.3.8 plus queue-7.3 plus this
series.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  2/4 io_uring/sqpoll: report an RCU Tasks quiescent state from
      the SQPOLL loop
  4/4 io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Should not get a CVE:
  1/4 io_uring/bpf-ops: only let the registering link unregister
      Needs CAP_BPF; the task loses the loop_step registration of
      its own ring, nothing else.
  3/4 io_uring/net: recheck buffer exhaustion after bundled receives
      The caller's own receive ends early or returns a short count;
      no data is lost.

Jens Axboe (3):
  io_uring/bpf-ops: only let the registering link unregister
  io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
    loop
  io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Tomás Senart (1):
  io_uring/net: recheck buffer exhaustion after bundled receives

 io_uring/bpf-ops.c |  9 +++++++--
 io_uring/bpf-ops.h |  4 ++++
 io_uring/kbuf.h    | 12 ++++++++++++
 io_uring/net.c     |  2 +-
 io_uring/rsrc.c    | 10 ++++++++--
 io_uring/sqpoll.c  |  6 ++++++
 6 files changed, 38 insertions(+), 5 deletions(-)

-- 
2.55.0

