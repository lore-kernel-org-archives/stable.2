Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890055;
	b=GHDVvl6g01d6Xp/wEsH2H8dcAkk5dGdVfOQ8NCLT2KGUS0vFo+lZldFAeHDAUhJXgmnj
	 yQHvGlgAOqhAK6hNLgYNJjV5aVWF7YAxnD00a8iU2IK8tkP3Vveq5mnmxSXvpLTFOAtX+
	 zwm9WLd3CQwSLwxGu/+WU3edw2FpiX7+G2G02mta0CWI5eXIGhKQdLy3UVkJOLH8y+o7+
	 wS0XDp0UmA3HLn4MLFtMMqDAXJgrvD48wTWlrwzVLd/wwXTB6Fwc1Ni91bdu6Vm+VJSQK
	 BI9NWcUwBRNW1ULp9PtfvX3lb/ESQS+ViY0tP1wfvM4r+nILU6EJUJT4ogCmuGfnr/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BOy1v4qGiny5wec34l/tGxTVpJ6cUwqEvdld3Jsgs8U=;
	b=ZQhDDKxTGA0ZIj9qLdhkaHKb/GDYccoab+S7+BH5WzpaLJfkNClAKk3y16d+JilryPhW
	 zRsfMYk9j6zahUdRUX3CbIw3e7r4+qQg9YdTMKTWuHEuC603aSJ8m3Y5dKIVLJxS5/Kv+
	 7E9m4+HYetMXwfUeB5bvKvZKrqZerXaF9fuUeGpV4EgEaNaiZBMe3u1kJB4D391wiKii+
	 DE8S+0pSUvgJt8JbmLud8H8P33/up6Q0TMdDBBUG2upNSAPrgR3kmAuuiWubHYbREFaxH
	 7EDFi75Mq3ax+ISJUSorcnESIezLh5TpUm5gKTHapR/uKNd+iJS9Fg8J7MO/SNdAwtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=AUWK1CDZ;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA074606A323
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA074606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=AUWK1CDZ
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-98301b325c4so575087241.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796890053; x=1797494853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BOy1v4qGiny5wec34l/tGxTVpJ6cUwqEvdld3Jsgs8U=;
        b=AUWK1CDZN+hvCQHUrqrGXrCVbPMFS+NbBDTy75Mv3YRfeGLodbS3gygOoD/+p/djx4
         ++QMA4bpYotHaf+QcznTiauTbcouexFKsyQoYhliECuk9uastxc+4C3De3rCGtyXrAUy
         LSc6Oe6ijqtgGiQOnsVacSVkESLZTrQnernJQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890053; x=1797494853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BOy1v4qGiny5wec34l/tGxTVpJ6cUwqEvdld3Jsgs8U=;
        b=F2wauJHnRLf2lf76kkufsBsAbcQUkIdIADuv0Bfl63ZzR+lNQSIIOdToIqojR0oyJ8
         pOeBp1qyp40Kyuj7OHTIsSYvZXIbJJbiScpFxnSG1WwLbGR4wFykeIBzOFscWr4IuYbB
         morp32dwJ8qu3it8A2AkgW9MQJzzSx+/B7q8CzVbcSNgBygahBR+hsvNSXhlq5W7Ioz7
         2PB0pc2X693od5JmFFSzK4mpWd+wfya4xM0Vb9FXXHJAZ9CIPkHCvN46ObI6XOHrcz0r
         /4WCRsJSFJ1vkmcZLcBoqI8cfC2u3dxjxbTSZhgkPNtblUFdYBFqjRotIfyKVQENmS7E
         CzXw==
X-Forwarded-Encrypted: i=1; AL+hErFFicZJ2eDsD/qFcDgRQuQC+lsfURX9qjpahQlJRs/EImadfENK21plsXeIFDgtltux4y8AWiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFICE+g/ltecP8vfofA75PWoDa5zJlpSGcRKacXzuNAN4TQS1k
	CMyX47W16VqJWzjz3NIkoZDNG0bpkQnhzw1CW9Aqt/n/t/ig7J7As4A7FWSR08X6jA==
X-Gm-Gg: AZFdTZfWuK+vyExq878WwnSSEsguuR6yv6g5SAVu5101EAb5gQ0UhGzZzkFNX0Ukd1U
	/4DWytudAxR7JWwTHAg4FIdSGq3ejrjNKkUxvpwh5H6G8m0yY9EuNa5IuoG1ioigRdnfKGKpyVf
	HRC5pQrRHagYEpkeIgXv/w8TRVdLMabczHVu+z3xcsVfZNY23QcaMCcxAnEOBk/a4FUA8yUEc+J
	o5o9FF5/1bT03ay6h69Kd97o3exZZOUxIrB9tmVz9GubFIsjfWDIGZ9G0x0adNjs2TVP/fkUlEH
	PVRYIx9R/0IhPJUhwcvOg3lJ3BmAPJrMVPMkqqLRk8vfeGfNn0K+aFcx7uTdiRKlzRdyqAJoTzm
	oAT1pz+OZ0tbjNfaacTARrP9Mjxup2zBoGHGH3g8kQvbDHcwy80aMEcBTN1R6pKyJYPFtZQoPj8
	SMakWlO52m0xc5c5xx7rGw1HqUcfRt35sRu2rn3oWV4ueiIobOjoI4+zUj9DfD/hTM51Rt9K+sH
	8G9L1pfE6UL369nv0Szb02KIhHk2BnS3EzfqgkagOVuwdm77TQzKvzBsXTcdF+WPnDCyOe7CkdT
	MdFwJuXhQIdJFxxTvut5B+Us3YcquyUIO+mWk8vHs85LFONkPcL3rhr6k1bRn0jyzJzrn1zLnwl
	/0JZJnHPsw5LVvSJZoEfvv5hMWNspAdiwYmkWxoCZ4P7RJIiYOZWtt2QGnhn1RD+sTPsl15yi7L
	4=
X-Received: by 2002:a05:6102:3712:b0:7db:f6c:c544 with SMTP id ada2fe7eead31-7db48ae05d7mr2342269137.4.1796890053502;
        Thu, 10 Dec 2026 00:07:33 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484c6e67sm1858088137.6.2026.12.10.00.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:07:32 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	stable@vger.kernel.org,
	Victor Nogueira <victor@mojatatu.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net v2] net/sched: sch_frag: guard against same-CPU re-entrancy
Date: Thu, 10 Dec 2026 03:06:33 -0500
Message-ID: <QDISC-R0QC.v2.r0.20261210030600-1@mojatatu.com>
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

This is a followup of commit 975b5b067f52 ("ipv6: sr: restore network
header before routing and forwarding") as reported by Sashiko. That change
fixed the negative L2 length that could reach sch_fragment(); this patch
addresses a separate pre-existing bug in the same fragment path.

The issue:
sch_fragment() holds the per-CPU local_lock_nested_bh across
ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callback calls
data->xmit(skb), which may re-enter TC egress (cascaded act_mirred
redirect to a qdisc that calls sch_frag_xmit_hook() again on the same
CPU). The re-entry acquires the same per-CPU lock a second time:

- on PREEMPT_RT bh_lock is a real spin_lock, so the task parks on itself;
- on non-RT the inner call overwrites the shared sch_frag_data (dst, cb,
  xmit, l2_data). The in-order path does not read it back, because the
  nested call runs on the outer's last fragment, but a call that resumed
  afterwards would fragment with the wrong state.

The control arm reports the recursion as:

 WARNING: possible recursive locking detected
 7.4.0-rc5+ #1 Not tainted
 python3/382 is trying to acquire lock:
 ffff89d2bdf450d0 (bh_lock#2){+.-.}-{3:3}, at: sch_fragment+0x288/0x560
 but task is already holding lock:
 ffff89d2bdf450d0 (bh_lock#2){+.-.}-{3:3}, at: sch_fragment+0x288/0x560

The Fix:
Record the task that owns the per-CPU state. A deeper call from that
task skips the lock it already holds and fragments on its own copy of the
state, restoring it on return, so no level reads another level's state.
A call from a different task is not the owner: it waits for the lock and
works on its own state, where a depth counter would have refused it.

Some context:
The per-CPU scratch and the re-entry path came with the fragment support,
so they predate the anchor. The nested-BH locking change is what turns the
re-entry into the report above and, on PREEMPT_RT, into a deadlock; trees
older than that carry the shared scratch but neither the report nor the
deadlock.

Conditions to recreate the bug:
  # Minimum privilege: CAP_NET_ADMIN in a user-owned network namespace,
  #   e.g. via `unshare -Urn`; nothing outside that namespace is required.
  # Build with CONFIG_DEBUG_LOCK_ALLOC=y for the recursive-lock splat;
  # on PREEMPT_RT the same recursion is a hard self-deadlock instead.
  ip link add vetha type veth peer name vethb
  ip link add vethc type veth peer name vethd
  ip link add vethe type veth peer name vethf
  for i in a b c d e f; do ip link set veth$i up; done

  # outer: reassemble the fragments on ingress, then redirect to vethc
  tc qdisc add dev vetha clsact
  tc filter add dev vetha ingress matchall action ct zone 1 \
      action mirred egress redirect dev vethc

  # inner: the refragmented egress re-enters sch_fragment() on the same
  # CPU while the outer call still holds the per-CPU lock
  tc qdisc add dev vethc clsact
  tc filter add dev vethc egress matchall action ct zone 2 \
      action mirred egress redirect dev vethe

  # then send a multi-fragment IPv6/UDP datagram out vethb (the zone-1
  #   ct reassembly sets cb.mru so the redirect enters sch_fragment()).

Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_data_storage")
Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260827092345.2301937-1-fouriezhang@tencent.com
Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang@tencent.com/
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v2:
- Let the owner re-enter with a saved copy of the per-CPU state instead of
  dropping the nested skb; the owner test now decides the lock, not the
  skb's fate. The initial posting refused the nested call, which discarded
  a fully reassembled datagram in the cascaded act_ct + mirred flow.
  Considered comments from Sashiko (nipa) on the initial posting.
---
 net/sched/sch_frag.c | 54 ++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 49 insertions(+), 5 deletions(-)

diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
index 75ee52750919..31590401ecb3 100644
--- a/net/sched/sch_frag.c
+++ b/net/sched/sch_frag.c
@@ -17,6 +17,7 @@ struct sch_frag_data {
 	unsigned int l2_len;
 	u8 l2_data[VLAN_ETH_HLEN];
 	int (*xmit)(struct sk_buff *skb);
+	struct task_struct *owner;
 	local_lock_t bh_lock;
 };
 
@@ -75,6 +76,19 @@ static void sch_frag_prepare_frag(struct sk_buff *skb,
 	skb_pull(skb, hlen);
 }
 
+static void sch_frag_copy_state(struct sch_frag_data *to,
+				const struct sch_frag_data *from)
+{
+	to->dst = from->dst;
+	to->cb = from->cb;
+	to->inner_protocol = from->inner_protocol;
+	to->vlan_tci = from->vlan_tci;
+	to->vlan_proto = from->vlan_proto;
+	to->l2_len = from->l2_len;
+	memcpy(to->l2_data, from->l2_data, sizeof(to->l2_data));
+	to->xmit = from->xmit;
+}
+
 static unsigned int
 sch_frag_dst_get_mtu(const struct dst_entry *dst)
 {
@@ -98,9 +112,20 @@ static int sch_fragment(struct net *net, struct sk_buff *skb,
 
 	if (skb_protocol(skb, true) == htons(ETH_P_IP)) {
 		struct rtable sch_frag_rt = { 0 };
+		struct sch_frag_data *data;
+		struct sch_frag_data saved;
 		unsigned long orig_dst;
+		bool nested;
+
+		data = this_cpu_ptr(&sch_frag_data_storage);
+		nested = READ_ONCE(data->owner) == current;
+		if (!nested) {
+			__local_lock_nested_bh(&data->bh_lock);
+			data = this_cpu_ptr(&sch_frag_data_storage);
+			WRITE_ONCE(data->owner, current);
+		}
 
-		local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
+		sch_frag_copy_state(&saved, data);
 		sch_frag_prepare_frag(skb, xmit);
 		dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
 			 DST_OBSOLETE_NONE, DST_NOCOUNT);
@@ -111,13 +136,28 @@ static int sch_fragment(struct net *net, struct sk_buff *skb,
 		IPCB(skb)->frag_max_size = mru;
 
 		ret = ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
-		local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
+		sch_frag_copy_state(data, &saved);
+		if (!nested) {
+			WRITE_ONCE(data->owner, NULL);
+			__local_unlock_nested_bh(&data->bh_lock);
+		}
 		refdst_drop(orig_dst);
 	} else if (skb_protocol(skb, true) == htons(ETH_P_IPV6)) {
-		unsigned long orig_dst;
 		struct rt6_info sch_frag_rt;
+		struct sch_frag_data *data;
+		struct sch_frag_data saved;
+		unsigned long orig_dst;
+		bool nested;
+
+		data = this_cpu_ptr(&sch_frag_data_storage);
+		nested = READ_ONCE(data->owner) == current;
+		if (!nested) {
+			__local_lock_nested_bh(&data->bh_lock);
+			data = this_cpu_ptr(&sch_frag_data_storage);
+			WRITE_ONCE(data->owner, current);
+		}
 
-		local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
+		sch_frag_copy_state(&saved, data);
 		sch_frag_prepare_frag(skb, xmit);
 		memset(&sch_frag_rt, 0, sizeof(sch_frag_rt));
 		dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
@@ -129,7 +169,11 @@ static int sch_fragment(struct net *net, struct sk_buff *skb,
 		IP6CB(skb)->frag_max_size = mru;
 
 		ret = ip6_fragment(net, skb->sk, skb, sch_frag_xmit);
-		local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
+		sch_frag_copy_state(data, &saved);
+		if (!nested) {
+			WRITE_ONCE(data->owner, NULL);
+			__local_unlock_nested_bh(&data->bh_lock);
+		}
 		refdst_drop(orig_dst);
 	} else {
 		net_warn_ratelimited("Fail frag %s: eth=%x, MRU=%d, MTU=%d\n",
-- 
2.43.0

