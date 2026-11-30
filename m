Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058837;
	b=OsMDMI5jLQDtYJYT686zmeg7c18SoFZgU6pNWNMVh464dw6on6plitAyVjz2N6p7g6s4
	 s+wcGrwpZha7J5FIZW2+qhZqRqL+XOeBgB3EvAttBdZAqk9Q2lVpRh56pHozvTWR4HDAP
	 2B8bcRTsjNqFGMVO1ive5wX9qblnhi0tR1e84C3i4u3NBuQrsUzWWqY4g+PYy87TaLbUK
	 E3PXAURlCRvxipseiKbHtEjlXmORATp0LchtjSfywuVMp9dm5G/XVk4kIqfmP5MrJyadv
	 0MZ1J8qwBZ+q9iLJM+HuO9jtkj7gSXhxd7vaRFv4IuZbGE0GUhj1mc/7DY746lBhZVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058837;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K2eaO5KthBm6xqXpWKBCvrCFiONFqgpc2DtBPnCprW8=;
	b=PY3lZKUaFHbx8MOOaUykyRnxLFWM4U+u5v8XDioa0T/4J2mLQiPwnLe5t6LbbC57wPIa
	 BvfAeP8Y5niPJh+8RjA1w0zwM/jd85tDFhGDo2gkIW81XCeGaf8IHGkMxl6g4Sl89aV1f
	 NI6mHSvddf7qropDlLGj+m1qbOpfLsP77l7MxOenZVGJnnoVbdkcMSM+bPRqMsS8K039/
	 xVKwhopmMzL7HOG0L6pdt9KtmHUq+aAz1OFowO5AcM589lF17tnP4TdFCH5dxzjcOxk9t
	 QbGX/YpfDloE/9cbZ4pnnEaLDoDT8avW8GoGf0be0C+MN1eKR37Eu5jDUekrBajDP7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZoNWAHbl;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C58606A339
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 17:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C58606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZoNWAHbl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058833; x=1827594833;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=K2eaO5KthBm6xqXpWKBCvrCFiONFqgpc2DtBPnCprW8=;
  b=ZoNWAHblmEoBAPFVUhVGrpTiwh0NfSu/lwRxLvinTwlUesLEcMiLXTFR
   oGw+nEviPdbjMhk+R9kErAGrSBK4m5uEArt0/sck+l9nAY0AqjHYvSNF2
   bPgOzhd/zDL2Ao2QrBHW8W1DKMqlqtiS1iRxdCLxNzRKCi2Kgg2mMjOny
   1dZQ2mMBEo3oMWr5gN8ajh2QwIG04t7OeWTAzNQ0mWdvuhFEsD+2BWVde
   4DQA/PBSsd/9RMw0I/Zw+N7q1DgrJICufjxtpLLKEH1/AO1XYIvt7O57L
   bWURBkiFD9YfaSQRW//agqN7DkBarCPSPOUethu7cVeDWUKbIKFrcW6wQ
   w==;
X-CSE-ConnectionGUID: wYPShTSCQeaeLzpjbgODeQ==
X-CSE-MsgGUID: 2KqD4NChTZaP4kLQAR/wug==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4901031"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4901031"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:13:53 -0800
X-CSE-ConnectionGUID: r46aeYT4SLmBLJj1EiuFxw==
X-CSE-MsgGUID: u5Iihs8qQEii0/F2lhHLWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13315502"
Received: from newjersey.igk.intel.com ([10.102.20.203])
  by fmviesa006.fm.intel.com with ESMTP; 30 Nov 2026 09:13:51 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH iwl-next v4 1/4] idpf: always reserve one empty descriptor on XDPSQs
Date: Mon, 30 Nov 2026 18:11:17 +0100
Message-ID: <20261130171120.2847833-2-aleksander.lobakin@intel.com>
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

idpf-powered HW requires at least one Tx descriptor to be always
free, so that head and tail are never equal, otherwise the HW will
deadlock. This is already taken into account in the XSk xmit code,
however, not in regular XDP Tx, xmit, and XSk Tx -- these are much
slower and are in fact almost unable to trigger that.

Either way, be better safe than sorry and always reserve one empty
Tx descriptor by passing `free - 1` (this can't underflow since
`free` is always at least 1 due to this reservation).

Found by Sashiko.

Fixes: cba102cd7190 ("idpf: add support for XDP on Rx")
Fixes: 9705d6552f58 ("idpf: implement Rx path for AF_XDP")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Alexander Lobakin <aleksander.lobakin@intel.com>
---
 drivers/net/ethernet/intel/idpf/xdp.c | 2 +-
 drivers/net/ethernet/intel/idpf/xsk.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
index cbccd4546768..1d8ed7ac3e17 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -351,7 +351,7 @@ static u32 idpf_xdp_tx_prep(void *_xdpsq, struct libeth_xdpsq *sq)
 		.xdp_tx		= &xdpsq->xdp_tx,
 	};
 
-	return free;
+	return free - 1;
 }
 
 LIBETH_XDP_DEFINE_START();
diff --git a/drivers/net/ethernet/intel/idpf/xsk.c b/drivers/net/ethernet/intel/idpf/xsk.c
index 5a0a1d8a7a86..ef079d2cfaa5 100644
--- a/drivers/net/ethernet/intel/idpf/xsk.c
+++ b/drivers/net/ethernet/intel/idpf/xsk.c
@@ -294,7 +294,7 @@ static u32 idpf_xsk_tx_prep(void *_xdpsq, struct libeth_xdpsq *sq)
 		.xdp_tx		= &xdpsq->xdp_tx,
 	};
 
-	return free;
+	return free - 1;
 }
 
 static u32 idpf_xsk_xmit_prep(void *_xdpsq, struct libeth_xdpsq *sq)
-- 
2.56.1

