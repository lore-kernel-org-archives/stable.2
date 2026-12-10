Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896395;
	b=zYjkYq6inFr1PXy4+XtTYrNclnuAD50yZVvFF81gkRzqnXWtqsZa4pgRZRzawyjgsmUF
	 Nqc/Y80XdrzJQPn5TlmCtBBA1rVdtefyr8tXdLZqqignyo7DhOTRXw1coWLgcIYAltjcn
	 Sq/5jEnXym9kmgItLac1VYhAe0GzSyFSQhhJNu6uygKVNGcrLnm/NuKzIrPRnFs3Xbtav
	 uCbMxQ3wte2dsJ7MvJnBn2kL10gOr3F/7Elf9lm/b6u3OXRpXqPEFdLHRm+ZoAprYmP41
	 2CEm5My94Q/5M6JMm5G147HotYqjdSZbxID++LBjDCO6o9YNgGsteHOzyuJgRcG6dLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MGHTkefIZxK0JWKzTqyFIp7iZPV2DlxcP6IiboTEK/M=;
	b=Uz7f2QluEw3GagC7vnZkWF0Ok8ewhnFbMM1KKQWZQ4Oh3NqW1UkatcOoDqa/q6ygGIso
	 KVzPSbOqFJJe98qYVqP5tB+ILjWLzlQvugnwmZ5wSkpRVlvrYrW3TqP1acLuBasYYMv/3
	 t/X4IToZAb8bbdzJPsiN0bbTyq8ld+yECA2J4NK+Z9X2p2DFKYRiSsd7znyUb/QGVxnnH
	 bKLAtgcfVQDm7CtByzWHU2HuaVy9YX1R4dBQ7F879BeIksH8YNP8bkli/sQp3SZ/DOmaz
	 xZCRDYHXpnJ2PrkBBtfGUAALaJLcAb15n7ps9DonJI62Jq/OKPqs3HkZQPf9g+MaLCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AuuCWNK;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D65C606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D65C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AuuCWNK
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so1540844f8f.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 01:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796896393; x=1797501193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MGHTkefIZxK0JWKzTqyFIp7iZPV2DlxcP6IiboTEK/M=;
        b=0AuuCWNKyB7j3lkalxXe4skN221rYF4rWvMsXQUKZ+bPO2A/awVoAA23KalDrxiIFB
         W4sjAPO/qVK95dDadv1L4LIE0iyaBqiG/Dk/j/VesQDQSfrV+SOLNmmSK6MVoVJ2zSyc
         67lEW/0tQJE7G5/MgFr0xcvOO5l5R3Xy1GHDu0MHL6cooV07IZaoElYZ0V3jDWxIyRBd
         4R0xhxR4PZQTMZtHZYE8uxVwQIxdPDufEPVvxKO52vzhaCJ0fpQVhl17mBuPnkyv+AeR
         mMDXc55gF9xEIfol5wUGqRGNVxzcIXQlG5kanCA9fP5xX8N/G9FX4MnG1o9z2gTwiE9V
         g6cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896393; x=1797501193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGHTkefIZxK0JWKzTqyFIp7iZPV2DlxcP6IiboTEK/M=;
        b=e10HlnlZBjOfYAdKJkpuQNSZcVQjJwcKxilv4L3/N2NYtUKt9TrmcdUK15Spwp9xp4
         r5Tz1onbAU1jcsxuZYilM34xhaKKo0YrkwsjGGj4Z5RbA76+ZANie1l869bOtTHPJoaj
         aHaZTJW93RQzx0GzJz3rOHIWb366iFiUlEkvGRcPKdEkzBrJzTCwfQzgPdDPTbe50x53
         UtDGUQwhwwX0wAVkwcyGiHKYNIOFKSoxBYQQycpRmt7wWhGr9bNWBkdVWXWbp7GD7b2o
         /h9CtKgVg/QbgVNdl4z+xn/ZPA52FoLsS8s7II6eey002oPFcL0gF7NOVZjywDSHLD9d
         aSqw==
X-Forwarded-Encrypted: i=1; AL+hErFCi3jUvLiHGrazZoqD2u57J1V1mTmM6oPQ9P5WI3aiGLw+mboUTrztMRCfJ7E50cgY2ib+25w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcuKlPU4hVdJXRlYDi7FILvX0Zl+JqUmPuKFjqPvT9F331+vzv
	G0GaZmqwivw2c5pAStuVSEJ/jDjo/sBeZT0ZAqtntE6uWZSJdmGKdXT4
X-Gm-Gg: AZFdTZcyQZSQV//C9Axngs1NmwHKci8Bx+nW3/a5CjWaIews4wviT0pXJpmHyjXY5Wd
	c3opOeyB5+YjUFxHoF4D3Hqp2lkc7gAVlhCS4yy3RDSmXiuZKAx7EZkkyGnrbOwCdy9JPhydMYh
	aSqCKIXNPR7lS2YKuSLknQl+edSv+lbc539wFrp9ivnC1u+aMbXersFct+6j9eksDbGdKmCxFBG
	y18j5rs4oau0XYzodqlXaGToTMCO1KUxQEr73a6mNPluJaQFrmd9wm95DI46S1k6iiFD/4vQNrI
	qzBkSPn9ELX+MhpjOJqXQevmnxIaFnGcnzSIPELiUisE3FMmEkP6qTQBMH3BKHBdvZ6Is0jGCaQ
	/P1ksjDkf+Rcv3zSqFZ6CN3rM4WoUwQAmKRd26TBZcWa01kHeW4/bTd1ZLaBqmwDnq0zbjlruF8
	djaFh+k6ecHm/hlmIuW+L4QqYgQDadEAQQwTeV7mx1b37iyg/ZjTLO3E1BuiR705DiDRGrh6g+k
	MZi2tNHdAU14tP6OnMX8BAAl7sYnc1Xq7NGzAcOO5NEunGXtDHfz9gXZ/sNWeOukwCdO3lPQlkE
	trqVA51yUzosweBfLonfat0lPJP25vQ+c+2VERdz8M6/Lm96mYd5DRwrI3Mrg0Wa0zSSR6Xhz4H
	AKZN3e+O90R4=
X-Received: by 2002:a05:6000:1789:b0:4a4:39bb:970d with SMTP id ffacd0b85a97d-4e040bf6df5mr9254940f8f.2.1796896392931;
        Thu, 10 Dec 2026 01:53:12 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm11094169f8f.20.2026.12.10.01.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:53:12 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Chuck Lever <chuck.lever@oracle.com>,
	stable@vger.kernel.org
Cc: Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org,
	Benjamin Coddington <bcodding@redhat.com>
Subject: [PATCH 6.12.y] SUNRPC: Cleanup/fix initial rq_pages allocation
Date: Thu, 10 Dec 2026 10:53:11 +0100
Message-ID: <20261210095311.1612463-1-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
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

commit 8b3ac9fabaa825b7bae850ee7b4580c5cba32699 upstream.

While investigating some reports of memory-constrained NUMA machines
failing to mount v3 and v4.0 nfs mounts, we found that svc_init_buffer()
was not attempting to retry allocations from the bulk page allocator.
Typically, this results in a single page allocation being returned and
the mount attempt fails with -ENOMEM.  A retry would have allowed the mount
to succeed.

Additionally, it seems that the bulk allocation in svc_init_buffer() is
redundant because svc_alloc_arg() will perform the required allocation and
does the correct thing to retry the allocations.

The call to allocate memory in svc_alloc_arg() drops the preferred node
argument, but I expect we'll still allocate on the preferred node because
the allocation call happens within the svc thread context, which chooses
the node with memory closest to the current thread's execution.

This patch cleans out the bulk allocation in svc_init_buffer() to allow
svc_alloc_arg() to handle the allocation/retry logic for rq_pages.

Signed-off-by: Benjamin Coddington <bcodding@redhat.com>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Fixes: ed603bcf4fea ("sunrpc: Replace the rq_pages array with dynamically-allocated memory")
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
Fixes: 88e4d41a264d ("SUNRPC: Use __alloc_bulk_pages() in svc_init_buffer()")
Cc: stable@vger.kernel.org # 6.5+
[ Amir: kernels < v6.16 have the same bug but have no dynamic rq_pages.
  Keep svc_init_buffer() but drop its bulk allocation and add the more
  accurate Fixes: reference ]
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
Hi,

Upstream commit 8b3ac9fabaa8 fixes a bug introduced in v6.5 by commit
88e4d41a264d ("SUNRPC: Use __alloc_bulk_pages() in svc_init_buffer()"):
svc_init_buffer() does a single bulk page allocation without retry, so
under memory pressure starting nfsd threads can fail with -ENOMEM. We hit
this on 6.12.

The fix was not picked up for stable because its Fixes: tag points to
ed603bcf4fea ("sunrpc: Replace the rq_pages array with dynamically-allocated
memory"), which is v6.16 only. The bulk allocation was added by
88e4d41a264d, so 6.6.y and 6.12.y are affected (6.1.y is not).

The upstream diff does not apply, because it is on top of the dynamic
rq_pages rework. In 6.6.y and 6.12.y, svc_alloc_arg() already allocates
rq_pages on the first svc_recv() and retries partial bulk allocations.

To keep the backport small and close to the upstream fix, we keep
svc_init_buffer() as a no-op that returns true. Like upstream, this
leaves the rq_pages allocation to svc_alloc_arg().

The same patch applies cleanly to 6.6.y and 6.12.y.

Chuck, could you ack this backport?

Thanks,
Amir.

 net/sunrpc/svc.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/net/sunrpc/svc.c b/net/sunrpc/svc.c
index 46a95877d2deb..538ba612059d8 100644
--- a/net/sunrpc/svc.c
+++ b/net/sunrpc/svc.c
@@ -638,22 +638,12 @@ EXPORT_SYMBOL_GPL(svc_destroy);
 static bool
 svc_init_buffer(struct svc_rqst *rqstp, unsigned int size, int node)
 {
-	unsigned long pages, ret;
-
-	/* bc_xprt uses fore channel allocated buffers */
-	if (svc_is_backchannel(rqstp))
-		return true;
-
-	pages = size / PAGE_SIZE + 1; /* extra page as we hold both request and reply.
-				       * We assume one is at most one page
-				       */
-	WARN_ON_ONCE(pages > RPCSVC_MAXPAGES);
-	if (pages > RPCSVC_MAXPAGES)
-		pages = RPCSVC_MAXPAGES;
-
-	ret = alloc_pages_bulk_array_node(GFP_KERNEL, node, pages,
-					  rqstp->rq_pages);
-	return ret == pages;
+	/*
+	 * rq_pages are allocated by svc_alloc_arg() on the first svc_recv(),
+	 * which retries partial bulk allocations (bc_xprt uses fore channel
+	 * allocated buffers).
+	 */
+	return true;
 }
 
 /*
-- 
2.52.0

