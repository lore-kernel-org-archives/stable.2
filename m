Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401548;
	b=jIl8L1h3EaZjOZf3/l2JrmjslJziTtoAF4dlEDvH2ckvVvSh1lVZDJH/UJSpdSdo7xPi
	 lMnVIUoBZxF0wX+FCpu18eN1FNHIuLUmPU4Lk+8M7MzqiP1zGfYXPqf/W+ecr3/BdFnt/
	 ahGcA0FK955ZRxl2NtZc+jAZH8MR3Tj2ePNMrD4+cRRJuukC2XSUnuWPXDdGbeZ+8ZVyU
	 t1P7qLPVzjqbmXM7YM8Yjfrl7SwzL42/oGdfQWNjS3JqINdbZCg7g2MY6VDiIpjg1xElH
	 PbHazMuxwo+7Qou7axLd6cExYIAapXrIM4ud7rFwh8altgL7w+SymiuAb7+kX+YwuCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oT37f8+F2nA4H0pBrS3evVNbp3OkjZxjEOi1xNLTMRU=;
	b=eUttzRbNpQERdpzw33NLgRmB6tVEf7o/IEbKdxwJqLzTsU9ePMPgQkBLwOx6NZMcEhLj
	 FCr4iUBCdToUvfaPWo2J0S+BkZDZCZD0U4Kv5yWrIuWNh/3CDDV7uIdu8fWSp4WQuO2+e
	 ZNB06uqjF980R67wyGIVKlsSdFhsbQOU0JkCOjR6G8/o4g7g1D7rKDpH7+Ui+f7WSncfg
	 TC+RBuUBX2S5bUIN23EylJ76W0V636WE9DAuvIc1mBMCircuYC0hE4/FJ/cX0/NQ36SBQ
	 ad1gVwtzkj6OZKyFKddHZIPmCusQR6eHBs6F2UBUmci/QZqxMQADqpE5UQoi0JYHBbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpJd+jMU;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B82606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B82606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpJd+jMU
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94a08e4f95eso140471185a.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401547; x=1798006347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oT37f8+F2nA4H0pBrS3evVNbp3OkjZxjEOi1xNLTMRU=;
        b=dpJd+jMUlcHAKlhItGvwOaoUQOyy30va57MnFBw2YW3OqYPb3OjpPHyWGtxgmWOS5i
         OAbmAoXS+HezWS1BsXv3MPY83YgK5Gecw664FtJ4G6CoOslBchqHWnr7D2HIBgINocTW
         EuLhrLQoMOTdASN3yFZ75lsah6n+/LbAUgcEWVK/IPE/dZE5FslvqJEsO61i7i9mDryL
         OxFwhqv2QXFdZWiDMo4YLKVacreVhFZ5aQaThECFi+NS3SbEuD2g+puindIfiiHgjF6q
         8F7q8YZUUVnJNR0bjQzCcyZ4Ry92dFSSrrgEgGnlCKbE2v3rtS83VVgijzydZqKRiOpt
         rV0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401547; x=1798006347;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oT37f8+F2nA4H0pBrS3evVNbp3OkjZxjEOi1xNLTMRU=;
        b=HYSiJ2cXkXJbDU4tUhhFoL//rXexPuBbsTJYfSNYATsCqTzIzLz5C0r5nrc1pU8PuD
         5UoVVpzzMXr2kb/aV0BaST8LZrIuwp6D/c2Llljsxu+FTvZJ65m+DJvcxWz5qoSVddBv
         jtGwaDN2iMB+dyw3GhEUaIt5VjZae6U3/BqV4jCy6y9DOnmV/v6TMEWgcH23kg4j2mgM
         WUVDgJFncRb+xjM5L8akvYOU779y+fe9NtOqVTUBqGExRwbuulnkllWy9WWF7OhYvuj2
         1sm+jlQkLe40t4i6oF883C8iSozKEn1edCvLJtlogIabj9wKRGg0PgJIrnxsVjnb8jlO
         hfFw==
X-Forwarded-Encrypted: i=1; AL+hErFA1deVEDyk0t7+TLHv4g1CuvDIRO71lCGJdmkxfHoeocpCyR5uZhMpprREFCLtuz0VfpOEfak=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGwU+pt8BDmDhLoVLAU7tHpVL/AT55b0M4pvp6iEFm1BIpUvW9
	ggZIDisi4zqpgw+kKf1lVye8HdeK5OCPMGIt/e3jJ3yF5qKe0KPq5b37WapCkzyFno8=
X-Gm-Gg: AZFdTZe4U4Qf3y8V6NUSvzALTqWmCjV4rPn7t977p3fqSJqnoSvUv1lvYTRRchNN7cR
	jJN+AGAGCBmMS8w4CsJ7UwFgodKeOnZa4PH7I+NVAmwlButbNt0x25jheMKr/a4Q4xlo3ui6kzq
	8c+URlNp8sOkgd5obv2p8shXP9vv6++niORaRtWDt2FMbYCZBshj0PI3ndueBqQIk6hX+TOedfG
	GKTluhMXchIdxv59RqdkK1uXr8BlzORtjHgH6/Y70x3uiQuAVFiHx/U8YKPpgivvzALZLhISPW8
	wVNYXE9Og6DYOa000+awSYrUpwHr+AwY+iucH5ebjbcPynnvNv/1dZS5p6cVCqS4Tr1BjStCy3h
	almYgFkbQr3vN4SVPCdlP5KewPB7Ec3mdpKuT+PmYmBlrigTuZnzKgg1esnGBnHQelEZiJngG1s
	0/bbyatnysThs3K44SNdXH3ZJmvLc2qwYmSvhfXbUiiqMO4au5wf8dXpFAe4E64piHwmkGdu/Nd
	BQH18fM13KBtpkAtVJ6J5Ctp2MVnoXvjIw2wBF//tC5LwsG3hW6r/GaMjQgySLT/eecPlpnQb3D
	wHHqXZ70EKOToEpL6mLZ4R341y0VV04GR/YqlQ14bhUNdbRL7/C61kW1cByt/3vYFrD0LT160Xi
	wgg==
X-Received: by 2002:a05:620a:390e:b0:93e:f97f:f245 with SMTP id af79cd13be357-94d80138950mr194074685a.30.1797401547266;
        Tue, 15 Dec 2026 22:12:27 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94d37d427b0sm118627085a.0.2026.12.15.22.12.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:12:26 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v4 0/3] smb: client: fix lost mmap writes on close and stale splice reads
Date: Wed, 16 Dec 2026 01:10:41 -0500
Message-ID: <20261216061041.be6eb077c79257af@gmail.com>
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

Dirty MAP_SHARED pages on a cifs mount can be lost when the writable
file is closed before they are written back: later writeback finds no
writable handle and fails with -EBADF. On strict-cache mounts, splice(2)
without a read lease or oplock returns stale data or stops at a stale
size, and under forcemandatorylock it ignores other owners' byte-range
locks; on SMB2.1+ forcemandatorylock also drops a granted batch oplock
to no caching. Patch 1 starts a best-effort flush on close (it does not
cover writeback already in flight or a held inode writeback lock),
patch 2 fixes the oplock check, and patch 3 adds a strict splice_read.

This replaces v1 [1], which should not be applied. Three known problems
remain unfixed: stale page cache after remote edits on open, reconnect
or lease loss; missing barrier ordering between pending invalidation
and oplock-level updates; and byte-range locks across a disconnect. On
cifs-next 46468e30a3c0, passes across our 92 test cases rose from 25 to
33 with no pass lost (57 fail and 2 give no verdict on v4).

Changes in v4:
- Fix build error reported by the kernel test robot.
- Patch 1 is v3 1/3 [2]; patch 2 is unchanged from v2.

The series is based on cifs-next at commit 46468e30a3c0 ("smb: client:
apply traditional oplock breaks on SMB3 connections") and also applies
to mainline. Patch 3 no longer depends on "smb: client: compare lock
owners in byte-range lock conflict checks" in cifs-fixes. If it goes on
top of that patch, the new cifs_find_lock_conflict() call needs a NULL
owner, like the calls in cifs_strict_readv() there; for CIFS_READ_OP
the two forms check the same thing.

v4 was tested on cifs-next 46468e30a3c0, and v2 and v3 on an earlier
cifs-fixes (54313633605a), on arm64 against ksmbd, with and without
leases, with lockdep enabled. v4 is also build-tested on cifs-next
(x86_64 and m68k allmodconfig, W=1). A reproducer is available on request.

Found, written, and tested with AI assistance.

[1] https://lore.kernel.org/linux-cifs/20261213022640.22ab5b4477977644@gmail.com/
[2] https://lore.kernel.org/linux-cifs/20261214012955.5b695b3a296140d3@gmail.com/

Peter Graham (3):
  smb: client: flush dirty pages on writable handle release
  smb: client: do not treat batch oplock or NOCHANGE as read-only
  smb: client: check read caching and mandatory locks in strict
    splice_read

 fs/smb/client/cifsfs.c  |  4 ++--
 fs/smb/client/cifsfs.h  |  3 +++
 fs/smb/client/file.c    | 44 +++++++++++++++++++++++++++++++++++++++++
 fs/smb/client/smb2ops.c |  5 +++++
 4 files changed, 54 insertions(+), 2 deletions(-)


base-commit: 46468e30a3c0346d29e11f4967bdb0273ac4c6c3
-- 
2.53.0
