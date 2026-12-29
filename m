Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528833;
	b=DeZC3cae9Bh/o7o7EsxMBRZubAx6LTET4FuReSmO/y1rdHOSgR03GgeZp69wyig9qd4C
	 Pflv+CRW+bsujtm0g/6KvNs18oKehyeTZdO5Ze70GX28a50GDqcQUDez9vTMDo5z8z0CJ
	 tBNgn06qXKNA6J6BgpSdURWSONlTKEAf63LUIoimrkdX4e6EHV1+Fg2qIkcIErE95RsGX
	 beYi3GFPwjXhg2/96Q9xkDutIuot9eVL2nINC2TKMJ0KZIEFd4GNyCurKzGAOiDkHcAxc
	 baAYsx2xnqsENOwC49d+Y3yxlcGI6NfwJxPGGPOuCEc3BB+cVSH6DscKh5ecxs2ALxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fYrPE6N1i2BJj5dhPhN3+nyNnCaZvtIR7sIFv6BXe0I=;
	b=GsRHnO6orXrqq45sH90e0JoFfAiC4bVe63gyIkw9JrZgtOP7H3GGiLnTgq95JM6Du6lP
	 BAd6DxCu0HmfDjIcyYmuinNG6sb2zWcZOFsT4zUPScoYYvKg4WVOkUczPljaue48XRCkg
	 kOEaJbXEiKpZuSFLIN+raba2B9xhcmBnXNJwhD7k38xyh3x7JD1ONNHqweBWV+zW0ScaZ
	 ctZdlt9stI6LpGVy8aXPG5VAwFODakuQKcC15pqJKuPjqTdT269RiF5yM99sJosPIWEho
	 IkjvU4rnf7xvEiz5bSF1DcMIIw5KOrpemZOJaktKCeUUy0Zajy9yS702+y7k/tTr1iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F761PB+g;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490D5606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 490D5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F761PB+g
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f59f770a06so33621975ad.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528832; x=1799133632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYrPE6N1i2BJj5dhPhN3+nyNnCaZvtIR7sIFv6BXe0I=;
        b=F761PB+g2ZV1DVd1FKSe+1qvd65H/7pkZIMyrD2ujlZAZA7rGxMs+0GrQ21ZvydjJK
         roRqVOWIrsjS9E+5hHKhqZBZYk6uLyQEyx/B/NkbS0Ln1Kpa1wK1zxyI07OhDEFmytMF
         lKptwsah1Q2sFi43qlzbj+kYX/xuSfwdJvt+5kvogNHK2zF3Gds6p8/ehbXA6bfcB9F+
         d5QDIsC4bcHIhBvsS65iT2YA/oR9n5aB2seBh+LtQWY5o2gIl/n4VH24PwzNPNKE31w9
         rxzCDvdwTBVqAGNBl9cQmJfO1uEphRAs3uiYOVpDC+wHXCRKAgLUbrL8vNAjT0jBbR5W
         /3RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528833; x=1799133633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fYrPE6N1i2BJj5dhPhN3+nyNnCaZvtIR7sIFv6BXe0I=;
        b=mmMLcHUUIkIOTHjX3HgxPL+rdlDaltb77OXMmt6BWIBFhhlK4DFPLbDz1qKyEJc8kA
         PnotzPRxwALjNDUz2TUp6RaYAZ/Bd+of4PJ8IZL5LRF76bkGMR3fnGb5q708ZHDUMUS5
         r8rpSnB0sReoF8Hf17HaAmakTwW5hYRkoJnO2o/h0uwuJ6Ka4//jTsCzEM9XowzXaFo2
         jOeNtjPAralQB4Q79unlM27bda0AhAdTY4c1WT/xacsBOIYpn4RqmnO+hGLIyOcpZ12V
         Kb+GAOaQVntq3lPcHFBVQLeZpbrzWVAsPr+pFHczk8Djhhn3bmOTWzu6Dgo2RuAplMuP
         AneQ==
X-Forwarded-Encrypted: i=1; AL+hErFm1yPMeVeEqM9V8kx38jYBF0PNbzl1g5JWPMIMxZ9UxTudt1tu301RiSLExDGpJ/m4FL9/QtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmuMShst0XKYJs54NWusE75DNBmErkH5CqyWmGnyeH+NIOClsc
	pAP8d6pJwJGZTEOhaNvR1mJTUeSWR4Khw30/uMhK8ZiBNdJ1bkwt8DfU
X-Gm-Gg: AZFdTZed8EM56L5lgrz4GEmy5CNwVXUXSeSjrFbpyZ81a2uPKH6FG29dsaR68e4lQsZ
	Gf/tTq3lu3DIrmymVLVp1xPd/LEdxfujtALZ2FFg7+qt/oTbVwDVwR/L4K0ZgM+f+d1Ld2gk9pk
	IlJPvUcMXuzLLf0Qc3llw6N3eaczez65eq9s31KsCt+VfN7Nla09SHJi9auy1PsXhOMI9yzyOd/
	evcJiuwmn36UX08doVFL0OQotbmpxteCxIOQajykCEE0I9G6JCpZHsxh2fJzJ70UaGHfhrunxj9
	JLP0Sb/96nZFrYFXztGi4oCOeHCdIouE8gTHaeigoeCCEbOtWkZinn4mrdYc6lzspVhWPdQlaZJ
	YSPXd2pX8WJNXyLAe8kwCQ0qB35WF3xbeU0QXn3YkRECt31bum5h5iWV8fX3Brz/y8avDcXVUYa
	erBl+dzbSMuPAsGzKwSnreuqM3ZL0mVLVJfgSWEDFqzRVz59QW0dOt3LcBZv4M79k8l2Q4JqDWl
	IaypiF31lJYVezBuySJh6Dc24eBZynRC0fiBuZ5U5Vr5KMIj2lQ2r9oNnq9bjmQzioKK/xpbJq7
	zyjCI4bo3sYanyVd3aJF8477+IDG+LonI/L2BqXH1zeP8PQCqDUXExggfJuqvRbCMg==
X-Received: by 2002:a17:903:41c5:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f7722705e8mr170609455ad.68.1798528832600;
        Mon, 28 Dec 2026 23:20:32 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm82071825ad.15.2026.12.28.23.20.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:32 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 3/3] loopback: drop unconfirmed conntrack entries
Date: Tue, 29 Dec 2026 16:20:13 +0900
Message-ID: <20261229072014.143-4-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.143-1-sbfmt06@gmail.com>
References: <20261229072014.143-1-sbfmt06@gmail.com>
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

A qdisc can turn one packet into several that share its conntrack entry:
netem duplicates packets, and netem, tbf and others split GSO packets. On
the loopback device, the entry stays attached when they are received. It is
unconfirmed if tc act_ct attached it on egress. netfilter treats an
unconfirmed entry as owned by a single packet: nf_ct_ext_add() moves
ct->ext with krealloc() and takes no lock. If the packets leave the qdisc
on different CPUs, they are also received there, and the old area is freed
twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof+0x12e/0x350
   krealloc_node_align_noprof+0x12e/0x350
   nf_ct_ext_add+0x170/0x320
   nf_ct_helper_ext_add+0xe/0x60
   nft_ct_expect_obj_eval+0x1c5/0x5c0
   nft_do_chain+0x28c/0x1700
   nft_do_chain_inet+0x183/0x3d0

An unprivileged user can do this in a user and network namespace.

Drop unconfirmed entries in loopback_xmit(), because that is the one place
that all of these packets go through. Packets that the host sends to itself
keep their entry, because it is confirmed in the POSTROUTING hook.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 drivers/net/loopback.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/loopback.c b/drivers/net/loopback.c
index 1e6d1b7d71b..5fcbc2f0fcc 100644
--- a/drivers/net/loopback.c
+++ b/drivers/net/loopback.c
@@ -54,6 +54,7 @@
 #include <linux/percpu.h>
 #include <linux/net_tstamp.h>
 #include <net/net_namespace.h>
+#include <net/netfilter/nf_conntrack.h>
 #include <net/netdev_lock.h>
 #include <linux/u64_stats_sync.h>
 
@@ -64,6 +65,20 @@
 struct net_device *blackhole_netdev;
 EXPORT_SYMBOL(blackhole_netdev);
 
+/* Copies and segments of a packet share its conntrack entry.  That is only
+ * safe once the entry is confirmed: they can be received on several CPUs.
+ */
+static void loopback_drop_unconfirmed_ct(struct sk_buff *skb)
+{
+#if IS_ENABLED(CONFIG_NF_CONNTRACK)
+	enum ip_conntrack_info ctinfo;
+	const struct nf_conn *ct = nf_ct_get(skb, &ctinfo);
+
+	if (ct && !nf_ct_is_confirmed(ct))
+		nf_reset_ct(skb);
+#endif
+}
+
 /* The higher levels take care of making this non-reentrant (it's
  * called with bh's disabled).
  */
@@ -85,6 +100,8 @@ static netdev_tx_t loopback_xmit(struct sk_buff *skb,
 	 */
 	skb_dst_force(skb);
 
+	loopback_drop_unconfirmed_ct(skb);
+
 	reason = eth_type_trans_careful(skb, dev);
 	if (unlikely(reason)) {
 		dev_core_stats_tx_dropped_inc(dev);
-- 
2.43.0

