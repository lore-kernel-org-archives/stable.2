Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470312;
	b=2gzrSG7B2E1Mk9TKJpTp3KcQfhzgrrz2EIGpxAc2fF4juoL3A9ax7qZjyo1n97gyFMXb
	 MtwparwLhvOVPh3jkCoF9vzxH7kKFLC5p2LdRTqAmDrBAyEwjhH4xyKdYS1L2nP1YdDep
	 3p8xMSgIUgOzh3edoxtUNSePKID57ujvSsli6C27cvIs07hZtQ1hwVKBoEcKUnzgDWIdr
	 dAanbzir0IdhnqtJgUS2ZWBpzTp3R7BEf+TWYqnGt499+BYkl5nyEdja2/dwwHPlxBmyS
	 TWwTQBiptdwO/kh/aVWD1lrngB9D1Bh6+7qHk/qiI8BkYiTM9c+KJJ/xnwfbwO+K/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470312;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=fE/3T9tYHBd5Kv8gJwfIkdPXb8UEQlGuGPz8ZXg+fzc=;
	b=qyjS3tpLwb+N2HnBpkUx+Kq/4lJFzvUzgKHxsoA5CTAaQ8MExjrr3wu/onteqxG9v3Wd
	 kcS+TQfumg5vTktm/OZGXtNTJ2VIhyuiUUtnfI6tTMfjU6cz4QOX33DfxU+Eo2/mOuF7t
	 /EL1tatRauVjyY8bOHdvshKlY+yhrGZqjgmaXQ6/BjIirFZjmnpc74Fgy60bXBuP3FDxs
	 cWUcB1gpkSXLzFvUO+O0e/D8dQCrsosOv4iAy7a3KZgUqMZRn12AHb8JeIzIlwjsC06zk
	 fQsnZfTC26xViPc4uf0exB8J5PHhwPTQb7PYM1XlSoOI1hFOHEEC1g4yTAgm1liZMWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TnpVVlgr;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F820606A32A
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F820606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TnpVVlgr
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b962fcc344so88951a91.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470311; x=1798075111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fE/3T9tYHBd5Kv8gJwfIkdPXb8UEQlGuGPz8ZXg+fzc=;
        b=NMKUQNxSuSn+4F2Bc2pfblL4qDwxaOkIL2EgRWUTn9NJkvJX4krv4lCD09L+1edqS8
         ZwvSB98K2LJlxiFWl4uUVagbM7REnKVaT8LGQly0sCudhZX95732LHbAJbLv19Xu2yHn
         65fbUcvlXC+03+ErrjoWDqx5k+UpFAP2A3J2/VZvXGcHHm82J6gQU3pqklAP8n5s0kPm
         4czurEYZMTMdq3OWGbe2KTkJEyGQXyvKdu0CVE/H8AcrQAD1sbgcv8SdTZO/D+0pTwzX
         f86YbPJFxLajKXPruGNZ9Kl9eBkWxHusda03HrPPkzq9McVsdRS+EwlSFnIhXWkRqHC4
         xS2w==
X-Gm-Message-State: AB4q+uFs3QWj696hbNInT05ENKUubh+z/VrH/mjZi2ZksG9mL2JUxNbp
	bSfrAWXxKmH8zd9axi2LpB87BWeGJaHEewEqFojf9p88bzOENs2ccIMpJ5M+dyvfwxsPES7zqI8
	xGSXCPvT1Mf4/3ZyWEbK3ulpnKJB88WPwn66d7+eMDbaNbOOyVy/1z06pT+9Z/mJYBzNW3A5hRW
	xucLAw3qoyLVdNhSGIJBMqxWf2kg8anq/WGe6q4CX7fb0KxNls620l/0MO9WoKY0eI08qX4IuDM
	dQz9xE1AgkjhthJ
X-Gm-Gg: AZFdTZcxBAl8PmhFFVYw1XkBV1sa5emfgLSuOmhUhmpfx7Wo9OmAV/Uo6duSgQrF55F
	kOtVczInb1/gKF/WJuYtMRZs50I3avTBTnqrAcgVX4H82P6qpUg8JLwQKDXcJx/5hLN7GJb8xqb
	9D/Ox5GddcTq4TjqqnqrHaoh5XDxOcEhybo0Aq0SxjS/Uz9GArmo87CDUcP6agU9Rd9sUbd8WjY
	h7CdotqEu/jn3LAlx45wqrRiCBK+jkuBbVPAgy/DRXyFKeDCQaG6k6MXkiCJqRxrcKfzdOyG5Si
	KI9Vq1/O9DexclZGjjUKiRXbILOn7uRp5BHTSxx6hhEDq664mxu/gLSteyAnVuu3RyWuscZGW0K
	BhEYjngkckbxEF3QmGbe+434NiqwGTtUrSQIzjJgyfFx4CsMepUbg6Pc5WNS8/onvJYRQh3oFB+
	6dpOj9ir2VBlTjocrBwkYV/Ahw17vcQSBTCLd0sK5sIlxD14APRvI=
X-Received: by 2002:a17:90b:3986:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b9701ce7aamr69764a91.14.1797470310840;
        Wed, 16 Dec 2026 17:18:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934ba364bsm2813240a91.6.2026.12.16.17.18.29
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e66b88b31so5626351cf.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470309; x=1798075109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fE/3T9tYHBd5Kv8gJwfIkdPXb8UEQlGuGPz8ZXg+fzc=;
        b=TnpVVlgrD8BoNaTXpVfmdJGivn0XiUYRyhA7iCtbKgJ2GcELQ3aZb6HSHRpVQOrUf7
         Nq0cvEoYrJyC3xzQWsO96BJ6XekalG/7+WsSfSTjL4FxgcrMQ1B9iWRePVdadWZpM867
         zBedyig2wZbpRlxScyV4WQyk9gCP9+b0835Is=
X-Received: by 2002:a05:622a:4013:b0:55d:3254:6253 with SMTP id d75a77b69052e-56050aa5e35mr1073551cf.42.1797470308701;
        Wed, 16 Dec 2026 17:18:28 -0800 (PST)
X-Received: by 2002:a05:622a:4013:b0:55d:3254:6253 with SMTP id d75a77b69052e-56050aa5e35mr1073071cf.42.1797470308003;
        Wed, 16 Dec 2026 17:18:28 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm33078501cf.2.2026.12.16.17.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:27 -0800 (PST)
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
Subject: [PATCH stable 6.12 3/3] net: get rid of net/core/request_sock.c
Date: Wed, 16 Dec 2026 17:18:17 -0800
Message-ID: <20261217011817.3157695-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
References: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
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
index c3ebbaf9c81e..410a7f703c11 100644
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

