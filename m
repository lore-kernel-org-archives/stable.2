Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804199;
	b=kgBeIey2RkiTm3eLCyDI9+yyCQmG1mqCiFDs7AocYDbkGaTDoPNLul62UCRxKN+lZqEd
	 ipqEX7wBNaQMTqLkuIWWAfcT2jBXxnpTamCT8BD2F9VcYn95hscmNCUk+Lh37T4Zwqi2n
	 UHxlmiZSwaIAjzTU07O+9dYhpQ2iKdo3xQtU+ssxMGW0IDKltrSA8IhAvJbF6NHiZ9Z3q
	 HGAeMIIGKWnYxHgHnswDD4lJf1iHZMnvji0YE1n9wSLMuHaQd0MjRVU+Fs19Rw5JHcEci
	 pBbx4G/YVaU2XFkSYwHjVdgMN0BC9llonhfOELmM5N3UBGyVCL7uSDY/VTB06IRT8ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L1BB5ftpCpQ7qFtlE1NaxoVWVEXR+fViBYTwMul3E0o=;
	b=hKS6e+LMVIhfZ9XBJ7+2iS7JPaxAlrDV9Xsord2c37RVK1sE36R4jtJ/sTmZ3UGaC87E
	 ZrInMnJSTCY3AFH1N+vCkI8PG8h7xiCXDCDIuzjyeVArdD69WHRnR0HN1We64pkEK3tWb
	 EnXSYczegKCcg5tgNatbOm4xxU93UpnXrQ3BoG6BmzenqVn10ylFmkaQg6ahQScda8pJd
	 1K5X+AN1Mz0xF0ueseeS+f009/wgFd5aCdbUOsU24fiAWMCny3dQ+vzOR+2yxfT5SbkSI
	 NSG585ij7k5EuY+Q6g6H2pWk90d5Jna9DTYl3lgqPXPMq0+AU/Dxormoawk5CRiXFvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="ajkf/ctT";
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF86606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 08:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF86606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ajkf/ctT
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921cf98f9e4so3701306d6.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 00:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796804198; x=1797408998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L1BB5ftpCpQ7qFtlE1NaxoVWVEXR+fViBYTwMul3E0o=;
        b=ajkf/ctTYKwnlz49tV9+DTztk2oqXtBU8G/5mboSj3zlgdQhmIZ2RmmGOt6J2KfBQO
         cLbNo9A7BFo+6aPjjfi9oiXlMK4i5w5CIc7gNOEiBHVpYEqsVmuaIpZQaaQgLcf19njA
         FeWQAUsLq1FFG8QTM6iZHtFhA8BYECYpR+mMA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804198; x=1797408998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L1BB5ftpCpQ7qFtlE1NaxoVWVEXR+fViBYTwMul3E0o=;
        b=q5EuATkdN7jSc7J74TU169GSPm6PfCpd9wREcSeB1B5dLAgtpACMfBxn1Z3765kuJ3
         4CBer7tPCMfDKUdzlqVkMnWOwy1K580cnNu2twBhlOtbPXYQ5zpGFgJn89bQjeo33OPL
         61kwNRuROM+8oiGGrVvciVF2I/BnT/6sR1Y1Jk7u72LMtDirOFxQgqnX3GcvLsA+YpO7
         AxUe1HWSmXl+Up5KJXfMFyQM6IjPURK+dHM2GRoF7/fiI2q5Bbqz9bArO1WRp90v6cyi
         Ws1g/p81nHfQ9BDM1i3oy065masDxMDLRXHg4MOw0Ucb6P4hmCuyHm3h2vtUrjfUsIdv
         NovA==
X-Forwarded-Encrypted: i=1; AL+hErHIVkd6xUA2AQjbicE+yhNwXXS9AlsSMSKD5aIrnJkIijstYEwm0VJOmKnW3rmgdVzQSRBJUmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAg9ZdyweVq2AQimOKoJHbTfefAj7v3t5cYowb+2LL5NJXPNXI
	nEPx8ZUWjkEfHuzPGeAsxMx5/RlelBVllt842Ym67P9khNhvfEw8AZ688T0zHDndMQ==
X-Gm-Gg: AZFdTZfks4aHLpCpBwaaqcSo3p8+3o0WP3quivyhKO4qspSJRKl8ETctOhAUWpgFz5F
	fsVmECeM8N5gK0hiQhFRKrqEXyRkwZjyQjYsPXnLwmGvpgYrgsQOjm1rjlo0aagJK4FXLuoMMDl
	fs/dw+5Hnafmjn9+gLR0TEsOH6i7UN3dXrPUKwAQcfrTAl1rcKnD+Xfpdtj/Rj0FTI2YIt/KARd
	32v1B4G3XSjklau/SNsuz/D77u2HbXrHvMDdSv1RkqpdNfuxdFe+Or5syrnDJYicK7g5/3g0Y7R
	iYcaFZZN/C+taAdnJzrG2oFpED71njrb0Z7eeJ/Ah9O3xZyCX19LBHBpWt/Lahb9uFlo1VdAsdK
	fn1bpIGsIOrxo8F3A57bYuLYuRwGgXB05ZFOSGfjMrvCXpApwrmznCjpwXd0hAHQNUUAIQAQd5j
	WkzmPAHwpII49i/tFE5DITiN9vpnX2QZ2jNx+t9XrqcB19Qm8VLfI8aFkWdEFeZvFVM16gWk/Gl
	IoPhocdmgRKowlPOtFMayEiE5T8EogYH4jo+B4oqzmGedLqqEFRzBfgjjuOZHvlAkjY7RBu8lej
	DLi8LviDxI40CE0dqj1SIPSEB+DzjlvzuUiXU5RScOYnXTpuEJRR5ycVrzDPKd4Z09luHd6Lg2b
	DHlMpCD+6m8rFjhwz1oj5W3VTimZcykBEXKc4R6ls2u5A79oYICoUWo4B69OmDqDZ2gsYRIxd0W
	rVf6dYA81r1M19kMMRAq6CjFSCRT1DBpCFx5ZSApFZ0f2glVf2k8Gb5GLHR5xziXY=
X-Received: by 2002:a05:6214:629:b0:921:d203:ce29 with SMTP id 6a1803df08f44-923c35eec02mr27472916d6.5.1796804197989;
        Wed, 09 Dec 2026 00:16:37 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126d9asm13145836d6.11.2026.12.09.00.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:16:37 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vlad Buslov <vladbu@nvidia.com>,
	sashiko-bot@kernel.org,
	victor@mojatatu.com,
	stable@vger.kernel.org
Subject: [PATCH net] net/sched: cls_api: drop the filter reference on a failed delete notification
Date: Wed,  9 Dec 2026 03:16:05 -0500
Message-ID: <QDISC-GOIX.v1.r0.20261207120449-1@mojatatu.com>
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

This is a followup of commit 7d5509fa0d3d ("net: sched: extend proto
ops with 'put' callback") as reported by Sashiko.

The issue:
tfilter_del_notify() builds the delete notification before calling
->delete(). When the notification cannot be built for a reason other
than -EMSGSIZE, the function returns without deleting the filter, so the
reference taken by ops->get() is never dropped. The filter and the
actions bound to it can no longer be freed, even by a later delete.

The Fix:
Release the reference on that error path. The put stays inside
tfilter_del_notify(): the caller cannot tell this failure apart from a
send failure after a successful delete, where the reference is already
consumed.

Conditions to recreate the bug:
- CONFIG_NET_CLS_FLOWER=y, an ingress or clsact qdisc, and a flower
  filter with a handle.
- A process subscribed to the RTNLGRP_TC group, so the delete builds a
  notification, plus a fault-injection kernel with CONFIG_FAILSLAB,
  CONFIG_FAULT_INJECTION, CONFIG_FAULT_INJECTION_DEBUG_FS and
  CONFIG_FAULT_INJECTION_STACKTRACE_FILTER.
- Arm failslab over tfilter_notify_prep() with ignore-gfp-wait=0, then
  delete the filter by handle: the delete returns -ENOBUFS, and the
  reference taken by fl_get() is leaked (the next fl_delete() enters
  with refcount 3 instead of 2).
- CAP_NET_ADMIN in the filter's network namespace (unshare -Urn).

Fixes: 7d5509fa0d3d ("net: sched: extend proto ops with 'put' callback")
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-H19Z.v2.20261007062551%40mojatatu.com
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/cls_api.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
index bd0d635fe3fe..ffd8ca6dd00c 100644
--- a/net/sched/cls_api.c
+++ b/net/sched/cls_api.c
@@ -2125,6 +2125,12 @@ static int tcf_fill_node(struct net *net, struct sk_buff *skb,
 	return ret;
 }
 
+static void tfilter_put(struct tcf_proto *tp, void *fh)
+{
+	if (tp->ops->put && fh)
+		tp->ops->put(tp, fh);
+}
+
 static struct sk_buff *tfilter_notify_prep(struct net *net,
 					   struct sk_buff *oskb,
 					   struct nlmsghdr *n,
@@ -2207,6 +2213,7 @@ static int tfilter_del_notify(struct net *net, struct sk_buff *oskb,
 	if (IS_ERR(skb)) {
 		if (PTR_ERR(skb) != -EMSGSIZE) {
 			NL_SET_ERR_MSG(extack, "Failed to build del event notification");
+			tfilter_put(tp, fh);
 			return PTR_ERR(skb);
 		}
 		/* No notification can ever be built for this filter: drop
@@ -2247,12 +2254,6 @@ static void tfilter_notify_chain(struct net *net, struct sk_buff *oskb,
 			       event, false, true, extack);
 }
 
-static void tfilter_put(struct tcf_proto *tp, void *fh)
-{
-	if (tp->ops->put && fh)
-		tp->ops->put(tp, fh);
-}
-
 static bool is_qdisc_ingress(__u32 classid)
 {
 	return (TC_H_MIN(classid) == TC_H_MIN(TC_H_MIN_INGRESS));
-- 
2.43.0

