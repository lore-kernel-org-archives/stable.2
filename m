Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196302;
	b=Tqun77mFbps5pdnxLF2UauMhWVgmPiH+lo8SCYRvDxqKgLIrWk/sd52vDiFL/r66w3m/
	 VhkyQDW3ijmOP98LmR3oH4o8NwaJsC7RSa1ya3/InmNZJ/tvt2afm/UfFq0J46lJ7sPGi
	 CQQ5vNFoTM7LnhMGVm9ArfdsFSLV+Xisu7LM6S1NeDHDom69anZRQ2+oaThssvcfubB5X
	 DlKtgrVJdJbAuGKdr8PHN0xkKzSmnXzq7Se/TBPzBro6OWYvDek1tV2AR6NRCc0hqeTmO
	 hOb8CtxrPTio4eiIal7OIZUrtJOoj9w2W9/3yEQRKYr9RdNhsyab+7MiJLyI7+MCNyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hXdyUDOcu+IzLBu1NwuKSC0JU+7ij3KFVutRE9olPXM=;
	b=VFbJ1WPv6boJaraj9p8EiP7G1QA8AcN9wq9f+iM/IqcK2kH28fkYGiwPDnF+DVNUe0xt
	 v9zaWwV5046dU+F3pdEo81YdeyNenQaeRIRbCPtP0faEBx2gnV2ZU+F1ZIgyCjotXRzzR
	 VutKbiS1DLF6mUwZQggnEwQMVzBGEKYGzs7SLJVUKhDh+l/HjFhFLnv4HM1xbG3CMTZls
	 YAxUTvdn/1TmjggKNEbLZffShslqySbhnGBX++Swks4lDwJWOFUuFJjsqpJ4wFuhCy0Ky
	 FtPWK2M22cNjdWz0lINRpn2C6LbbYLXnn4V5F6Bmw890Pbk8riV4A8z6fUvg0k3ThIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcMnywwX;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF876606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF876606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcMnywwX
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93a40a9a01aso281162585a.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196301; x=1797801101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hXdyUDOcu+IzLBu1NwuKSC0JU+7ij3KFVutRE9olPXM=;
        b=FcMnywwX5vLLqvkxHoHUx1/5ixEfiXZ+71FmegeQvzMKzQ4ut0Dewpp5X8YSQ5GojR
         xASBI85QjJH59Gm1MZd3Ucms5feGQLrJ9g6rdJzjEdpzHkcjQDebMTdXOQmDE2eyMVrJ
         QEfMscJPtijY/hHWRMDlkubm5Tj7Nt8PLGV2Lb19bqGV1WQDy3Xxh/H86+8F8I2jLtbP
         YDxZQvuzmbM/Obstja+ZcyCGxhHGAXftqhH6LsoCBaUmziyjptMiMEWWrKZ97oL1or7L
         qY2TDFUeY59JtIOxkkujafOn+PCt4cwVzuDqOiVjP/ofg8sL3KmhB9tD6bORsUHDFM/q
         s7MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196301; x=1797801101;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hXdyUDOcu+IzLBu1NwuKSC0JU+7ij3KFVutRE9olPXM=;
        b=iuCOJyEFINOYJG8IgQGmm6/lx9rVnbg6Ag0GvIDgZqiorDLG2wiNQ79ewc8Nce2Lgr
         wRJxJ39yoIOVPW+jONzijPgozuUq+/knxFlDl/Lnc+wVlYrUb+tJYJ3PI92a3VHDYAtB
         OfuBlaz7FofPmE8D1P5hZaXrNNlXDdNaO7ZRkHDKLLaS88sseR0cdCrGI4EQIwAjcore
         Z2cA3qt+jU4FFx6yoxjUU5hK8C/K2Py3ITlvqQYm2D80u7z6ma3xrAH5bgaQnmWsRacn
         4NWL3rEoZ6YMIMfObtN9cjUvvUstR73fRxJ3H2mVfZ5rZ1hsw4PFJFREHRmVJnyfYEH4
         GmBw==
X-Forwarded-Encrypted: i=1; AL+hErEtfpsuWb23+MKpUt9KMRMWe35NJ9i5CG5Rpq9he/jrMC9q79BxNZjsre05JCeMWP3D6DATTog=@vger.kernel.org
X-Gm-Message-State: APuU4Z9av4vSFXRfldYoR88kwqV6K3Wg8+u0Q3n/6IPAap+JLuerxT9e
	m0usjspEPmwn7fdTUhrJnDrHzbCx1tGT0HoXhtc903hU5UeLdn60kwEJ
X-Gm-Gg: AZFdTZf3KEA8vCRKn3X8F3V1ajEbfbgfubuUVdSShwrzXnneOp8MNW7hoNSDcPDzMAs
	G/5XJnoY3JFfgpaap/5gku+4ZcMyzBFbvWZc9PKjx8MW4OVUUcDg0iSiv0CFzi/Jj7IOR4gFmBL
	h5/t2YarYwKpqYWWzj/J/G7wizMICIS4Bd4yHRLHZPmZ5oD7WaOLCOcdKMIXn//1OLLBpDPUC2C
	mzcXPFRGFgWmLYzOhdgrFY2DjeaXAeYkjciQ2r8QME8ydR1MeP4Zjc6QO0pruCK4+nzPkpwyz5c
	YdWHzdSkf9tvrsY6AVqxzLyEYO+ZSdFGRS7GypIALlO4e5l8qFapYm9w0r01Jn0ThfkNeDGzjWv
	dti1dQHngI595FrMRsXMwBgOORNfqPiykZgvxGA2zXdcRS+X1ZJqpOWetF771Hbe9RbGd+6MGCv
	ZjbTpyre8vAuNfiomwmZr2hXNZyg8AADnHj5xI+u0c7ovrEhBQZCxPrqcLYNKPJkN11+Ng7JQB5
	YOTrwubfAkUcmyl4+kBZXuEXzijauMUrSkNWn3tz7G1fiRYvDz5AAjASx/YxfTJGzinLv7kSQD5
	VMWGsISgMMngfAMGFpaWXDoIKu5PG3sD0us=
X-Received: by 2002:a05:620a:46a1:b0:949:6c43:5381 with SMTP id af79cd13be357-94af86ad442mr1040330385a.1.1797196300710;
        Sun, 13 Dec 2026 13:11:40 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c2e4c0922sm232158785a.29.2026.12.13.13.11.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:11:40 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v2 0/3] smb: client: fix lost mmap writes on close and stale splice reads
Date: Sun, 13 Dec 2026 16:08:26 -0500
Message-ID: <20261213210826.8512c0d642c0a504@gmail.com>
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
to no caching. Patch 1 flushes on close, patch 2 fixes the oplock
check, and patch 3 adds a strict splice_read.

This replaces v1 [1], which should not be applied. Three known problems
remain unfixed: the page cache can still go stale when another client
changes a file and this client then opens it, reconnects or loses its
lease; the pending invalidation is not ordered by a memory barrier
against publishing a new oplock level; and byte-range locks are not
handled correctly across a disconnect. 51 cases in our tests still fail
from these.

Tested on arm64 against ksmbd, with and without leases, with lockdep
enabled. A minimal reproducer is available privately to maintainers on
request.

Found, written, and tested with AI assistance.

[1] https://lore.kernel.org/linux-cifs/20261213022640.22ab5b4477977644@gmail.com/

Peter Graham (3):
  smb: client: flush dirty pages on writable handle release
  smb: client: do not treat batch oplock or NOCHANGE as read-only
  smb: client: check read caching and mandatory locks in strict
    splice_read

 fs/smb/client/cifsfs.c  |  4 ++--
 fs/smb/client/cifsfs.h  |  3 +++
 fs/smb/client/file.c    | 50 +++++++++++++++++++++++++++++++++++++++++
 fs/smb/client/smb2ops.c |  5 +++++
 4 files changed, 60 insertions(+), 2 deletions(-)

-- 
2.53.0
