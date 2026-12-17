Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470329;
	b=eWdAvN6ho0WBrJJZzsGJwE6fk9OCCSSETnC7n8Tl0Mbyw0H7I8o3x2Z1PcO6si03RjKl
	 b9WlJ8NDhY7x0TwOaZ+4Hd7IJss4YRnuh3cLVPVuY3kP7PC76xl6YPaHH1ZWpyzMMrKH6
	 UGHvuVBM40IIAoYZ2l8C2cX0cyuZM7qbrEhmsg+yB59RF0WsHT4zJhpMtMlGpwXoQ1XOv
	 u0LuGh3QDnqAzJMqVpCjk0W7rTPIOuDkKRn2E78h14x+KD/qn6n9/2b5OObIvE7CooBJD
	 iCznbVBLcldO/Z96Dc6+/3B7iSB7NhIbEChZEmZQMIWP2d+SVh2SpJP461Piz1ffjAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470329;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KmmC5HBIG16B0uO0/7gCiAxkI/TFgPQNOlZrHmwchCQ=;
	b=0cbyz8f8QyLhU5KXM91MEfyZFuQA7bBEpsi4m5xonCkaE07b86ClvDpRNUYn1bIHXsf0
	 W9iFn51kBA9qmot+esW2/VoxZsgLnGgO9CvS5yDwO8F6CmAvJGDzXpToVzGUHxY4sAwAq
	 On6VVdxzNzz2ML0GkLG2sn2WTxdUjEHQNYkKG3jOEB1GP0S3XP4EIuS8rv6ZrQhX0D9+r
	 d9HDtlOsTIKbJpRFSWyVQMZyXeVpGAFdup1A5bK+hJgdmNYpeTEguXO5WBEXLN2vJrE2h
	 2zp0Z08YxfGISral0mtxk5Yyn9Z/ZX5z0zuj8Jr/a6rgkMxkMfT0NV4kYGP61sZtYPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZtcritWl;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452FA606A68F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 452FA606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZtcritWl
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce12248de51so97273a12.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470329; x=1798075129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KmmC5HBIG16B0uO0/7gCiAxkI/TFgPQNOlZrHmwchCQ=;
        b=KoVbIikG1Dzwedr5FGfLaVMpzweCe81D51tBBxDL5mNo/hpnRZvVyXWNMPE9WmwE/R
         w/swqRQiLUWgovHSxe5tG6WU9uhFdP1kR1YzkGAdpYDnMpErcTwp1ZCXasC8euKsNN+T
         Q4YSXBvRfvW7TTbWmqUgm0SGxNjXZ/zr4CDF9R2IYoywpEkyZhRko9lRVcC0CwOnVb1Q
         4Z+jh4OHqAI47axJpylH0AFb8OVFTi1kizh78pwZbbSReYnVPXPYwvcxe0TPo0Baht3H
         bM0CkYiYkUB2qWDmZbtj1pe3rHf2zh/UOBWqYzeppPkWmS3vqk9YESER20POkWhrj15B
         zSmA==
X-Gm-Message-State: AB4q+uFCuVnyWXQmacmVQOuWBGSuaASDSWnTWSSqgMzmYghiHmQIi5DM
	SNjxGkhYbMh1YbtVvprjB2EjnknoRGDLA5pYgOGDNm8iF+AtqEgNO1LRj9hrT1QKUGkmKU10fHW
	6EgL/m2lTAfqAwA/Be5C8jQoKj3Ok2hidbVDZL5z3jUBiYtbyT9KUWSypaCl6A+bccxKtpOcqLe
	z7ti/e4qK+zaYgPrZfY2J/HN7cqllWHRc6uLgdKjai7fozdumeWrrDduHmA28e6OM1Cw5WVOFGz
	gH+8w+XXO8HdCr2
X-Gm-Gg: AZFdTZfZFYIagKagSgqGAv1P2L37EXyUUoMmiW0YCnVHAl3UKj5X23lKWyiHY2iJBZa
	H3SvnhBPtaDbqkx5FnmNb1N44WckIEKDmZc8EnsU4K17C5AZF4ioLtCF/TSjLlIctHCHugaGiG8
	7d/wvg/hy2UZAWMFpG9LGK5R/D7Lb5Nr9BCumJII81M1aMv+/KdvSkFEgw4J9QNdXQJmW8eWLQj
	uYlsTLx05c1wwBjKrd4JyQ/kpwYbpRAsHIACz5q0eS9uhQGvXCBoeZyAY8ftJUm0vdxj3bPBTc8
	eOYPFQUhoZCG03lGbIfB/WNCrGIkCkYK9plRQHSKXc/qCgqRIS9oEKVIkt9bmdRTdjcDO8sX1th
	Zz4o9tO/0+D0s15URHpe+ofzJPmTuIdSkYNZWSGK99mgz/Lb65q6lkvxRwBo8gV35XweXkYKqgP
	6xFIv48QaeB1k0T9INkAHjf4zuLMOSFwQoiHnc3DXYQgagPrvrigQ=
X-Received: by 2002:a17:90b:3c84:b0:3b9:3017:2b59 with SMTP id 98e67ed59e1d1-3b970008badmr69248a91.59.1797470328610;
        Wed, 16 Dec 2026 17:18:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934ba3558sm2871478a91.5.2026.12.16.17.18.47
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b03c45677so53875285a.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470326; x=1798075126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KmmC5HBIG16B0uO0/7gCiAxkI/TFgPQNOlZrHmwchCQ=;
        b=ZtcritWlStVikRdF2zi4RItRt431qQy6ROb9UB+NFalcVOFNnPHgaUed0nP/HiAT74
         ToPSmKkfLy9FQADq7tW948tJzaeVt+Tm8STW7BEvzNFfRf8KMJT/zKXYohX3K62qgs5w
         XYIC+pomNvKTkrASoERD/YPpOwoP4r4+gDPhg=
X-Received: by 2002:a05:620a:2802:b0:94c:96cb:96d6 with SMTP id af79cd13be357-94f0e9791aemr34256685a.11.1797470326432;
        Wed, 16 Dec 2026 17:18:46 -0800 (PST)
X-Received: by 2002:a05:620a:2802:b0:94c:96cb:96d6 with SMTP id af79cd13be357-94f0e9791aemr34250685a.11.1797470325761;
        Wed, 16 Dec 2026 17:18:45 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm193215885a.15.2026.12.16.17.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:44 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.18 2/2] net: get rid of net/core/request_sock.c
Date: Wed, 16 Dec 2026 17:18:35 -0800
Message-ID: <20261217011835.3171692-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
References: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Eric Dumazet <edumazet@google.com>

commit 7d2064eb731716f34677fb2627a4a1b5cd1f14ce upstream.

After DCCP removal, this file was not needed any more.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260204055147.1682705-4-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/core/Makefile       |  2 +-
 net/core/request_sock.c | 18 ------------------
 2 files changed, 1 insertion(+), 19 deletions(-)
 delete mode 100644 net/core/request_sock.c

diff --git a/net/core/Makefile b/net/core/Makefile
index 9ef2099c5426..ea1d8f1bdb98 100644
--- a/net/core/Makefile
+++ b/net/core/Makefile
@@ -3,7 +3,7 @@
 # Makefile for the Linux networking core.
 #
 
-obj-y := sock.o request_sock.o skbuff.o datagram.o stream.o scm.o \
+obj-y := sock.o skbuff.o datagram.o stream.o scm.o \
 	 gen_stats.o gen_estimator.o net_namespace.o secure_seq.o \
 	 flow_dissector.o
 
diff --git a/net/core/request_sock.c b/net/core/request_sock.c
deleted file mode 100644
index e6c451e549ce..000000000000
--- a/net/core/request_sock.c
+++ /dev/null
@@ -1,18 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * NET		Generic infrastructure for Network protocols.
- *
- * Authors:	Arnaldo Carvalho de Melo <acme@conectiva.com.br>
- *
- * 		From code originally in include/net/tcp.h
- */
-
-#include <linux/module.h>
-#include <linux/random.h>
-#include <linux/slab.h>
-#include <linux/string.h>
-#include <linux/tcp.h>
-#include <linux/vmalloc.h>
-
-#include <net/request_sock.h>
-
-- 
2.56.1

