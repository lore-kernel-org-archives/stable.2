Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787475;
	b=LCGvkquazTnLlE6LNdwUagh/em72yI7hNjCHhbu5uST57D7bOj4rx+d58wwFUZ2boFeT
	 Wz8JVH3lzgPMhypLGcptiebFJMo+QkNgkjOYC4yFMpPqsziHB1ofTVO32Djpc4cruAL0h
	 uilLmcvdmEy/pCVoA5bOaGjfZvCzN1Po3VfNJRXSkbw/OryGZ6WW1F+QjPmNl2QY0k2eL
	 wF4L0GKynhIcbZBG2RkCi2Kg7oXRA/HBjuCyBW9IimBAhYvHmjPrY+ddJiVQ4Ie11qKe/
	 8YHdEnexyo7ZiFsGPupy904uSa5Ox2y6YCuoBravGOo4RiycLbzxFMzdhlj6xClPymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787475;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iGHObU0oJAbIoTucQaOzmqwg302L+Yb8hpEMHCkVcGg=;
	b=gVI4Ykwwky5Mni4KDv26Rk+zfJN/ntdGNKE84cdMvLrgFzjCoCYjDC1DRVaAZu6JmJOV
	 j6xL0WPfOLIHR45bGKcwYRkwAyodQ8YJJh6PlUB9MEQD0mOgPCNy5lW803EIfyd/6DVyO
	 q+X/h6zzZfp3XbBrPHNXa+9bwBiVeEWTJRC+RProkp00WYkKjLwXYPYTK/VBipoWfexqq
	 BvP+wIA3m4J3Y5LiH2LXGUciy3lOBJ02PEABFxkohlua5hEXqhEacjCr0BoZaLbh9ZyGc
	 BQdvS2gYtiHg7ucl2d3tg551DU/+zrm+eHa5wELgp3OF23DKoZQOu65K6eiCON9i6rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WPudOjvp;
	arc=none smtp.remote-ip=95.215.58.139
Received: from out-139.mta1.migadu.com (out-139.mta1.migadu.com [95.215.58.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D6D606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 07:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D6D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WPudOjvp
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9OykCca+XLhPTkKwThTrTQHqT3dTw9UND120Z2toTto=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798787471; v=1; x=1799392271;
 b=WPudOjvp8yVdwXONEGA2/oqiSi9KekNDGALkKr4tIa1rCirT/8jcvNenXBTMWNWRGocPRpOG
 ESke8ce7AdtwM0mWP1D2DPmZhkyxmP0A1EUIn+3F3e/+MQ3XAnvTdF+dbJ3U032nBPVs1Z8xWt0
 Q+/vW2pmUQjhoGE21W6vjodE=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 514437a27082d444;
	Fri, 01 Jan 2027 07:11:11 +0000
X-Mizu-Trace-ID: 514437a27082d444
X-Migadu-Flow: FLOW_OUT
From: Muhammad Bilal <muhammad.bilal@linux.dev>
To: Shyam-sundar.S-k@amd.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: Sanket.Goswami@amd.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <muhammad.bilal@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86/amd/pmf: fix deadlock between open and unregister
Date: Fri,  1 Jan 2027 12:11:02 +0500
Message-ID: <20270101071102.79461-1-muhammad.bilal@linux.dev>
X-Mailer: git-send-email 2.98.0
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

amd_pmf_cdev_unregister() calls misc_deregister() with pmf_util_lock
held. misc_open() calls amd_pmf_open() with misc_mtx held, which takes
pmf_util_lock:

  WARNING: possible circular locking dependency detected
  init/1 is trying to acquire lock:
  (pmf_util_lock){+.+.}-{4:4}, at: amd_pmf_open+0x13/0x40
  but task is already holding lock:
  (misc_mtx){+.+.}-{4:4}, at: misc_open+0x53/0x3b0

An open() racing with unbind hangs both tasks, and every later misc
device open with them.

Use pmf_util_lock only for pmf_dev_handle and call misc_register() and
misc_deregister() without it.

Tested in QEMU with lockdep, with util.c built into a test module.
Not tested on real hardware.

Fixes: 98432eec3180 ("platform/x86/amd/pmf: Add util layer and userspace character device interface")
Cc: stable@vger.kernel.org
Signed-off-by: Muhammad Bilal <muhammad.bilal@linux.dev>
---
 drivers/platform/x86/amd/pmf/util.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/util.c b/drivers/platform/x86/amd/pmf/util.c
index 1f092d571efe..c17bcc56af4f 100644
--- a/drivers/platform/x86/amd/pmf/util.c
+++ b/drivers/platform/x86/amd/pmf/util.c
@@ -183,19 +183,25 @@ int amd_pmf_cdev_register(struct amd_pmf_dev *dev)
 {
 	int ret;
 
-	guard(mutex)(&pmf_util_lock);
-	pmf_dev_handle = dev;
+	scoped_guard(mutex, &pmf_util_lock)
+		pmf_dev_handle = dev;
+
 	ret = misc_register(&amd_pmf_util_if);
-	if (ret)
-		pmf_dev_handle = NULL;
+	if (ret) {
+		scoped_guard(mutex, &pmf_util_lock)
+			pmf_dev_handle = NULL;
+	}
 
 	return ret;
 }
 
 void amd_pmf_cdev_unregister(void)
 {
-	guard(mutex)(&pmf_util_lock);
-	if (pmf_dev_handle)
-		misc_deregister(&amd_pmf_util_if);
-	pmf_dev_handle = NULL;
+	scoped_guard(mutex, &pmf_util_lock) {
+		if (!pmf_dev_handle)
+			return;
+		pmf_dev_handle = NULL;
+	}
+
+	misc_deregister(&amd_pmf_util_if);
 }
-- 
2.98.0

