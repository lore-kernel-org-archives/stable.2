Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483764;
	b=l4Cfob+J4Rxdsk3PKbY6kuZC0wEKE2PGnAOQ8wWVf19rA2H/ntvjBAJDM9Rs6nw8+Qzu
	 OEL0DzETnZnx2rJkPKjtR4p/7lU+JW3v+RCWvAqoGOvQpHusYg/xhjEbMR3xl0F0X3irK
	 8rLb9uR7BMKVDDK1X5LIdjqSc0CdMKKS07oC6iBiAMt08rjzt8m8TrotsVcwiwrVt8Syd
	 zjBILalj90Yn2sIocygXoU5VfYiKkgvvCrK9+tAuPOPV0SmR7gkLEykz0c9ZLUBjb6wdz
	 xuQFL4FLYrBIMNwiBNrX2fCmmY8fqkAqgSM+gE4PyS1TAj0G28o3UnHw6d7Hf0w3kMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
	b=08Dam1X9mhFNuoG/DGuYNcRFne3+7yXPDxN4I1QNsmQpFugDS3wvVkBtZM9fQYHd1lPd
	 vsnul/JMLY7WY7eiPJQmTsFnIVvjlif74uDFIMdpd9Qp+vYkA6QDeDgQ7KzU9Ux5C8G+Z
	 JwN9jcUvuIfBm1w5g6UMQ+juXvyjAHqJdG+M3Yw/WiKSy+8Xv2XplRNyRxARtNPQ+MeVx
	 IKZy6PoxKpmGPlfC9S9IciX6H/zorMe3p3nUfVSdbMATnx8KF8SsiVA3KDo/E3wltsz0x
	 3cc0RExHkMNGDHHa6CbKYtfypOgozOyJTOembYzfTRtjD34WIA+/mclXyo2ivgyzEFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gek2hNM8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45004606A321
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45004606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gek2hNM8
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so425280c88.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:02:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483763; cv=none;
        d=google.com; s=arc-20260327;
        b=Qt2lc8W08lgaltkQQSaagRI31FYy218Q3jKD6dHpVn3lE7nAcSDlo2JG5F8fr6oFMM
         CZLnscvbzV09gtKpdVZf94ApDg3iYE9zYYnduo/UHhUSzDEALCwndU7XtCmU5c4XSyer
         YAVIkCvrhv0ZvKf3xr/n/YD5pp2Jp0fpCb5IZv/BL7wbCst7eBZ/dmkBL4BGwPUXKW+m
         igs/DsNog/r/nMse1sHk+lN0NnZ1SdbRJOZzubFGxI6NL305Bem8SPMGn/DYIG+Qo2Np
         fjDnfFhDSWsiR8sq7kSCSXKygOuhj6YS4627IbY7k2pp/BkpUgixZsSHkMlA/ZNkq8NE
         xw4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
        fh=DwOfEuHLjs+9poI6zRBGSruMEyKB6bUlddeVRJ81jqk=;
        b=PXRuzrULrmq/I0gN5Q65lAKr8cehE720/BMeVsqzB46/E9AcF6GytWGI10beS2HwHI
         Ip2C0TSmJIzjDY1JF5k1qJqoEonpiCAjPTQH5qWHrL+JF0sriApxamoIF9WePz/J1See
         iC7fZ/6nEl4uw2opcKNfNoYLdqICDwWufDOvdqL5wFslh/HpJlk6wb8yh7uzomMryj2E
         dtGZHDLO5IxnOAcsspf73Lgdg0ftOYd52ewtx+L5dazfAGKSArH6bL9pbDPtTTW/r62U
         i2UsmP+hx24QOUoBgVHN8q5IrTrDmbxvkKFO6F0YxKoKOogql7P0KW+I2Jk+jmsA0iX7
         POjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797483763; x=1798088563; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
        b=Gek2hNM86peBhisK5yU4Gj4obbk6r4Ld1sFoioXrXV5LDoya0+Jn3JoL5m/yH9O5KH
         tzvD5grQDJxp2pMJ8ZvSxktZf4561p+0tGtbOK/6ZNGbox4OoQWH9+uvXloR1m3yrEfe
         R1dfsOlP566KC0UhIm+et30JSCbkLsjI7Q7v1PBZ7/E4YpmRf1jm3j0/NvdIeLP97hVR
         icv4RqHg/gMgKYEZ8n87xm2BOrmOHXn686ep/CrVZgpgu8eeL4tpkmazM9mtjQblUgyW
         x4ygGsmmVpfCgi6bAxvg3m9lZzNyCvkvLZ6PfRbWLqdo6VQptlf6o7Kl2yBJvgYpTd3B
         xBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483763; x=1798088563;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Sos2AZzgY8/7gcLm3chwnFhEauwGugvC6aOtq5VJTqE=;
        b=lU61SiiM2bI4j0wMwzDXfhDykWiWY33u7i3HIaF/u6VU6phMKlBHYMEY/wyD2XcszQ
         kxbVy8hHE47WvIyu3dGy6oTK3+0LKHREPbrzSG4mawWFAcX+waGj/kokdQ9eNre0BAs+
         hraOmOJFfUEYSv6YnoIOcoX+hgzYZtH3O0E7njwfhKyI0DQeS6dllZcrXL+gLBqa3gpx
         O+Nnopn7/xt4zG6Bm7asLPu1Vih75Ig/+w4hBVWKtDtSx3EFLDg0uZrxdwtPNneN+DvH
         CEmaAtVOWli0LcIc3U7A7W2i56iXgvrlz/zG2JkN2/6WmvpYcetahNK4Y1UT6IQOmWGb
         KaIg==
X-Forwarded-Encrypted: i=1; AL+hErE8hbn1gg8qpc7g72hMRTOnyL+8JOclMZPn9lBD9DHoCHUmLedijFfYvPbIqXW1Ph/am0xccxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMmMUs/nGh2A9uS96YgbgBuO55OyRk+rtgpjPmVLIja0wvM8wB
	3OA7IBi4Z+dwl5V9sDesLG510vtDF2Sm9ATd5hfcDWM0lqPX4tIipR3wj86L+Ix8705JPffDR21
	1nG7C1iWljXh1/xqn0suaL6JEqOuzBV0=
X-Gm-Gg: AZFdTZdLX7b3hueoCxRQ+e+OiwXMxSQUugHQkhmdDqB2xQYDonju44oqYD6qglQD0EM
	HfhgaPpcLGeok6cADUb40SekDh3KE93/7ZJragIodVEi33yvuY37oqCp2EwB9cOy/hl0zIT3uJD
	o91muIxTeAYchkX0cZ4yNiV3NFZz2NAMAXXnvTbIhZYbXn/vta5ge0fh01SuLVVRsxsa5c5lfxp
	DcQ1SkyJw/0sVB3LpD22P9GtjppcmRs9htdFX9KHatWk++d1qV4zYM+hqwqdHd953+LmICpT8db
	0O5Vr7nVQkJXVShkxLTj9FxvE6rbdGzh5/w24gChna78HKlmtNe21aGB9g0d0Q9/EY3EQJWcBDH
	SV91tk7uGN76LRqrZc1xqL3DJHfQW+7J1ulwOSNviOHejfhprr3yeyJek7MccE3JjXfgLk6VutJ
	N5G2/h
X-Received: by 2002:a05:701a:6949:20b0:1b6:deb3:1646 with SMTP id
 a92af1059eb24-1bc038ed3ddmr582776c88.2.1797483763257; Wed, 16 Dec 2026
 21:02:43 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 23:02:42 -0600
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 23:02:42 -0600
X-Gm-Features: Aa3M54qm9fR5oDY_2PQZHSLb_Q4McWZeBJlJbpwRZ5bvNKEugmBtqHkw1dOYygg
Message-ID: <CA+TLk-5Oe6+M85qo+eQB1hV66tqQ0UosSujeA+xhoM8XbEBC8g@mail.gmail.com>
Subject: [PATCH net v2] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

get_rxnfc() collects ETHTOOL_GRXCLSRLALL locations until the
caller-provided array is full.  rule_cnt is the array capacity on
entry, not the number of filters installed in the device.

A caller that asks for more locations than the port has filters can
keep the loop running with RTNL held: cxgb4_ntuple_get_filter()
returns -ERANGE past the filter table, and the old loop ignored the
error while the index kept incrementing.  The command is available to
unprivileged users, so this is a local denial of service on cxgb4
ports.

Walk the filter table once, bounded by nentries.  Skip empty slots
(-ENOENT), propagate any other error, and return -EMSGSIZE when the
caller's buffer is too small so a truncated list is not reported as
complete.  Do not dereference a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>

---
v2:
 - propagate errors other than -ENOENT instead of ignoring them
 - return -EMSGSIZE when the caller's buffer is too small
 - align From and Signed-off-by on the sending identity

v1 compile-tested cxgb4_ethtool.o with GCC 11.4 on a v5.15 source tree
and applied cleanly to net 3caa9b7e43fc and net-next a53bed0517b2 as of
2026-12-14.  v2 changes only the loop body; it was checked with
patch --dry-run against the same file.  No cxgb4 hardware is available
here, so the hang is verified by code inspection only.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,29 @@

 	switch (info->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->rule_cnt =
 		       adap->ethtool_filters->port[pi->port_id].in_use;
 		return 0;
 	case ETHTOOL_GRXCLSRULE:
 		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
 	case ETHTOOL_GRXCLSRLALL:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		if (adap->ethtool_filters->port[pi->port_id].in_use >
+		    info->rule_cnt)
+			return -EMSGSIZE;
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
+			else if (ret != -ENOENT)
+				return ret;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
