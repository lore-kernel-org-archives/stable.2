Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899621;
	b=ybaeAg3IE+XfZfLCALqXdOZfDjgMZ3Zcteq+3tCRbMl2I6uAJ00JRwctBxKWhnDlgWlL
	 rXy41jaW2zRW6EPVMl1DDyofsIRpQ5hpI6+1joER0r3tEPmtd/xhz1VrF8a5x/UvGG1Tu
	 p6TsQyouc4g4uZdoF0lYlEBf62lDtzt3eIpVn5GOhge2AvzPCgmw5+ExrspUwQQa0BAp6
	 vFv19ikgppLzyyZ49NbTL1TuQtdGzIB8nAe4Uv0S7kIfaRXS0rUAcq1a/ZtoKiT4oHWqG
	 Dh5q/Hwu1SoOCo+L7bnbXv4LoOJrgX4OVqpsbXQwKsqhPz/58EX89Hmq2pgQyCM9Tbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
	b=vlFJ3YNW4L6LL6lig9kT8+G/v60Rwdw1FS09YkBDxS/gbP7lFGSPcZlByE8wYiHQ0wR7
	 zOVBwWM3bzfMekRCIx2Xv436hCizGLkI7Y6KHCuIe9fhJP97Cdo7lFmNjyK508FV+73NV
	 4Jp/xv26YWkP2PhBq1nN8QIR6HXA0aCIt+ZE8G0aWAIzQrjoQCVdRMg9cxP6J86px8662
	 xfDtYJl1r53HgRlQNDsshMC1VcIqdplG2cfi3PNfygBDwAozb4nrcudyK50lT/ObGM1Gm
	 HCSkbpjR9spVvYSrpJh+pdg9mldJgkHe4+hHc41k0Y4ZiQqCXIwzrm0rblzv19cXEdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0omahgN;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EC2606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1EC2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0omahgN
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so956640a91.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899620; x=1797504420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
        b=d0omahgNTlKmhAhtT7/FaiuKnAlspgVPd98zD/RAU4f4MxBvf9M5wHYylwNM6QGFua
         NptQU4t3AawJCGXKFaPQKkix0JLixVcs9WQsmfKehpST87SHvdpccnhMZGsUSZlja3Ks
         5gBedyc7t8N6lZZqHDMjdD4VXC6iDXwInEH88X3y2Fr4F34evDrxchmYW17fVmIrCvZu
         OmzRb/Eus/8LuyAgGEyZKboLjkxdM1gIWPdVES8yLc3dS6zGAgEwipJpQ3vGFsBgrCv8
         AbzU8eXxBdJ9pntcw0YfzBEa03BCy1FUmAm7iGFDG3ZVyJ88zJHW7Xxk1exhagoWIh4V
         igew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899620; x=1797504420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
        b=x5/MWPmnB/fgmZlzUwj64pY0lrnkNkJM0hiLqcbDHzgo5jLKZAF6VKrrqNGXTaXWE+
         07KOGethbbRGTw8WNI6et8G5oX1Cku0/QVeuHsDREY+ru+WvDP9eHju6MtAIeqwQHnH+
         9J79EFeT67YOBbrys9CNx1MD5KTwu5ZM2QKkvVZSG9HGtRgZ/NkeRL6WFex5Dc7CyrVW
         zUreeeh2W8Nb7PgJjdqfCi01kEyRx/R1tNkB+BT9ycPP26lGINO3iSuyaV00Llihw/co
         YwWJ04Ip5OOfWAM3QA63M1RbttWnIBxJpyCjy+EXgG5M4XL+GE9wtPNaViemqjVLCDHW
         TKug==
X-Forwarded-Encrypted: i=1; AL+hErER7f4T8n3JWpoNFrPSlal74cX52m1wcctzPAMn3cH5bYZkErmqWrjA/MjtHiq8tY1XTz2+RyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi4aIdSDNa29CJcB921XdMf6D02GDtIcXfD1tXIcy+lZYnOLdO
	kINQcBEbw+rw8bkGIgiFC9m8k2/ug3oJXAa7y80n7QIg6258Yvm2pyO/
X-Gm-Gg: AZFdTZcRNnkCFZsFUQ7Z5MB3und1oZBGZBCO+jR45zeiOvFKHnMMVBOLMZub6kc86WF
	uY0OpMom6MGC8HeJweQotslh+kGqNQgRscuxYx3myp7R5uB6RbhfDT8TlWAiI4VUYZbLP1LpVam
	qehHr+NqOg38s0dyKG9tRo+HZPgfVUD5va8cpiGMnqdifrjTUa6aH7MVBHhjTzndRSt+2NdeJbU
	v2WVzTV2/2GQ7HnP8UIdw3vmzRkRpVrvcaJOTSeOCCOUnJcPz1O5vlsCr0Y16N6Xjt74nQDJ4cR
	W4j5ILIkFO1yHDCutW75O35pg3TIv8TTuXCVuRincbG0dd5HVM+D/lyJKcI4NDER4R3YMiaCsjQ
	VfH6VPoEECOU0CVHQubtV9i8edBdiKvhvdGRMAhR7dh02ZUiBrJKcN0SVaoYwrVadUcgJege91n
	duK+e+WRX+Lsd8gkMIVKsVkM5VgZOl/IoP7ucelvDZQwRS9sOUd0awVTuKpkMuwwe9+mhz1Rli3
	GXtodGububLGdYWU6WZeylv2R4kMcHUsGYZkNYQQrNktHyE8UUekpDnmhkhowgDw4CaP0FO/VIN
	W/iRZmSBXSiGooSx/73xcqOaCGe0JD0uEKfI5RwjctYCnJ3MJPZlIW0SUzjGBPENe0A9sfxHv7g
	NuDFv6Es73Pr/yzg8
X-Received: by 2002:a17:90b:562f:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b86f596ff6mr5094674a91.19.1796899620027;
        Thu, 10 Dec 2026 02:47:00 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a055f9casm2932479a91.14.2026.12.10.02.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:46:59 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: David Crawshaw <david@exe.dev>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] fuse: fix data loss when writeback races a write-through extending write
Date: Thu, 10 Dec 2026 18:46:20 +0800
Message-ID: <20261210104620.2316004-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
References: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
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

I ran v2 on v7.4-rc6 in QEMU (TCG, 2 CPUs) on x86_64 (q35) and ARM32
(ast2600-evb, Cortex-A7), with the same kernel config as for v1.

Passes out of 50 runs of write_extend_eof_test (v2 version) per kernel,
"base" being v7.4-rc6 without the series:

                                       x86_64          ARM32
                                       base   v2       base   v2
  extend_beside_writeback              0      50       0      50
  extend_beside_writeback_multipage    50     50       50     50
  each of the five older cases         50     50       50     50

None of these 200 runs hung. On the v1 kernel (not in the table),
extend_beside_writeback_multipage is terminated by the harness
timeout on both architectures (one run each) while the other cases
pass, so the new case does catch the v1 deadlock.

The big_writes reproducer from my v1 reply (two dirty pages, EOF in
page 1, sync_file_range() against pwrite() past EOF) now runs 5 of 5
runs of 15 s to the end on v2 on both architectures (about 10,400
writes per run on x86_64, 4,600 on ARM32); v1 hung there.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # x86_64 and ARM32 QEMU

--
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
