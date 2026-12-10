Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887465;
	b=xJx6p4YpjaMPLdd94fzQDDEkVUh/RG49BXI9UV8qh5mJNus4IeDQ1lqlE6ZReSzjPpb2
	 +EkpvWu83IAYVtiQ6Yn3Fp66kB285kcrvhEqJ8p/nrMRLCt+7sLuhFLKY+3mhz+sRko4H
	 IOM45iS1LUY8bQFWj1mS1SA9TId+9OUFpKf2+ZyWHAC376M30Ne4OaxJH4nuWKYfQpty1
	 DjUjHipvpp1FUuGujZh1B8Sk5uLXq5EHm/BsKYBKgUBzTTEQ9QPzEJMMpvpr3JIhijA/U
	 nbmA8UyIDBpvwlglEpkn4+xHuMY4Ot0O4/db4Z9pkvmum5CY/HI2GBkGeVJ0cwN8Spw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887465;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bcDWRWgkWhmZsd2wOYHdzOdZe33hip2bMOCJIPt78yM=;
	b=dI1FiLvB1zb35+XeQifLQQTWDlXCpDu15Y4dX2pon+TnzEi6XQmuTHo3htNNsnQ6oQz9
	 cuOPrVOI6dJeaZvSiHdmnvjK/ScZ6rDAdJL+EKqH0JgKZ1d0rz58fLgNbhW0YVeyQxwy5
	 Yu0ZGV3HBJIbA3K/eYnfV9ZFtBF+GZOE/gxuYly383cO4xZ2oXGZ9jK4uoADSdYqQcV6k
	 bPdZDPl2psoz/s0jtvBSApNL6d3kbtHh0vAuxN0GMlE/xVIayKwW8Q7bOezJKjbs7BAgE
	 u6hUlJ0enuHj6/9h7kZUTnzI6jOqPGlxoEfB17nYijwTUqpPg6LnLloqlv97sTVe80w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iPLKwAuI;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BEC9606A33E;
	Thu, 10 Dec 2026 07:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BEC9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iPLKwAuI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796887465; x=1828423465;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3Ser9hCr6OouewDsTe+Mb1j/ZWGO1MqW04N3iACCZjA=;
  b=iPLKwAuIDnazB5W3AOPUo1d3VU6cOU0XHt199blHs28wjN+iiak2LfY7
   CPGm7rJKlE1K1i8bDxIehEloO++x/0qjgBOJCoRL6CbW2OdUmORZ6HNui
   jz3LYxkLtooDUj7c2DljtCWyAUj266ZXO/MzTNwF9fPNJwVCIdKFElXqI
   e29Pb/OgRyCT9DiKJCNCxGfhmIvtDe4GFHAyQzL01P66VXQmTyO+iF/P/
   n9puJu2Yhp+aL2+vG2jl2j778pZRLEZVr1KHVzKrTzpEOxluj1XG+7tex
   vzJVXP4LdVLOPd7DyBYgJnNHBqCTlLWjJJ4ZIFCE+QsnOhpY3ej+PM15x
   Q==;
X-CSE-ConnectionGUID: wNF/xPX/RuCthQsVxWWEZQ==
X-CSE-MsgGUID: jPVw9H6WR3iCyvlYXKIZ/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="91904"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="91904"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 23:24:25 -0800
X-CSE-ConnectionGUID: 7mZIRYJBSD+hVYJn3Fi6yw==
X-CSE-MsgGUID: mJPw3guESYC6Wsk+aNj9pA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17258037"
Received: from p16nuc01ptl.png.intel.com ([10.107.254.77])
  by fmviesa011.fm.intel.com with ESMTP; 09 Dec 2026 23:24:22 -0800
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Song Yoong Siang <yoong.siang.song@intel.com>,
	Looi Hong Aun <hong.aun.looi@intel.com>,
	KhaiWenTan <khai.wen.tan@intel.com>
Subject: [PATCH net v2 1/2] net: introduce helper to resolve hardware timestamps from skb
Date: Thu, 10 Dec 2026 15:23:13 +0800
Message-Id: <20261210072314.3450417-2-khai.wen.tan@linux.intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210072314.3450417-1-khai.wen.tan@linux.intel.com>
References: <20261210072314.3450417-1-khai.wen.tan@linux.intel.com>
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

From: Kohei Enju <kohei@enjuk.jp>

Extract the logic that resolves a hardware timestamp from an skb,
including late timestamp resolution via netdev_get_tstamp(), from
net/socket.c into a common helper so other networking code can reuse it.

When late timestamp resolution is requested but the device cannot be
found, return 0 instead of the stored hwtstamp. The stored value may be
driver data rather than a timestamp, so returning it could expose a
kernel pointer.

Fixes: 97dc7cd92ac6 ("ptp: Support late timestamp determination")
Cc: stable@vger.kernel.org
Signed-off-by: Kohei Enju <kohei@enjuk.jp>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 include/linux/skbuff.h | 12 ++++++++++++
 net/core/skbuff.c      | 29 +++++++++++++++++++++++++++++
 net/socket.c           | 30 ++----------------------------
 3 files changed, 43 insertions(+), 28 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index cf6a8e64b403..33f55cec478e 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4761,6 +4761,18 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb, const struct sk_buff *ack_skb,
 void skb_tstamp_tx(struct sk_buff *orig_skb,
 		   struct skb_shared_hwtstamps *hwtstamps);
 
+/**
+ * skb_get_hwtstamp - resolve a hardware timestamp from an skb
+ * @skb:	skb carrying the timestamp
+ * @sk_tsflags:	socket timestamping flags
+ * @if_index:	optional return pointer for the originating netdev ifindex
+ *
+ * Return: resolved hardware timestamp, or the stored skb hwtstamp when no
+ * device-specific late timestamp resolution is needed. 0 if the originating
+ * device cannot be found.
+ */
+ktime_t skb_get_hwtstamp(struct sk_buff *skb, u32 sk_tsflags, int *if_index);
+
 /**
  * skb_tx_timestamp() - Driver hook for transmit timestamping
  *
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 85d5caa08887..082c2ae4cd33 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -5889,6 +5889,35 @@ void skb_tstamp_tx(struct sk_buff *orig_skb,
 }
 EXPORT_SYMBOL_GPL(skb_tstamp_tx);
 
+ktime_t skb_get_hwtstamp(struct sk_buff *skb, u32 sk_tsflags, int *if_index)
+{
+	struct skb_shared_hwtstamps *shhwtstamps = skb_hwtstamps(skb);
+	bool cycles = sk_tsflags & SOF_TIMESTAMPING_BIND_PHC;
+	struct net_device *orig_dev;
+	ktime_t hwtstamp;
+
+	if (!(skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP_NETDEV))
+		return shhwtstamps->hwtstamp;
+
+	rcu_read_lock();
+	orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
+	if (orig_dev) {
+		if (if_index)
+			*if_index = orig_dev->ifindex;
+		hwtstamp = netdev_get_tstamp(orig_dev, shhwtstamps, cycles);
+	} else {
+		/* hwtstamps holds netdev_data, a kernel pointer; return
+		 * nothing to prevent leak when device lookup failed in
+		 * dev_get_by_napi_id().
+		 */
+		hwtstamp = 0;
+	}
+	rcu_read_unlock();
+
+	return hwtstamp;
+}
+EXPORT_SYMBOL_GPL(skb_get_hwtstamp);
+
 #ifdef CONFIG_WIRELESS
 void skb_complete_wifi_ack(struct sk_buff *skb, bool acked)
 {
diff --git a/net/socket.c b/net/socket.c
index 08658a9b8065..f1af51ea4af8 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -890,26 +890,6 @@ static bool skb_is_swtx_tstamp(const struct sk_buff *skb, int false_tstamp)
 	return skb->tstamp && !false_tstamp && skb_is_err_queue(skb);
 }
 
-static ktime_t get_timestamp(struct sock *sk, struct sk_buff *skb, int *if_index)
-{
-	bool cycles = READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_PHC;
-	struct skb_shared_hwtstamps *shhwtstamps = skb_hwtstamps(skb);
-	struct net_device *orig_dev;
-	ktime_t hwtstamp;
-
-	rcu_read_lock();
-	orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
-	if (orig_dev) {
-		*if_index = orig_dev->ifindex;
-		hwtstamp = netdev_get_tstamp(orig_dev, shhwtstamps, cycles);
-	} else {
-		hwtstamp = shhwtstamps->hwtstamp;
-	}
-	rcu_read_unlock();
-
-	return hwtstamp;
-}
-
 static void put_ts_pktinfo(struct msghdr *msg, struct sk_buff *skb,
 			   int if_index)
 {
@@ -967,10 +947,7 @@ int skb_get_tx_timestamp(struct sk_buff *skb, struct sock *sk,
 	    skb_is_swtx_tstamp(skb, false))
 		return -ENOENT;
 
-	if (skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP_NETDEV)
-		hwtstamp = get_timestamp(sk, skb, &if_index);
-	else
-		hwtstamp = skb_hwtstamps(skb)->hwtstamp;
+	hwtstamp = skb_get_hwtstamp(skb, tsflags, &if_index);
 
 	if (tsflags & SOF_TIMESTAMPING_BIND_PHC)
 		hwtstamp = ptp_convert_timestamp(&hwtstamp,
@@ -1050,10 +1027,7 @@ void __sock_recv_timestamp(struct msghdr *msg, struct sock *sk,
 	      !(tsflags & SOF_TIMESTAMPING_OPT_RX_FILTER))) &&
 	    !skb_is_swtx_tstamp(skb, false_tstamp)) {
 		if_index = 0;
-		if (skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP_NETDEV)
-			hwtstamp = get_timestamp(sk, skb, &if_index);
-		else
-			hwtstamp = shhwtstamps->hwtstamp;
+		hwtstamp = skb_get_hwtstamp(skb, tsflags, &if_index);
 
 		if (tsflags & SOF_TIMESTAMPING_BIND_PHC)
 			hwtstamp = ptp_convert_timestamp(&hwtstamp,
-- 
2.34.1

