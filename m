Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058839;
	b=iuGn0ka3y0o0qOuUqMKJcuFPFuvXidU5D2xhRBJUYpjAbB9vcKbWOGghf/ytQWs3cQ0I
	 3psXyzYS6fSGheG7v/FtYDOU0i23oT+iauaLYKTsudoyf5eR5yQssMdBRHCONgYkpuVvy
	 DV9q1yE2/YTWfUjoVCILwDELW9iPQUBZj5kbIRJJFOmZhBm//eq0bE9aqKG2V5XvBmZBh
	 CvVEOjy0hUxdWekBQiFBRCfmj2ZtGxCL+YW22qk270r58zVPMX7xQbxsrSUXhDkhDEb1q
	 LB33WMzmCNC3mC/85SNITHltEtAi//OIZpQaoTcmWT2QWXQKuLt0Kx4xAtB2VGpnLmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058839;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cwA8mUNifPT+/0VuJYnz7eRG5FXBxN1RZayNPPc4/bM=;
	b=ZPnmbXBnXFZUu37A0LnGboXJzEFFrYyVwRZkDyqBcvcp5LBM40E6WE0+Ol1aQOvMi0TN
	 8E1AREFqsJ5PuwxjF8UJ5R9hjqxhhi5w4PIE7Zi7q34FQXOhdylR0a0G+2OrnCZ07nq/v
	 Yp03QIF2aN4eqeWl+uoKsKh/JmZY4Bd+JdMu9P6ifJmW662aZcSxNwYe5nO5JBf/Lv+wV
	 VCpaRrO/RYvuErN6l2OHDwKjDVpSIlspJP8S52j6wXF/PAYbWkHNuukkNHcACQTLd+9Lm
	 zpVVkOnT5gimGv5QkNHZVabGXvNXvKR/fFqSJf+NgSSpJQ01Wg+jjLv05x6nV3IXaFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M4QDeK6V;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70CB606A330
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 17:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70CB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M4QDeK6V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058836; x=1827594836;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=cwA8mUNifPT+/0VuJYnz7eRG5FXBxN1RZayNPPc4/bM=;
  b=M4QDeK6VqvGDravu1i8Hc11BADV/btkMhKZDaBqhOp3DoRLT9rTR+3wK
   n7DhbIS/9SwFzGXTV2CLcLduppa2Sqb9hRyZlBJS3xPC7/8U92L9FPou0
   uw+ui7yiuJXmy36AAOrmXpxAEY6fsY2uUqKFO59hp4ZOmUL+62mUQw3m0
   6GZ3IELj6UdiE8EVPIzpGMtqBSr/Y9JTQfUKfaTC+wkqEw50Z2i8Oofu6
   6+vXNwcUyiTv96JgiRZE98PeoRazta6yz/hRGtX0O1RRfbopb7f2e5yFA
   hIO+VRFx/F7qnpi9i1UauAu1pDVniOGf6cHnGGI/nrAxuO4KoR6Lt27O+
   w==;
X-CSE-ConnectionGUID: PF1XPnIWSyiPeMg8mZVPew==
X-CSE-MsgGUID: Nas3K6sGT8qyN6e0+e6p1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4901039"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4901039"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:13:55 -0800
X-CSE-ConnectionGUID: aRrW+C1hTH+NBTmEODLnRg==
X-CSE-MsgGUID: SDBvlYYkTMeAjPTKxVkvWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13315511"
Received: from newjersey.igk.intel.com ([10.102.20.203])
  by fmviesa006.fm.intel.com with ESMTP; 30 Nov 2026 09:13:54 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH iwl-next v4 3/4] idpf: fix possible out-of-bound cpu_to_mem() when configuring XDPSQs
Date: Mon, 30 Nov 2026 18:11:19 +0100
Message-ID: <20261130171120.2847833-4-aleksander.lobakin@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130171120.2847833-1-aleksander.lobakin@intel.com>
References: <20261130171120.2847833-1-aleksander.lobakin@intel.com>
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

The number of XDPSQs is calculated by libeth as either nr_cpu_ids or
the number of RQs if the latter is bigger. In this case, although
it's pretty hard to achieve on idpf, passing XDPSQ index to
cpu_to_mem() directly would trigger out-of-bound read of
percpu data.

Wrap the index by nr_cpu_ids just in case when picking the closest
node with memory to allocate cleanup timers.
Found by Sashiko.

Fixes: ac8a861f632e ("idpf: prepare structures to support XDP")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Alexander Lobakin <aleksander.lobakin@intel.com>
---
 drivers/net/ethernet/intel/idpf/xdp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
index 48320ea004df..e6e425625f04 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -164,7 +164,7 @@ int idpf_xdpsqs_get(const struct idpf_vport *vport)
 
 	for (u32 i = 0; i < vport->num_xdp_txq; i++) {
 		timers[i] = kzalloc_node(sizeof(*timers[i]), GFP_KERNEL,
-					 cpu_to_mem(i));
+					 cpu_to_mem(i % nr_cpu_ids));
 		if (!timers[i]) {
 			for (int j = i - 1; j >= 0; j--)
 				kfree(timers[j]);
-- 
2.56.1

