Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145116;
	b=XUS+kEfYWtUbvip1g+f47FIee17A4qdRIpkKHtTswHwagxM0WOzRnph/ej5ctD7jAOBm
	 dfnvozX2N3UnFjToAalNtEi9weRe7U3kzwYoXKQK88nn9KgU9eydvh2ylGf44lcHQuwni
	 fDtb0zBzB/5gXhUJyL/HnqCqvxTvGy+QWAspCzeovUaYy8wzhkFQ5FKR+E1g+qF3/DRMH
	 u0eorXzhMeJgR7/gXP4KSYt6iKeZm+f2z2p9UUCyp2DGppx60UrRQiEd2lDVN67rDVY7C
	 Ci9u7nmHc/UXh4BOqpjHL6ktA7evlIPhWX8EDeJUFIwAgEsJnE7HkN+uVmoONNUo5kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VkF3hjhvjxxTRRImvvH/jVTlppfTVpd/IMxnsBzDy58=;
	b=ThUvSkH74GNuLOzK/Pa+lEwuJ4yeibec6wrtQeqyQ0gtE6HgMtsPD336eDR38KngmNlv
	 8YJCG28BZ8G1nU1Ci45QMTTFGsnnv7GOV7HWg+Twjh5Gw6Xj3ogGyvfWALeYAHL720SNo
	 yxAhxol5kvGfvjUWpCyKpYb/8ms5HYVNZmjIuF6JmHef9J28oBRWmnXrJLRVMp4mHMtWX
	 hnIiwWC9byE0t4xP3ijiu9QG+p2FckwSmpXidqVamtA4RVpsdFkmjh43uTNZ/qDWx/ICn
	 sDPmmv/8uLbEfCx4AbeQ/3TGsp/bYNBeQXDYRxgAx6CLc21TEj160LPOIEzBLyoEKtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="OG/P8B8U";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE12606A322
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE12606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=OG/P8B8U
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952c36154ceso304176485a.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798145115; x=1798749915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VkF3hjhvjxxTRRImvvH/jVTlppfTVpd/IMxnsBzDy58=;
        b=OG/P8B8UG2I+kj+YJjxRI8MHpJuF5jgN46Diw3xCTIbrglGi319RZSlHpCga9vyOnM
         ibNOmGG6louoMKzCSSmfhXswImcADDxHYW3sd/kSSY5YO7iZwFukAIToSew98v6Zl1yl
         iEEiLmBC9wghZGSLoRSorJP6WJWWlS5GaSv7o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145115; x=1798749915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VkF3hjhvjxxTRRImvvH/jVTlppfTVpd/IMxnsBzDy58=;
        b=ooLacEvTNXhszTKBMYJGfAHk5JAxVGCPNdoXzUNHhSaeQHWLUYzMkFfc7m9m2vAAlM
         vPFCVrkZAd+VzpwDvpx2hFyEcFCXARHiW1nWBCcHLAXEIAqL7s/ihl9K3sw9pSHL/GHL
         qSUHw+Ox0W84S85UPCQhqCDZx/12SwgLDbGIHMtU9XwlYAZ7mQ4Zd7ZAgiLjfq46vpO0
         EQq9SdHEnYwtywp0tAvdnCoPJljI1H0sH5/IVSuwvwuIW0Vh/hOIwnxbTkvgsYq3hLqQ
         tayLER3vIbDKggDiJlGHhFiJz9IckovSbojnMZIBp8RBLDknLR5SOpr0+7fNEMQZuIWx
         ecoQ==
X-Forwarded-Encrypted: i=1; AL+hErFKW4950jB+/H9n6Pdvsc+uvfEltOlUehjF/8IftkJGLMjU/H+qBs0/V6X20tchga41wm+0QLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uENhf7rEaQRu0XzeUDcKihbUA+g1MW1w5msO2MRx8v7hxxFTVVf
	O7Jpn7MqGjF0famN/Kw/6ysL5vnV6W+gbMgQnO+MCF/TK0a02Et/wgSppHOcenlodg==
X-Gm-Gg: AZFdTZcQsMF9M7TOrAEqtCEx+hJKtOF0W8y1tyZkNxtP7JQEpJLt4dli8Orcq4K/Eqx
	9GqtlmVKWbSCoHmVWeF08UPbu/KnbTrhAGu31m9zt1qpsuRd/8G4IHUW/LfiOjs+16juZUnUobJ
	ypncN+eoHUHVD5JhOvZtWQJxH8Rsgo7JQJnN5KqfIz57+FXZUihAmCFagk6RNUXHIc+JrJ2ZauT
	taxIG30qfQJpBflKxHQkYFRbKxQm7m2gjbU0cHK2c0qeR0AscG4uSUYcwZJxj0QLrpHmBiJGZ99
	TsOrEN3mnD/LUzMC30WfTsLLxE4UYrtc/P1X7AipWI6D8FCdBwE5Xy7GzzGzfzinp8NYNkOErat
	c5NJODVd6KwpTo21yoyL1y13t2D1OxwURXkgwXJ9WoMRi3K7eKF+NPcmXqqmg6WZZ6lYDc5tXHY
	ByV2riJpOHI6dYGVXQROjtOJqGP4u9PluIIsSiIMJ3GZj3ZB8v0+AEvDbAdxd49aXnoQ9Bmm+TS
	Ox+1NNBtk2iJ2J872b7NMLITiPd3U4uTvQ6pG0Vw5Q2PhMsEihnezA+Q3syA3OqKAL4/AaBS04l
	fjWMRb0TrOJGEWcgQ9Rx7zkd9S84+lokirJH71DqaIRk/JMR7CkxhiSQMo3IDNfeoBHojYIgw7U
	TanEDAsJgzsBgJsavTDwK3dxQtH+tsIeWodxUxyUm8u8MqpgyOWEoyB4JHwpx45f4I7jIAnrWFa
	I+3p9WETwU2CRxvkuO9q0y6s/CmQVFcInLtvdflKN9CVg=
X-Received: by 2002:a05:6214:cc1:b0:924:88d2:14f9 with SMTP id 6a1803df08f44-9249fd7ff4amr176273606d6.29.1798145115187;
        Thu, 24 Dec 2026 12:45:15 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm9567666d6.11.2026.12.24.12.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:45:14 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	stable@vger.kernel.org,
	syzbot+00f5a4ef4bcb8f4d19f1@syzkaller.appspotmail.com,
	Sashiko <sashiko-bot@kernel.org>,
	Kyle Zeng <kylebot@openai.com>
Subject: [PATCH net 0/2] net/sched: fix qdisc destroy-time timer and backlog races
Date: Thu, 24 Dec 2026 15:44:55 -0500
Message-ID: <SER-QDTR.v1.r0.20261224151213@mojatatu.com>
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

This series fixes two races in the qdisc destroy-time teardown path that
become reachable after commit 47e8dbb6e763 ("net/sched: do not reset queues
in graft operations").

Patch 1/2 serialises the SFQ perturbation rehash with reset using a private
per-qdisc lock: the timer runs sfq_rehash() while the destroy-time reset
walks the same slot lists and frees the same skbs. The timer takes the root
lock and then perturb_lock; sfq_reset() takes perturb_lock alone on the
destroy path, so the ordering is always root lock -> perturb_lock and the
lists cannot be corrupted.

The other autonomous qdisc timers (RED, PIE, FQ-PIE and DualPI2) only read
and write scalar probability and timestamp state of a qdisc that is being
freed, not pointers or packet lists. Their destroy-time reset races are
pre-existing scalar data races and are left out of this stable regression
series (they can be handled separately as hardening).

Patch 2/2 prevents qdisc_tree_reduce_backlog() from following a numeric
parent handle after the parent hierarchy has been unlinked or replaced. It
requires the parent class leaf to still point back to the child, and
reduces a purged child before repointing its parent leaf in
qdisc_replace(), prio_tune() and multiq_tune().

The HTB-offload live-leaf-move race is a separate pre-existing offload-only
issue (Fixes: d03b195b5aa0), left as a separate follow-up; the SFQ private
lock covers the other two HTB-offload reset findings for SFQ.

The destroy-time timer/reset corruption was reported by syzbot and by
Sashiko (nipa) in its review of Kyle Zeng's earlier series:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030042312.74363-1-kylebot%40openai.com
https://syzkaller.appspot.com/bug?extid=00f5a4ef4bcb8f4d19f1
Sashiko (gemini) reported the detached-child backlog walk in its review of
Eric Dumazet's earlier posting:
https://sashiko.dev/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org

Kyle Zeng authored the earlier combined series and Eric Dumazet posted the
withdrawn tree-lock patch; the patches carry their links.

Patch 1/2 was verified with a KASAN A/B reproducer for the SFQ perturb
rehash/reset corruption; patch 2/2 with a KASAN A/B reproducer for the
detached-parent backlog lookup and parent-accounting regression tests.
Both patches were run through the qdisc tdc category.
