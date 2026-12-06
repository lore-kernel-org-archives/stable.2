Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556835;
	b=FsT6Bg/DdpG8u/2SozUcffkEhH6e31kcL3+OB+EmjZklRjt/ncACMvkP5S8wghPmS+QB
	 N4bdqdF62iaKUIT2JOMJFyQTLpUqFIWZ4ObjF9yzpvRhkgK8EiI/wXgP5KSQkGWPv6hr1
	 23Hcddh4EROWm9abtebVZb3XmKHlaijRGrq3nne0iTMXKYtCY07MrmgzXrATnsFlDBtzg
	 SVivGtd0/p71qHe9Ph9Llfj0tcg5p1EEICyNZl+Ancf8WZ+ulxaEc+9EbPQgFTiBpBaqF
	 djhbGYmUzMHQ69JZSiIHqzUwS3EcTIi/fHwUoxfPMdkPO+HjOG4py/FXuj9LPRmdC0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uB/gjZhnIVSzG+2vTKLecMfJkArkIkjmfh18O1r5Ug8=;
	b=4QmWGVMF+0b67+Q96yd/Wwt/bHxetghaWak3B9E6dDyOBSE481pu/gBC2NkFhHdwcano
	 rCe3qJE1c0kAqJLN9Rnujit1hb6MbOAKtLobb0y+7i6GEVjrSnHsX5RJodOAvkbImhYBb
	 bWkXQRQat7hbNfAMXkvBzFrxLDVBv4ciynFdMwytoU+TvPneGHjPt7uIr13ELsXp/3QW4
	 yt+jJWzR5pqPcdikJF4tFt45arQPWaXzCMnDdS6/s8JvGyYd+J2UF7hGGShsPKVLVu9Uy
	 rINp8IPbhl3rjtu/F6V3nh+VaQLSjO4YxaDargyJY/UyuPglDHF4l3xww6HPB014zgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+tOCgEc;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1EF606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 11:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B1EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+tOCgEc
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4072621c88.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 03:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556834; x=1797161634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uB/gjZhnIVSzG+2vTKLecMfJkArkIkjmfh18O1r5Ug8=;
        b=h+tOCgEcX5neZ6JbBxWd8H22idEr9o9ZXjjq5/HhexpOjwnn3v/fKH7iaBpv6DstGP
         T10o68N3qeES8t69JG86ACgML7PUSKwkKRHfbgXSlzCt8wBbOkpFKpf4J9SKjWLrVW0V
         2WYRLFdrjKd2Mk89lI7WzskDHGpCmXIG2q6aF1CUlM/zMIlJ/KZQN8RfLFScw66NpqYP
         NXZFT2CAsR2qdm+BbMwnZzWAWBn+UJQbI+abPfX+Lmwnri01yQC/u1uETtRUbBYKDOKK
         zz/wk8nCzy3YvO9NM17ISR3jmkYW6YOxUI0SaGGkb+XNVbQIbtdq/rwo/YS7pvcuashk
         gi/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556834; x=1797161634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uB/gjZhnIVSzG+2vTKLecMfJkArkIkjmfh18O1r5Ug8=;
        b=pUmvFUICEXrVKk+gjng1BPVByo27/S9JkglJUHriy/qGK3do2hwdOO5x4WdsXaU1ho
         E4+QavMDSCzSyWfXQ7FLAkTo6UC25y6u2iKV+7EQlFvBukcs6oM+GzxbXQdBnRVfm3Gg
         jgScHxfQaXKnkbtmlERfx2I6dITyHrh6cOD4Tb8CkTGBI26gADthkxaKyFrzBQh8Nd7o
         3hDwrwXevexaOYs89A2NcdcAkwZFEwaZca8uZ7J2Mt2yuzxNnc4VTOOv1LUTVySBaiDY
         kFoSfLahRFnjy3ZAMy6avvYs6SU+ZC5jKMMPl0Zy/C2e+/a/wm9WCuysVMGYxlKK7sHO
         +0MA==
X-Forwarded-Encrypted: i=1; AL+hErFY9Pyxenbd5681ZMX3jWvygu4FpnM0kM+bSYlzHJp6H8Yq9ugBQSlysRigeLGuDs0HZ59Qejo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QvdGvYwasKHYZtLGe9g9T+fA15UcCzzZxIqR8YhoQQA6oppzV
	PtIPP+8uoa2ucKugoMAYjYaxNIpxXI0PHVOW4OkCBV+PBWjQ7Ssu1dy2syWJVsUB
X-Gm-Gg: AZFdTZc+ZEApdnON9sB/lAJRD7Y8Bifxh2vKlDr31OWt8cZ6PsV3tEYkbY8ZQHqZMY4
	oVKhXGzJdYFW+GF9I7/77thRaJ19y+ZjXrPmnfQPZaUgFnkeVb0TxkY8JV9u+b7o59UZOAjjzus
	aciz96G6CW+lBZ3PIrnyfioHSPngcZ8Mj6wrn88/07T44RcOi09h298nFfHqbAVEURSxB7BzmB1
	bhQLTROu55P98nG5kAZv6RY8EB1HlP0/MBgibazqHNlqtPXOF36JyCOK1vMa+rMDaeyVo4E1bZ0
	I6Nox89S8J/d/bSI0oUIWZajcGV4INfYOwLIRdZkzzGXkWJDjjJMR2skl4EnuRaRgCDnCO0gPKi
	iiGLT/d7+OkR1QyKAseAEDZ8Q4rivPW9k+YuhhE4a4bGohZ3W4ye3a8Km+f01MUW7MJeO1ud4zN
	9BFWP2JH+ucNddZ+9FpNYqWXkMG1/lA4GVyS+XJ1L0oxRn2hXNrqJXjRZefrcL97sdaJCdbiAsC
	IGrt8+EbkoPjBtbATZyi13rC/o9eT08F5dTdaC4sRI6m2uH7W9W2kRaRyCM+uK3E7d8c69Pq2GR
	1rXBGwTzs+ukSFeUv8/o98P9tRnze4LZtXZ+JjCW
X-Received: by 2002:a05:701b:2715:b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b5d70e6a8bmr7439671c88.21.1796556834430;
        Sun, 06 Dec 2026 03:33:54 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm26512724c88.14.2026.12.06.03.33.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:33:53 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 5/6] usb: gadget: f_uac1: serialize bind with a mutex
Date: Sun,  6 Dec 2026 11:32:54 +0000
Message-ID: <20261206113255.91550-6-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113255.91550-1-vineet789thakran@gmail.com>
References: <20261206113255.91550-1-vineet789thakran@gmail.com>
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

f_audio_bind() sets up descriptors that are shared by all f_uac1
instances: setup_descriptor() rebuilds the static f_audio_desc array,
and the AC header and feature unit descriptors live in the file-scope
ac_header_desc, in_feature_unit_desc and out_feature_unit_desc
pointers, which f_audio_unbind() frees.

Nothing serializes this between instances. configfs only holds the
per-gadget lock while binding, and the UDC core drops udc_lock before
calling the gadget driver's bind(), so two gadgets bound to different
UDCs can run f_audio_bind() at the same time, or one can run
f_audio_bind() while the other runs f_audio_unbind(). Binding and
unbinding two such gadgets in parallel loops gives:

  BUG: KASAN: slab-use-after-free in f_audio_bind+0x2898/0x28f4

Add a file-scope mutex, as f_midi2 does with f_midi2_desc_mutex, and
hold it in f_audio_bind() from the first write to the shared descriptors
until it returns, and around the frees in f_audio_unbind().

Fixes: 254cb1e0d78c ("usb: gadget: f_uac1: disable IN/OUT ep if unused")
Fixes: 0356e6283c71 ("usb: gadget: f_uac1: add volume and mute support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/usb/gadget/function/f_uac1.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uac1.c b/drivers/usb/gadget/function/f_uac1.c
index 6a5c00d3a8e6..012f8d4be0c0 100644
--- a/drivers/usb/gadget/function/f_uac1.c
+++ b/drivers/usb/gadget/function/f_uac1.c
@@ -16,6 +16,7 @@
 
 #include <linux/usb/audio.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 
 #include "u_audio.h"
 #include "u_uac1.h"
@@ -126,6 +127,9 @@ static struct uac1_output_terminal_descriptor usb_in_ot_desc = {
 static struct uac_feature_unit_descriptor *in_feature_unit_desc;
 static struct uac_feature_unit_descriptor *out_feature_unit_desc;
 
+/* Serializes access to the descriptors shared by all instances */
+static DEFINE_MUTEX(f_uac1_desc_mutex);
+
 /* AC IN Interrupt Endpoint */
 static struct usb_endpoint_descriptor ac_int_ep_desc = {
 	.bLength = USB_DT_ENDPOINT_SIZE,
@@ -1249,6 +1253,8 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 
 	audio_opts = container_of(f->fi, struct f_uac1_opts, func_inst);
 
+	guard(mutex)(&f_uac1_desc_mutex);
+
 	strings_uac1[STR_AC_IF].s = audio_opts->function_name;
 
 	strings_uac1[STR_USB_OUT_IT].s = audio_opts->c_it_name;
@@ -1819,13 +1825,15 @@ static void f_audio_unbind(struct usb_configuration *c, struct usb_function *f)
 	g_audio_cleanup(audio);
 	usb_free_all_descriptors(f);
 
-	kfree(out_feature_unit_desc);
-	out_feature_unit_desc = NULL;
-	kfree(in_feature_unit_desc);
-	in_feature_unit_desc = NULL;
+	scoped_guard(mutex, &f_uac1_desc_mutex) {
+		kfree(out_feature_unit_desc);
+		out_feature_unit_desc = NULL;
+		kfree(in_feature_unit_desc);
+		in_feature_unit_desc = NULL;
 
-	kfree(ac_header_desc);
-	ac_header_desc = NULL;
+		kfree(ac_header_desc);
+		ac_header_desc = NULL;
+	}
 
 	audio->gadget = NULL;
 }
-- 
2.43.0

