Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506949;
	b=rS0E2uF0Vv3zWYqtf3/y0YYH0fhMF5qtZP6NaptnkA9BF6Nn5VDhTuxn/FsZynXHEZn6
	 6zMTemG/9srq/M4GMpxwWzKBxZo77wie6pWAwa5M09o1A26eFCfGXS569XogQDjgWg2Ds
	 oarWnczhBvfc427IuvXKKjHaFmfQQ1mGt2YAAyT4INRKoA5qBQnU4C0OsUEine3FGwlXP
	 7t7AlxGy7vkggQ9LZjfSG1tON2p6lg1kgBeUoqmz+0gI1yUbvZUHxBTArJnPirJbH56vn
	 E/15tU8Rjb61LtL/o2+bwR7iJRS2ifNGSatG7Up3H0vEK8O7EuQT6/gjSLNGGs4dkKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=bRPhCemxxk9nKu0fJsYwfdKy54W74qJBzzzH/Z7amME=;
	b=Iuozak7l+9jSnFk0syMZyKrZGpjqMl4vJR+rSsZjfe2ejulASCJgY7P0c9OXjet0wTDx
	 4l09jB9rsR7KM/fwTsk9xEqo4tJb/K+GKQUOwHSwGHHH8lFqybntQN/XYTH1MS7bfUkjc
	 8y3jiCdspxx8XyMXzGf0Hmochf6lAt5SOL7aSQe0D1lvFB2RighWtkuFFjZcKYykgOztz
	 C+4USksAkrsVRVtQwnos/2UnZ29AX4g1K1uwoCCN0cnCVL5D3sCZ5GRAaP1Q2WSeboI+E
	 8DwuIBxSZZdpaO9o/Hlak5Q0/0e9QXZ1jihI5hqnmDC302RJHzAaOq4vCwhyYo3x5Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoKOa5R1;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7752D606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7752D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoKOa5R1
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa5103so342838f8f.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506948; x=1798111748; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bRPhCemxxk9nKu0fJsYwfdKy54W74qJBzzzH/Z7amME=;
        b=SoKOa5R19PZyVt+BgeumdBAaf3ncXMTgZu8R4ak4zl6KzfRdLAPg6BvdQcjE2KTh+W
         d+fodRi1VIF/7l1g3UJZ9ov3F16CqfaA9c4jBGVYWZcy2QqPMEDMP9R0wQOQzZXaH+db
         1AWtZUfesCZnA6Iw7lXxvKynpIIjXDq6tWFiiirLemFYwQGoYNPl5nBjswdam9mGMiDv
         DCxmoH6nFQqYdoKyRFnkPQKUn83J4jyAFt+6BSQ3X3iHax9V/gVFDtGAk/CfDyhhosqA
         TiWIQkM9CwyelevrV/QDpvScSfm7bJEtGdoelDSXfR2tpdIMKXvMh29p1hPVPfDxl/0m
         yNpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506948; x=1798111748;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bRPhCemxxk9nKu0fJsYwfdKy54W74qJBzzzH/Z7amME=;
        b=jRkwY5LXObTAa5oQkd87Y4uwAIn/AaY9ZhzCOaQasAZbo5wxB0ibAsRZr3PBui2fH7
         uZNxLN/yTrgtaecoXXNwNryw1/+b3UWj9MKnfoHUbGCHJfSfLYhYlN4b+i7PJ4+L2Lht
         zigPMQp4sq4JogF29ELhGMsJyMMYeTGKbTR0GYAw2y4rlRIvbJeDTlU3KshukgH+DgfC
         wZQJyJgJdANMixIDILsz3Z0I2Cif8mWYdKz/mZ2IrR42ON14IqNaK61V8r2YlFuepwNX
         ZAVaOiRUdTZb0E8aE12UTzwp9wgvtJ4D2PuJlIBiMnsiviJp4Cn5kOBTMjbKbxhnLCE6
         cmgA==
X-Gm-Message-State: AB4q+uGTQJg6+JwbQaDQEAOB6hZHyeGoN0WWca44nU9R6FC2uKVcNmBc
	bewr5stQ5DAl1T1FnQdrxS8hHMhDUWMqTDTq8V+lG6IPYxLMRElz/grp
X-Gm-Gg: AZFdTZdttLV2siuZJT2Jxv/gnJV97rzbm9+g3au/Y6FkUmVPfRpoxJgzaXLDTw1I8ab
	6QecetxNFqDJNawGW3y9ctV4Ps6ZamzXFmGVy8/lsWaL9Pd1q0minQ/ESLpb56vsRigKanfGEib
	7eL8AnTnFdWORcF91HJqX7pY8QtnV7XCGCRAJtD6jvidSbpyHW2vlSZICGEvC50ft2mhIMGl+FS
	70oNBMjPos+vMkQCUpbLU131Is6eSeXQSyF1qRpCR9Z3efT4ibYnMFlfcvDYWLMF8seTy9WYX6L
	mpfAfi+7cDtt2liQv0MoLTzh9gqdyF33HQrimNk2/vHymB2W9OvXNTbFxFSz7QTPFyQjFu8XLkp
	Yc5zAZ4M4Ckt5L/zzMRvhlNS6vkrQALc7432RK7p8dihExIbRs2kIz/SD8CzS1m/OsrupfxK7PF
	AmYoGp/LKzJQc+0tc28gR4aBZmgyIavUEo1tuH5L9XyoXTbXu/yTBKxfDN3T2+ZcxucTgbA8qYV
	2zolQHLyqI5Tt5VrnOHVQL0rYKPlqd67j9Uug0T4mp0rfDzcwmrtGRql4VxR/Yca3/ZZovTVK18
	CaUFsEXNWZY0Z2x2K4TJPHcFGrle4Bq6aykOoCqmhxnhi7RX2SgFJyUwtYcdF4XHM6acx9Rbum4
	=
X-Received: by 2002:a05:6000:22c6:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4ec1d5ac680mr2603764f8f.34.1797506947719;
        Thu, 17 Dec 2026 03:29:07 -0800 (PST)
Received: from SurHub.localdomain ([196.188.114.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm7605076f8f.3.2026.12.17.03.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:29:07 -0800 (PST)
Message-ID: <6b23c783.5a7bf041.188c97.0766@mx.google.com>
Date: Thu, 17 Dec 2026 03:29:07 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org, dwmw2@infradead.org
Subject:
 [PATCH net] ptp: vmclock: prevent read-only mappings from becoming writable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

vmclock_miscdev_mmap() rejects writable mappings of the shared vmclock
ABI page with -EROFS, but leaves VM_MAYWRITE set.  Userspace can map the
page read-only and then upgrade it to writable with mprotect(), after
which the guest can corrupt the host-written timekeeping data (sequence
counter, UTC time, TSC offset) that the vmclock ABI defines as read-only.

Clear VM_MAYWRITE on the read-only path so the mapping cannot be
upgraded, as i915 does for its read-only objects and as fixed in drm/vc4
(CVE-2026-68445) and drm/panthor (CVE-2024-53071).

Reported-by: Abdifatah Suruur <suruurism@gmail.com>

Fixes: 2050327242269 ("ptp: Add support for the AMZNC10C vmclock device")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
--- a/drivers/ptp/ptp_vmclock.c
+++ b/drivers/ptp/ptp_vmclock.c
@@ -372,6 +372,12 @@
 	if ((vma->vm_flags & (VM_READ|VM_WRITE)) != VM_READ)
  		return -EROFS;
  
	/*
	 * Restrict the read-only mapping so it cannot be upgraded to
	 * writable later with mprotect().
	 */
	vm_flags_clear(vma, VM_MAYWRITE);

	if (vma->vm_end - vma->vm_start != PAGE_SIZE || vma->vm_pgoff)
		return -EINVAL;
