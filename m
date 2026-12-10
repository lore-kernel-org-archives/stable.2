Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873661;
	b=puaYDqHBFb+YCWT8KsZ6mKZnSAX51kQy9+wqWIySk3CMR0CJ8lhyeWNl3u6IwymcuuXg
	 UsabJvah3W9MMdxGvDpwp+QW+0orVSoawF61nYUc/Bfo7ebqstzCixFyU0Xq48kwnQcfW
	 /MIq54oTM7ukTKUrkyy6c6Qk56eHE8gRY7ANzhD/fpi3KAlyk6Vuu0bmV9aBVimaZDkJf
	 rrlsh5OkZHryX45BXYj+McNaSFKf9ryU3U1kL6AD5alQaCU1h/WawcPPl0HLJK/v5+fX5
	 EBkFT8Z8C72Fe5gZEelLTAiZMIqB/n6IIHVQMCTtRnL4uyXOyiWSuxOe/Fsbd0Gk2Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
	b=iQxrPAltHR0SLbiFLGhhU4+zmw3L9KCETttjQGDqnpk+xQBlIm6e9l5v8giebbgxzcgo
	 CUIR3BYeaka283mSSXmRS8/4wn0CsVrQSYMc5AAiJfndee6gtgaW9yZwA9L3eUYx9bA3e
	 Vne6y2O1K1ddhriDZCuQ15ZnbEyCUeWiyiiLaji3ej+G+OGcF4TgbkCzFExRBJqa6TYCi
	 nsI4c2DLpdb86kj5tYhGaq6jbXjlud2w2L26cOh3yvzpYu/3hN9ElDrt2FGs3NSbZg4j6
	 b6JZJ6ID3wglnQbDEcl48nl4aucHg4zWxgkkVWCh7jRvJsrdncR/LE1DpZXygyBt1rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUvLc1Dj;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C47606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C47606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUvLc1Dj
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f3f8e00920so3010415ad.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 19:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873660; x=1797478460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
        b=SUvLc1DjBLi1HtYi++LOCDGq5vbhFMe+naCkOO2bPFSd7dd2ybUiFS+DClwgfTzR/H
         osb9wVwhSUaTp6s3RBJfo9oU9CkXvy7X4IvP1svYpS8ZYSG13/8msSbAbrJWWHxWgoJs
         RMpkFxv+I6gp8Jp/G4jr5kTEF2d6Y8tYnml88dCT7Y0m20+zib+F+M5yFqhGxRtkN+9B
         PYdvaQIcEFqco79Jzl4pcFCCxAVpiOyjYkulsvzpUsOIchbKAL2gENZd+ecPDlhiV1U+
         1F9XINuztyJ0yeqJJUQz2/ZFN2EA237906a+Z6AfCkzhODzPraA/wnc+GziCAeokpGQN
         9afg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873660; x=1797478460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
        b=xOwMg9X7uWBo+4IZPmvmHty1/2sVb2zV3h1wBtvoQu5CdcltUVlYa1Nu6SD7kzXuXe
         RKSCW1UtgqgRg/zFva1k4OpVbjEv7C3TuSiSb26PehoILjoQfzZX7NEJ5zsp7SqHO+Eg
         ergOHEfTeNZdrxQhEcawi/GgLXskwtF9fYJXhajqEfSxe8q2BINh4PIt2bZQjGiet2wb
         P5wuflXZso0Ub2+7lLRtRxd9YdODMLe5/mGMUaKDDbIpaOWyYiL6MxQUxssasqc0mTbD
         21TA4YvgQz5KgXn9qI8ufVG68AMeh3m/DIILu2bXIs8rz6EWOHzUI9VecUO/2jiYzAbz
         pA3Q==
X-Forwarded-Encrypted: i=1; AL+hErF8udo6i9Bo+lL5nrqaInFLR1cR+uPKtUCfgeh84bsLs00Os3guX8ZUhcNGFED2m+LtlRPxH4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJkewdk9vwuE3tataGksvUlS4i3A6UV1FaGmimYQax8JxhHPyp
	VZUdxEW9EAqWawRWE6/my5YnhHH4lUeKEQ5WQzZR7q9MACCcEwUkLfYk
X-Gm-Gg: AZFdTZf/BD1QvCrhgiW9P3XGBHHOt+gdjRC0TN0rmT3liHvLEo1Jm6BlPBonLGCOJxn
	gmC7ZbJswWjfm4+C0UyqH7IBwqxKO0Ermeckew2EpDE7zy6+udkogtSflvCUu3RoXLSbLKtVR0Y
	A2qHcVBeo6KGwcNt+bGwYIRlrOk4glvohSJvN0fPob1a2M7ux3leJmzelNBV5kKzIAtFNKCGFuv
	7tEzTzQs7ZhwrLX9FXcpKzghjf4KgCX6EpT4uqCSk9I79dSKDgn2dcLZvxIQe1XuQp6cfLTXwjJ
	/xD0cYUYYH7uqN6LChk9ICO9VT/RLIT0bb1ipjodrl5H1ee1E20E+Leieqzf3GEriBLqENIuAIX
	24fB0zPi2GeuBZg6jUaRSrxWSYvQvSLMYmF+vqzBoEpCN863Hfm7NRHvvmOgI7fMDnpK+9onCsb
	XL03UZ3TDF4BTe+NEc47OPuA1a/AGJmDAv/QoyuxyndfCO7/Rr4Nq60ruM5ycawkQeFu3TrdYIT
	+/HLNVMN0ygg2Z3xBrcgcX5Qzd9fPaXPjV3ZheVwGfz2L3KKVfDJf2/K24XDZFLE+Q2f3qoeNbI
	WJ/OxqYm2JCAC5S0difYfjdLsovdVWl1oBWH+AcskhcUUudbrEbHhAwZNzPnNbORDK9deA==
X-Received: by 2002:a17:903:2acb:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f457390430mr9808395ad.42.1796873660071;
        Wed, 09 Dec 2026 19:34:20 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3347a3sm28479055ad.1.2026.12.09.19.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:34:19 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: david@exe.dev,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] fuse: fix data loss when writeback races a write-through extending write
Date: Thu, 10 Dec 2026 11:33:39 +0800
Message-ID: <20261210033339.501928-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
References: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev> <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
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

The deadlock sashiko describes is real: I can reproduce it on v1, on
x86_64 and on ARM32, but not with the selftest. Its server does not
answer FUSE_INIT with FUSE_BIG_WRITES, so fuse_fill_write_pages() never
builds a multi-folio write.

The reproducer is the selftest's own server with FUSE_BIG_WRITES added
to its INIT reply, nothing else changed (no delays). The file is 5120
bytes (4 KiB pages, so EOF inside page 1). One thread loops: store to
both pages through a shared mmap, then
sync_file_range(fd, 0, 8192, SYNC_FILE_RANGE_WRITE). The other loops:
store to both pages, pwrite() of 5120 bytes at offset 100 (page 0 to
past EOF, still inside page 1), ftruncate() back to 5120. In QEMU (TCG,
2 CPUs) v1 hangs: on x86_64 (q35) none of 5 runs of 15 s finished, on
ARM32 (ast2600-evb, Cortex-A7) the one run I made hung. The stuck tasks,
from sysrq-w on a later x86_64 run and the hung task detector on ARM32,
are the two in the report:

  pwrite:          folio_wait_writeback <- fuse_perform_write
  sync_file_range: folio_wait_bit_common <- writeback_iter <-
                   iomap_writepages <- fuse_writepages

On v7.4-rc6 without the patches, the same test ran 5 of 5 runs to the
end on both architectures (about 11,000 writes per run on x86_64).

For the data loss itself, passes out of 50 runs of
write_extend_eof_test per kernel:

                                  x86_64          ARM32
                                  base   v1       base   v1
  extend_beside_writeback         0      50       0      50
  each of the five older cases    50     50       50     50

So it reproduces on ARM32 as well, and v1 fixes it there. I can send
the deadlock test as a selftest case if it is useful for v2.

-- 
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
