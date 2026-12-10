Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910646;
	b=M3TQfCKVw3soYXZQsUwsSB9og29Kqax3ZoZHIMxAmwWRdUo0RZHu3tcYJZW2cJEGzbfh
	 J433ZjMHFJOvtJSnhNwM94tie4uGCIF83lZ8ZPaQ8zmFWGFJyWRSdFm9ehM3gLOGAxMRk
	 GrL8npVNGC95bSvB96Yoq/XueE6FLaZqbnOlwK99boUFLiUfUx2t0iyw7I6S3KqLjfDsv
	 4YDFsTmSrT5XsX/Ih9LtUS6ogm8ZoIBf+BJQAHOzqph0/l58Ols8M7HRZ10vF/Ms79gAt
	 ZOMl2ttpk8A4xR7Y9tJfmKSkPqdKXkMv44jDn+QJ5fDJNHk6E+Va5xaHYPLnZQb7wNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rN+rDgXOt3rInAYgKKxHSYyoqIfOIdpRPWAT4vDYbLE=;
	b=X7nZ4eC/5KxUxhR/HrsbRUsIARaTpPEMH+FxxBSal4z1104Nm3fCIGeENsGTWtC5GuZp
	 9fphdb9AWXRCAYn9Dm0COB+qnDs7tUUXQ1/Re1MLYhMSQUDeTEea0UbPtT/3vSCL/njGr
	 +wtn3gVk6/07w8rb8JyOvr0ZzKFixlPimHxDUUgFsKGQr58vhEgxOfC6vJbqoNWvart+c
	 dKJoWXQFXHkQpx6rbv450L/iJd7Kt8jvfmUy4Ip/0nbV/lMOfGh3/Zdeyvq93BH7BV4vr
	 v1xEhdYEFynRBGWjO0lAjeDKUhZHF06AzSkAmeFLzudL7goQ1lk0AgenYOo9bJoNpDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BjiUhKYM;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C338B606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C338B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BjiUhKYM
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4d113bb814eso978918fac.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796910645; x=1797515445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rN+rDgXOt3rInAYgKKxHSYyoqIfOIdpRPWAT4vDYbLE=;
        b=BjiUhKYM/qUSAApDfn2ketgTD1j1R7urJieGdg7Z+j5qEWD8wa3XMgoSxmD+fNTQhj
         sE9qKWeed/8CzBM7XGEbsQUk8rdR6SpUcjXqwKLSEI4oNFIwU1t0bLsLqxjpFMZsLGsn
         xvLn+iByPCUTRV8/XCY4PtcicFFxwxqh8++t0UTsJ5tn+3TFbvKOobk7XXDfv8QN7eN8
         vS3gfP/MwrVMWMJCIImchcRRd0OpZ9mka28+Q49JlRKhCUuoDtzQ8NZAzFQ5iyEgsLQv
         XkMX2Lw39t/4yzWKfGQFg4FIool25tsu372ePumugPXB+Ec1063pMhvigYGgXcLyASFk
         74QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910645; x=1797515445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rN+rDgXOt3rInAYgKKxHSYyoqIfOIdpRPWAT4vDYbLE=;
        b=guJlLFFyCLPsUFTwVjy/44X33AtGNjr8smmKLrooDVY/lW9xiHa/LYRtnqXwznauNc
         v8s+lAZeJvJqYV5ouY6TaLBrO3/3tFdhENAe5TEp63oVRyY62WHs3pwwh0Wi3ArUvPBr
         ZxKI+8NSBPH4U9pbf+vBBFLcUub7bBB7HVgqrKOf1aoQkknv0rKD9fP/DtWClqmZ9jSN
         udwHhb2Le8NHhUoDWSlPdUhsCpNIQ7XEWcG0c5KyFbUZSwdHE5yI8jvIdl2vLKMgoQUJ
         sWseb8reFaomTzWTOtpoPO7w4K1yiDEyCGL05b9CvR1mvPcrMw0FnvCTA0iJCedNS16L
         iTwQ==
X-Gm-Message-State: APuU4Z+6x6tkMDsmm7GSV13WRV9uLgNRwR/nFOgecpYbJtq6cOO17gOY
	0LpQZUq62WonFuz/ObyOrknTVD2oiIf9PySIu/BtI1i8jmDnMHMr5tDRJFohqDQaqpfStZlARX3
	LNgLf7d4=
X-Gm-Gg: AZFdTZeYrR6IH6UYDT+UbnpnYMGQvvEixheQCVg1fi+cLqwWkcxQimqY8NR7h/E17Lj
	xuOrCugzVkFg5+r1hEEAoV/mDEJnIV0/gZhxFBmp0rdl2rZkL3G6Jteum4XTfXmRyDjBjIrsLum
	HUWhpM5zFMzRftEYfw7YI5giBCylF+gHQ9YQkds1VyTWI+Bp/SVvS09KqSCqP20OeUQs3fEJ+EM
	QspiOzdwKI3k/GMTy7Wzm0QsfhkKnTgQpx4Pn+8/j5MQ0ucJQm7jctZNDgoh/jXSK58FhMdGn/g
	RUnQ8wtaIcwioF6qzDTiYks3QJWdx/R9jsUB+/uVS5Pkt6oISuX+Cu9vzc+HH8rexvCnyAOWZ++
	5pyL4UTDPNT2QVK2njHss8NpSMfN0zgSKtTlO4wwdC6PLNRw+ac7uxaII2oSOYPZw55YTM8aoHZ
	GSCBgkYZB47fpik4FYeuwa6riORMGxi0fuRZ/GQ6CDAyHksrMhrgsTe26HspFl6+VNG6lb2XutG
	n0iayUHH5pxM8QtoWjDdZJweZX4TPdg5iuo7anpUEhmopHGhyCaq5HoEqk8S8lAeBD9iZoiV463
	9LKct1GmHTBJEq33iwdlZPE3oSYyJifDJBneI3kL7FhHasqzozSN7onps8bw4/qhSBEzPHhxK2a
	XSIKXw3y2bEwHkErEfRqW6tvlrJRRrqfHm7zZ
X-Received: by 2002:a05:6870:3191:b0:49e:241:600e with SMTP id 586e51a60fabf-4f7aedfc32amr1808240fac.36.1796910644653;
        Thu, 10 Dec 2026 05:50:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1030fedsm4241446fac.11.2026.12.10.05.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:50:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 0/2] io_uring fixes for 6.18-stable
Date: Thu, 10 Dec 2026 13:50:40 +0000
Message-ID: <20261210135042.1301374-1-axboe@kernel.dk>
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

Here are 2 io_uring patches for 6.18-stable. Patch 2 is the fix. It
went to Linus in for-7.4/io_uring-20261021, merge commit fa899d500a0e
("Merge tag 'for-7.4/io_uring-20261021' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"). It has a
Fixes tag but no stable tag, so it was not picked up on its own. Patch 1
is a cleanup the fix needs in order to apply. It went in
for-6.19/io_uring-20251201, merge commit 0abcfd8983e3 ("Merge tag
'for-6.19/io_uring-20251201' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v6.18.67 plus queue-6.18 at stable-queue
commit e962a576858c. It also applies to v6.18.67 alone.

Neither patch needed changes, they are the upstream commits as they
are.

Please take 1 and 2 together, 2 does not apply without 1.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was
run in KVM guests with PROVE_LOCKING and MEMCG on two kernels: v6.18.67,
and v6.18.67 plus the io_uring patches in queue-6.18 plus these two. The
patched kernel fails exactly the tests that v6.18.67 fails (napi-test
times out; buf-ring, read-mshot, read-mshot-fuse, recv-mshot-limit,
ringbuf-read, send-zerocopy, timestamp, vec-regbuf and waitid fail), all
from the test environment. No WARNING, BUG, lockdep or KASAN report in
dmesg on either kernel. io_uring/ builds without warnings on v6.18.67
plus queue-6.18 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/2 io_uring/memmap: return bool from io_mem_alloc_compound()
      prep for 2/2
  2/2 io_uring/memmap: fix non-compound alloc fallback with memcg
      accounting
      Ring or region setup fails with -ENOMEM for the caller; the
      short bulk allocation is freed, nothing leaks or crashes.

Caleb Sander Mateos (1):
  io_uring/memmap: return bool from io_mem_alloc_compound()

David Wei (1):
  io_uring/memmap: fix non-compound alloc fallback with memcg accounting

 io_uring/memmap.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

-- 
2.55.0

