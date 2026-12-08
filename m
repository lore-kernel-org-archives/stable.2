Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760482;
	b=LnRL3fOn8DIV919Gt9WfTEBZHE1F2v6j4V56ka1Mr4xzQ6MN7pWvyfs4CJOk3Fl4NGv/
	 Q7YRndrwhY1WgqhvsSShjvwWUj831CtiqKwId4gpcVOYivjDMtZDLGc+lQGcvjD5eMAZE
	 W4MWAjk7idou6DORh8DfWkeyYyzyk7kGCvQcP/SHr5l3MXKARmFMsHScqBGf4fH4u87PD
	 Uhi49pZNkBTnDjzvosbxPGPm20AdBKCjmZYZF+PNaRtgrV7Bis6b9RoDXKFvkBU7S3rj9
	 wTHWx/o5h3RLaJzS+Hj3ae2TXUh/TkTyaHvVZTtSJT4RMYBdVSiw9huqyt2AQSRWk8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=dThC4Mm/yFiaKIoBDdkLM9lZGSa8iRc6wwPYGHxMsxg=;
	b=ew8usdNpR7X6cLkMUgJlY3zW2nI0uR0xJQBMhXaORA+LylgakQxZ09iKqczcZbs+LFO8
	 bi4FnZPajq3Xid/R3GczEx56nObZu20K3LDVBFOOpQcoO4U1XHK524qNcN2m1dZ4xnNRK
	 MyvB56KX+/tLanCHom11E2UFQ+ltdzpE1DDpedUFJJsCMwjDTK1TGqiOBF/co4rj//6eF
	 rjQFjXQTJUh4pxE/MGKSyOZ9SaQ80DrYR50XHQfnphMgCp9vVOM5ILgre9twXtIm6Q+pC
	 yCZQ4a6/4R786eMzT9rWXoK1yvbk6XfO53CMMDWE8QzSYvGj9Ia6yBNrOLSNO6Z2HEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MeVOVV2b;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EC9606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MeVOVV2b
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so131198a91.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760482; x=1797365282; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dThC4Mm/yFiaKIoBDdkLM9lZGSa8iRc6wwPYGHxMsxg=;
        b=MeVOVV2bCOp4ZYnsNE2IY7hBOwx/Ehpqm93A8Io+vIVttrH6CQAMa/lvoTPTawx/EM
         gJnSEehpQrxdfKKeRMe20XVrRYuP3Nn2soMcm7cGY8GLU1Xn5voJwMzmRRK/42btSi5q
         VzD9eEO0UiT8HqUFIXpoHDQSLnyJ0+58UzUI4hjSndnMHAIY6gSgxiqdsUkjsuO+hF7v
         6JutU5j4Xcj3ST27cKKMJo+2NxzZfP1ygNJW6dHv9dWjJqxYi9lHYV5d8YIYqikZWDzD
         aYUTWEs4qJgV9VFEz1cUPqOiHpSZRVoBNMSXRVZHjqwnbUDqPtd5XQresr1sODgnYkB7
         K9iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760482; x=1797365282;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dThC4Mm/yFiaKIoBDdkLM9lZGSa8iRc6wwPYGHxMsxg=;
        b=MmzMJZrfY2GGccg1qIxmHxh/ZaS6w8O/rp1M502mLQqSRODzFTa+B+jFrRZi+GT1Xo
         2di8piGgdKS5CmTkAVeskE8Zsl51tK3BhUrHDTQIt3M+tJftZp6gZBwKVgcB878ZovHb
         AnR2LpcZo7QarkevA/1inVptaTUJbaxkds9AyfPzYLqdKu0ltuaJf4qqVM/XsJBBY/73
         mjYWmoR5zfwtJAhyJQJuoMeJkZaOUQ8ByjT/wzXwqgtRMo5w1njYPhZBfPw8B21oOJgA
         aPDCxnL84PogjKoPfKbcZCdwwuYDlw6CpZU3tf3gmjEGp+6LpM73SA+/1F/qXCj/5ZHa
         kg/g==
X-Gm-Message-State: AB4q+uE+So3v/ZZPSG5RKdnPaEkGaa28TLsLjOP730Z8R0PhSVy5WtlN
	kDgLvgl1SrvB3haPgbTN8S+9eBTEZWPSE6xGe7bu2syeEpa1gCYSi3N2V8XgxxlrBeaUWCVwpwj
	lPn2EneQMIh5zDU08s26VHiAhhCsxGErIoyHvBUwC8BbvG1vUlHq8CsREaas4tCj/oeyyjH145m
	QYILb4ztHBPZdPHRQiq5tUNqakGNrqIej+xTJ8RQ2TCy0f0yPVr2W9
X-Received: from pjez9.prod.google.com ([2002:a17:90a:149:b0:3b4:c0b:389d])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5201:b0:3b4:ca86:8bc4 with SMTP id 98e67ed59e1d1-3b86f35ba4dmr675670a91.46.1796760481547;
 Tue, 08 Dec 2026 12:08:01 -0800 (PST)
Date: Tue,  8 Dec 2026 12:07:56 -0800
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
Message-ID: <20261208200800.1472249-1-treapking@google.com>
Subject: [PATCH 6.6.y 0/3] gve: backport fixes to 6.6.y
From: Pin-yen Lin <treapking@google.com>
To: stable@vger.kernel.org
Cc: kuba@kernel.org, hramamurthy@google.com, joshwash@google.com, 
	Pin-yen Lin <treapking@google.com>
Content-Type: text/plain; charset="UTF-8"

This series backports three gve fixes from mainline that did not apply
cleanly to 6.6.y, in mainline order:

  7de69da15088 ("gve: Fix race between stats query and queue reconfig")
  6752dfc316b9 ("gve: Fix backward stats when interface goes down or
  configuration is adjusted")
  b1a53c452457 ("gve: Fix link flap after ethtool ops")

It answers these FAILED notices:

  https://lore.kernel.org/stable/2026112502-punctured-pleading-a0d5@gregkh/
  https://lore.kernel.org/stable/2026112554-dyslexic-canteen-943e@gregkh/

Patch 2 was not attempted for this tree, but the counters reported by
ndo_get_stats64 go back to zero on link down here as well; it depends on
patch 1.

Each patch carries a [ Pin-yen: ... ] note describing how it differs
from the upstream commit.

Tested on GCE c3-standard-8 (gve DQO RDA) and n2-standard-4 (GQI, for
XDP) VMs with KASAN and lockdep, stable 6.6.164 vs. 6.6.164 + this
series: the KASAN use-after-free in gve_get_stats() under concurrent
/proc/net/dev reads and link down/up is gone; counters no longer go
backwards across link down/up, -L and XDP detach; no carrier drop after
ethtool queue reconfiguration (0/70 vs 50/70); dmesg clean.

Debarghya Kundu (1):
  gve: Fix backward stats when interface goes down or configuration is
    adjusted

Pin-yen Lin (2):
  gve: Fix race between stats query and queue reconfig
  gve: Fix link flap after ethtool ops

 drivers/net/ethernet/google/gve/gve.h      |   6 +
 drivers/net/ethernet/google/gve/gve_main.c | 143 +++++++++++++++++----
 2 files changed, 121 insertions(+), 28 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

