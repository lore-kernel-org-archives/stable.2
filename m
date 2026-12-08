Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760469;
	b=ZjYLbT5UDxVDzzs8mfOSjrYhbI8GlJ91BeOL1dG+qbqZm8+PId4cH2T/tDF40K9oIuRR
	 q+7CClFUc1BPSiAfMPDQ5yNCioRO9uM1x/JdIBQ+GffCb8+Nv02tniMHaanBhv7q9ASAA
	 PzDCltTpEDrerk4ktQvUlj++Q8MiuqRgzmvnsWyP36D/rrtDTX0iHbt3k96CL+ui3OzUN
	 WnVuraYYfJc3kyH4nScoZfCUBtFoGIejeCBJSce1p7HB4o3z0jr1racO4Zfk4MX8LhEW/
	 xq2JKROYYTaaN+akOzP9K6agFhVhcWF95KOaVlUSiBM3SoOLuiuM2a/v7hNnus4rmPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=/NC2R6YUEShU/wkW0TlaqrNJiSk3//t7F7LvE7Lpp0c=;
	b=d/5yYOXW7cfwzkE0jnXIlgw4Pjt4034ZYTgtU+RRbycbA/3WgQb6pxKLbqmky1wbUaWB
	 c3b6VxGj9PyBIC5taIFBVjUsrjRImTb/zZAekB6cC6T+P0TVxSsba7mLz3EqcaV5Ykyu3
	 HcaZBBEVnu4SqLuB26QcIajGNGAVLQVVfSwAzNCbGU56ahQbhLaJpP1G6Zhe92LMXz5++
	 pjicCpS4wFvmWvMbMO3TPCstGNDyuzfI1k+qamzAOUdzt4p0RN48cGOVJX3nOjbTo206T
	 B3h5tQ2Urwbtv8mHgHEnC65i+BVCoFk6s2JZFS3mYi/tcjh2G2VMkvqkYFec0MZLroA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lj0YWRq2;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9722606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9722606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lj0YWRq2
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso1962795ad.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760468; x=1797365268; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/NC2R6YUEShU/wkW0TlaqrNJiSk3//t7F7LvE7Lpp0c=;
        b=Lj0YWRq2mT1gKJVEcn/bo9PiKMoN2vv64/P5KQxqjPU8SQzqkSFQQgduVlZBOTI36f
         hChbAylWCSKDjWDrWpJF54wpMGXivKlMR8ztwCh1xGvMLKotb52yIZ3bmO/HpnS1/qRZ
         ADyNYl/NXpFcxc6nnBiXmQMaIsJ+5ebDwj49rV8cyNSPON997LAww8xyI1kMXgc4tUFa
         KsFwF51/fv0sAPGxScFIkVY15wplg7HNSiPcZEjHlR67mvgozILrv2fQqyt1hO+ofolL
         Y3lcmYQcHIaW1mQE1QHlxyzhwVzsRkH5m0ujwr9uvXi0RxnQw8PkoePW1LiC/FvgAPid
         1U/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760468; x=1797365268;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/NC2R6YUEShU/wkW0TlaqrNJiSk3//t7F7LvE7Lpp0c=;
        b=pHHlAtUUpRgeaWmL1mEbIQPCBaNvsLrec4jXy7hx3Y5goY7IPmUKNaRKG+1pZmAG+K
         hjjS9KpY9iq76pAL9MvECyxiK/18X+88OCpxkSQK3AoKpIjvcCgYbhBmaWEwTJ/pUTRD
         XtAf22DxCvcpxI4Qqsbk5uJauTK6ziVNbeJRnok0GIFfbL2kf2CxJr+ydjWFAGj5XTDR
         amK4cw1bLZggbbSh225Ny7mWz7hB9BniQ1jWw3aXXNav77K/D5eDfaHhFuixw+KiaTsb
         rntrZL2LW0d3R1LQhEsbn+SnnPXPYrTGgAksXf7yrCkUAhst5DWV3hwDqVPA8EEs+vaY
         1alw==
X-Gm-Message-State: AB4q+uEit06oSrgVLCQCw4I0/O1rj9lI4aaJznQztFWmTUFYqle4nfWQ
	deVx+NmwV6KZybX+K66d40Up3oUvKH7vu5pFq+RwMMyV6eDUB8bEeMrNGddMaTL+hLG2sAGXHdf
	HHSv2s4ArQkRICmmEtRMYsUrqO0GTsqsGTybyzRkVS8qyw73bvSMqRXCZ5fcozr6SE4oPl9a0Pq
	fkJ3wrZTJA9tQM4doUJL0Z+ebGAGzmorHlVSeE8V0plUsYq93eBsy5
X-Received: from plgk5.prod.google.com ([2002:a17:902:ce05:b0:2f3:ab95:5ec0])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:26cb:b0:2f0:43fa:566e with SMTP id d9443c01a7336-2f42c34b5e2mr3836355ad.10.1796760467857;
 Tue, 08 Dec 2026 12:07:47 -0800 (PST)
Date: Tue,  8 Dec 2026 12:07:38 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208200740.1470989-1-treapking@google.com>
Subject: [PATCH 6.18.y 0/2] gve: backport fixes to 6.18.y
From: Pin-yen Lin <treapking@google.com>
To: stable@vger.kernel.org
Cc: kuba@kernel.org, hramamurthy@google.com, joshwash@google.com, 
	Pin-yen Lin <treapking@google.com>
Content-Type: text/plain; charset="UTF-8"

This series backports two gve fixes from mainline that did not apply
cleanly to 6.18.y, in mainline order:

  6752dfc316b9 ("gve: Fix backward stats when interface goes down or
  configuration is adjusted")
  b1a53c452457 ("gve: Fix link flap after ethtool ops")

It answers these FAILED notices:

  https://lore.kernel.org/stable/2026112547-shush-lend-a03b@gregkh/
  https://lore.kernel.org/stable/2026112553-thousand-thrash-cd71@gregkh/

Each patch carries a [ Pin-yen: ... ] note describing how it differs
from the upstream commit.

Tested on a GCE c3-standard-8 VM (gve DQO RDA) with KASAN and lockdep,
stable 6.18.67 vs. 6.18.67 + this series: interface counters
(/proc/net/dev, sysfs, qstats) no longer go backwards across link
down/up, -L, -G, HW-GRO and XDP changes; no carrier drop after ethtool
queue reconfiguration (0/110 vs 90/110); drivers/net/stats.py check_down
and ping.py now pass; dmesg clean.

Debarghya Kundu (1):
  gve: Fix backward stats when interface goes down or configuration is
    adjusted

Pin-yen Lin (1):
  gve: Fix link flap after ethtool ops

 drivers/net/ethernet/google/gve/gve.h      |   7 +
 drivers/net/ethernet/google/gve/gve_main.c | 189 +++++++++++++++------
 2 files changed, 147 insertions(+), 49 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

