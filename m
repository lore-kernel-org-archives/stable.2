Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887462;
	b=368K17ub9QX4GYOsIrXitV+k73WKLVWACmBWA2MnNQaZQUehqM7xiSym/rmUkRu+LXP0
	 CI632cD1lEMKGViogeJlTtu8jrBCmLNoN7QD5NaG36sSUKeLflGCpfMhWyRkl0Hsk4f7U
	 eWX2lzYo2+yMMNGSkAfyOx9CXSTqlwX8nrLYJLjA1TDslQsFB+cfkn73zhDT3mhIB/jNS
	 4uTxqN123pyieSwqAYTzY9mZdxRunGv1B/pn0SkLrenuWJ/hpkP+asHCk8NZ1o6v9VQzR
	 Q/R5/fwZGDreRpu82vmJa2iP3hwTYKxbWV3Im1YVAKU8nz5BNdANyK1y6B5TubMfsEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887462;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FtkjRznL6InIjDdX/NuQ4gC3hrarGkPeuSWSpjOgD/A=;
	b=ljDM+CrzydOLF3/m9yFSOhbH2YlsxStvmjuiw6XIl7XR+Z+OyoGkFB3jl30x5dudKmJW
	 bRNFSyYR2f2YUN74blagodXYvJLhQGg9UuhHTwGlGV6i/JHx3WfBwHQ9ZUoF5xEVDrtKB
	 ceZgjC/h1G9ROm9tOT4g7DvgWh3X3xIWXA4lPyOK3OaaEuMoCegdSlrLyF4Wm57dc/xXs
	 UQqhCfBeMzcQD57mCNhFDsMjoUUDX1DuzZFWUYpAuVTyg2H04O9Cp0Tsl8iYCv+T9vszA
	 suAYk7e+d2rRwatSNZS1jb/it8DVMr02iXgLAXnWvNVCmAIPg0IqADC6qfZwo466U4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mE56e44F;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6780606A31A;
	Thu, 10 Dec 2026 07:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6780606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mE56e44F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796887462; x=1828423462;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Fzwi8kSUHT0Hg8EdfdjtFN76vKDS2tf4nSFOQrYLhMA=;
  b=mE56e44FngeoxKXexHSbyVuSbTCIrBQadANN5UXxfFhtJKIbQjEsPl08
   3xsyxu7ehdCHhLWsmRtiFgf3m0YjuOpy5ukstcpEZb08r6Oz0wQabG3j1
   rGqmRtVTis/yG+LigXzbsxRrT2ANhHnDtCGYSXMGV2Jkmg/nPdzlMe8hM
   uW8pZbXt8SI1kkasT/DVuUfowwa2eUlIF4HeD66XXiAQ2OT3+XRoZEu4g
   3XaQ0SIp79RLdIL5f6sa+JpjyhOoEVTIF+bHE9p7J9xhAOPd1ZNakioAi
   YcKg14G6ETktys3ETlLSgXml/2dWTlqAeLuxJ3yMsF4XdIv61tbWt/fLP
   g==;
X-CSE-ConnectionGUID: zAR9AfHISt+D9JGrpOaT6Q==
X-CSE-MsgGUID: QsBdIngESKugKt/kojrg6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="91898"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="91898"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 23:24:21 -0800
X-CSE-ConnectionGUID: R6+1lXCZThKXHtKZgeGPLQ==
X-CSE-MsgGUID: N+yZPmaqSO6TTaLlelssAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17258034"
Received: from p16nuc01ptl.png.intel.com ([10.107.254.77])
  by fmviesa011.fm.intel.com with ESMTP; 09 Dec 2026 23:24:18 -0800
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
Subject: [PATCH net v2 0/2] net: use common hardware timestamp resolution for AF_PACKET
Date: Thu, 10 Dec 2026 15:23:12 +0800
Message-Id: <20261210072314.3450417-1-khai.wen.tan@linux.intel.com>
X-Mailer: git-send-email 2.34.1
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

Since commit 97dc7cd92ac6 ("ptp: Support late timestamp determination"),
skb_shared_hwtstamps may hold the driver's netdev_data cookie instead of
a time value, to be resolved later via .ndo_get_tstamp(). Only the
socket timestamping path in net/socket.c did this resolution; mmap'ed
AF_PACKET sockets read the raw value. With igc, which uses
.ndo_get_tstamp() since commit 069b142f5819 ("igc: Add support for PTP
.getcyclesx64()"), tcpdump showed wrong receive timestamps, and a kernel
pointer was exposed to userspace through the ring.

Patch 1 factors the resolution logic out of net/socket.c into a common
helper, skb_get_hwtstamp(). The helper returns 0 when the device
cannot be found.

Patch 2 fixes tpacket_get_timestamp(), which reported the raw netdev_data
as the hardware timestamp for drivers using .ndo_get_tstamp(). It now
resolves the timestamp with skb_get_hwtstamp() helper.

Changes in v2:
- Take Kohei's skb_get_hwtstamp() helper from
  https://lore.kernel.org/all/20260429091632.26509-2-kohei@enjuk.jp/
  (Vinicius)
- Replace get_timestamp() with skb_get_hwtstamp(). (Willem)
- Pass sk_tsflags and derive the cycles flag inside the helper. (Willem)
- Return 0 instead of the stored netdev_data if the device lookup
  fails, to avoid leaking a kernel pointer. (Vinicius)
- Drop the redundant *if_index = 0; callers already initialize it.
  (Gerhard)
- Use skb_get_hwtstamp() in tpacket_get_timestamp() and fall back to
  the software timestamp if no hardware timestamp is available. (Vinicius)

v1 at:
https://lore.kernel.org/all/20261111053728.2611070-1-khai.wen.tan@linux.intel.com/

Kohei Enju (1):
  net: introduce helper to resolve hardware timestamps from skb

Vinicius Costa Gomes (1):
  af_packet: Fix wrong timestamps in tcpdump

 include/linux/skbuff.h | 12 ++++++++++++
 net/core/skbuff.c      | 29 +++++++++++++++++++++++++++++
 net/packet/af_packet.c | 14 +++++++++-----
 net/socket.c           | 30 ++----------------------------
 4 files changed, 52 insertions(+), 33 deletions(-)

-- 
2.34.1

