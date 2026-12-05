Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433729;
	b=qzBXD/Az7Wz+CuEKoHWEB4XVPN0qh4RAq+2U+PTIPQvGOQHdcTPPSQCXm84MXv+/UlOZ
	 m92llIw29iHj+d4aLe3zM6trdkxKa3QwFz9oEM40Wt3UeooXV0iqhBjBnPE9SOsoufKiT
	 l6tMq6pyMoLsw0+cHxIqIGdWHCOirOqiJjRyZj5bZB71ckoH8/7YZQ+pvdS0JY28rOYjF
	 Mwg27gR8k7ZQM6CPLlWzUyqEAs+rm77yDb3KaA10Ajqui0C0pqM8yGgoY+DUDYvYYlyG2
	 P/Dxellji6NdjzFPZvu7M/6vz2jvLBHx8635o9WMzva3Px02xqA84SG57RRP3xfiytg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433729;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=/6ow6CVDfE6TOfrR2LPA/gT0QJj5vyQIfUaMZT6bqQU=;
	b=pyLh5vO+9JyznylqOIkZy4BEGGRly9mnoVEwO/0ho2UJjhB9DV7xKFIFAUEtl3uKfrbJ
	 5SAN3TvTV+hr1lR/Jy9ql4a8oiZc1Wg2BkrTISmIKehnvvq5Fgvnv9aYcTEZqmx+vF4gV
	 KcqbJiX5vdzz1Wx/1ZProZwWmfnqwM09tOqrG1Dr81lcxtDqznPDzENj9E5xexwhR1Xxj
	 400O+L4wG5x/YJ8+JGFlRVdsMrNs7CdG8g2W0FUDuR9gKByLDakAGewUz0CaH4gGWWEL/
	 vrciA5PgspyxiztS17d34BxkiJdLUIrXexPhhVEN+S8IuQZlw56GIJBAMUIOwOf0MYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SXpk3FwQ;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEA7606A32D;
	Sat,  5 Dec 2026 01:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEA7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SXpk3FwQ
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B511gnu1456289;
	Fri, 4 Dec 2026 17:22:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=/6ow6CVDf
	E6TOfrR2LPA/gT0QJj5vyQIfUaMZT6bqQU=; b=SXpk3FwQdyi+12eHLI73Vk0KH
	XyES4p+xWNsTHo8+iliaUTmMU+z4Xixeh4NWHJlLgZazT4BVFYzjQNT4JIwRL+/W
	gBDuSnwWJnOS0mPeC6/BqlQFeyLKVOwILB0rw7swQ0lhg+2GXhmhUk/unkTgZvk/
	L9rFvIqOvvLrUSrSn2keOt8Cg0m2lOJ7t01OC0GBckZ6lV1a9lg7JnzH70OAOnTE
	kgFuwrfFi0fvOZcGQI52YgBQTNUuGx3w0eAqr7w4GsfHVwRpBdjK//Gtle4t9qt/
	3hi4O7aT+DnjyHmBlDolC3nm4l+Lbk3Zzyz2gSw/OoCI8htqM9wtuHqdb08Rg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc87hg6w5-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Fri, 04 Dec 2026 17:22:00 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1c::1b) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Sat, 5 Dec
 2026 01:21:59 +0000
From: Tahsin Erdogan <tahsin@meta.com>
To: <netdev@vger.kernel.org>
CC: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
        Kuniyuki Iwashima <kuniyu@google.com>,
        "David S. Miller"
	<davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        Willem de Bruijn <willemb@google.com>,
        Simon Horman
	<horms@kernel.org>, Ray Zhang <sgzhang@google.com>,
        Joe Damato <joe@dama.to>, <stable@vger.kernel.org>
Subject: [PATCH net] tcp: fix scheduler starvation in tcp_sendmsg_locked()
Date: Fri, 4 Dec 2026 17:21:34 -0800
Message-ID: <20261205012134.1218271-1-tahsin@meta.com>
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
Content-Type: text/plain
X-Proofpoint-GUID: vElGr2uUdVnXDnvdI6yWj7XfXnuBhhTt
X-Authority-Analysis: v=2.4 cv=L46I0OT8 c=1 sm=1 tr=0 ts=6b136738 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=wpfVPzegXHpEFt3DAXn9:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=WYp8RehJL3cUk_nO1-8A:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwNSBTYWx0ZWRfXyxUqIpxmpqVa
 K1DeR4UtjzFD+l6NrGXVaFLA73OXmiF7+O0/5GvjzIt0cb0QaW9NAGuZGVmoprWVI5JVzxP0bRZ
 +W7JxG/hhxC9G7lmi3X632fzbyNI3sYbzmJUSe50VsIOUJ5nKp+KabyzSjsQjBlcyfmZvtuV/UU
 HZVS3ATnmgFMtEEXSfsKw+iVuXSECdRFg2FOt2p+LlFJVhcKH74zil88bayBgBGrlPogUb1k0Dd
 1ROMXXkAkC9PQGanmSX8wa6EQ+JWFSUilnjfKdwCjjuSUfkpFO8S8I0KmgMlsY4npEYC9a7vM6A
 iAxnPxWzpzLwOh6V3OtlsyXTvgFu5ERKa+PHp6ZAQ2gyFFkOLaxsuRUWiSxbAOmPaQIluKs8YJ3
 peJzg2ek3mI10S3S6BoSJjk/LI/wBPVVWT3BsjEDF1eb1trKXF2PaFcs/FRTyeCcQUuZ/078DTP
 pmOf3LUCNIlEWartJlw==
X-Proofpoint-ORIG-GUID: vElGr2uUdVnXDnvdI6yWj7XfXnuBhhTt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwNSBTYWx0ZWRfX8dqcVn9b+TI+
 wnacwMXrhCY2yEqfFl1AxHIF9Y2YOV461z+Cvs5bAX0mJYgFmP5hnMkLApW5KOlvF9BzslU7prT
 p4wbVErLpngk9QBDHOY/LSkgXvMucOQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

On a non-preemptible kernel, a large TCP send can keep a CPU executing
within tcp_sendmsg_locked() long enough to trigger the soft-lockup
watchdog:

  watchdog: BUG: soft lockup - CPU#0 stuck for 22s! [repro:139]
  Call trace:
   skb_free_head
   ...
   virtnet_poll_tx
   __napi_poll
   net_rx_action
   handle_softirqs
   ...
   __local_bh_enable_ip
   __release_sock
   __sk_flush_backlog
   tcp_sendmsg_locked
   tcp_sendmsg
   ...
   __sys_sendto

Every 16 newly allocated SKBs, tcp_sendmsg_locked() calls
sk_flush_backlog(). Incoming ACKs processed there release enough send
memory for the send loop to continue, but flushing the backlog does not
guarantee a scheduling point.

Commit 16c610162d1f ("net: call cond_resched() less often in
__release_sock()") reduced the cond_resched() checks from every backlog
SKB to once every 16 SKBs, but left two gaps. First, the final SKB of
each backlog pass was not counted. A pass containing a single SKB
therefore did not advance the counter. Second, the counter was local to
one __release_sock() invocation, so separate invocations that each
processed fewer than 16 counted SKBs could not call cond_resched().

Commit c4e4056b2135 ("net: count last skb of each sk_backlog pass in
__release_sock()") fixed the first gap by counting every SKB across all
passes within one invocation. However, the counter still resets between
separate sk_flush_backlog() calls. If each call processes fewer than 16
SKBs, none reaches the 16-SKB count needed to call cond_resched().

Repeated calls that each consume a short backlog can avoid cond_resched()
indefinitely. Fix this by calling cond_resched() at the existing 16-SKB
checkpoint, after flushing the pending backlog.

We have observed this soft lockup repeatedly in production and reproduced
it on demand on arm64 hardware. It is also reproducible on v6.18.66 with
CONFIG_PREEMPT_NONE in an arm64 QEMU guest using two TCP connections over
separate virtio NICs. A single 1.5 GiB send runs on CPU 0 while the second
connection continuously sends from CPU 1. RX interrupts for both NICs are
delivered to CPU 0, and the QEMU peers ACK every received segment. The
watchdog reports CPU 0 stuck for 22 seconds, with 84-85% of its time spent
in softirq context. Since v6.18.66 includes the backlog-pass fix, this
confirms that fix alone does not prevent the lockup. With this change, the
1.5 GiB send completes without triggering the watchdog.

PREEMPT_NONE is unavailable on arm64 starting with v7.0, so this arm64
reproducer does not apply to current upstream. The fix remains relevant to
affected stable branches.

Fixes: 16c610162d1f ("net: call cond_resched() less often in __release_sock()")
Cc: stable@vger.kernel.org
Signed-off-by: Tahsin Erdogan <tahsin@meta.com>
---
 net/ipv4/tcp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2e..5b9e07db6ee2 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -247,6 +247,7 @@
 #include <crypto/utils.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/sched.h>
 #include <linux/types.h>
 #include <linux/fcntl.h>
 #include <linux/poll.h>
@@ -1262,8 +1263,13 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 				goto wait_for_space;
 
 			if (unlikely(process_backlog >= 16)) {
+				bool restart_needed;
+
 				process_backlog = 0;
-				if (sk_flush_backlog(sk))
+				restart_needed = sk_flush_backlog(sk);
+				/* Check for rescheduling every 16 newly allocated skbs. */
+				cond_resched();
+				if (restart_needed)
 					goto restart;
 			}
 			first_skb = tcp_rtx_and_write_queues_empty(sk);

base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.56.1

