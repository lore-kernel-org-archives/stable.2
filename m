Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368046;
	b=1CdAanz7pXf5KptqlFqTbLhg4Q1+a5MkudJB+BX0s7wI3aqoScmeNXDBQmZYUZ+Q3UBP
	 +L8sk1qc+b5peHA8bHhXgdzs3i+jetKw4/MhsK6+gVQrvLYU9HPoFiIChuUjUviLHxt3t
	 CPFldFbAnbCyj/PJzssIus/3ES50+ggjhamyhqvWDj5YTM1AZ/nPi/uWB+uX9SHeg9+y2
	 WZ2Oxq8w9zqxMfMbp7xe69A+b6vBf2XsdpMtD+Bny4cTOUG7mwXpRvUT00fE82Kl4JE0F
	 rSVr4mYDrfkEVyf8dKBpXsM4JumepvdBDLkaxeWC1ZdTC6TV5HxtLHZJg7/+6S63xlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A8XAABXIyspm/ZYHFy4Tz8vWVb6kzDOthViu0xBUoPg=;
	b=rICRQL4iufCVX29vPXlohN+Ocn6i4nuuF6K5TVULzgA0qbxW10lQtbMTSEx9QAvH8jyp
	 Qfpo9elK0T8WSD0f5wY80hSoY5O5BCmAxmyJAR55XcyEceg926iyVj5khgqYvxTvpd+yF
	 4TK6IvHW2ODFrw2cqB98WtgtJKEJmGbwa5TdowyGV3nWjr5MkfxsV4r+xJzKk0d5aBfFk
	 OIt5icHdIARYtSNpZ6rwvDmUIWgCmoHso0DtBnbQkY5tKrW13qBkihUqedq0aFI2V1d+T
	 YxqWyfRg8PbFIl/HZYQzwG5nJCXpvbuP2cfLj+XUPo3R1fEfnuUUtUmNDyQXOR+Dzfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHsj9Kqo;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB28B606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 07:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB28B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHsj9Kqo
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so326359a91.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 23:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368045; x=1796972845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A8XAABXIyspm/ZYHFy4Tz8vWVb6kzDOthViu0xBUoPg=;
        b=oHsj9KqoPdkiIUkaSYnexkCS66oWD8kYIYYKplUVQtAvnBw3km9HH+KmiwTTEZ7NGn
         fFR2f3f+svNHFGaLexab03DhmwabkKVcMIYho0Qpi5SwqrxbNn0JKHXOd//PgG+9tx4w
         Ytb6+puvffZdvA0bVfLmqkJXr4zcoBtraw3jkoxSWt2kdUvhV8JTIGOPOVGds4ERbqIB
         EODxMlJuR2SJ8O7F+c5D7kh4c8LmPVEaPC/wpzsr+QGsxdKKWncZD+2ndb30/SPGFUP5
         B4936q2SHUkscbbW8nqQkgW5ZlE++JDDpo2XksgVWr/5wvfkRkd66aH4Ve30xWSYxdIB
         3YZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368045; x=1796972845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A8XAABXIyspm/ZYHFy4Tz8vWVb6kzDOthViu0xBUoPg=;
        b=u0QAu5+tA5Pf5hCscZ3p2XjGVTcMGGF6u05q7HyTlZzlA1oIcQXBks0pG9LAdmRPxQ
         yONeVv2OIBg9VzWiudms6VAjZZQRgQduGWMZiuEodwwSS+vIqpXhO3GmQtK/J1bmPMvi
         ZwMGojaeZkT6p6KIDSeLZT+aYMdHo7lPQkfRB1NCR5qku76WtIy+wRHEC3IDDU8UTqcw
         mmyUTIysor4Nd0KCbBqX/8wtMjt4l6nn1tMUP3DTJe4UGezmUkT+yai7JHxOUyyh0BKq
         U/XPdWH19UKV/rH2JQFElkvapPcyKA2PNKPWVMrORWZIkUtG/j4u2P9gtCRbjWL+VHke
         LEBg==
X-Forwarded-Encrypted: i=1; AL+hErFYkxKkkR/6bekEuVecDqv6YEdNhPvgiCabBHCREmSMFYz/YMDAr5BoTrSs8nXPmorb8S8Br4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+peFKbMj0Crq2zBIri1ggXaGGKuUr0jLZ4KY6T3pGnxqHuVwT
	KOKBnzNCoUEfDfHD/Jf4I+nd50HPvbPL6ZVokIb2e7/q+XtmbojXrsCW
X-Gm-Gg: AZFdTZdC3ZbrMzEZviJcOq6ExnTPV/ZTU/WQYApvHuhH7ExInwQD0uPEiqMCq+FpPJ0
	U9+J71hjAJ08QJ3sF+pcCiZ9RV9LGVBTPu955v2pZi7bTjpQ54F/NNg5Th4VDmARZhFm12jVDCh
	Fa3C41JuBu1Ftg19kPkLHt3dQlACMphRn41F9BW2waA2Co6pDxNYatcOU+nGzIwpg5ScnUBqq0u
	1Gt/jbbVrzqcoRjxbmWfkN0ZRt0eGab9lh8xDvrLdOe0M/UdWtoq3b9yT1k7w0M9xFrEHiINSxm
	zpErgS2FQ3ipM4ztC9F1oQ0LxUQsDDDNRX9ZHwlw9zehILf4enWxL0T36SegDOGpka7yDOKVvPx
	7b5l2WSrB15n3t8kZ4rOHQXGC5dzdgLMTKoo+UOe+Vm4dadJvY9cWt4XIs8mzKKSu9GSqlKB4LX
	U6LObddn35uYRANWNaY+1UGOz4RnTNV9hlLCzMdMBITxHta0lh/eJ9oUEHz+G+Jm3vHG3e2CgQv
	40OxC2TzPbLY09I5njiseqQP0poqdCBNzT3fQ21TZ4trjHPquIwEjMmTzcO9Wi6tamnxGOKwIHH
	9rNP/2P4pKrtxh+qwn4fA1G6R4HbMtLtxXxYbOuwt5zjjzRx3XulJCSirIt4o1VmBiQQCJ0s5hs
	=
X-Received: by 2002:a17:90b:53d0:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3b5e06a4f49mr906371a91.63.1796368044476;
        Thu, 03 Dec 2026 23:07:24 -0800 (PST)
Received: from JIAPENGLIN-MC0.tencent.com ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm2380352a91.10.2026.12.03.23.07.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:07:23 -0800 (PST)
From: Lin Jiapeng <ljp1205831794@gmail.com>
To: aconole@redhat.com,
	almasrymina@google.com,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudro@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	jbenc@redhat.com,
	jiayuan.chen@linux.dev,
	josef@toxicpanda.com,
	kuba@kernel.org,
	littleddfu@gmail.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: Lin Jiapeng <jiapenglin@tencent.com>,
	stable@vger.kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>
Subject: [PATCH net v2] net: mpls: clear stale inner state on pop
Date: Fri,  4 Dec 2026 15:06:12 +0800
Message-ID: <20261204070712.82311-1-ljp1205831794@gmail.com>
X-Mailer: git-send-email 2.55.0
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

From: Lin Jiapeng <jiapenglin@tencent.com>

Commit 78a86d75a70e ("net: mpls: clear inner_protocol when the last
label is popped") made skb_mpls_pop() clear the saved inner protocol when
the next protocol is not MPLS, so a later push records fresh inner state.
TencentOS Corvus AI audited the remaining Open vSwitch MPLS fragmentation
paths and got a KASAN slab-out-of-bounds report in prepare_frag().

That fix was incomplete. When every POP declares an MPLS next protocol,
an excessive pop can advance the current network header beyond the saved
inner_network_header without satisfying the clearing condition.
ovs_fragment() copies that stale offset into network_header; on an L3 port
it becomes -4, passes the signed MAX_L2_LEN check and is widened to an
unsigned memcpy length. Ethernet ports can also retain positive stale
offsets, so a negative-only downstream check is insufficient. The L3 case
produces this report and panic:
  [   44.274264] BUG: KASAN: slab-out-of-bounds in prepare_frag+0x3c2/0x4c0
  [   44.274757] Read of size 4294967292 at addr ff110001069fc044 by task ovs_frag_trigge/131
  [   44.275681] CPU: 0 UID: 1000 PID: 131 Comm: ovs_frag_trigge Not tainted 7.4.0-rc5 #1 PREEMPT(lazy)
  [   44.276170] Call Trace:
  [   44.277460]  __asan_memcpy+0x23/0x60
  [   44.277531]  prepare_frag+0x3c2/0x4c0
  [   44.277606]  ovs_fragment+0x578/0x860
  [   44.279078]  do_output+0x33e/0x5c0
  [   44.279210]  do_execute_actions+0x5eb8/0x7800
  [   44.279748]  ovs_execute_actions+0xdd/0x420
  [   44.280105]  ovs_dp_process_packet+0x23b/0x570
  [   44.280405]  clone_execute+0xe9/0x670
  [   44.280495]  do_execute_actions+0x16af/0x7800
  [   44.280987]  ovs_execute_actions+0xdd/0x420
  [   44.281155]  ovs_packet_cmd_execute+0xd69/0x14a0
  [   44.285198] Allocated by task 131:
  [   44.285393]  kasan_save_stack+0x30/0x50
  [   44.285738]  __kasan_kmalloc+0x7f/0x90
  [   44.285830]  __kmalloc_node_track_caller_noprof+0x27e/0x6d0
  [   44.285906]  kmalloc_reserve+0xc4/0x2f0
  [   44.285982]  __alloc_skb+0x143/0x650
  [   44.286062]  __netdev_alloc_skb+0x5f/0x6d0
  [   44.286157]  ovs_packet_cmd_execute+0x21a/0x14a0
  [   44.287020] The buggy address belongs to the object at ff110001069fc000
  [   44.287020]  which belongs to the cache kmalloc-2k of size 2048
  [   44.287125] The buggy address is located 68 bytes inside of
  [   44.287125]  allocated 2048-byte region [ff110001069fc000, ff110001069fc800)
  [   44.290904] Kernel panic - not syncing: KASAN: panic_on_warn set ...

Extend the existing invalidation in skb_mpls_pop(): after setting the
current network header, also clear the inner state when
skb_inner_network_offset(skb) is smaller than mac_len. Set
inner_network_header to the current network_header together with clearing
inner_protocol, because OVS can fragment immediately after the POP without
re-extracting its flow key. Packets whose inner header remains at or after
the current network header keep the old behavior.

Reproducing this needs CONFIG_OPENVSWITCH, CONFIG_USER_NS and
CONFIG_NET_NS. From uid 1000, create a user and network namespace, use
the OVS netlink interface to create a datapath and an L3 flow, install
MPLS push/pop actions and an output action with MRU=100, then execute
IPv4 and IPv6 packets through that flow with OVS_PACKET_CMD_EXECUTE. No
race or special hardware is required. The unfixed kernel emits the report
above and panics, while the patched kernel completes both runs without a
detector report.

Fixes: 78a86d75a70e ("net: mpls: clear inner_protocol when the last label is popped")
Cc: stable@vger.kernel.org
Reported-by: TencentOS Corvus AI <corvus@tencent.com>
Signed-off-by: Lin Jiapeng <jiapenglin@tencent.com>
---
v2:
 - Move the fix from ovs_fragment() to skb_mpls_pop(), extending
   78a86d75a70e as requested by Jiri Benc.
 - Cover positive stale offsets on Ethernet ports and invalidate the saved
   inner_network_header for immediate consumers.
 - Rebuild and rerun the IPv4/IPv6 A/B reproducers and functional tests.

v1: https://lore.kernel.org/all/20261126083218.55429-1-ljp1205831794@gmail.com/

 net/core/skbuff.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 85d5caa08887..df700fb9f409 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6834,12 +6834,15 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 next_proto, int mac_len,
 	}
 	skb->protocol = next_proto;
 
-	/* The last label is gone, so the inner header recorded by
-	 * skb_mpls_push() no longer describes this packet. Drop it, or a
-	 * later push keeps the stale offset.
+	/* Clear the inner state when the last label is gone or the recorded
+	 * inner header precedes the current network header. Point it at the
+	 * current network header so consumers cannot reuse a stale offset.
 	 */
-	if (!eth_p_mpls(next_proto))
+	if (!eth_p_mpls(next_proto) ||
+	    skb_inner_network_offset(skb) < mac_len) {
 		skb->inner_protocol = 0;
+		skb->inner_network_header = skb->network_header;
+	}
 
 	return 0;
 }

-- 
2.55.0
