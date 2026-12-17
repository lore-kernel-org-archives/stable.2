Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479269;
	b=br4JhUflNq37jZTRkDJfbHDJw8OekJKN82z5ru+rWacS9SwZ+eaAflZgVwZuZNybOMg5
	 9ESDSuJBEqkp69qVlSEkBLx5YXSaABVqymcOMVReIVkKKMv7fRscScgfInxDYh0yVbEpQ
	 1FgwRtSb1M9sPcXQhPrjlLuMU9jrl6BtIOrjpvjtd+eAHF5SPPN6glCqjzRCRgAHghbFX
	 l3ECaOWZTO+APL20HCq3bMk+Kn50VsZk7bcFBorEr+1L8WrLDHgKVaQ310+KOIGU7Wvs2
	 eXTAguhwedU8ZiP3avIXu1bMGv1CiRlGYe1yntE051hK35qrl/W0YY+G9EZkPz9xeXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JK0ekGsii7SFVdNtp57zb9dJsoa7Md57Lrxyq6rTCkw=;
	b=IgqhcljLK5Zhj+6/btBM92RFuHxLJ0wBbZSuM3ALJ+U6RaFh9uuTrz0AU93SRRRO4lFB
	 OwUA5P7GFHySQZMFdXh9dafnX2ai7syJ5j4DcY4sSip0+xoM7A5tTd5wAzelaQVoZuZep
	 DJb8YATjNufySCVispr7neE53nce/M2x2J5SQIBO3lpyPe1bXNhrdnTIyQ78m4/aL1tUg
	 mKgz0D+8/F7RA74yt7g/iTVflxZePNmmJ9DwkgcapV0Qmy4MHUnnLvKJKXsVVYtzY+Wm4
	 L5QmtE/5NEhLkl8AJf69YReGh2/mJt/tQKCfKOmchfrFBTnXuu0P8E9EhhOD4jcHVLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plwOT466;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC685606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC685606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plwOT466
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ccca948203aso112806a12.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797479268; x=1798084068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JK0ekGsii7SFVdNtp57zb9dJsoa7Md57Lrxyq6rTCkw=;
        b=plwOT466X4BdUONxnWBfvClX/deLv3WnBwvFWcVGCnNE6kV524GOCAQs4I9TuiJU0E
         1hYwmJLryGIx46/YQ72Svub7j6YMkooASNmiImc68XrJLvWHnFdiDAj+u3Vq6gY1Jt5Y
         F0gAWS3BgkVvZ4kXPuMr0MDhj/fzb/x+ITgWGwFrG5rrTWKiDrhnaMXGm8HHP9DoWT6S
         P87FArTdF29z/nuJUnRCJpzi0EuKKiv8/VQdAWaEXsXqstn/I+xHXUEPIqXsjFICPqLi
         Ct5SgzpNJWeGKBgelx8LNYBw197DL+O0DzpdDK0kSv2bKciSbu4O2ZTv9VsaM/oXQzyS
         tbFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479268; x=1798084068;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JK0ekGsii7SFVdNtp57zb9dJsoa7Md57Lrxyq6rTCkw=;
        b=H5KPEk4NXilwCMCCmWNJww2Evshr78wOpZgtl07898Y1Tt1Zq4Wp+k5CXDexsqkxrX
         TrIlRNnhPfun2ayeKOOX98Qe9uJhLn9Hp/buCmqqcmESMVTV3t0rLFF1C+eP9sA68Sn9
         0LhqyjHADQvSTNtlsaNILz8efInOGETjlXB2GNlEpx4aA+OJO8MyAo4wN/nMLcW+KWKw
         0I+H3jD091vD9pwa2zQUhDdSUDz7OHmlqKUk7LlL/jUMxI6qjHmXkUiRF4ofk4DNYBhJ
         k1vLOrCuc2kiP0mpiG5y4oJSuVYtBzDoJvDK8IXnxFNCQ0x22q7gYN8SYTUQrEhGV1cA
         1YJg==
X-Forwarded-Encrypted: i=1; AL+hErExI5gHgIqD7nrJtr9Tv77Y/OzT6VgMxRk23QIy9XQTkEXQ0rEg0l4YSZuNH8GgPUZjeS+DVkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHED/3q3TW1KKTGWViH4j6DxGAWL3tWOr8MeE9nrDD25QQ163lF
	mLL60wcpFLmV2Ojob3z0jxB78jjqAokCUZ5Vk04s+iLHLq+ptfmj7N2e
X-Gm-Gg: AZFdTZecqmtj9x0xF4cTAK4KRHCqyZ2CqDOL6zoaFUaA5L8idceXelorH0U7FQjDuC7
	ppqZK5Ojoz6OtXucY20lk4AyYDVoSVoLPIsENMsH1Qs8lfTz/oLgalao+RLmCpuQpkfGB2UcBWI
	V6DMXhS1+KA+tOQSONs9YdhxLIttTE7q8wJrPlcWf4CUZz4js+CqOdb4U5PqWrIAaxwaOnk7E+J
	FCcisI2dYhgXl01y69OEopA0nbw8YRQ7K8/IpIeOT8WLjbzf3yC09idHRierk+K75Jxea6h1JHT
	yo/WN6m2FYdatali+aztu02VOQk8/zktqCPbBee6ogOX53E+M8YJbAhcbbCzMGyWW62G1VuBWDn
	um7cogmiBCL+Eqbsfa9XAsJhr4xDbvuk6nMfvs46H6vtilpxLFwLSvTeBDoGFjQKKKC6PXxRSIF
	xtTr/VdZ2Hvy0xH4NWt98mbwqB2C6wMqj3N2HNTv2PZkvunIN4ZNpd4JmRn1s1Q4yIow3SP6BSl
	mrF5lvus6GZlh2EJihSOKHuv4Z03jvSTbaCwSTrZ/XcC8IVeY8VnwFyq2X4zU9Du23aoMgQD1mp
	4N5MRXGugSnrFUqMwuvXM6quygUeoMEM4yURrk3WGgnklkfYHcb2fu4mNDpuKx3AF9bpaEKVEtw
	rJhv27654/Q==
X-Received: by 2002:a05:6a20:a109:b0:425:6871:483f with SMTP id adf61e73a8af0-429e58fce80mr659571637.11.1797479267925;
        Wed, 16 Dec 2026 19:47:47 -0800 (PST)
Received: from jmaxwell-thinkpadp1gen4i.redhat.corp ([210.185.90.163])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf69568sm4207474a12.14.2026.12.16.19.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:47:47 -0800 (PST)
From: Jon Maxwell <jmaxwell37@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Neal Cardwell <ncardwell@google.com>
Cc: Jon Maxwell <jmaxwell37@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jian Johnston <jian.johnston@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] tcp: fix tp->retrans_out leak after non-SACK undo
Date: Thu, 17 Dec 2026 14:47:30 +1100
Message-ID: <20261217034734.253531-1-jmaxwell37@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tcp_mark_skb_lost() only reconciles tp->retrans_out when the skb is
already marked TCPCB_LOST.  A spurious-RTO undo, however, clears
TCPCB_LOST on every skb in the retransmit queue
(tcp_undo_cwnd_reduction(), unmark_loss=true) while leaving
TCPCB_SACKED_RETRANS set and the skb still accounted in
tp->retrans_out.

If such a skb is later declared lost again (e.g. by the next RTO via
tcp_enter_loss() -> tcp_timeout_mark_lost() -> tcp_mark_skb_lost()),
the function takes the "newly lost" branch, which does not clear
TCPCB_SACKED_RETRANS and does not decrement tp->retrans_out.  The
subsequent tcp_retransmit_skb() then increments tp->retrans_out for the
same segment a second time (and, since the previous retrans_stamp was
cleared after the prior RTO episode, records a new retrans_stamp).

When that retransmission is ACKed, tcp_clean_rtx_queue() removes only
one reference and frees the skb, so tp->retrans_out remains leaked and
forward progress continues.  On non-SACK (Reno) connections nothing
later clears TCPCB_SACKED_RETRANS or corrects the count (the only forced
reap in tcp_clean_rtx_queue() is gated on tcp_is_sack()).  Because
tcp_any_retrans_done() stays true, tcp_is_non_sack_preventing_reopen()
never zeroes tp->retrans_stamp, so retransmits_timed_out() keeps
measuring from that retransmission and reports a premature ETIMEDOUT.

Fix this by dropping the stale retransmit accounting in the "newly
lost" branch as well when TCPCB_SACKED_RETRANS is still set, so the
segment is counted exactly once across the undo/retransmit cycle.

Note that the reconciliation is deliberately not done in
tcp_undo_cwnd_reduction(): at undo time those retransmissions genuinely
are still in flight, so tp->retrans_out is correct there.  The missing
reconcile belongs at the point the segment is re-marked lost.

Before commit 686989700cab ("tcp: simplify tcp_mark_skb_lost") this
reconciliation was performed unconditionally, independent of whether
TCPCB_LOST was already set; that commit moved it inside the
"if (sacked & TCPCB_LOST)" branch and so lost the
SACKED_RETRANS-without-LOST case.

Thanks to Jian Johnston for diagnosing the leaked tp->retrans_out and 
testing and verifying this fix.

Fixes: 686989700cab ("tcp: simplify tcp_mark_skb_lost")
Cc: stable@vger.kernel.org
Tested-by: Jian Johnston <jian.johnston@gmail.com>
Signed-off-by: Jon Maxwell <jmaxwell37@gmail.com>
---
 net/ipv4/tcp_input.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 61f42203dd29..92e2d2584d90 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -1384,6 +1384,20 @@ void tcp_mark_skb_lost(struct sock *sk, struct sk_buff *skb)
 	} else {
 		tp->lost_out += tcp_skb_pcount(skb);
 		TCP_SKB_CB(skb)->sacked |= TCPCB_LOST;
+		if (sacked & TCPCB_SACKED_RETRANS) {
+			/* A (spurious) undo cleared TCPCB_LOST but left this
+			 * skb accounted in tp->retrans_out. Drop that stale
+			 * retransmit accounting before the skb is retransmitted
+			 * again, otherwise tcp_retransmit_skb() doubles
+			 * tp->retrans_out, the leak keeps
+			 * tcp_any_retrans_done() true and tp->retrans_stamp is
+			 * never cleared, causing a premature RTO timeout.
+			 */
+			TCP_SKB_CB(skb)->sacked &= ~TCPCB_SACKED_RETRANS;
+			tp->retrans_out -= tcp_skb_pcount(skb);
+			NET_ADD_STATS(sock_net(sk), LINUX_MIB_TCPLOSTRETRANSMIT,
+				      tcp_skb_pcount(skb));
+		}
 		tcp_notify_skb_loss_event(tp, skb);
 	}
 }

base-commit: 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84
-- 
2.56.1

