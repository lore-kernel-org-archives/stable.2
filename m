Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662563;
	b=SSXYw7Hj0AuGGJl2QrLMGV3vZU0BG6N2HD9VycNojrWCmiuINCAgD6nf0QtQb4Jj2+nz
	 5S5nDt7y/JB8lSsDPFxOiG3vD+ISBpCwQcrlsLN4ZZf6v6tTLgR8coDB4toYlCIlJfcXk
	 W17WFhFKYXYICyrPNkyNFaiDP3TXQOHs4D/EgkYppRL6hPJtYLjIz1Twrx1H1nj0VaOxi
	 Gm7ALW4//S50SqxXYMUifixu3EFvK2KYFrtBdkKWM2tG762zAV8kUPSEulQao73I6Rd2f
	 SKW3czDlzPr9eKxOgvT9aEnbKY0BUc3QC6v1MDOoHG3OG7x0kSgpZ+AKQX2YE42+9Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ZCBNnpSQdp/bS6CkjzjZuchCH1gZ8t3cSZl/V6KgWF0=;
	b=hP8bPCeOnZ6au+0l8QgNjt773ZG7dP5v1a+S74ZE3M3jsdBALbTudvI4lUyrjDZaoTxC
	 Jc9FN2fHPb2jDDSA7J1BqmiVYNlv818+HsXDAuQDhYfu18tMh9cZwAX9p23aDEZGpA6mC
	 o0pZ3HyHO6ie+Ai1LFoQRIblHFmIle0P4bbxIsGiHy/TCxWDNu+ahWur5xub7u3RURIRy
	 4k1tz+3tgYt+jWaGxMVB5Lr6kvYVhKEsWUB6chKxS+ZjsgL+lQGHQxA2uhoYaOcoTSV+0
	 irAS+cpGNToKPnfqxFBrvKsfQ+C+z3WeyDDz9YWjI1ZGWmwE1xuegNGV/m51NfHIssQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--domhuh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lrRCl2Rt;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAA9606A687
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DAA9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--domhuh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lrRCl2Rt
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1c04a487203so16540981c88.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798662562; x=1799267362; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCBNnpSQdp/bS6CkjzjZuchCH1gZ8t3cSZl/V6KgWF0=;
        b=lrRCl2RtnYtTgSmdcNLmRvyTrE5BzAcjs0gNGE5f2E3WvT4WEw9rZhlKHkspT/Ygwt
         puEAlLAs9VXhDLOvsFz+GHpIEDByc8+b3edb9oGPsOSDewjf3xvXoRAtf9BwKpAY4d/x
         fF9nVgIfy9OHx68sw9p1pPyVxyf5OW9ALvFGn5p1GC4MKLX4pjcyBiCAiQKq2y/RHKbI
         lWw29mV4cxHa03M3HXoYYkZ1d7e4vdtKrT5Gi3sqD1ztm5gpmT60DJYH9GbQ59Z6l5Am
         DKgKOrEazHo1G22uYDHSiH90T64t6LSWpHov9Mcyo1E4Q7Dg+vPeYDQgpKuODiSNGdjn
         z69w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662562; x=1799267362;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCBNnpSQdp/bS6CkjzjZuchCH1gZ8t3cSZl/V6KgWF0=;
        b=v5VZ3lFu6C3WD5dPzUIzlpGw1ZC8jzU4EkgdBC6Ewruq/3bRQQMe4RZOMrtsa5d6Yf
         IegRPIl7o/MJ6btRnB2MMaTs+mymOG7pfBZs3jz+gdYRzmihlp4L2gxqKg3DXr92rUI+
         m+FvZ+OgEyv5sc6XLs4Fv+6QoYgPcqvCX4Cwjdwjg6b+CqxYo2lNmFFEVo8y/N80u3vp
         YJgZVSpTR+nVGBGRaiu6SEsLKI4/bN617TXafuRvw3HsFFQSF5d6QMMWdG6c7MQ6aE+E
         /QFVR/UqzSXvt0mFeNtUvE/KihMGyDAesO62WWIri/XrLGzcuvwDo4qz8g6v1ddGY4HO
         8F6g==
X-Forwarded-Encrypted: i=1; AL+hErHpR0U1CYdaxbS8XsEbzU3Gti0VVnh8utCK6Q6bxHLbx/En6LOASHsAn5gfEpuLZcxAZnUsbXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAbq/BRd3o9yTGDE3fktEwk5/wSqm1gbM6SNn+ltlcLy0rGh/y
	ZwmGmx0S1j7sjoTa21nnJ1oG+EI6pF7kDG1MAD+2OvsVpvFDXuw1yAoWEt+PG53o+LjcmG5REc9
	5j7u/0A==
X-Received: from dlea13-n2.prod.google.com ([2002:a05:701b:420d:20b0:1b7:76a8:c644])
 (user=domhuh job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e61:20b0:1a7:78a3:bda8
 with SMTP id a92af1059eb24-1c9b8752e66mr27093791c88.27.1798662561450; Wed, 30
 Dec 2026 12:29:21 -0800 (PST)
Date: Wed, 30 Dec 2026 20:29:05 +0000
In-Reply-To: <20261230202907.2066132-1-domhuh@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230202907.2066132-1-domhuh@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230202907.2066132-2-domhuh@google.com>
Subject: [PATCH 1/2] ext4: skip s_writepages_rwsem when mapping has no dirty pages
From: Dom Huh <domhuh@google.com>
To: "Theodore Ts'o" <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	Ritesh Harjani <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Eric Biggers <ebiggers@google.com>, linux-ext4@vger.kernel.org, 
	Dom Huh <domhuh@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ext4_writepages() acquires the per-filesystem s_writepages_rwsem for read
before calling ext4_do_writepages(), which then returns early when
!mapping->nrpages || !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY).

When concurrent tasks toggle FS_EXTENT_FL via FS_IOC_SETFLAGS (or
EXT4_IOC_MIGRATE), ext4_ind_migrate() and ext4_ext_migrate() take
s_writepages_rwsem for write. Because writeback_sb_inodes() processes one
inode at a time, a sync() flusher with many metadata-only dirty inodes
repeatedly queues behind waiting writers and can stall for minutes.

Check for a non-empty mapping with PAGECACHE_TAG_DIRTY before taking
s_writepages_rwsem so metadata-only dirty inodes bypass the lock. This
also avoids the per-inode synchronization overhead added in the following
patch for no-op writepages calls. Keep the existing check inside
ext4_do_writepages() for the journalled_more_data retry and
ext4_normal_submit_inode_data_buffers().

Note that ext4_writepages() tracepoints are no longer emitted for
mappings with no dirty pages. On a 6.18.67 QEMU/KVM reproducer (8 vCPU,
throttled ext4, 64 FS_EXTENT_FL flippers, 16 fdatasync writers), this
alone drops sync() on 200k empty dirty inodes from >90s to 0.99s, while
inodes with dirty pages still starve until extent migration is moved off
s_writepages_rwsem in the next patch.

Fixes: 29bc9cea0e13 ("ext4: move percpu_rwsem protection into ext4_writepages()")
Cc: stable@vger.kernel.org
Signed-off-by: Dom Huh <domhuh@google.com>
---
 fs/ext4/inode.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..80f30f24811a 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -3243,6 +3243,9 @@ static int ext4_writepages(struct address_space *mapping,
 	if (unlikely(ret))
 		return ret;
 
+	if (!mapping->nrpages || !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
+		return 0;
+
 	alloc_ctx = ext4_writepages_down_read(sb);
 	ret = ext4_do_writepages(&mpd);
 	/*

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0.rc2.307.g244b56dba8-goog

