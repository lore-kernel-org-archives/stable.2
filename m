Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553557;
	b=j0DijANjIT8R5uK0xByG55yTGTaIQA3Hi3LTU/N36+Lg7uFNwqzs3VPR8ZDGvL9KgZy2
	 GqdsUwEY1fc1jyK9Z6TmFwVXwBpqyx49g9OgaSEq28qSwCWAi9J7XudNkBfQ3F/dEQUfr
	 TLLcFQN5iIJQBzP534dCvY+gK2BJRUuZTzmyzr0BMq5ixPtrnQZZsqoBC9jWI9EQEk9Cb
	 aQ5px84hoyVkynqSTnfXQGUgAIhfTL92HYC/oQnUcTdRrWmoAHgwHzsniQstU6EiNQxGY
	 4NMDhQvYN2MigPrNpEKAwvXR2N+OT7NQGB4Gedu8wefDdsCH4t5E0qKETrtIQtlPNkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eE24Zrwl+Bc0t4EnnKm02tprAyuOlOoXDHvPNIORwSM=;
	b=ET3d2t1N7ItsGNqY3UGoSeWUxU58ge38wenumX5bwY8mGSr+3DcL/Q6AVpV5Gk3jvOa3
	 IyhJKn2wsd8hAWF50HxdLQ/6joVsLbzBr8rC0WXIM94kbKEoUi8OTT/No+YUNvpx+JaR1
	 PWdZ2CpIx2+5LtO+R/WoJNzkc/ByVplZgU1CmZDS28YUiDXTyy9dByoC/Xf9wWTVDcF3b
	 5gKRI1gw78jddMugfbQGoaokgsHV7jbSabezUqKhZX3++Pwdt2/1IQ/n0oEbcLWz3D84H
	 fPTCtUnKAUhhfrfwsO8CCE/CDSJkFT0/duTqd102cxCSDxj5blIQqymgiwtor1N9A6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXjVByiv;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B11606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B11606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXjVByiv
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f738ca2c22so37418125ad.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553556; x=1799158356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eE24Zrwl+Bc0t4EnnKm02tprAyuOlOoXDHvPNIORwSM=;
        b=eXjVByivsJs1NsBPYQCfrx+LpxwmKJ7xViipsnB9m0sQLLRaGimJmYYRRVUr+gzX2j
         uSvum6WjlWA+APu3Fglv0NhIkguIvZV6LVu/ws2xPJDK7AEznA+Ibj7Jih6eV91bBb6G
         1QUlYkxInoHV86FCMjxT265hN6sPX8dv0JMyqiKWgOuVP74bS6pnmN1A0fGWhUdTgQnq
         /MSNDa1dbtRqRDWapEbVHwjFsBsyHVJgYgMPLIWItk1ghkyYUq5ubpnXxUFvDBLA+axe
         e0sjlJYjmhAhlwpMrV+G/Urjwe1w95ZuARj2O9i82YwhFAix+dLxufqmHll6S1IiYJ8S
         vKQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553556; x=1799158356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eE24Zrwl+Bc0t4EnnKm02tprAyuOlOoXDHvPNIORwSM=;
        b=z2KZ0zBwmNSnZbNCsRwfC0IjfrLukC3TiCrN1i8blLCwzMypDpmEHih+x8Jb84NUMh
         PtWCl6UWyMOKQi3eYRhxGDWBeoOFpmH9VDPZY/80S3dVCX+so6jub+l7BR3//t0jV9pH
         MzT1mKxLzFYF1Fhan9lrVtiurhKdXai9Gn3x5x90KCcq7+MfKRftIyxXxxPYcJ/50o9P
         BMLlxINCxKxSJ6d2hKip5i8swx77fi5ZRIc5Kova40UpybqHEWBEvl+t3HUGbtuiscxe
         wH8+JtpN5kVrNziYuFShciNCstOuCo2FkwA8arLbrRyELH3qmA9Mwm62JBmkeqmrN+KM
         KHGQ==
X-Forwarded-Encrypted: i=1; AL+hErHBN73WkFLzy+nZut+HKjJravjXDvhbzROoP/HHePI9wrH8mI3WyJo9UQz3ahcWqGLKZ/YQMFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDsvXSapqczGIELGjdICa71WCHFjJzCVSgRcmGWr7VOACbWOE7
	12IdHMuwQItSM+/89ZwQEM9dx71f/Xbx/8AiBxrIxDxj0LqUO8BPJzAF
X-Gm-Gg: AZFdTZfOrhJHrQEd6jiRQnyy0zDQRkE7L6UJvNw5zXRARCJ5zWeuNaGCt10E8Dg44BR
	i2QlW/cN9FD89x+wye3VlIZ50nSRsiEuwqVqwtQS4Kgg/A4EeBp0pyJBpXU603FYntBZ+J2bKS7
	elc83TbT8vHzMkbvRgsohdSjr7En5/u1CfaOg3jX9TtoBMOeCES3byblk9A9ChPo/L9tWq4bAva
	cKwTS8RjMCdwZboBBDYhiaJXWuse2YgvKnGS6lBKxJauZDmWSUlQFNIGV5W2wjGpD9R7X8qOgDd
	seoLHZq8JIJf1GMeF9h6lDqAG/jmm5DuhoGRQbzeKOMfv4JOsbtyRrACVaXgsdK0vNtNEmb3mH3
	nU+8EDAKcVtQE/wARLuBxiIJum8PlO4QheCROk4I1TTskwiQp1ZGTrqLtAh1lBvG2+rdVhQrvW9
	Enls2RyXRtmh8FFUIir8EbnXmR0mzT/axnFgMbH6uFOf4882JRaIfZbUs08Hv38LEpQUJsz1yDV
	aBgcpZRUqO3xYHivH14CHgsOxtWL1rPi4tgoTE3nzfc86B3TDlyJTiptVAfVE2tIKLVfkPbS30X
	oGTNLVGKXexv16igkyER/hqhwje5ms0lLmFf/XJUcDfrpo60EuFvqo9Jy42b9T/ZsF3L28R81oK
	8te4CdIRSAsPI
X-Received: by 2002:a17:902:e80a:b0:2f7:61a8:1092 with SMTP id d9443c01a7336-2f7723345d5mr186745725ad.44.1798553555879;
        Tue, 29 Dec 2026 06:12:35 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm176808625ad.74.2026.12.29.06.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:12:35 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v10 0/2] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue, 29 Dec 2026 22:12:28 +0800
Message-ID: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A write fault through a shared mapping can move the initialized size
over clusters that were never zeroed, exposing old disk contents.  Patch
1 fixes that.  Patch 2 covers a racing O_DIRECT read and a failed
write-back of the zeroes, at the cost of writing them back in the fault.
Patch 1 does not depend on it.

Changes since v9:
- Take the invalidate lock exclusively for a fault into an unallocated
  cluster larger than a page: faults at 64K and 72K of one cluster could
  leave [68K, 72K) unzeroed (Sashiko).
- Rebase, use ntfs_emergency_state().

v9: https://lore.kernel.org/all/20261215072605.3052861-1-zhanxusheng1024@gmail.com/

Tested on ntfs-next 13d932dbc211, 64K clusters, free space prefilled.
Four threads store through a mapping with pwrite() and O_DIRECT reads
mixed in; files with old disk contents after a remount, of 100, in three
runs:

          base        1        1+2
          68-71       0        0-2

What remains needs pwrite(): without it 1+2 gives 0.  With writeback
forced early, pwrite() alone does it on the base (10-18 files) and patch
1 alone shows it too (2-6).  With Ernest's delayed allocation v14 under
the two patches it is 0.

The examples in the changelogs read old data before and zeroes after.
mmap, fsx, insert/collapse range, aio and O_DIRECT tests match the base.
No KASAN or lockdep reports.

Cost:

                                             base    1       1+2
  63 stores 1M apart into a fallocate()d
  64M file                                   16 ms   327 ms  420 ms
  16384 faults into holes, 1 thread          1.5 s   1.6 s
  same, 2 threads                            0.96 s  1.01 s


Zhan Xusheng (2):
  ntfs: zero up to a page that a shared mapping makes writable
  ntfs: write back the zeroes before a fault initializes them

 fs/ntfs/file.c  |  93 +++++++++++++++++++++++++++++++++++++++---
 fs/ntfs/inode.c | 105 ++++++++++++++++++++++++++++++++++++++++++++----
 fs/ntfs/inode.h |   5 ++-
 3 files changed, 188 insertions(+), 15 deletions(-)


base-commit: 13d932dbc21119703cfaaa79a6829880738c23d4
-- 
2.43.0

