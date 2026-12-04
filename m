Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376093;
	b=vn151LJhLju510f+FMzpKguNtSTqafkeK0/cPpewIJrUhnA48P4vJlJd2cfcT3w+scfW
	 a/ksIZ3upCd7mvREOXn+chZ7rbI8PPH296kzNzBtLABdm3uaLFCPVDeoRQX9EK7azi6rL
	 Ba1xITprEBw7NCQjMVdDJjJgil21AqxrPFw6FS5avo04M7pg1de8iHqCQj58+lRGQYfT8
	 GoamgGfoFRO1bnz2RLVQwABYptTs4ae27WT9SKUfc1V86HqoFsz445a6z1FrT3xiaUPrK
	 aZCV+Tzg3tl9Tz43OJ/NRyJJgr6yL/YxtC/96ZEYUEHGgKyHN6wf+7Zd9lbNsjjna+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FmPmpfwehpb2j42xRuldC4EoYP32YDufqhGZrHJ7hrQ=;
	b=xe7a6B9tMVC463xBACDBXarnMg9imXscwT7wvXYbtwvdexW4dEsJbHUawre8p1lEYXkq
	 qO9hp5FBasrM4zo9dZtFXqFDxTxIUeLNgJRCCP44NIHgljb8yvCR/wFRwM+SuR7IB+Zzz
	 7tAUUO8l4I0ym/d61LCe+fSUBcNAaZ+p3sF8X2xJgI35R/bH1i5JAWPFGz7ivr/+CwJAN
	 09Awt2Wutlva+QH9dPnSvokChowbXarSAlqnzlFlQHmJED9eYdOF+CtgK7EL3lfgQgKkQ
	 nAKp20QsgjupExVPydfVFBw/gnPzh0kvFvY3PgiYVXgFzdhhCbtaTXOGkzqSbAtETSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kyletso.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WJklZNA6;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE57F606A68A
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 09:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE57F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kyletso.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WJklZNA6
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a073778890so573483b3a.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 01:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796376092; x=1796980892; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FmPmpfwehpb2j42xRuldC4EoYP32YDufqhGZrHJ7hrQ=;
        b=WJklZNA6B1X3Oen8/wPXtoQ1f55syPr76obiV8q272eYolm5F5Ahu/2f8XUujtDcUz
         0LzcRgqQzaCYLf+qUWS8j7yvRDIrEpUf8pAkPToG0PgStwSx7Hj0ItGFqx5oexT/IjjP
         Pheq8MOo6XVQhMTDa9ZY3FXkZyzlXsXR7xfC8arY7dVcJULH0Emzu4xrCq456eHMuMZV
         ajT1b4AWjBxI8Q2lm2EBLv/1/6DwCr7qBV2rPNTuc0ZxqIDLdueAzzAaUw5+0sfXGpdM
         KL5CskrEnQ2DmFByU63RAAciPgfAU9ULcvhX4rOFP0cKoLs5obkgTUIO4u0i8HqYLz+O
         HqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376092; x=1796980892;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmPmpfwehpb2j42xRuldC4EoYP32YDufqhGZrHJ7hrQ=;
        b=gYojOeb/P0VG/RUHjqVWQFRlLFuIl6CegbGMLsUjBUDlj+3ZerXVgb6JkQAc/i9Yt6
         GqrK7uW/WdjJMR4EKztOyS5NvSSl0EegMZMCSh46oil1MiwoKN9+05XSQXpYesEnOGJ/
         B2B50nKmT4wIV6p3sOBuJdv+py6X4wqIWZNn/fUk7s5hrgQXkWhXhK6wSO9Vd+t6C8aM
         cqJrXcLnb6uv3IEXhSg1xVMQupWwrrzV4r7XqJUVsnfLMpTalGm6oHha40P54tQ+m71i
         VA08uH90g7PVQzdclWxDmG00SQtBQtEazR7AZ2yicPsBWvHMZcunb1Qa752GtqHw8PKw
         X9VA==
X-Forwarded-Encrypted: i=1; AL+hErE31yCzEA1cXQLhi40Nze1cT1TTNX1HhZp21fJ1KPW6KDPW9gYKgmcuybFOHXUIL73BMfBkcIc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Iv9SD0dryPe3rbrU9FX5fo4IEPK9AONfCi2ZpRYmkX50SAkOU
	aYR+4XEXtJnUEBm7FCLH3mhX+KAiEFL3Fkyohp22ZyPzDkwJRWKH9wHns2ndB5wLkiLEeA1Tsmn
	fu6a2uwTg2g==
X-Received: from pfbfr15.prod.google.com ([2002:a05:6a00:810f:b0:8c5:614:d2c8])
 (user=kyletso job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:f0b:b0:88b:9eca:951a
 with SMTP id d2e1a72fcca58-8de2a69aa3dmr1397617b3a.1.1796376091840; Fri, 04
 Dec 2026 01:21:31 -0800 (PST)
Date: Fri,  4 Dec 2026 09:21:29 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204092129.3276973-1-kyletso@google.com>
Subject: [PATCH v2] usb: typec: tcpm: Fix out-of-bounds read of the pds and
 pd_list arrays
From: Kyle Tso <kyletso@google.com>
To: gregkh@linuxfoundation.org, heikki.krogerus@linux.intel.com, 
	badhri@google.com
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Kyle Tso <kyletso@google.com>
Content-Type: text/plain; charset="UTF-8"

select_usb_power_delivery_show() iterates through port->pds (via the
pd_get() callback) and tcpm_find_pd_data() iterates through
port->pd_list until they find a NULL entry. However, tcpm_fw_get_caps()
allocates only port->pd_count entries for each array, and
tcpm_port_register_pd() fills all of them. Without a NULL terminator,
both loops read and dereference one entry past the end:

  Unable to handle kernel paging request at virtual address
  adacafaea9a8ac1a
  Internal error: Oops: 0000000096000004 [#1] PREEMPT SMP
  pc : select_usb_power_delivery_show+0xa4/0x110
  lr : select_usb_power_delivery_show+0x90/0x110
  Call trace:
   select_usb_power_delivery_show+0xa4/0x110
   dev_attr_show+0x38/0x74
   sysfs_kf_seq_show+0xb4/0x130
   kernfs_seq_show+0x44/0x54
   seq_read_iter+0x158/0x4ec
   kernfs_fop_read_iter+0x68/0x1bc
   vfs_read+0x230/0x2c0
   ksys_read+0x78/0xe8
   __arm64_sys_read+0x1c/0x2c
   invoke_syscall+0x58/0x118
   el0_svc_common+0xb4/0xf4
   do_el0_svc+0x24/0x80
   el0_svc+0x2c/0x90
   el0t_64_sync_handler+0x68/0xb4
   el0t_64_sync+0x1a4/0x1a8

Allocate one extra, zeroed entry for both arrays so that they are
always NULL-terminated.

Fixes: cd099cde4ed2 ("usb: typec: tcpm: Support multiple capabilities")
Cc: stable@vger.kernel.org
Reviewed-by: Badhri Jagan Sridharan <badhri@google.com>
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Kyle Tso <kyletso@google.com>
---
Changes in v2:
- Rebase onto usb-testing (commit 4dd10fbbeb9c converted devm_kcalloc()
  to devm_kzalloc_objs()).
- Collect Acked-by from Heikki Krogerus.

Tooling note (Documentation/process/generated-content.rst):
An LLM assisted with rebasing the patch onto usb-testing and preparing
the v2 submission. Build-verified drivers/usb/typec/tcpm/tcpm.o with
ARCH=arm64 LLVM=1 W=1 (both CONFIG_PM=y with C=1 sparse and CONFIG_PM=n).

v1: https://lore.kernel.org/r/20261013081549.2375441-1-kyletso@google.com

 drivers/usb/typec/tcpm/tcpm.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index b95946d42162..4bbc833de19b 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -8424,15 +8424,22 @@ static int tcpm_fw_get_caps(struct tcpm_port *port, struct fwnode_handle *fwnode
 		}
 	}
 
+	/*
+	 * Allocate one extra entry for each array to keep them NULL-terminated.
+	 * select_usb_power_delivery_show() iterates through port->pds (via the
+	 * pd_get callback) until it finds a NULL entry. Similarly,
+	 * tcpm_find_pd_data() iterates through port->pd_list until it finds a
+	 * NULL entry.
+	 */
 	port->pds = devm_kzalloc_objs(port->dev, struct usb_power_delivery *,
-				      port->pd_count);
+				      port->pd_count + 1);
 	if (!port->pds) {
 		ret = -ENOMEM;
 		goto put_capabilities;
 	}
 
 	port->pd_list = devm_kzalloc_objs(port->dev, struct pd_data *,
-					  port->pd_count);
+					  port->pd_count + 1);
 	if (!port->pd_list) {
 		ret = -ENOMEM;
 		goto put_capabilities;

base-commit: 7018748a0ac67b08688dee4b26d226952346d38e
-- 
2.56.1.915.g69d5ec7298-goog

