Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567308;
	b=4xFSBybc0O3UDIjUSYfuglyZVNKqj5oEivfiP/0WBzl0emsKtZKYUDpEI8QJoQXm72E9
	 rgkvB4TDK2L2nyWEsgg5O5xTFPoD53N1rF6Uj0PlnQMCAGuGueDVEE4ig/XefZtdboK5q
	 OV+UDzbvPyFEIOerkmMdmxCcEhIEOeWDl6gAWs1O7RfICTU5VBxpCOvt2n6PfzeFb5Wax
	 YX/w+QnDQ+rK+5XrFE+PmCmcZ8NtI9vlDwBApBp3SHLB1q/Wh+68eWsFJOuqj29n8tdXR
	 tDJembhoDezlmGh+VOUIfrlaqHT9ngo8+p943mnin+fTvV41c2z1EtDm0iR7xp0hQrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L3GTqILdvaSC3l63bhlL16Uz4pH7wmjxKozOR5luezQ=;
	b=tQpwqDSeUoRnA4kEQwLMVLtOsCQQQVUd6BIFgAqWMSAiDq7yv5efjDAHZGXJg8ikTjwp
	 S8xTssoEfIyCp5L8bXjy5GpW4H8GGj8vNCFBSfi58pBrOXhEvLrnQAug5kWd82PPEEwHv
	 IuxfsATfXrsIgBV4AxbRURGgZrgB6F5gGbQf3uEyQw6NQQQQFdfnHaeFfQ6HL/LaJyEFf
	 TmKdifWkiuNs2DtLPGp2pBEBaVIpohrz4Rx9yy8Q1W4Pvsurm6NGhys/t4utdhIS9utpa
	 vo00gH2LSQ6/ojoetgYzuhMDSiLRpPCWX8do+JynnS7yGaQoC40V2UhT5n1kvIggYIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="qS/JF84L";
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E35606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 18:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E35606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qS/JF84L
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c649bfeb0so723418185a.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798567306; x=1799172106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L3GTqILdvaSC3l63bhlL16Uz4pH7wmjxKozOR5luezQ=;
        b=qS/JF84LoO4FtPssO24XffHuDTycjJDR3mStALuW5j2HEJf+bH8ij9SYbtt4XhP/c5
         uIcVhk6xGQxcsE9wSOmAYFL0n7sYfqzOXJ/arFUn+PzgRWQSikHGqXt1tB+Y3J1zTjwE
         NO8BiQhIlVNakJafEyWIpI8F0mTORjZSDHQIk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567306; x=1799172106;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3GTqILdvaSC3l63bhlL16Uz4pH7wmjxKozOR5luezQ=;
        b=DxI5qoWmDTJYFuuE7nENTF8+qnYIH1oj2PXZUP4IyNz3zCV7wjYsSqQWmIOUwapwHY
         EPbIiSHiI1n14kWBHtscR0F6TLQRXGW2LdY++jsqj5358ISzY4mH0lNLAPZwojyWhKrI
         tuMiUkV3volliDHrjF/Sfx2fPJznmgx2isSSlTlHm9sQ/tVpXXobvML54qQjBq/Zs9KM
         hGpN9OLtE45eJEuB2oUD/gM5j1IcoBA88TlHmejURkwdiML6PTrtD1ldRMifAVsyt2XV
         v9oQ+rUCilRYP0X+acBiLhAsYAh9XRXkVTYAeOJ15kk+RY29yJUuntBOF4Qf0pau2Ghm
         uGJg==
X-Forwarded-Encrypted: i=1; AL+hErHpd5LJ7uygeIuCPEWLd1t/A6cG+wGo7xBB4JZjhIIlYrLh8I6561iPoPF5Yt7iyDj9qOEZEmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGny382BoQ3CAw4NCV+riPvlQx/pUnx0cjmxqgMZq/KkxeFu2+C
	ybZBCwrY9SlWPuqzSinxQUf+A4z4ilWRuKup8cIQ2UAD56zPG7MToIKecBkoFUuUxA==
X-Gm-Gg: AZFdTZejxeZEavKyD7x3F6Zig+0+N/S5XkH5UEZ+czrwfdPz8bNBzCfggQfHjCamgBd
	f5DtGfHQ6TJiXDcUIJm3DIvfX+Dvdd1EPpWvnMN03HLVuLcuK1DUJCaJssTr9VMLirz8zE/kDMi
	EMV+VbtG2MS8A9mHHAw0WgEiI164+MgWmfX2ZbRgMMOQN2UvZxdPpGUTrqeBxFWcaEMvuBVtCRW
	DO+E+yJ8VBTb5NMuK2M0zwUEkR4fyf5FVIAg98A100Yu3FvdiXDjEPG1fEQYyoLFk+y2ZhPpc2/
	+1jQjfYgTspe3JZsWZxRLRU7nEcbut1vohkzTL+r6JIUv9tFHNSxzBHe7s2F4A8U6bSE4tfmdY4
	VW24KH+2AkkFYvU/FiFNn1dzxWzR08CjCHUWZFR5WUXf+Vx7Rur2QRZYHuKoc9KbJ18dYZM8fXK
	zAhbB30RlTONSMfWg784iu4DqJzp9Aneq1Ua0nXzsN2N3MFJyBUssdbR7TV9BkqshBpkK4SNAEG
	O0EZxgQPs9CozVaV5N4hNOF1Fj3p10dz/xHGAIlFI/H2T7TRFSyVEO/1/Gm0kbPUy5ejB7uPCoU
	mdhpl14gIcIC6k4V3u9UGxf6mbCfU6tl80Q3zJkIAJd/+QgnNg8rPmXED1F2gw6LqzkBz/beUM6
	5k9L3jGgsAbuvGB42VxV6GjnfoxxIy8LU1bKUbzP0RnjeQNuPnKVE7a0AUJ+W7EjkOocbGONiCG
	al1q11chibiHYyNsGyZWs3
X-Received: by 2002:a05:620a:258f:b0:949:8d0d:6f66 with SMTP id af79cd13be357-9562d088706mr3950748385a.68.1798567306462;
        Tue, 29 Dec 2026 10:01:46 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm2352427385a.6.2026.12.29.10.01.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:01:45 -0800 (PST)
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
	syzbot+9744ccaabe337c6fb123@syzkaller.appspotmail.com,
	Sashiko <sashiko-bot@kernel.org>,
	Kyle Zeng <kylebot@openai.com>
Subject: [PATCH net v2 0/2] net/sched: fix qdisc destroy-time timer and backlog races
Date: Tue, 29 Dec 2026 13:01:19 -0500
Message-ID: <SER-QDTR.v2.r0.20261229113907@mojatatu.com>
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

This series fixes two related teardown races after commit 47e8dbb6e763
("net/sched: do not reset queues in graft operations").

Patch 1/2 serialises the SFQ perturbation rehash with reset using a private
per-qdisc lock. The timer takes the root lock and then perturb_lock;
sfq_reset() takes perturb_lock alone on the destroy path, so the slot
lists and queued skbs cannot be corrupted.

The RED, PIE, FQ-PIE and DualPi2 timers touch only scalar state and do not
walk or free the queued skb lists, so they need no equivalent lock.

Patch 2/2 drains the qdisc being replaced under its sleeping-root lock
before unlinking it. Transmit root replacement resets the per-queue roots
through dev_deactivate(), which also resets the empty ingress/clsact
queue; ingress/clsact replacement leaves transmit queues untouched. mq,
mqprio and taprio graft reset the old child under the same lock before
swapping it out.

Draining only the replaced child keeps the mq-band-graft benefit.

HTB offload is not covered: htb_offload_move_qdisc() (d03b195b5aa0) can
still move a live leaf between tx queues while the SFQ timer resolves the
vacated queue's root lock; that pre-existing offload-only issue is handled
separately.

The destroy-time timer/reset corruption was reported by syzbot and by
Sashiko (nipa) in its review of Kyle Zeng's earlier series:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030042312.74363-1-kylebot%40openai.com
https://syzkaller.appspot.com/bug?extid=00f5a4ef4bcb8f4d19f1
Sashiko (gemini) reported the detached-child backlog walk in its review of
Eric Dumazet's earlier posting, and both providers re-raised it on v1;
syzbot also reported the qdisc_tree_reduce_backlog() warning:
https://sashiko.dev/#/patchset/SER-QDTR.v1.r0.20261224151213-2%40mojatatu.com
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-QDTR.v1.r0.20261224151213%40mojatatu.com
https://syzkaller.appspot.com/bug?extid=9744ccaabe337c6fb123

Changes in v2:
- Patch 2/2 resets the replaced qdisc under its sleeping-root lock before
  unlinking instead of calling cops->find()/leaf() from the RCU backlog
  walk, and drops the related leaf check, mq/mqprio rtnl_dereference()
  and purge-before-repoint changes. A transmit root graft resets the
  queues; ingress/clsact replacement does not.
- Patch 1/2's code is carried unchanged; its commit message now explains
  why it is still needed with patch 2 (HTB offload is not drained by it).

qdisc tdc: 416 tests, 415 passed, 1 known FQ-PIE class-stats failure on
both arms.

Kyle Zeng authored the earlier combined series and Eric Dumazet posted the
withdrawn tree-lock patch; the patches carry their links.
