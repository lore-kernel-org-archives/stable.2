Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415602;
	b=t4GYhH8AD71bCH4uMH2TdXA31uB3h6K71ar4RxHaowvc7e+T4lxu6z25ODmgZyo97Mf8
	 MLy/0FYqw7ivcCpz+MtpJAuUbZK3ihg/kgqXlCbrVFXBh2z8pXPwiwjLJyCFPkQjoY74J
	 bMe6t3IgnOSN5w7nKq/69bL2N5ppYryPWkbLuFmaYBDu6AM1hwF4dDIHYMVH0aQ3SulJr
	 3dPR2gdOPZsxRhMf+f1uYHDtxB15HWm9S0WrbzEOi9mLvE6SrvB7XTBfZVkLnvaDNbcvx
	 IWQuV7IzvC48zUKR04yIhaOnpbVvf9TRlLwcsms9/3QBmlds/+Ma5MKJm0bnCBBeqKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415602;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 DKIM-Signature:Received:X-SMTP-Authentication:X-SMTP-Authentication:
	 From:To:Cc:Subject:Date:Message-ID:Content-Transfer-Encoding;
	bh=fgjG+mUPq+LKv0mzib/YoaeGTfcj0baaolyX+M6Pffs=;
	b=ULYUfJ8KPw0cMOuixp87qY6CYeREH+cMDWHyLEw1L4FeT5MGt4ZREn49wnRVUoLw2L+v
	 DufO018VQH6APo5aaX/+QV6zUDfMOzQ2TxOtEdIRXGTnJ0XKsX6v22juc4AKcYv5RP+fy
	 wdzG4ogVZ4kvKuvfwy2v1cUbXlOsxzxNtIO3DywLKhzmCGIgGKr6fVHE0kHFuOuZHCZfm
	 hwEk6Qo6AQuBOJge4XZuGCN1SUmKmfYcOwlqsipCHsvTpNXoXIRSoGoT0dI7lQc5/FMTV
	 eexOqvJFq5Yjxjm5zrHagw7GCV1gvfx8/0w+NKrpQhiHNY4gogSe5jtJPwGD2Rnv6vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arista.com;
	spf=pass smtp.mailfrom=arista.com;
	dkim=pass header.d=arista.com header.i=@arista.com header.a=rsa-sha256 header.s=Arista-A header.b=BMezjAGQ;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74CC606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 20:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E74CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=arista.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arista.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=arista.com header.i=@arista.com header.a=rsa-sha256 header.s=Arista-A header.b=BMezjAGQ
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so678904a91.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 12:20:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415601; x=1797020401;
        h=content-transfer-encoding:message-id:date:subject:cc:to:from
         :dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgjG+mUPq+LKv0mzib/YoaeGTfcj0baaolyX+M6Pffs=;
        b=o2ZukYMlgb0bsJNXKUOSyZ7VDSlXTfEqZah5FfgdDvzAJRw9DxLmFZ9Kgm1lLc/+Yx
         xNzKMTjh/H7boB/gHvnWi/ste9Cvvzq81ApRxNYhMJkZMYafC706qEs+qPLBixD3UHlO
         TFD8RDO6S/JJWledbeHmldK9TJf+wiruSIK5vjOQMbyaSljtjIyywpIPklKDJENe5iUJ
         jlh5bdS9sCAqKnRST182RDcwNI2+74zKY4UDJIRv1rBTBlnsRRFHew9apX7zOZ/lu7+B
         dE8kAFC23Fp6iwzRKuoNRslWIG9Yfe1BQ5n8jnzut0O2h+yjOSoO4TdW4LdCUMkw3J/u
         9+gA==
X-Forwarded-Encrypted: i=1; AL+hErEpbTp8BxFySb/i1X7o1xNLf6jJiTOskuoFzsxYd15378E8F0XyVQx5etWuVuWXPbIzKTXMOPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPRwnSNwWCnZ1GtFTA2lSqSaCW1PCu2ukCDBc+QNSq8JeAhUMQ
	tRw6ZMexs/UWuhHa+Xn1bJ2O0+jZmUtQzKdI547B7BsaByfGXo7N37SXnerhdiy1Bu/NrEywTXH
	7Qvabw79GifDmOQWDZM5tSPO65meSA2J5JA==
X-Gm-Gg: AZFdTZe8VbRgYvG0GuERd76wfVaKXkRQ0Jimffj9MJ7IwfyhRNbg7q+46L4E9uuEbAg
	r2wuxHs0OyNfXnNvfWNT192Vs470aII2hGVNCLgi8s/rzmMZztlY2XjID829CMbhb6h5msmr3/d
	k6EzPiAnkL/EqldcfDxP3oD4IMcUXNymZ7vrQaOL3jboDLxD3IP4OZxpI/WQWGR9nFwLP1oaWPB
	Z2q3khEmEclZyrjmb71gCChJ9ruFiMZEZ8BNDoLWchZ6T0UKMIQNWgnnMSw35roz91BQHefDTma
	T4/Ytw6FFM1pTmYGHhbk8CSYwQYOFIADq0OeByQuGHfPMiSZtHdSnBVzqHrkInzm3/ZCD5vr1wd
	AGWOQtWraVKH1ZhsGr/1oeaAk/+x7B50wAw==
X-Received: by 2002:a17:90b:3c06:b0:3ae:521e:767f with SMTP id 98e67ed59e1d1-3b5e066a4acmr2363690a91.36.1796415601115;
        Fri, 04 Dec 2026 12:20:01 -0800 (PST)
Received: from smtp.aristanetworks.com (mx1.aristanetworks.com. [74.123.28.25])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7cdc65asm4343999a91.7.2026.12.04.12.20.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:20:01 -0800 (PST)
X-Relaying-Domain: arista.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arista.com;
	s=Arista-A; t=1796415600;
	bh=fgjG+mUPq+LKv0mzib/YoaeGTfcj0baaolyX+M6Pffs=;
	h=From:To:Cc:Subject:Date:From;
	b=BMezjAGQCbKmsHSpPQ5CUr3wOGOeFb+ufBSmh8dn9z/p9XdICmW8emtIAdrKbKG6m
	 A6WOt8P3CBkz4QIL8OK/xYbY0fTrZEWtXjh4BEWSlpE4kqTosFtAKuHU4hj8lEI8OB
	 ZN8U+jFCwJpIwcjG39AhbZwy7fBjfoO+jDkC7zZku2IUmff2URrM/OQgCJ1cQlcllF
	 Lj/3e9CvFdzc1J6VZ+5VMJD5L9Tw0DgW2yi47XpwhtGmoXQZyJ2/GPzvGQMtlIm4fh
	 L+mxkxb53N+s1Qpt8UyQmAUFkk9AorLseY8IMdY2Rox0RVxoLLsCLNUl1DGvMivxKN
	 zaYzKgrbbQGrQ==
Received: from kevmitch-g-eos-trunk-kernel7-2026-11-23.sjc.aristanetworks.com (dhcp-244-138-19.sjc.aristanetworks.com [10.244.138.19])
	by smtp.aristanetworks.com (Postfix) with ESMTP id 5CE48100523;
	Fri,  4 Dec 2026 20:20:00 +0000 (UTC)
X-SMTP-Authentication: Allow-List-permitted
X-SMTP-Authentication: Allow-List-permitted
From: Kevin Mitchell <kevmitch@arista.com>
To: Tejun Heo <tj@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Chengming Zhou <zhouchengming@bytedance.com>,
	Kevin Mitchell <kevmitch@arista.com>,
	stable@vger.kernel.org,
	driver-core@lists.linux.dev (open list:KERNFS),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 RESEND] kernfs: fix race to increment for nr_mmapped in kernfs_fop_mmap()
Date: Fri,  4 Dec 2026 12:18:19 -0800
Message-ID: <20261204201816.236782-4-kevmitch@arista.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

Counts of files to be released (nr_to_release) and mmapped (nr_mmapped)
files were added to kernfs_open_node in commit bdb2fd7fc56e ("kernfs:
Skip kernfs_drain_open_files() more aggressively") to optimize
kernfs_drain_open_files(). A WARN_ON_ONCE sanity check was also added in
kernfs_drain_open_files() to ensure that these counters were brought to
zero once all files had been drained.

Modifications to these counters were protected by kernfs_open_file_mutex
everywhere except for in kernfs_fop_mmap(). This caused a race condition
where some nr_mmapped increments could get overwritten even while the
correct number of kernfs_open_files with mmapped == true were present in
the kernfs_open_node's files list. Consequently, the iteration in
kernfs_drain_open_files() would underflow nr_mmapped and the WARNING
would fire.

To fix this, acquire kernfs_open_file_mutex around nr_mmapped updates in
kernfs_fop_mmap.

The nesting of->mutex -> kernfs_open_file_mutex is safe as
kernfs_open_file_mutex is acquired last avoiding the possible cycles
highlighted in commit f83f3c515654 ("kernfs: fix locking around
kernfs_ops->release() callback").

Fixes: bdb2fd7fc56e ("kernfs: Skip kernfs_drain_open_files() more aggressively")
Cc: stable@vger.kernel.org
Signed-off-by: Kevin Mitchell <kevmitch@arista.com>
---
Resending rebased on driver-core linus at v7.4-rc3 and no functional changes.
- Link to v3: https://lore.kernel.org/all/20260731190850.235909-2-kevmitch@arista.com

Changes in v3:
- Remove stray linebreak and cc stable.
- Link to v1: https://lore.kernel.org/all/20251119191758.612694-2-kevmitch@arista.com
- Link to v2: https://lore.kernel.org/all/20260731010914.233067-2-kevmitch@arista.com
 fs/kernfs/file.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/kernfs/file.c b/fs/kernfs/file.c
index cca9f83fc..bba59d4e7 100644
--- a/fs/kernfs/file.c
+++ b/fs/kernfs/file.c
@@ -495,8 +495,11 @@ static int kernfs_fop_mmap(struct file *file, struct vm_area_struct *vma)
 
 	rc = 0;
 	if (!of->mmapped) {
-		of->mmapped = true;
+		struct mutex *mutex = kernfs_open_file_mutex_lock(of->kn);
+
 		of_on(of)->nr_mmapped++;
+		mutex_unlock(mutex);
+		of->mmapped = true;
 		of->vm_ops = vma->vm_ops;
 	}
 	vma->vm_ops = &kernfs_vm_ops;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.51.0

