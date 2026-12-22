Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958333;
	b=LI/+FWOw9R1s5QaI32Mr3YIUN5ZEXtUJmL8ZKF6My1F/iqm8XHa7+SX+3I6nPDZPLDPt
	 +5M97hT+xAbJ/6hO5VzQpaJ3GPhsCyMdBtZ//1m2lI9d4tzBPtiIrPEbGsbldm0exT3sO
	 cI4voMW2oTF1DddjZBbPPt1PjhmqZuM53iWWsjasjhgoX1lB23Km/fmM3osWyhkjqlMJ2
	 I626qQa0nk5Bxr01FsOq+T+Xnpbp1ywpwNyFwaPyMUJxPI6gcceowQl5bPh5TydWzaExi
	 av08CdRgW2bcBTv4WSUetNtp8dLTlbrxWvgFm6QblpaQuNFGD4n7lqP6snENjVO9g9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=08N/wQL15zu4Fyc0NLdXeQZ2lgFCA/5NZqPt2iwGZAE=;
	b=CtUKAJk5sZ3zF36oWtVrCd7ikY0PvVUGmyqXBk5iR5IjiKSOqAuC5SfictyWjCW8rEW9
	 otnJV/UfBsByejULtlLSfN2yiUTI5n+ygCJJB8afh/ii5at/7+dyBpTvYLQePek/BMunS
	 oxlxWFM+sdHPIOdRIsutjTgnlzl36+IJodIMASsAnYrAAr1DeWHjwh5Vm7ktVSVKSmepU
	 0ms7hBm0f9MHvfKIN0safYpOUnOp5r1XMq8XRf9gzxld1R7IEFb2c5TJaYNaphY+jW6wW
	 mAjP+NrWGr7N2umgMDZdG7Z7Wf0C9n4L2tE9iG4uf0Qw19hus/paugs/NxzvM74Y9jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLeGMfKL;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126EF606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 126EF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLeGMfKL
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce44d36f097so228192a12.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958332; x=1798563132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08N/wQL15zu4Fyc0NLdXeQZ2lgFCA/5NZqPt2iwGZAE=;
        b=FLeGMfKLufmFUOpwQ0AquEgaOF6NGS+llnbsWLEG0S4KfL5ivEe8AZ1OIDYOrHtyjn
         IpjQUPAmL4tNd/yySL+9j/kxaZES5L6wD/EB7XnQ99VmN7CSZBu5aG7f4Hzd3T0JRq27
         1OUGjxD1RUYFCrHbXjLS+PdaCTVFCkcQM1u2Aiez0M5FXL/1PtPW8rxNyVWLAMtisqZH
         QMtaz+Ydkh1uWjD7T6zz7nNCT2Qczz+c/2beBYAc61jlVQIAD88aNqw8WuetbyOnmDAU
         DFPZgb9+P4HLtRlhqOv5qbI3BQ6l/UfYcZRyOgnteU7/U1eHEZL/HiBPk2vcBLRPVTr6
         4rrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958332; x=1798563132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=08N/wQL15zu4Fyc0NLdXeQZ2lgFCA/5NZqPt2iwGZAE=;
        b=e/laLIpr4H/iyZfXSsLGhoFTg+c96OMhSM0Z7HU8MAnsYmf6vxZR6m9ANx4B5LPp1R
         9EhfbVwuLAQsxycEGaK8i1RUk90yNNmhw1KNe9WjvL80btmOhLVoKYg4NgCGGEIzJ0BW
         GcLHeZFWViEVtbeo1i7+tWpV9OW+SYUfyVeTRb10xy+SjWEa2ONnrK8iK2lGBns7IWkH
         jYYM74u1TraBY4/ceCDhWInyCj7eGKluBhiAYWOVYjvpCcN8t5G9qyjBuN+wD/pPzJhA
         Q/DmvEV5m1tx/QN0AVFtJzb0Gkm2PpX+K8KHtXSOdnIYW5mv2VcEG/dT5keGWMAujEgS
         Uu9A==
X-Forwarded-Encrypted: i=1; AL+hErHory3x/exi5A/9UbBJfTrcU/fD8qHksg474MTu7a5V6MdM3ICCA0Nt663oJ1SNtxBmD+TWYeM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5hcnst9c6IcY0UPYUSnyO3XVtbiEvcepl4nSravS6pO84OT5a
	fRlSarRSuF7/pYSWD5j/Qv1xEMyVWu+ZmD91z6WDcMqCdOJMvKFI/sXp
X-Gm-Gg: AZFdTZfYb8l+7FxXT8foWaQn4dSY75zTnT9LIg2HTOujMvanBRjUeRieIW9rvYmS8qT
	fEZAzm1dTsyswR73hzmh4XKN57afEfVRIPD8tpJw4UpZ+yPDkGLqdZfZz/9v9RIuYI0opf4dEiA
	sfoGMsdrlk4zeK7bpz+r15RN4BMJhwoi3XUN73As/UK4vgz2ImtKL4C/SHYHk3BHiENRsLgELqX
	sl1sKDj7FtJqsh25BlCWBD34JSjq9uFPkzFJ/ghxOEZB1DKDLaDwfXS6vuMji0xx3v+OekeKhF1
	nmMGd9uzRPAcQPbRPEbArjN6jCoZTHZzPfMUAr1L2EgDBqhf8XTuELTjGNkQDFJvjpUgfms6sCH
	0bihAl+CxhufRD1428TYpCnn/alV5R3NUVXio4DQ1RX5vw5E/07FJpZKekhjQ3/PRThSPXtnBrF
	u4D1mbjsqIJidcO3LjtKqL6nOl4EIq9zCgD8YNq66ED5yKHjrfH0Rx6AE3P3SaiRLsXEUYHAHop
	iTazdgdAjKrPOCgcU8w1vUgxc0nYp+DofKyvHt43wu1+fzqADXAI2jTsv2abiztdb2S1k5U4Uio
	h0FbZWjlo3cjODsnCbcUQipn5yjCzMjfVEhCHUIPTaCXWzbejtDDkyE57K6pxbde/TeK0O3Z0yI
	xGwdg9p9AgXZ2nISM
X-Received: by 2002:a05:6a21:4903:b0:423:810d:dbf9 with SMTP id adf61e73a8af0-4306cd69353mr3014795637.41.1797958332463;
        Tue, 22 Dec 2026 08:52:12 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:12 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	endrigo.pinheiro@hp.com,
	filipe.rodrigues@hp.com
Cc: zhenwenliang@google.com,
	meatuni001@gmail.com,
	linux@weissschuh.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/4] platform/x86: hp-bioscfg: Fix auth token leak
Date: Tue, 22 Dec 2026 22:20:39 +0530
Message-ID: <20261222165040.276740-4-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222165040.276740-1-punnaysharma805@gmail.com>
References: <20261222165040.276740-1-punnaysharma805@gmail.com>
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

auth_token_store() saves the new token but never frees the old one, so
writing auth_token twice leaks the first copy. If the allocation fails,
the old token is lost too.

Free the old token before saving the new one. On unload, free the token
after the sysfs files are removed, so a late write cannot leak it or free
it twice.

Fixes: b2715aa2e135 ("platform/x86: hp-bioscfg: spmobj-attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
 .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
index 80cca4eb3b4e..09d92369a056 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
@@ -9,6 +9,7 @@
 #include <linux/array_size.h>
 #include <linux/cleanup.h>
 #include <linux/mutex.h>
+#include <linux/slab.h>
 #include "bioscfg.h"
 
 static const char * const spm_state_types[] = {
@@ -308,19 +309,22 @@ static ssize_t auth_token_store(struct kobject *kobj,
 				struct kobj_attribute *attr,
 				const char *buf, size_t count)
 {
+	char *auth_token;
 	int length;
 
 	length = count;
 	if (buf[length - 1] == '\n')
 		length--;
 
-	guard(mutex)(&bioscfg_drv.mutex);
-
 	/* allocate space and copy current auth token */
-	bioscfg_drv.spm_data.auth_token = kstrndup(buf, length, GFP_KERNEL);
-	if (!bioscfg_drv.spm_data.auth_token)
+	auth_token = kstrndup(buf, length, GFP_KERNEL);
+	if (!auth_token)
 		return -ENOMEM;
 
+	guard(mutex)(&bioscfg_drv.mutex);
+	kfree(bioscfg_drv.spm_data.auth_token);
+	bioscfg_drv.spm_data.auth_token = auth_token;
+
 	return count;
 }
 
@@ -351,12 +355,13 @@ void hp_exit_secure_platform_attributes(void)
 	kfree(bioscfg_drv.spm_data.signing_key);
 	bioscfg_drv.spm_data.signing_key = NULL;
 
-	kfree(bioscfg_drv.spm_data.auth_token);
-	bioscfg_drv.spm_data.auth_token = NULL;
-
 	if (bioscfg_drv.spm_data.attr_name_kobj)
 		sysfs_remove_group(bioscfg_drv.spm_data.attr_name_kobj,
 				   &secure_platform_attr_group);
+
+	/* The sysfs files are gone, so nothing else can use the token now */
+	kfree(bioscfg_drv.spm_data.auth_token);
+	bioscfg_drv.spm_data.auth_token = NULL;
 }
 
 int hp_populate_secure_platform_data(struct kobject *attr_name_kobj)
-- 
2.56.1

