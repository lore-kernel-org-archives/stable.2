Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469868;
	b=vLocOkQawOGhQ7R/McciecJ4f4WcepCPkbrtSFHdrRGs2sYrBulB4Jss4S/vGtE06nDk
	 bITdoK9lKtJGu5TyXE6o86YZCwNMV5Lz1AGgFrS5pA2Wt2MzOlimI/kEtYtu9GhJhQZXl
	 7jN923NJxKnoWZOazYj3tiWmLSO1qCIeUEUu1WRgKq88p5MFfh7ehUIpTGv+101oEJEXT
	 JkpfTJ3S+iAMRkMRVfeteKag51Hs/MhnEI1U6M1QtPAKe+P2gAikj/v+MZvQhjUYzLIgy
	 bajxV2fmnV3/C1jSe/ZxyX7KjnaEvz1GHNaqZ6nQd7P7zayTdim4WdMi+iwMxeLzy3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
	b=3hHr0dTC8dnJVY0R03kBrkp9HVchq0ou7Ra0PQ+yKwR0ZZgHg7WMSmkdxKTrVpoDxlWA
	 Rmymx7QhkHxiv7KQMHcCzoi7mwRv3YE1oHWRkg+b1ixZZchwNsyM1r+3ufDfUX9Z/VsEv
	 c194V+12icU1rtFG+/I+zqtJKnQjQqFrQ4F0uJHNFAcAqL2U2vRN1Lpd3lzRdLvIxlLBG
	 AjY+5eK3S0PodTtS16ORgNrtcIYqUp59T7Wq0mSC35lTDynEMqBBxT5rd5JzJ4nlTZ31Q
	 fNZMdmXf13b1Gb+Io9+qZO/564LORHy0FXa1viHjBxo2KrwDDVHV9zoVV5coR2F7p0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CC5Xaj6r;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B8E606A686
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19B8E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CC5Xaj6r
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f8418cf993so608305ad.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469867; x=1799074667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
        b=CC5Xaj6rlstFJ1s6kYYBbygY714ewcM5tqT7AHeqbvcNoo2Lr+hgBZUiWXDZMtZq6S
         e4Dc2V9A+/Cf7MUSuqxX7SwyQM2+3aWAmIaGeJA1BaoVauKjphmFqFFpwfwOjLxpQRao
         E+RtRZuA3LWij7FiqqehBJ6BEdH59DnzQUVg2i5/fNEcrIbZz7M7+sa6lodRoig/2uBh
         VWLXQJge594dUQqpKXonxadt0UxqCDWKUEtMzsqWZuTcRULEKGHaOK7INESuZOb1WgbI
         v5M7q/67c5VIaLzCjQp43QP1ndAh+bm3HnS52smIqL97J5Ut7m8RzP6qMBic/v6rxB2j
         ntOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469867; x=1799074667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
        b=Q64QabYn5ReY/lQlQAboGEHvLfbOM/ioniVr649xf8dLHIObOgLO1ZiqNPHx0EdmUn
         +F5SBM/7eu6iJ4npAOg2OnNSMcUYpVfHAySGKI/2u1bXbsR5/tZZYndR3Nnj9uJgSQkj
         PMC9Je8iQbp5s8wvB5wAvcgXPi+dBFtlc6c6AK+F7QF0hsAS13WjQElz12lpy2KcdGb9
         jegTmlkwKdqi5qNzVTHoPkGQwXQKgialIJxbFS225o74LUux39M5qaI7Bcrj1DvNwLfJ
         BeXuYqpUyB2js3V1jiWeGGsuozYnhxhF/QSmlBqC8XBEbSUsoVlDFqkJeUENBQCy1gwS
         Zi2g==
X-Forwarded-Encrypted: i=1; AL+hErHTP2wAc1PzWfs2pQjCU4TlKR9AythmuTNkBrXMdc5mokBe8md1QBsPAjU0K9x2DypzX+AhhpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8A8iW6g6b2DGO4sr+l//rKV7hIQ6iaBwrguTRt+7lTseP/KoO
	YIOk5kItugHd4FkE+hSac7O4YZkc1wTmGZWZ6WMnA3cQSOD6Bpd/LkI6
X-Gm-Gg: AZFdTZcCkv8wwo+01vESVZ+hpUfSKlh0rLZMV98f7yvlyPT1IHfK3p1OX+mhoc6x5mP
	ipvHE7ruuji1jeiaqIA5W6Cr7NbAcvQ1wVdT7vaIFFmwFckfzUtq6Kz/MVhRYmzE9rjlnce9e75
	WgpHm9tVeO/dgca/eNj+IRaetJWBIex6Pa/JkwiI4RQ2CAolzNRfAObBimL8swXhfKoH/bfkpw4
	WMXiVaobbIZmvNOjTY4YuNRYEbFPTjyat4RGrWRP/FRR9udA85yJRUho7qm9nyOjj85JJTd/gu0
	zJbrtws7rxV0kpx98rWT69vqBSXwV4rZILpEjEy4g+b+8Hp/RmQqQt6V6pOqNHhFnfK3p7xEw8g
	xAIr/0Wp0l4UMJkP9rEeIPzd8gHOnqZWClNhjGl0OmUO8qyqKiekNPnh++5+tvgbAPdpvlAUw8l
	60NAaB8FwvV1O98fxRE4i6xGiv7J7SKhFrsMEYyOWMN4DZPp4OrMsOLQni9Ce34kCHs/VuJed7b
	ce+KnUrY99aTrSDNUtOLcahLa3jdXYZn84Ait5DNqIloIcBm12+JgNMArS/l6pFXhKcrVKIdjec
	bOpP87QJfBMY0jRtkHG67dVLJWV5oIbV2I7rr2mAnCcuggCNcrcI3g7Eh9CAGDgE0ViNVqtGPSm
	s3dU50eRaHZRYzKo7mKHDplgrlcGHWhSN66ILnYe2z+Zw/iMProBhR07wQc5cd9FH9U/mxwNh/8
	dnH4hPtSe3AGyYFWD+y/bqsz0jwuhqT/hdIefYaPwefHeKRI5cNpPZ885TKKuEdiLAkh/t40JWx
	qo9pLnrESffh0hjQktXfIKvkpy/WLjCxZRZYDlvYJG+DumsHBIOWbTBNCUWvmhP+G6lwWFfce+8
	LTZsQoY+oI9MUxjplYZJuWJDBg==
X-Received: by 2002:a17:902:ec8a:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f77210e768mr188862955ad.7.1798469867511;
        Mon, 28 Dec 2026 06:57:47 -0800 (PST)
Received: from tokyo ([2001:569:7cd6:8100:ae4d:655:60c0:d094])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm156708485ad.76.2026.12.28.06.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:57:47 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>
Subject: [PATCH ipsec v2 2/2] net: migrate xfrm_backlog when a CPU goes offline
Date: Mon, 28 Dec 2026 09:57:37 -0500
Message-ID: <20261228145737.204161-3-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
References: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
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

xfrm_dev_resume() parks skbs on the per-CPU softnet_data.xfrm_backlog
when the TX queue is busy, and xfrm_dev_backlog() retries them from
the NET_TX softirq of that CPU.

dev_cpu_dead() migrates the completion queue, the output queue, the
NAPI poll list and the input queues of the dead CPU, but not
xfrm_backlog.  Skbs left there are never retried and never freed.
Now that each of them also holds a reference on its net_device, they
would additionally block unregistration of that device in
netdev_wait_allrefs_any().

Splice the dead CPU's xfrm_backlog onto the current CPU's list.
dev_cpu_dead() already raises NET_TX_SOFTIRQ, which runs
xfrm_dev_backlog().

Fixes: f53c723902d1 ("net: Add asynchronous callbacks for xfrm on layer 2.")
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
Changes in v2:
- New patch.

 net/core/dev.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index d11296224dce..fd4910ed6b54 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -13195,6 +13195,14 @@ static int dev_cpu_dead(unsigned int oldcpu)
 		oldsd->output_queue = NULL;
 		oldsd->output_queue_tailp = &oldsd->output_queue;
 	}
+#ifdef CONFIG_XFRM_OFFLOAD
+	/* Append xfrm backlog from offline CPU, xfrm_dev_backlog() will
+	 * retry these from the NET_TX softirq raised below.
+	 */
+	spin_lock(&sd->xfrm_backlog.lock);
+	skb_queue_splice_tail_init(&oldsd->xfrm_backlog, &sd->xfrm_backlog);
+	spin_unlock(&sd->xfrm_backlog.lock);
+#endif
 	/* Append NAPI poll list from offline CPU, with one exception :
 	 * process_backlog() must be called by cpu owning percpu backlog.
 	 * We properly handle process_queue & input_pkt_queue later.
-- 
2.56.1

