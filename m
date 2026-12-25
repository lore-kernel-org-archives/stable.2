Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798179643;
	b=EHmb7Hv6QwGSgmXJD06yjcS2XSiDya96eRuIZ8C/mFwytMdmv3mYCiIt9hIO1L83remF
	 Ajn6N7en4wJlzo9GLO+3Hwo1se+oZ5D8HClsmMbiJkgyWAYXfIUZAwy7vmWQxZBVVMBHs
	 6Q/GdYLbX2gugMBLVg/cBSDVELk772cBNAYZ3C1f7UOcF6tiNTTMD5M7yh0R1SbXiC1I3
	 ocx1dgBNPZDGH68bqU7ROWNsOIsKfWp4cA2hrsTesqP7CQ28i+vCa46t2VVSlEpsQiDG1
	 K7dWkTDKJchMSiyHTeIIAvr+s3yjfLrGHjgdUHKpwuu9IwxSuuBXWNvouHpn5x885jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798179643;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w6N+B0D2pXLt0fAdsRsmqaHq8CalOD1+S3uXe4jNb1k=;
	b=prH4W7Ge2AIk5R69GsezfjNTftQWbKKXcLGAjxZ59j4ms5KheGjyI3IRHgXrHrhkkyZU
	 xYzoJf1Tl0nnxpY4d3SZmhgeT3pxXNDiedYhHN9GYYZMXfcZVBhcpBYsHTR3KCk+uSOt8
	 YuIogVhBU4Prrflni4RBPxzt730ucbFOOg8HfQ0iMyZAd3raer8hLGc1owlwm+DAhevQP
	 jl5AnRnusynrP2AXlnedjEze9kwR3pmy+NlgNOWVU+eaGFGCzJu3sxmx0um6fD1qbqhlv
	 r1Okr6bujYvDG6e7hu3mknzb2CBD3Ce4lxXNhVL1Mu5Yrzud95LGO4ef89PPrhA7l0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=d7zyFcH5;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B69606A31A;
	Fri, 25 Dec 2026 06:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=d7zyFcH5
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798179638; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=w6N+B0D2pXLt0fAdsRsmqaHq8CalOD1+S3uXe4jNb1k=;
	b=d7zyFcH5zja/olT6SSg6ogQ/wquw3q/zXcJgi52ZJBNI0boNGmrBlWSP9RoOenQchwFGWP+dgf4pN8cGFwBbS1WUe7gG8Vc3pkygzTIfelfiL5QBqTdqdqSiTkS/4+eSlKIhogQPcHzizhUsdSC+c73Jyq3XuweSp4rR1lrHyVk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=zoutao@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XIayP7F_1798179636;
Received: from localhost.localdomain(mailfrom:zoutao@linux.alibaba.com fp:SMTPD_---0XIayP7F_1798179636 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 14:20:38 +0800
From: Tao Zou <zoutao@linux.alibaba.com>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stable@vger.kernel.org,
	Tao Zou <zoutao@linux.alibaba.com>
Subject: [PATCH 0/1] tcp_bbr: fix a connection stuck forever in PROBE_RTT
Date: Fri, 25 Dec 2026 14:20:34 +0800
Message-Id: <20261225062035.28489-1-zoutao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

This series fixes a BBR v1 connection that can stay in PROBE_RTT
forever after a long idle period.

How it happens:

 - A BBR connection enters PROBE_RTT and drains to 4 packets in
   flight. At that point probe_rtt_done_stamp is set to
   tcp_jiffies32 + 200ms.
 - The connection then goes idle. Pure ACKs do not reach the
   congestion control and BBR arms no timer, so nothing checks the
   stamp.
 - More than 2^31 jiffies later (24.8 days with HZ=1000) data flows
   again. The 32-bit after() comparison in bbr_check_probe_rtt_done()
   now reports that the exit time has not arrived yet, and it keeps
   doing so on every later check. cwnd stays capped at 4 packets.

What we observed:

 - Three long-lived connections had been in this state for 37.7 days.
 - "ss -einm" showed cwnd:4 with an RTT of about 1.7ms.
 - bpftrace showed probe_rtt_done_stamp=2773861472 while jiffies was
   1736590318: once the difference is truncated to 32 bits, the stamp
   is 1037271154 ticks "ahead" of jiffies.

The patch stores the stamp as a 64-bit jiffies value and compares it
with get_jiffies_64(), since the time between recording it and
checking it is unbounded. On 64-bit builds sizeof(struct bbr) is
unchanged at 104 bytes, the ICSK_CA_PRIV_SIZE limit.

Testing: arm64 defconfig build with CONFIG_TCP_CONG_BBR=y, with no new
warnings. The patch applies cleanly to v4.19 and later. The patched
kernel has not yet been run on an affected connection.

A similar issue that this series does not fix

bbr_update_min_rtt() relies on the same kind of 32-bit comparison to
decide whether the min_rtt filter has expired:

  filter_expired = after(tcp_jiffies32,
                         bbr->min_rtt_stamp + bbr_min_rtt_win_sec * HZ);

BBR intends min_rtt_us to be the lowest RTT seen in the last
bbr_min_rtt_win_sec seconds (10), so that the estimate can follow a
path whose RTT increases. min_rtt_stamp is refreshed only when
min_rtt_us is updated or when PROBE_RTT ends, so it goes stale while
a connection is idle. If the connection resumes more than 2^31 jiffies
after the last refresh, filter_expired wrongly evaluates to false:
PROBE_RTT is not entered, and min_rtt_us keeps its old value unless a
sample lower than that value arrives.

Possible consequences, from reading the code (we have not observed
this case):

 - It ends by itself after at most 2^31 jiffies (24.8 days with
   HZ=1000), because filter_expired evaluates to true again once
   tcp_jiffies32 has moved far enough past the stale stamp.
 - During that time the connection is not capped and is not held in
   PROBE_RTT, but cwnd is sized with the stale min_rtt_us. If the path
   RTT did not change, nothing is visible. If the path RTT grew by
   more than 2x while the connection was idle, cwnd is too small for
   the path and we estimate throughput at roughly 2/k of what the path
   allows, where k is the factor by which the RTT grew.

So this is a degradation that is bounded in time but can last for
weeks. We have limited this series to the problem we observed. Since
this part comes from reading the code rather than from an observation,
we would like to ask:

 - Is the analysis above correct?
 - Do you agree that the problem exists?
 - If so, should it be fixed in this series as a second patch that
   makes min_rtt_stamp a 64-bit value, or handled separately?

We are happy to send a follow-up patch either way.

Tao Zou (1):
  tcp_bbr: fix a connection stuck forever in PROBE_RTT

 net/ipv4/tcp_bbr.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

-- 
2.39.5 (Apple Git-154)

