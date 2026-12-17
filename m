Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534676;
	b=yQHBm+RF9/x/nkTS6DapBwuRYhDZh7s6LipJYFfY5NbexeYKgsvqX7Qx4IKf+VB2v0Np
	 YAIdKpzKk4eVhPgK88HDhRMlonC3jVYpCDjd6n2wBnWGe2hYAe3SrMt5iffi8/ZwSN9US
	 LPpzmKSbBsyYyg7lJUuUYhrGw3LnkqhboOJLeB2TzNP/2e6pyerq+x6VJlJpcBHD+Ompz
	 uY43zDcr5ituv5e1Soug2idwwRxdYrSLy71KaECky+B+KawDJnUJcbIY2iPTHdwLPxwH8
	 7AooyFPRFt8iwr4MmHYh1ADXU8CtQla5RLm858q/rhWRy6PghDDCJt2eAQKsmni+pYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eMK0GZ0Wi67ItxTG7OLQXD7AmO6/wfm4IGNmXq38kwo=;
	b=15nji3ev9RflHPIcDGWzP7JWdcpJ9RwwY8MLzC2J4DUCz9I67xMRQRDiOPj7sz8dQbax
	 TtgjFeNQ8uMdhtDy5tkRHQUDpgkJZHm3ASJwKbv/1lcAA/s/ytvtcADH/fyTj9kQhzCme
	 s+L1MEXG+QN7tAAlMwQBE8/AxruHADTmpvUqj+AphHCWy6/bplM5myFzdB3WRC1+MClRy
	 J5/na3jDcavr36AUJ3NOR7QBiGN6YwlATvh+n3/uKd0EaY5cRDR4YFAKmaMhAKpQcNsvq
	 UDOQoKEpuy9cTmbZrE1ybzPEMj3QlZ/hRS1kzmGmyW/Jw27SlQTVuAlFI+NaNPBqCrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwVQzeGl;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169EF606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 169EF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwVQzeGl
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-74ab99038afso763381137.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534675; x=1798139475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eMK0GZ0Wi67ItxTG7OLQXD7AmO6/wfm4IGNmXq38kwo=;
        b=uwVQzeGl4HEjstZDaS9OINxXVlz21HCpyXrh6FqOubk+S6WlIc5B179EOok46G7NDu
         axiFGe9W/P5fBWVU89zv20RAQ7//M6TGsDo8VpijQdprDHpMO5xDY9pfThSJn60NsvNg
         OkEqx/fq0IXnjv6nEbainLCnx1Ewr3QBcsX2hZehHUtLQOqCF5lautMMp/DzVX9b2zFw
         SoF6a8/6zlWlV6Cwlk5tvmo+GVNza8rKEXYpzM2+NscXrXVp7JlMOXq0+K2OJuC3rFv+
         UsHS1XMmLpeYm5WfMgsYG+1bOkh8/xmuL804v/39jA9i075sFpwRlwnUXGIoLqpkanl0
         3UFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534675; x=1798139475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eMK0GZ0Wi67ItxTG7OLQXD7AmO6/wfm4IGNmXq38kwo=;
        b=oW0n1ZAsL7bcLxH63TCh1RSDxvpeiPYyOtrk3AkuT20GxX7akrLVtXmR2116i8B/mp
         BgwfdupX7//Zt1D3reTsAacIhinWWEGpGOnR6K4s9S8rNrqRvqTrwojp70v+24SlXwpg
         RGjnd24xmuAYPGZO7ww9wVQ4x33197Cw3NuUjpXlaI0ES4jNK8Tv54kJLhDa0ZPGKx57
         zwFoMbA4dMiGQtZCwsntaViEzrWu+9PQ6TkT4TxH35p/moboQxponlYsFt22neClIHU6
         t7jUqosCJcFxM7byrzdRskub10UJ0eHRAGkPLzVsg12THQoo1zQCaE0iCAD+txBoZuBO
         nJ/g==
X-Forwarded-Encrypted: i=1; AL+hErFdWBgQ59xZmusYxdYzIJ0lh6Q5o0n5XTJARgADopV54+bpOFntZlPjdIlFV8RBp+3dMfs2aHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7IQcf+4hSm61WvMxa5b9F5ioJdOMDpoGgt7DhXnL0gO5nKXsT
	1/honcMpYvt/7vqFtk4st2G8iqrRk2v/7IbFjGcaG9Jfgkbtpfm3RhD+
X-Gm-Gg: AZFdTZdfcK87JcL7Gmqd+AWwMHxEeljzuKcsSm3radiN41OwCe2/GT5hq8p4m3CRAof
	WoiW0rQzTczVyRg9FgEEwd5R9SG3GH/G3j6m23H0gBaV90XuErs5CjHtZf7S+NM5ypYygsiDF0J
	4dtKghLcHmVJbsj8RpSL6Ojx6J6z80ay6x43PJFmB7+AlURHRWjAxEUngIn1GOrjA3xTbWUvtw4
	f2EeS9DwEbxBB/NJ9Vgyf2AwmxP3BrERqw4b76oSZKeRmLoFq/Qvqy+D1BhncQK7r9NH+7dtfwR
	Ast5445I3gdKLTIoIdV+WnvmzWzd1GFhaNt6yz6wNUJhvbDVBZXHsuyQHspc5AyFJrIH2LVZfnM
	IRqeRdHtcRKA+HH7+m4ZXifO0ylLWZgKUaaOv8N9q617H8CAgap59fAADMil8JdT7J7cksvJTWw
	A6L0VssvqtsLpmnSuj/iQZ6HwQdXKDBC06YBv3QBe5CcQx4sDH6YV9rIlJT6MxhB1t2vkATV8WQ
	iFmejBTo+rP3sJdwSuel3GAP5xvR0THwaDKQbaD9yenWlmKva07ONNo9vAMuo1DAZua5jZ0i8K4
	hwdR+AGz5IrMxFl2NzzbkL4DWb715hHmFt6r7t8qrDXVgeXI73OyKw8xJFaHwFL6L8pziKwKF7V
	ZEnt/NUHORTIEZft8/y66aRWkYw==
X-Received: by 2002:a05:6102:a46:b0:7db:2e75:9dbf with SMTP id ada2fe7eead31-7dd6c35f331mr1694262137.17.1797534674989;
        Thu, 17 Dec 2026 11:11:14 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa7fcsm51023326d6.16.2026.12.17.11.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:14 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	selinux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] selinuxfs: Fix 32-bit truncation of mmap policy offset
Date: Thu, 17 Dec 2026 22:11:12 +0300
Message-ID: <20261217191112.52-1-ndokutovich@gmail.com>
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

sel_mmap_policy_fault() computes the policy file offset as:

    offset = vmf->pgoff << PAGE_SHIFT;

On 32-bit kernels this shift is evaluated in 32-bit unsigned long before
the comparison with roundup(plm->len, PAGE_SIZE).  A mapping at a file
offset at or above 4 GiB therefore wraps to a low offset, passes the
bounds check and maps an unrelated (low) page of the policy image instead
of returning SIGBUS.

Use a u64 offset and cast vmf->pgoff before shifting.

Fixes: 845ca30fe969 ("selinux: implement mmap on /selinux/policy")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 security/selinux/selinuxfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/security/selinux/selinuxfs.c b/security/selinux/selinuxfs.c
index 96a33b7d2b7b..b9f5d4ff022b 100644
--- a/security/selinux/selinuxfs.c
+++ b/security/selinux/selinuxfs.c
@@ -396,13 +396,13 @@ static ssize_t sel_read_policy(struct file *filp, char __user *buf,
 static vm_fault_t sel_mmap_policy_fault(struct vm_fault *vmf)
 {
 	struct policy_load_memory *plm = vmf->vma->vm_file->private_data;
-	unsigned long offset;
+	u64 offset;
 	struct page *page;
 
 	if (vmf->flags & (FAULT_FLAG_MKWRITE | FAULT_FLAG_WRITE))
 		return VM_FAULT_SIGBUS;
 
-	offset = vmf->pgoff << PAGE_SHIFT;
+	offset = (u64)vmf->pgoff << PAGE_SHIFT;
 	if (offset >= roundup(plm->len, PAGE_SIZE))
 		return VM_FAULT_SIGBUS;
 
-- 
2.43.0

