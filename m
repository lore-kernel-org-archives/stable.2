Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798179650;
	b=HscSrz81G58coPqsD54292OeqWyB73tVk1VbWIu/TA9xAsR7vlNM6DmCy5F3bRD/2V9V
	 mhxwQHBGeTZwvkT4OO+HqXpufkxbN12CvhdhnfkzcqRDsFkUSCcytW75gfva38Ni0Imf9
	 1UvNjcoQFFQxlUS7agzhKRgeOqxOOF7k8I5cC3cBYFPHscYbYdu1ju0OQ9LoTe6Rsai+j
	 Szd3UMBkYIOMYO6Y0f6aHxJjCnQVwXzMYnINlz5OtlDKb128782cTFCWsoJiSn0EEO7K8
	 9j62o2sm+scXsK13Rb+Uilq2S3CJgCKrVuRJndAzciyPkTDUsaDKHs3avdHb2mHi8wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798179650;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S58Eel45FwBtfpDQ3PWEsWtkwfoWGwr40tDXL2bBCaY=;
	b=xFYrtuCP6F6WcieQ6iIoZd/slGaZ6Zh6Mbny6oPAyVf0pOv9Ap6I90iVoDfaLfqJYmD8
	 qr1eVieR+PVLRoDdxOlWR4jkZYRVOlVS7GwcwYVheaVtbZ9/EcVKEjXscI8WVRDmBfgPE
	 CTKL2iG393ntY24dWdJyXTOsIDUTLFerxKn55cMADQgn/a66mf+kLJsurkTZ+hyHuMOfs
	 TXjC/pF0/CAR1AAs27UOw6qWYz6RimzPZJmGMAA+TkE3S++cvdJ62Ge37hF2QqZWXDIbN
	 4PtZS6k3k3jZ42a+JwkzEmC9QT8oYBYRO4tw/lUWotPbvG1pn/cL59x0Tu91yk1/5QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="p0PX/G3F";
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111E2606A31A;
	Fri, 25 Dec 2026 06:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=p0PX/G3F
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798179640; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=S58Eel45FwBtfpDQ3PWEsWtkwfoWGwr40tDXL2bBCaY=;
	b=p0PX/G3FHGlFsEQJxdEKnk4UoanK3pfqxklC7Z0VmVpRy4vMk9yJde6I07sYt2f9oonwrYsjhDsMEhz9JoF5vLwRXpCfCPfuPbyq4mM7EfiGyzn5/PTtGIFxOn+ffzwfNPim38cC486kdgLnTm0ogqOm7kA34l4KqmwvSN/MQwY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=zoutao@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XIayP8._1798179638;
Received: from localhost.localdomain(mailfrom:zoutao@linux.alibaba.com fp:SMTPD_---0XIayP8._1798179638 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 14:20:39 +0800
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
Subject: [PATCH 1/1] tcp_bbr: fix a connection stuck forever in PROBE_RTT
Date: Fri, 25 Dec 2026 14:20:35 +0800
Message-Id: <20261225062035.28489-2-zoutao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261225062035.28489-1-zoutao@linux.alibaba.com>
References: <20261225062035.28489-1-zoutao@linux.alibaba.com>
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

BBR leaves PROBE_RTT only once tcp_jiffies32 is past
bbr->probe_rtt_done_stamp, a 32-bit value. The connection can stay
idle for an arbitrary time after the stamp is recorded, and once the
two are more than 2^31 jiffies apart (24.8 days with HZ=1000) the
after() comparison reports on every check that the exit time has not
arrived yet. The connection then stays in PROBE_RTT forever, with
cwnd capped at 4 packets.

We have seen connections stuck this way for more than five weeks.

Store the stamp as a 64-bit jiffies value and compare it with
get_jiffies_64(), since the time between recording and checking it is
unbounded. On 64-bit builds sizeof(struct bbr) is unchanged.

Fixes: 0f8782ea1497 ("tcp_bbr: add BBR congestion control")
Cc: stable@vger.kernel.org
Tested: build only, arm64 defconfig with CONFIG_TCP_CONG_BBR=y.
Signed-off-by: Tao Zou <zoutao@linux.alibaba.com>
---
 net/ipv4/tcp_bbr.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/tcp_bbr.c b/net/ipv4/tcp_bbr.c
index ecf11be46f38..b1c76b9988a4 100644
--- a/net/ipv4/tcp_bbr.c
+++ b/net/ipv4/tcp_bbr.c
@@ -90,7 +90,7 @@ enum bbr_mode {
 struct bbr {
 	u32	min_rtt_us;	        /* min RTT in min_rtt_win_sec window */
 	u32	min_rtt_stamp;	        /* timestamp of min_rtt_us */
-	u32	probe_rtt_done_stamp;   /* end time for BBR_PROBE_RTT mode */
+	u64	probe_rtt_done_stamp;   /* jiffies64 end time for BBR_PROBE_RTT mode */
 	struct minmax bw;	/* Max recent delivery rate in pkts/uS << 24 */
 	u32	rtt_cnt;	    /* count of packet-timed rounds elapsed */
 	u32     next_rtt_delivered; /* scb->tx.delivered at end of round */
@@ -918,8 +918,14 @@ static void bbr_check_probe_rtt_done(struct sock *sk)
 	struct tcp_sock *tp = tcp_sk(sk);
 	struct bbr *bbr = inet_csk_ca(sk);
 
-	if (!(bbr->probe_rtt_done_stamp &&
-	      after(tcp_jiffies32, bbr->probe_rtt_done_stamp)))
+	/* Use a 64-bit time base: the connection can sit idle for an
+	 * arbitrarily long time between recording the stamp and this check,
+	 * and a 32-bit comparison would give the wrong answer once the two
+	 * are more than 2^31 jiffies apart, leaving the connection stuck in
+	 * PROBE_RTT.
+	 */
+	if (!bbr->probe_rtt_done_stamp ||
+	    !time_after64(get_jiffies_64(), bbr->probe_rtt_done_stamp))
 		return;
 
 	bbr->min_rtt_stamp = tcp_jiffies32;  /* wait a while until PROBE_RTT */
@@ -976,7 +982,7 @@ static void bbr_update_min_rtt(struct sock *sk, const struct rate_sample *rs)
 		/* Maintain min packets in flight for max(200 ms, 1 round). */
 		if (!bbr->probe_rtt_done_stamp &&
 		    tcp_packets_in_flight(tp) <= bbr_cwnd_min_target) {
-			bbr->probe_rtt_done_stamp = tcp_jiffies32 +
+			bbr->probe_rtt_done_stamp = get_jiffies_64() +
 				msecs_to_jiffies(bbr_probe_rtt_mode_ms);
 			bbr->probe_rtt_round_done = 0;
 			bbr->next_rtt_delivered = tp->delivered;
-- 
2.39.5 (Apple Git-154)

