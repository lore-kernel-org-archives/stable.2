Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798022042;
	b=3+xDqFIQPwT6r+bg2HFF7Hh3WdeexMdhYn58EaT1Xbcghn5xhIykYvK1obYweBkD+XbN
	 QWy5/fn7uFpS3rKHVXty89dH2z2zvg9e2oiJcPN/heXuozgkN9lO+TB62JNNRSTqoR9Hv
	 JkKd2z552Kq/3wSdOpeflCVDyWJgXf/6wgLwRJzKQOyChyK6MEuvD4GtYb3icCzeKvipG
	 XSe9VNBOcf13RRsFgXow5ZHWkmAfoAFsxf4Jnsvxw0lrqg9/JkeSC0Qr+GYQ2Jkgn85m8
	 AcDYVWQlrzJHOoUBVvTjDu5IcoUGS12tqeW29LXgZijDtx1/XrfjgQDTHtN2s6ahaYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
	b=mJQ+J2h3rHbN3okZVoPQNqD2tG92Q60bq81M57E9SdSaaSx5ERFSVj74v+3a91yfbRy+
	 VoNk8rA/ZLhJFXCW/hv0+O8IxvgWog5q1vZhoRLHu6HybltBhpxg79YLGWn13VpL1j41J
	 91MaI7gZPY5pat6XmrV3Ng+XihNRl2BEiIIanuOCA7LMH1YsIyZb4JIjgJqC4viFjsmUK
	 /4RDLVmkKODTRIvqZKkOhJDp5pAMsilsITNh1klEIRBeZTlOiFLRvEKVYat0CmLmI4veY
	 89CvIsWItWLNAhmmSkS1m7bbG8F/oRaqRUrcJiEn5OScJCmv9qBRYnKR/5wUeGuClpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRpk8CGT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AF5606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35AF5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRpk8CGT
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b546061d58so3714442c88.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:34:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798022041; cv=none;
        d=google.com; s=arc-20260327;
        b=BgqDcoZSgYwSyLNmiyNXefHLi706xW+aLKS7/3+7SqQBuPVv1pSpTjB+IkTxypy1ZC
         ZH51JTDTaYBxRGqpD/5e81WXCplobbrJVGsZFRmLKtViErxDXSVtFdHOHTkvZdPovY2w
         b8jShcqt7ISFMMgDipixTCfulUkUX4vxeAQjmQigRG/h59lbd43ljFS8QnqWBe5lrRuC
         mmjGE4ACT+RaoZkEd6J1iym19y5tfZVoLzsBQBxT148T2g0ilKGjq5It/+7S0R/nOqJx
         YhqVlf4ZdXLMsfTIK9WXvR9PBk2ES4VPsLk8n3nOOhoo+EJEvCQVvReYASHi31lB9y5R
         ueDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
        fh=GPjOs72JxQwNUSdNP5pj/7qgiCZLMGJyWnag/SJ2xOw=;
        b=VV//TXfiRI47MyqMv73decz9L7ZyHYdMuwYWWoaBQpfNSPBgr/gmEdxzFk74sJxrN3
         v9lB0FcN4+YX4o71oRL68ulmmZFnnRZ2E3vETU+9riLtHIj6vdzUcXaU3bllFFqXC/qH
         JQd9hiUPcFfnB7Scq7U/KZzVj0BXkR/fIZDVgt5FML7kfme3t6MxXeixWLHxUC0z1OKF
         npwdNe9bML1qaLzg/UlEpFxAdvwYo0YU9p7s1dZqIALNJQITuPlQUd1sZjV85iKf0GPC
         nQ+fcLdQWE8/xauFk8Cufi+ZBr7prvP1bHXRiOcYskQTua9IVsC9FD5W1p3y2jbgrhDw
         SnPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022041; x=1798626841; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
        b=GRpk8CGT7ITqghcMW7xgjRy6pU2FhxLCX1XMBnv1XpaFvjs/PvKrgLx21a+AXroUpp
         zMV3tJ+/n4HdJnls4PaClrFrX1f8pfO1Vyui/zwH0ngw7mQGnJqc0nT2TF9DfZapKcA/
         hU1z5lGRdw1sbmjdYQJQRNAbzM6D47TrayKdxKvu8VXrUXovFRC/+O//epXRoxd8dIsw
         QEw1Pe6Le5ejNHw9JQX66CZJsEFrpU7Wvt+rRu0XcDEtxsL/3poa658+ju5/llzX38wr
         iNxf+cvix88zmwhgdoQvejxUx5C4nkWfHiNHczjuDreKQTIcdXjihiIjjrA/Wq8WjfhW
         LjNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022041; x=1798626841;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
        b=ynmnJuzZd0jeNV+jEadPZ6d4/q/ek5mGDfxGIcD2YPYK8BOaTOBedK4EWP6g8lo65l
         kauDUQbwcPNRc7CntwylU9U8o5ZOci+K/9nV91XY2HfdKlUffiN45gEIcNgytMH/+PkS
         1K7D/LWoddUQA+cS29Qrt9g1k/TzqdPnb7MjgDMofR1NI2Equic0HPyfRlFSDgC+tPCz
         MmdNHWY9dYK7RLHH9t71Xtec4vv9Me/1v5kNT6ZbEX5VvYCtabOjETmp4FbsSKemna6g
         eZPHVpxkxEq/UMSJt1nlkudOe+m2spN2QcsWwzgJqW4PZfCFXmGxhYQprV28qI4ecfB0
         61RQ==
X-Forwarded-Encrypted: i=1; AL+hErEr8DwoKLVnn2YTSzUNgRwmcQZv1uKpCEG4l4AWCSaYaJNpURBvwtfVvD9OdIE6GqUCCf57IWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFd5jdjFVHnGjQBaXKySnf7GPm/Z6u+J93Ki4OrbAwbHMAqnLJ
	PCXuJAHasRtRv0Vlk4/RTiQGksbP0G7IFZrfCIffw/GFpkBdViBf0hthuK3Hdzl3Otqe482C7jJ
	PVJ9OUDCdbj7oDPPzYWH9flUjSZwTp0E=
X-Gm-Gg: AZFdTZcdtckMkKikEscFyhCH4cTP93mG0Qt9eNPhjvt79pvG8PTCyK1chufjegg0y09
	FKdmijnliTDfiboLoTUSuPGTcv+FXzygR1q9rssfWAzISyOkiBmwaF59+/EVQC16CXI/ip5eM0L
	pdJl1qyCDAGMSz4VhmvNVW2ohLRcc0poldX/k25ibYlRxOMX4VQWY9yaFAhXS/+Ss9uvzRo9dlh
	hfK5TThLIQz134djSBxgDyh7GqTY1WQEGvYNQrzxN2PpzPVV+W/w1CqGvmXLyzg8AxGpOTJfv1+
	grr0G8aVSKQQXCEDb2p721VJ2IwBhcBuDPKQIoLj8pBzlBkNU/+ZkPBrGutRFmnuHbxHYFChSVP
	CNIU2zJp+X+pfID77T1Y4h/0SWlFLU58Vp7tfcq/7YWBg2MAo+gCevseOsYdnSQ/nrWqMleB1ll
	ND5AVet+DP5o7itVQTB2U8dFsP2A==
X-Received: by 2002:a05:701a:cc81:20b0:1b6:1ed4:a11 with SMTP id
 a92af1059eb24-1c9b94db820mr4544483c88.28.1798022041110; Wed, 23 Dec 2026
 02:34:01 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 04:34:00 -0600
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
Date: Wed, 23 Dec 2026 04:34:00 -0600
X-Gm-Features: Aa3M54plsVQd93UBdPCEcRrAQdATgtrwFAzmzADvdB-fZMTeWpHYM9j3IoJLySI
Message-ID: <CA+TLk-7m307apoFun8-3W6y0zs=wkstf5fSDLymD_JR6rm7pjQ@mail.gmail.com>
Subject: [PATCH net v4] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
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
