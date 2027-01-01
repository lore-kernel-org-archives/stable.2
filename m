Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786045;
	b=vmWgmoKgtcDBrbhlu2QR0nGcV7dmF43ZdMBcQhDr5MiLFyjHadS1kB/KgqdxDld6KUOv
	 M+SbUPcEKnR5fwUwFFhoRGFEAIt13t7/jj4FrMszJR5tJdhGU3CUCKA38dE1R9mQ4h1Gi
	 XdwxfjMoqkJ5yUJTOGg2okDLMs3mVAUgebPlkf5mfRu9TqUrFRjn4DJgV13TlEwo1Gi5j
	 YFO/F714CWZnc1/0PuxvEGHzglITiKY9kUnu7/u2QxTKZ9n1/t2jajIc9xYY3zABKl2tv
	 1EqTb3R+mRzQl4zPovwXonmjW1h6LMVBJWM8oMpeDRfQFb83WeomhtTVic0RVo0Aq8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786045;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tYCb2CYPiyUFeTsNMPPuN/ArmzqL7Ixzw7J03EVBOHU=;
	b=B3CrVop1K1CasO3J9ddL0+jiWfdnIyKD9AxQczWkGoIONybAfJHoB/lO2pIdRsNanCfW
	 CsF0469uzfjYSQR5/KkGcSqBWZCgJ2Bcm6m1RupbJiN3HG152ZHKWiGM6grwprwqYQ1PQ
	 d5wrRL0y78+wgB75fiS5zWp0L2AyAot8FqUnRoc593oCk8jsylLq1oCpjtzBU0T3WmFdv
	 bKqsIbQsWnbMmdzyQrfB2Vvj1rSp3j6JAcYucT/bjMKrEYclH+4L63iSDw287Da+ha1Re
	 T54Lj5KzsttQk7+WB0chw+Kf/h84fw0/m6Kqu5hVL9E5+QZEbfAfkQ8VFWnNhk9QmZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BItVzxii;
	arc=none smtp.remote-ip=95.215.58.1
Received: from out-1.mta1.migadu.com (out-1.mta1.migadu.com [95.215.58.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7A5606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 06:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F7A5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BItVzxii
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gMIoZ2lLmAhKgcFC+zBnp6WJPG8DhfNd7wK3ZrqqZo8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798786041; v=1; x=1799390841;
 b=BItVzxiii3T/WZ01+E0ihUpLFFQx+GVh3pl9rEjSI63ssIEc9hfs3EaqfAT5kh3JZPezU3uV
 vMoQ9hOXEuWUcB9ZyCF6PH1MnNRZVEfOt8WDH5lxLScGM/HVSrrMokH8T2+06SAAIFYVY9nCU1m
 fvzeh7FQ4ueGHBwTWylsgs88=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f0619739c5dbf0c5;
	Fri, 01 Jan 2027 06:47:21 +0000
X-Mizu-Trace-ID: f0619739c5dbf0c5
X-Migadu-Flow: FLOW_OUT
From: Muhammad Bilal <muhammad.bilal@linux.dev>
To: prasanth.ksr@dell.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: mario.limonciello@amd.com,
	divya.bharathi@dell.com,
	Dell.Client.Kernel@dell.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <muhammad.bilal@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] platform/x86: dell-wmi-sysman: fix heap overflow in populate_security_buffer()
Date: Fri,  1 Jan 2027 11:46:58 +0500
Message-ID: <20270101064658.62772-3-muhammad.bilal@linux.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101064658.62772-1-muhammad.bilal@linux.dev>
References: <20270101064658.62772-1-muhammad.bilal@linux.dev>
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

current_password_store() updates the password without wmi_priv.mutex, so
it can grow between calculate_security_buffer() and
populate_security_buffer():

  BUG: KASAN: slab-out-of-bounds in populate_security_buffer+0x8b/0xe0
  Write of size 511 at addr ffff888006618ac8 by task init/57

Take the mutex in current_password_store().

Tested in QEMU with KASAN, with an SSDT providing the WMI methods.
Not tested on real hardware.

Fixes: e8a60aa7404b ("platform/x86: Introduce support for Systems Management Driver over WMI for Dell Systems")
Cc: stable@vger.kernel.org
Signed-off-by: Muhammad Bilal <muhammad.bilal@linux.dev>
---
 .../platform/x86/dell/dell-wmi-sysman/passobj-attributes.c    | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/passobj-attributes.c b/drivers/platform/x86/dell/dell-wmi-sysman/passobj-attributes.c
index 79b8f1e34e16..954728554ae2 100644
--- a/drivers/platform/x86/dell/dell-wmi-sysman/passobj-attributes.c
+++ b/drivers/platform/x86/dell/dell-wmi-sysman/passobj-attributes.c
@@ -6,6 +6,8 @@
  *  Copyright (c) 2020 Dell Inc.
  */
 
+#include <linux/cleanup.h>
+#include <linux/mutex.h>
 #include "dell-wmi-sysman.h"
 
 enum po_properties {IS_PASS_SET = 1, MIN_PASS_LEN, MAX_PASS_LEN};
@@ -61,6 +63,8 @@ static ssize_t current_password_store(struct kobject *kobj,
 		target = wmi_priv.current_system_password;
 	if (!target)
 		return -EIO;
+
+	guard(mutex)(&wmi_priv.mutex);
 	memcpy(target, buf, length);
 	target[length] = '\0';
 
-- 
2.98.0

