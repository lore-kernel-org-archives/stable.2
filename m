Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710038;
	b=r0bdWL5RZ/hJWFPTh1xrZn4o2C/BApwKnJFRWYBEZS31mCnZnlraO2nG0+rAqYH6MmvQ
	 3+f8qUObDJyiB0eWc3xHutt2RoqC/bKqvamFpejOSuDfjovIPR4AlHWAPk+PQdSFQklHe
	 ffAwl46vMYgu51eT1ilGLvK8B1gqGyNBV7hjEol9O2S+7Uu3Bti9e/p6IbwBTX8rL4cgf
	 4hXnOzo19F42LF6VGZWhNaInIn1K184g9BkdyyJMQEyMGNMG0JcvYldM/f5Y8TDafFkJQ
	 zhIpE35EjpeTDPdw5v+HZCnYvU6Qa++EGulfZhmQt//dQ+ugwtFHKxCE6icoQhATxVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710038;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=y5SkJ/qByamfMFE9Z40yx1xpvKcEjGC6YefISm12Y1Q=;
	b=uW0UsBAsNkFMyXzvOnJ8YsfPtfVMCcbRtdQ8MhS1xCrqm8ncIFokApihaBrcOGdc0RWC
	 WdRpYSebtpA9KIug7X9AmDVNsQWRI9vdqGxOsZU93EcjOYmE+OOT8dLnsB6L8Mf0+74A5
	 OaxfExLgQaYZHrJzpiF40gq9YIywCwx6/Dmw0/YJJMn3IAmaWWYzNhOW9o5g926v98uOf
	 MEIOuLdyYzPeWkAvl1bPMQ8+S7HCHUFaarAc06x0wLy0wMZzpm+ZFCLTeIbS+wElSQA8J
	 W8bFystZwyCXSBwaAOjlVyVVmZkAti5r1c7OxtW7rBlxYQrVJ6KVAr0vGv4MpIUgEQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rh8D3Vf7;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC50606A31F;
	Thu, 31 Dec 2026 09:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC50606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rh8D3Vf7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=y5
	SkJ/qByamfMFE9Z40yx1xpvKcEjGC6YefISm12Y1Q=; b=Rh8D3Vf74NtsSGSn1k
	5WrlKEZCC0KpDiUPbZCqSiG+1Gp/Lq0815pjEwRQ1gHB4Oc3PkFG1UtKIAyz1/Js
	ObhkeA/dsvUah1ODY8VWcB4yD8L74gIY5ISQyCn95aPQOvgk/Yr6NPjen4HudM2x
	DVHB2X9LUnCs2ykmRa4LokbGw=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD339D5IjZrvOP1Rw--.29916S2;
	Thu, 31 Dec 2026 17:40:09 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Matt Porter <mporter@kernel.crashing.org>,
	Alexandre Bounine <alex.bou9@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] rapidio: rio_cm: bound copy_to_user() length in cm_mport_get_list()
Date: Thu, 31 Dec 2026 17:40:08 +0800
Message-ID: <20261231094008.2932504-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wD339D5IjZrvOP1Rw--.29916S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFW7tF4Dury7CF1DJry3twb_yoW8Ww4fpF
	WYgr4akrn7X348CF1kua48Zas2va97ArWjgF18K34fAr15uFyfu34ktrWagFZrAr48Xr1j
	9Fn09r909Fs5AwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jTE_NUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2xovwms2IvpXAgAA38

cm_mport_get_list() allocates (entries + 1) u32 elements in buf,
where entries is provided by userspace (1..RIO_MAX_MPORTS). While
walking cm_dev_list, 'if (count++ < entries)' increments count even
after count reaches entries, so count reflects the total number of
registered mports.

copy_to_user() then copies sizeof(u32) * (count + 1) bytes instead
of capping the copy to the allocated buffer size. Whenever more
mports are registered than entries requested, copy_to_user() reads
past the end of the slab buffer and leaks kernel heap memory to
userspace.

Cap the copied entry count with min_t(u32, count, entries), while
continuing to store the full count in buf[0] so userspace still
learns the total number of available mports.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: b6e8d4aa1110 ("rapidio: add RapidIO channelized messaging driver")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/rapidio/rio_cm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/rapidio/rio_cm.c b/drivers/rapidio/rio_cm.c
index c55af5924da2..97f70bd76740 100644
--- a/drivers/rapidio/rio_cm.c
+++ b/drivers/rapidio/rio_cm.c
@@ -1642,7 +1642,8 @@ static int cm_mport_get_list(void __user *arg)
 	up_read(&rdev_sem);
 
 	*((u32 *)buf) = count; /* report a real number of entries */
-	if (copy_to_user(arg, buf, sizeof(u32) * (count + 1)))
+	if (copy_to_user(arg, buf,
+			 sizeof(u32) * (min_t(u32, count, entries) + 1)))
 		ret = -EFAULT;
 
 	kfree(buf);
-- 
2.54.0

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

