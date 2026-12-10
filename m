Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887469;
	b=fedPnG4VIXsE8zquIJDXQ4P09SyGSILSgZpEQwbJp7DlZZOvleucVzA3RUqDX7rXBMf2
	 s0wz4XprHsuTMCBvJrKWYEPn6vIJWt6khLl37dUOWycjX/uWey0X3Qa7vfQccepWhASsa
	 Kmw7vQ7oxvTxHQx5182p0+dJOItfmp4WsdG/o48+IB066eraQOW9PfA71g3idPGMRBxwd
	 Cxh1afWNaluU2PCfPIg+kUoSuSl8EMtEopRm05f44s/UmY9OtvBHsqlni3l1Zjh/j0M7C
	 Fno3VLaYv6Qi+GGEo+UHxpP2BS3rghUftyoV4njsbSkAKuOG+COUYQHObgwou85X51Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887469;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kH4i3KBsaijuUFrDr5fben6jxTKLViT1fIxSFUzHDgg=;
	b=LGCadQdspbMo0AYkUuTRpT3fvQyZc/XahAq5+P5BU15X1moc+jWhn9PDFgP2indv0+MX
	 S3TmxdnGednThsEIJowt/HyUT86MrvvHan+u3g90WlhZe1sPUfEc44fKLwCeYpj4hMoyV
	 bUEK9sMFQTAlkbl62QRiQ2Swv2jttzpTxG3Sd7YKGsY9QfI1J0WnCK84egoY2KYRMKRc6
	 sq4uxA6BAgs3AKZid55DxOibTDEVD/0JjsDsKssHjlSmTE3FxcV7TNDXc8qAL5Q5ayDi4
	 cpwgsTukJRG+c/IKymF3O14labPXh7ZoOpOjp16281WaxN13kzULkhxPKWPOYTXjFiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CPYjFqGR;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A997E606A327;
	Thu, 10 Dec 2026 07:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A997E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CPYjFqGR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796887469; x=1828423469;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=CEQYnzusv+lynNoGI7dMZxxia2gFBUcDwQD2cZyXuSU=;
  b=CPYjFqGRzBiDPrX5LOTBlC8VfObAf6iQkDpmoSkluZSib4yoinLi9QeZ
   jplyQLLjHqsfGxiI9whxY55ZIgUunZddv81leaRqZh/I9t5Z3SOpIzJ6w
   C0EbxKOIacdFpynw6P2moIDENbOFiAz+zrADt6J5L/6ZadZnyI8Gyq9hl
   m26FfDSTVkNgNuTyiNmj+8YbfIT+9Y2Qx/dEBWIQaKEkrEZwA+bySjAZP
   fcSfqjIYZfDNC9weD6R8+nGrF+c7HFhorW9CxMmlK1OjqQQvoa0PKZKXv
   NaeERT50FSamisNbh4bUl8XfrBzqGMX2l8SRTW5EBwGVfPXOHGfHqZHgL
   g==;
X-CSE-ConnectionGUID: obZRMtNKR/WpV4GL5qy/7g==
X-CSE-MsgGUID: Ex4pnDpZTSeMaBSQL5zlLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="91911"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="91911"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 23:24:28 -0800
X-CSE-ConnectionGUID: oBKgUmRsT8mk+CeFQoeeeA==
X-CSE-MsgGUID: uVvZ2cssSX6+QAV0H6r98w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17258040"
Received: from p16nuc01ptl.png.intel.com ([10.107.254.77])
  by fmviesa011.fm.intel.com with ESMTP; 09 Dec 2026 23:24:26 -0800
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
Subject: [PATCH net v2 2/2] af_packet: Fix wrong timestamps in tcpdump
Date: Thu, 10 Dec 2026 15:23:14 +0800
Message-Id: <20261210072314.3450417-3-khai.wen.tan@linux.intel.com>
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

From: Vinicius Costa Gomes <vinicius.gomes@intel.com>

Since commit 97dc7cd92ac6 ("ptp: Support late timestamp determination"),
timestamps may need to be retrieved with input from the driver
.ndo_get_tstamp(). Support was missing from mmap'ed AF_PACKET sockets.

The problem was noticed with the igc driver, which uses
.ndo_get_tstamp() since commit 069b142f5819 ("igc: Add support for PTP
.getcyclesx64()"): tcpdump showed wrong receive timestamps.

Use the skb_get_hwtstamp() helper to resolve the hardware timestamp.
SOF_TIMESTAMPING_BIND_PHC remains unsupported for mmap'ed packet
sockets.

Fixes: 97dc7cd92ac6 ("ptp: Support late timestamp determination")
Cc: stable@vger.kernel.org
Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 net/packet/af_packet.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index e0ebd0627509..605a4b28c453 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -461,10 +461,13 @@ static __u32 tpacket_get_timestamp(struct sk_buff *skb, struct timespec64 *ts,
 {
 	struct skb_shared_hwtstamps *shhwtstamps = skb_hwtstamps(skb);
 
-	if (shhwtstamps &&
-	    (flags & SOF_TIMESTAMPING_RAW_HARDWARE) &&
-	    ktime_to_timespec64_cond(shhwtstamps->hwtstamp, ts))
-		return TP_STATUS_TS_RAW_HARDWARE;
+	if (shhwtstamps && shhwtstamps->hwtstamp &&
+	    (flags & SOF_TIMESTAMPING_RAW_HARDWARE)) {
+		ktime_t tstamp = skb_get_hwtstamp(skb, 0, NULL);
+
+		if (ktime_to_timespec64_cond(tstamp, ts))
+			return TP_STATUS_TS_RAW_HARDWARE;
+	}
 
 	if ((flags & SOF_TIMESTAMPING_SOFTWARE) &&
 	    ktime_to_timespec64_cond(skb_tstamp(skb), ts))
@@ -480,7 +483,8 @@ static __u32 __packet_set_timestamp(struct packet_sock *po, void *frame,
 	struct timespec64 ts;
 	__u32 ts_status;
 
-	if (!(ts_status = tpacket_get_timestamp(skb, &ts, READ_ONCE(po->tp_tstamp))))
+	ts_status = tpacket_get_timestamp(skb, &ts, READ_ONCE(po->tp_tstamp));
+	if (!ts_status)
 		return 0;
 
 	h.raw = frame;
-- 
2.34.1

