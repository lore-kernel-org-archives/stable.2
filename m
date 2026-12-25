Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194755;
	b=l17wDmaWzXIVoKOP1ynCuTK49jZQV8s4Qf3hiWdt6OkM4YLJ/5yfAYVRYGlm0J7ITW5g
	 S4gAKc1+9ApgD4msSWVPnvpPWoLsJNFWCCD94vaZvodSSGfT1j/JGFY9QVEoWd8DknunA
	 VaRjNyNOQYY0pvZFOtTiiZIs3ACGTeO43bDDLFo85WgCEyID+H4Nulrp+i9OqSzawHlEQ
	 cuua9V+AIzwqbALpXUxK1h6vmziqLrM0UmlIwbdbvulSLw/fB03inPn6Rz/T0A4eCnmM4
	 uzVm48wsWmQ3IiSZDhCJnqeH6eLQS3H3AXv7w3RRnBA5rsN+QurlChwWzRB2uXrYNfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gjn40dVi4BRCyjYRd7wYuZ9Frg+m1TNOMUlL4JEoJ+I=;
	b=iEyrhfNIWCQtuCPjDAj7hr+baBYU6L2Qc8yBzk3qZweAzRDmbvyaLAt05PMZFz+Fp+Dt
	 ELgfJbCXZLSIFIy2VQJfISysbgzt9kzaho5JtuSndZbrPWzNnbLKrZ1yIWzD9UOfEueIO
	 WIkV4XzwqwH23wyPPQ5VdznPcjrNqtqbmjHoS3r2a+5njHBFupEnGdimjwvtr8SUcxgk+
	 bBwBJtnarF6CLb7Ixc54WkgVJx0sVXYuX8RgNSuQCi0X7IzC1i1NQ5IQ6h8O0ft76JlHX
	 nI3l+iDXCuciBttb94CtUSnY6l0HBJJnDVxL8OzeTLXsgvIPEC2Zv+VAIDw4yUuOydQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VE+XNRkW;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B3E606A323
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B3E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VE+XNRkW
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so4103908c88.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798194754; x=1798799554; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjn40dVi4BRCyjYRd7wYuZ9Frg+m1TNOMUlL4JEoJ+I=;
        b=VE+XNRkWMQJVMqz42YmXae1LorMPff4bw1GCwaBOGXXg3HApMEkfNv7M6TrL2ymZeR
         0+He/5zF40SSSgr1jUgjdp/S0cNcCA+J1KJdw9mi7RfWfDKjvSR3ZN2WhrYzad5rHMcS
         /6mZhtssWB7v5ZU8lurzcTt1UPAoyH49phq3ef0D1NNTTTHrRU9rNwYmh4QXucfasVbI
         7FYxu6szCVeduSgzr3n/FcP1Oar1Xw3AeOujCyVT9izPTNDIxTMq7SaAGPUwFkm/BiUq
         Ao4iX2ehJXcdoUtQlzBSCyjoGRRG1Tek3yUlzjUPK41O+ltOG/LqIbhBriOLVmakD0F6
         RYlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194754; x=1798799554;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gjn40dVi4BRCyjYRd7wYuZ9Frg+m1TNOMUlL4JEoJ+I=;
        b=MGhlDrHq+RduYgxRagTr6LsYlJIvwOR9P5F4ei3oXzeH3I+XDGXiTyPswttbcvz3kP
         lf1n+B7A3ZUWe83dTpxtUp1TCCAatiDgEzkXL5BNtSaeJMP1ik+WTQUhbTJUzRHG2wr2
         e8RA8oZO1ogLHi0oo2uwuXzmHJM7CmJfnoiKqx/91xuxcn7vZsOKwMPkHCKtnNyRIwi1
         vpOWpOK9xYnbviZGI56yhwMiOotwuwrcsL54GyfsAkkR0yJHp1ytrleSfFZXX89T7Lux
         o4pXkO5p3kfJTueQ0LsvwLge1tisGU8fR/vEeuwoQZWr4JXwcvDrn/vukXBriFE3QBYp
         4OWg==
X-Forwarded-Encrypted: i=1; AL+hErEfF7j7VK7X41gS6+yv/KE3yhgYbG8oXLC2UpKI8g4VH+A3di4pSJoVzyVSM4fFo1qDkGYRYRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpTNw+7GTHRU+o4UzK3tQAQukubbQj7z2D8cyrpelxFVkiGShX
	9HnWKa52ND3NtgpS82dM1NIgulV25QSyxqzW3AU6S7/l8R/bf8MShy1N1GFwe41Ug7A=
X-Gm-Gg: AZFdTZeD4C70EMj1tBGRYzTIHnt7FIBoQlNvxoyWd5jDh5eAxWThNREQ3JjC/sTHn5q
	GVr8fi8kBIfuv94aWifMwcJWOtoqv5sYyQZYHoomIQtWxzkkldmI4mf7sK3jj97JQzRz2m7FAh5
	2g9d5B2nfmBD2zRPvNSUHK1xeRQJC8RURfAxB17fut2hw76r2vsPyMoZy56yuB7QWGRRO2vc3rb
	9QdIUNEtD27o/UvlgBNMApm7i9yXKYvR8O/rUtOfIY86MpqAChAwEtqQzm0OgcgRJS604Lh5qoP
	H7j3nx6HYLFl1wpmNSFIOcJHBSVq2wS2ACEc4FS2/JXllCfQEJWfShfOq1YSnQ2X9gCvuc9E0Nf
	V80Pxr7Q4Le1CaBoqrq+d2dtzzL0rFtvx57prDfdZ41lfN4TaILg7+8rt4mNlHFJTU+9MZcM1IJ
	tp/jsTVTym2bp+/mgGgu36lqcMt/nzmuiSuQZL3aIb+XBkgqF7ALYmqGjLO+AG3LYX+Ye8+btb5
	WZPG8c0aojztfBtiZ3GqEQlHogn7JVtLjKUPiphWUGYa82sa9DJNRBEfBHVnPbsG7Z+smFxv83Q
	P+dcmNslF2O6vHAyzGk0iUAEMZjirOhb+4oXrBDm3cY3l+TBsAqRs7oF3ZKVPzEBu7XUIOfHwvY
	siARZH5DbX7ycP0c/xHrFirbtiVfJRvo8qU4iIQ==
X-Received: by 2002:a05:7022:b156:10b0:1b7:75f6:3212 with SMTP id a92af1059eb24-1c9b26d24a6mr9811117c88.4.1798194753952;
        Fri, 25 Dec 2026 02:32:33 -0800 (PST)
Received: from tmptu64w2hb.eml (209-87-93-164.client.dsl.net. [209.87.93.164])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm57450515c88.7.2026.12.25.02.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:32:33 -0800 (PST)
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 [PATCH net v6] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
Date: Fri, 25 Dec 2026 18:32:28 +0800
Message-ID: <179819474894.24688.7109767202166191650@gmail.com>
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

cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref

get_rxnfc() implements ETHTOOL_GRXCLSRLALL by collecting filter
locations until the caller's array is full.  rule_cnt is the array
capacity on entry, not the number of filters installed on the port.

The old loop incremented index unconditionally and ignored every error
from cxgb4_ntuple_get_filter().  Past the end of the filter table the
helper returns -ERANGE, count never grows, and the loop keeps running
with RTNL held.  The command is available to unprivileged users, so a
caller that passes a rule_cnt larger than the port's filter count can
stall the kernel on a cxgb4 port.

adap->ethtool_filters is also dereferenced without a check.  It stays
NULL when init_one() takes the fw_attach_fail path, when tid_init()
fails, or when cxgb4_init_ethtool_filters() fails, while the port
netdevs remain registered.  A plain "ethtool -n ethX" from an
unprivileged user then oopses on ETHTOOL_GRXCLSRLCNT or
ETHTOOL_GRXCLSRLALL.

Walk the filter table once, bounded by nentries.  Skip empty slots
(-ENOENT) and propagate any other error.  Return -EAGAIN up front while
CXGB4_FULL_INIT_DONE is clear, as the set and delete paths already do,
so a device that is going down does not report an empty list as
complete.  Return -EMSGSIZE when the caller's buffer is too small, so a
truncated list is not reported as complete either.  Do not dereference
a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>

---
v6:
 - resend; no code change.  v5 went through the Gmail API, which
   re-wrapped the text body at 80 columns on delivery, so the diff
   cannot be applied from the copy patchwork received.  This revision
   is submitted over SMTP.  Sorry for the noise.

v5:
 - resend; no code change.  The v4 copy was line-wrapped at 80 columns
   on the way to the list, the same way as the mv88e6xxx v3 patch, so
   the diff did not apply.  This revision is base64-encoded; I verified
   a self round trip and git apply against the current net-next
   cxgb4_ethtool.c.  Sorry for the noise.

v4:
 - resend; no code change.  v3 could not be parsed because one
   changelog line started with the word "diff", which a patch splitter
   took for the beginning of the patch

v3:
 - return -EAGAIN up front while CXGB4_FULL_INIT_DONE is clear, so a
   device that is going down cannot report an empty list as complete
 - describe the unprivileged NULL pointer dereference in the message
 - correct the testing note; the subject now covers both fixes

v2:
 - propagate errors other than -ENOENT instead of ignoring them
 - return -EMSGSIZE when the caller's buffer is too small
 - align From and Signed-off-by on the sending identity

Correction to the v1 note: the hunk context only exists after
8d90593fd539 (ETHTOOL_GRXFH moved to cxgb4_get_rxfh_fields()) and
ceec168d03db (ETHTOOL_GRXRINGS moved to get_rx_ring_count()), so the
change does not apply to v5.15; stable backports will need a rebased
version.  v3 was checked with patch --dry-run against the
cxgb4_ethtool.c from net at 3caa9b7e43fc (2026-12-14), and was not
built here.  No cxgb4 hardware is available, so the hang and the oops
are verified by code inspection only.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
index c72c0bcd45c80..320f791292534 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,31 @@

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
+		if (!(adap->flags & CXGB4_FULL_INIT_DONE))
+			return -EAGAIN;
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

