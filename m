Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512272;
	b=VAqDzrioy+Ge9eYCHfcKHXx7muRWT4q2NICKyLaQIivYBBNap9oNSvZNpVWe4NhMGHW2
	 mHOc3vBJTNyCDOv1paqaQ+ilvIsNsZJVKzBBdaH+4AMdCGRNc9c+ljh2xyL28Rt6jkd3h
	 5CSyC2vZhIoUaPHgJFSGV19BSz8a8O0U9XZtHpHqKYbFJB2NaVTPXbYmf+KIgUDp9IeIf
	 EDNiEjiSTfuto1wYyrurelDHnuqFd2/MNpRCTRRifGAvDK2ajcXa4+Dhu61+zm80Gbt5H
	 NgMYdfm6CAj0b418euCgV4e+elhSO4cx58nA10ERc+aAk1LgvSTCAXmB2Ax9rFsQYQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vURVvdQLnMtuiNEoE4HNpyzuX7vhYs1W6gLvtWkGjCE=;
	b=WZ5wljlr3k4cBN+pP7/yr7QzdFa9ReeBP+3NHDU4EsHLcCoZXMYKa2BI8iUusyLBcKmc
	 mw2GD29LPPantWYvaM57Ni0+herjU/G9tS/5avPpS7trksixxjLiBqYWfrgMb5E4ldhtG
	 Camt/sVQ9Nbm84HL8Ngot2apztseQkT813j2YStB1VyJdwxLfuGM4ati60eeVYUAaafor
	 5eH6PSj8IgkAbLEmCFeLJtvEBRMELnxo6LbFocJCWnplGrdhX7oeWwJtyvgmPthfFuvys
	 k2Lohu498+agYQiKP/u7r1GfjiG8s43dnYho/ppzWc29wHCJ4Dbjb5F9wVZeJaibdig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=W9ZxAQUm;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F79606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=W9ZxAQUm
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-4b190cdc9feso1480046b6e.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512270; x=1797117070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vURVvdQLnMtuiNEoE4HNpyzuX7vhYs1W6gLvtWkGjCE=;
        b=W9ZxAQUm42pXrWnWDTMUvvYOFsUST4N2lA/CLhCONo2GzPlsD3HcNSJMeupoHr4W0N
         YpvBfl+iCGY6ScrwDiUerWKPJw+EgsNr+JpHRlByscDALHYwIwinLUwe3TVrzMX3V7VI
         hakZBOXckbe+/fCiiNpLz8gLxiKQbz3UIJNT33PH4Ti/yVnAJui5PrOwdzDzKNyv+bOV
         Tr5/QpcN0byYtE/Wo86Jx7t4rHdBJt3lIrmvatmS3QxcO1ulB4REnyGbztr5VEN1keTR
         7YbvqDoDJ3Ddk7FN8a67daSKco0xW02ZXFdeFPfNUByY8pnH5SLN3gBtx7MGsoytPLlx
         s6Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512270; x=1797117070;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vURVvdQLnMtuiNEoE4HNpyzuX7vhYs1W6gLvtWkGjCE=;
        b=wIwRRi/yd7I2dmK1TvWFmNpiPAT+8fCUOwp19GEib30baOWE69aRZfAhFXXsEzAcKo
         gRDEnSCx5/pnBgcMn5BVK7F5Ek6FO72sQ0wJ19vPPMZZFZexdtB6yEjWemfdUadrDv9q
         Gk6qUr2BOC1lqh0lEfNUlL/rV1p7prE25Xl3xBmOC66SpLAXMlUxzsmo/4if7eeAHwDF
         jgMEh3nM31OEnM8jgZMcCUVrsLnDXfiMA/Fmtn2Wes4ywaG9nH+pEJEIcXzXflz8l6Y0
         WWtbECc//D5EsZ2hIltiCb0SoqMSMPtXtBv375Q0QzjC0h/9dmTDqs6YwVEprW+Gs+n9
         BoHQ==
X-Gm-Message-State: APuU4Z/nrEP5DdTErSoKJh0d7P1mRmA/cBhwscGgMTlSex+y2hQLwrHE
	F+xVfCJChRhpRsHUxoujPhshrnN93eIaZCAItxgBDv+Wg4/N4Qz1FG3O8Rpo4s0I1tHUvHVPlcm
	qt+DKi7E=
X-Gm-Gg: AZFdTZemsnha5KgglVm2+lVYDgm1CCeloHFU/JVtpA5GICQ9Ezb10vQxJBT/iosOR42
	rAl7oXTvIBd+tc3BD3c3RX6MdhEiztHbf92K4IBeMOsl5BNB/lpeJyrbnbGFHypPweUtb++A9mK
	KgmonekUz4PTZFFfk0CTNMdQqbaxiQIeW5jmWAl6qy1zxFvuOyn4OAw5RLDPcb0FKA2HL3EnjMm
	szR8uBmpomJw8HRZ0vuWB8CXIOdUCsXue9Srv8Ejlods5cAylN7PhEY5rUmt8UkGrAdJmT757nQ
	ay4qEDAiRDbkkfiGGvqicn1Q07fNRdodGIH5DRR9xxx93qHjUeMtxJ8EpDbHd5MBRu1k4jeCGs8
	UqA5p3ogcGWdF8s9D7GA8GszQx/yuefeiz8WWe6vVnC3AMqVcoyPUXfEZ+sJeC/IsiZiiPaOPbI
	1a9BFK6oDYCt0Kn+1h4rW7o3+i78pvwdzmJu2XNnRq2LpHv9kr1Acp1EOupzPYB2SJSGA6feIrS
	Vjl3nR1DMQXg42P4CDJmbG8wfocYRuH5TGV0XSri+58R7J2ibAYt0Mwg+h72B/iTM+6HyQIKVdm
	Hl9cPyDFhRodolV0C86OPOOGU6ytAAOImS5aafK710ucfqsbYZJmWnCG/3QLzGvBvCSA/3ivRPR
	3YrmvL5i05wc2XOM0sKkzMLVUxGxGjPoLRpZip31Bt9LFN3Kg2LOQ0YdKBQ==
X-Received: by 2002:a05:6808:10c1:b0:572:1c6:60fe with SMTP id 5614622812f47-57f207f520emr5753574b6e.30.1796512270249;
        Sat, 05 Dec 2026 15:11:10 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm4163964b6e.6.2026.12.05.15.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 00/15] io_uring fixes for 6.12-stable
Date: Sat,  5 Dec 2026 23:10:52 +0000
Message-ID: <20261205231107.4023506-1-axboe@kernel.dk>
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

Here are 15 io_uring patches for 6.12-stable. Patches 1, 2, 3, 6, 7, 10,
11 and 12 went to Linus in io_uring-7.4-20261127, merge commit
7cd8495c0f16 ("Merge tag 'io_uring-7.4-20261127' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"). Patches 14
and 15 went in io_uring-7.4-20261205, merge commit 29217cb8ce52 ("Merge
tag 'io_uring-7.4-20261205' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

Patches 4, 5, 8, 9 and 13 are older mainline commits, backported because
the fixes are written on top of them: 4 (v6.19) and 5 (v7.4-rc1, Fixes:
4) for 6, which needs ctx->tctx_lock; 8 (v6.13) and 9 (v6.13, Fixes: 8)
for 10, which needs the raw timeout_lock; 13 (v6.13) for 14, which is
written for io_uring_poll() without the smp_rmb().

The series applies on top of v6.12.120 plus queue-6.12 at stable-queue
commit 16dfa5cc8e2f. It also applies to v6.12.120 alone.

Patches 4, 5, 8, 9, 10, 14 and 15 needed changes for 6.12. The
[axboe: ...] note at the end of each says what was changed and why. The
rest are the upstream changes as they are.

Please take these together, in this order: 4-6; 8-10; 13 and 14.

Testing: the liburing test suite (liburing-2.15-76-ged312b3c) was
run in KVM guests with PROVE_LOCKING and PROVE_RAW_LOCK_NESTING on
two kernels: v6.12.120, and v6.12.120 plus these patches. The patched
kernel fails exactly the tests that v6.12.120 fails (napi-test times
out; io-wq-unused-exit, read-mshot, read-mshot-fuse, ringbuf-read,
send-zerocopy, timestamp and waitid fail), all from the test
environment. No WARNING, BUG, lockdep or KASAN report in dmesg on
either kernel. io_uring/ builds without warnings on v6.12.120 plus
queue-6.12 plus this series.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
   3/15 io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
   6/15 io_uring: free the ring after a grace period
   7/15 io_uring/filetable: don't install O_PATH files
  10/15 io_uring/cancel: always walk links under timeout_lock
  11/15 io_uring/net: don't count the buffers of a send bundle
  12/15 io_uring/net: restore the cmsg buffer on recvmsg retry

Should not get a CVE:
   1/15 io_uring/net: don't charge the folio offset to truesize for
        managed frags
        Overcharges skb truesize on the sender's own socket; a
        performance bug.
   2/15 io_uring/net: don't copy msg_name on a recvmsg retry
        Writes past msg_name, in the caller's own user memory only.
   4/15 io_uring/tctx: add separate lock for list of tctx's in ctx
        prep for 6/15
   5/15 io_uring: free the task context after a grace period
        Fixes 4/15 of this series, no release has the bug.
   8/15 io_uring: make ctx->timeout_lock a raw spinlock
        prep for 10/15
   9/15 io_uring/timeout: flush timeouts outside of the timeout lock
        Fixes 8/15 of this series, no release has the bug.
  13/15 io_uring_poll: kill the no longer necessary barrier after
        poll_wait()
        prep for 14/15
  14/15 io_uring: close poll activation race when enabling rings
        Missed poll wakeup on the app's own ring.
  15/15 io_uring/cancel: arm local work wakeups only for submitter
        Early or spurious wakeups of the submitter, no crash in this
        tree.

Andrea Parri (2):
  io_uring: close poll activation race when enabling rings
  io_uring/cancel: arm local work wakeups only for submitter

Chris Mason (8):
  io_uring/net: don't copy msg_name on a recvmsg retry
  io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
  io_uring: free the task context after a grace period
  io_uring: free the ring after a grace period
  io_uring/filetable: don't install O_PATH files
  io_uring/cancel: always walk links under timeout_lock
  io_uring/net: don't count the buffers of a send bundle
  io_uring/net: restore the cmsg buffer on recvmsg retry

Jens Axboe (3):
  io_uring/tctx: add separate lock for list of tctx's in ctx
  io_uring: make ctx->timeout_lock a raw spinlock
  io_uring/timeout: flush timeouts outside of the timeout lock

Louis Thiery (1):
  io_uring/net: don't charge the folio offset to truesize for managed
    frags

Oleg Nesterov (1):
  io_uring_poll: kill the no longer necessary barrier after poll_wait()

 include/linux/io_uring_types.h | 15 +++++-
 io_uring/cancel.c              |  3 ++
 io_uring/filetable.c           |  3 ++
 io_uring/io_uring.c            | 50 +++++++++++--------
 io_uring/kbuf.c                |  3 ++
 io_uring/net.c                 | 27 ++++++++---
 io_uring/register.c            |  2 +
 io_uring/tctx.c                | 13 +++--
 io_uring/timeout.c             | 87 ++++++++++++++++++++--------------
 9 files changed, 134 insertions(+), 69 deletions(-)

-- 
2.55.0

