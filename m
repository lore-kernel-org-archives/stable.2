Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446300;
	b=tJ4Vfsbk9eS2r3twbxiDpzIMJieNrMwCicrpLipdiyJMhYWZIJLSI8v6r+crnQ/6kznr
	 E3ZNs/jY7H+N07ogb7B9a4RRmDkg7cHX5dQitPQj5HHz2sRFDDBxAeUJvQO5VEhg3mZZF
	 b0vDyMr3svCDDC2MXbr1d7//Ta14AwBmIlMbfFLkq0WkuL01j4ynROlFPc9BH8EDst68i
	 K73dzvoQBeyYICPYZ6iaB/ux5/KLIiGiuAT1siuJKNvjeL7ZwWu8O+AW8+AEoRS5/CbsI
	 O0cd2jhse2saeIVkv7lDo9cajBLLneUYzVVAcnohJuGfp+Bw3S5lMtvmjhJxtQhyA6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xhUD+ThKo0xEEhLRaamUUyR/kIrzae5pNvUf5qWvy9Q=;
	b=fr4N1gdalwxRg8ulgcXE9NyNoRw8y1LvMsQ4MFwg6lW7B4tbXZwcOVu9ZJX0WJ9n7wEh
	 xI3Ur4NOmsG9KMPOJg1sjir9CC0ZZd8Iu0b1gauYajWMV5CvKF5N+vEdI4Mnlaqx4y6IL
	 eBRKOMHqdYBJptNlvTq/KgaMkmtkNSpxvUvl7peSzjQRRKKiyXi+9lO6pcn5l5VI0cNRr
	 EBCmu0EsI74fqQeVahFVcDpwjMCaCTHEGX+3whCtdJbls12T130UDC4FR8kyqa212bsd2
	 jcK+gbbB9OVfwwBM7z6aWvaC6wUQgN526hOR3IAfnaF9xXmTA0l3Km3oUddntLqXscw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B010JLFj;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1292D606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1292D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B010JLFj
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55fd7f75ff2so24557891cf.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446299; x=1798051099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhUD+ThKo0xEEhLRaamUUyR/kIrzae5pNvUf5qWvy9Q=;
        b=B010JLFj3cXzt4rrGaNGgzmo55E5YspOZxsyyxOB5AWmD5/Kg2sBJxkpBN2cHS8ILT
         Rc92F/qEBtTKohHzmpeo+6beIbREama4u+2gCBBfRc+RrLaEy0wX3dNEPYrzODqBHPw4
         upwOsMtSnUTPZ/XP1T3NxVC5ftqiKP99JTKo1MmAuan74FFLmt7ET6NZNQsnltoVrujn
         5XgQQsUsZTtyPJrO37FC1cF1Y+BeliSK6cL0/S1/XV4nTqhDD/rbCkX0XAgqi5lxH+tm
         QyBxRbCGtGHY5l8p50EntfStm+ovPJhknero4xmaSQSvspfHtiTEddXmihgBvCm/QlQV
         zZKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446299; x=1798051099;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xhUD+ThKo0xEEhLRaamUUyR/kIrzae5pNvUf5qWvy9Q=;
        b=EUYIqSnCPsRiMg7p9VpIFMox4F4u7lckV/G9u2dltX8pZfMGhH3Z8HbZMXypT54Vkv
         rCE4CHc90BPcVKtmFylJFycW67U7iuL9u+kCzulUlc8b/eEQAOLXLdCLc17DBMfaha3k
         hFndJKEDB7hhtZFCPKCzpYChDOlxBhxK+kMd8L6pJg4EwAscFv7OcZs7j74S5POfHxvG
         unv3bCohNK4jTf8t/zObXUMlEHOCOJ08T3KfnbhKpeFAsg3P8QSj6mpEmH+0S82VpV8c
         ufkUmOw4Xr1d1RF+fJFDY/rdU7N3RG2jK/wIJjo4L2a3NnWXuA14NlcUt50mhq0pdUcZ
         u51w==
X-Forwarded-Encrypted: i=1; AL+hErHGS2aEu5y+67LeK4Dsa5lfvqGEwY5KWbEUqM8BV3Mc6iyLO3kciu2ppM/Mvh2epc4gPZ7C1g4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuKaF00CGsgGN1TDqiIIb4p7jLRHfo1BKDOQTspB38TW9HSBYW
	7S0E+a2MK+P3RYvis0/i7VJNv67RSF1D8XZI8r8pMwmrnwPNq9ScuEGl
X-Gm-Gg: AZFdTZcwn5jXnvpMkOVOx/elHqHC498u933qxEvTvTfCZ9YS+ECODG9/XKyfSKy01N8
	aGrlkdlUBvfNhOGLFsmB8LFAL3OMhfr33ByS6sETHGAuSQKOZ2JqDg7pr71dEbyN6AGcYT6M/ER
	l4wZthbDDBG7ICtQlYdjG1gNPKuZC0mD8HfjisSq+ffm8TnGXNhNiiI+dSiJ1MNeDkjwzFo4wjz
	InRrLx68spsqAVMWGgWIVDMvpowYBJht7P+jFKDI/i8iIc9C2o8JoKrYmbATzfixT+wasp52qmE
	g92vfPZx/vRtzWPLJzQWHbRbqd5ZabSm7fMv30qxRLPMwRlmanAiWB+CeS11Fjyl5Ffk93xmuBP
	BC6XXrmRWQuUrKrutZgafu46wP8VY4ngeT62whGNuACaOgzjYCMy/om2aeGat13Q7Ysw9bQJq3g
	I4yJn8yS+b9GZ2w2U7HulwnOCxGjA9d/3pI3meifh3UjDAsip4fbhmb/+42QFAMMxL89hB6+zIu
	QGcoJBzqSFWL1j0J6Waid0iFxXQHMNXj6zDZrcascuTRiSp38i5s0RqM7uIc/Iw9tzKGeXa1wkd
	s/VsYLcceCDcRpZN/wzhTYz6cK4q9rZ+vxXbkbXNCgEu/9DopWKKDyL8
X-Received: by 2002:ac8:4f53:0:b0:55e:b00b:5cd5 with SMTP id d75a77b69052e-5604004bc1fmr35683321cf.75.1797446299046;
        Wed, 16 Dec 2026 10:38:19 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-5603e09dd98sm25133811cf.10.2026.12.16.10.38.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:38:18 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v5 0/2] smb: client: fix stale splice reads and dropped batch oplocks
Date: Wed, 16 Dec 2026 12:46:01 -0500
Message-ID: <20261216174601.c6c1e20446e2757b@gmail.com>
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

On SMB2.1+ mounts with forcemandatorylock, batch oplocks and NOCHANGE
reopens are misclassified as read-only, so I/O goes uncached. Patch 1
fixes this. On strict-cache mounts, splice(2) on a file with no read
lease or oplock returns stale data or stops at a stale file size. With
forcemandatorylock, it also ignores other owners' byte-range locks.
Patch 2 adds a strict splice_read.

This replaces v1-v4 [1][2][3][4]. Please do not apply them, especially
v4 1/3. It flushed dirty MAP_SHARED pages when releasing a writable
handle. Calling filemap_flush() in cifs_close() can stall
delayed_fput_work and exiting tasks or hang disconnected SMB1 hard
mounts.

Dirty MAP_SHARED writes can still be lost on close. Later writeback
finds no writable handle and fails with -EBADF. If a follow-up offloads
close-time writeback, should a plain umount on a dead hard mount keep
the strict hard-mount wait, as cifs_kill_sb() and NFS do, or abort
after a bounded per-superblock window?

Changes since v4 [4]:
- Drop v4 1/3. Patch 1 (was 2/3) is unchanged.
- Patch 2 (was 3/3): re-check CIFS_CACHE_READ() after taking
  netfs_start_io_read() and cinode->lock_sem. Document the zero-copy
  trade-off of copy_splice_read() and limit Cc: stable to 6.10+.

This is based on cifs-next commit 46468e30a3c0 ("smb: client: apply
traditional oplock breaks on SMB3 connections"). Patch 2 does not depend
on the cifs-fixes patch "smb: client: compare lock owners in byte-range
lock conflict checks". If that patch lands first, the new
cifs_find_lock_conflict() call needs a NULL owner, matching
cifs_strict_readv() in cifs-fixes.

I build-tested each patch on arm64 allmodconfig with W=1 (no new
warnings). Before dropping v4 1/3, I build-tested these patches on
x86_64 and m68k and runtime-tested them on arm64 with lockdep enabled.
Runtime tests used ksmbd only, not Samba or Windows. A reproducer is
available on request.

Found, written, and tested with AI assistance.

[1] https://lore.kernel.org/linux-cifs/20261213022640.22ab5b4477977644@gmail.com/
[2] https://lore.kernel.org/linux-cifs/20261213210826.8512c0d642c0a504@gmail.com/
[3] https://lore.kernel.org/linux-cifs/20261214012955.5b695b3a296140d3@gmail.com/
[4] https://lore.kernel.org/linux-cifs/20261216061041.be6eb077c79257af@gmail.com/

Peter Graham (2):
  smb: client: do not treat batch oplock or NOCHANGE as read-only
  smb: client: check read caching and mandatory locks in strict
    splice_read

 fs/smb/client/cifsfs.c  |  4 ++--
 fs/smb/client/cifsfs.h  |  3 +++
 fs/smb/client/file.c    | 46 +++++++++++++++++++++++++++++++++++++++++
 fs/smb/client/smb2ops.c |  5 +++++
 4 files changed, 56 insertions(+), 2 deletions(-)


base-commit: 46468e30a3c0346d29e11f4967bdb0273ac4c6c3
-- 
2.53.0
