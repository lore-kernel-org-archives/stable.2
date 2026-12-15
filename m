Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347199;
	b=pQl6+5qQOMl9ENG/ZEEbzhnX4/XWN8M/O8q3JOblmMex5/IQ/jZl5cMF6sdfD8QOatEZ
	 rCK+tMJVSgV7tEfrfLCtUAuoKZ39fyTlM/Ba5nWuLowpRkW5aZN0yExPsDNTBX09JQUYC
	 X8YT7XfR2INfu4ApgBRJN5WEh/mYkMlWRxnGVgKNlZg09RBE904N0t6kjg/mGyNl9I1th
	 v/b2queuQV80kQtxhsmPEjvTHy1ZU+1ZTOYrtPOunXXtU51NCcWWSmAeTeEDgy7njUcwe
	 eZ58PzrtvoRw5K8VDV0NIiDqy3w3xqfkuJNLKGrUdBEasUN3Qs/WGMBCykweKg1vk8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347199;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K2eaO5KthBm6xqXpWKBCvrCFiONFqgpc2DtBPnCprW8=;
	b=l+drqRbSflrdMxKUYlw/5shQlYSWajemoPnWcgMLdDZOnOxJV/KMTDsvxkG0V1zrmRyR
	 lV6JhRb6cLbzsYNFeH6NF/O4wpNhPGLyBJHM6hFeMEse7JcUJFNImrNKTpY2rjchQ+hEM
	 x3yyDxVTC2EwKgMKQcCv6zJmYlMhFfx1d6EFUFaIGz4j9b+Cn31qmol5GaYPLi/+dkfgl
	 rj5sQcG2pIdQSEPO9MJToaZp8ELU+WBRM97ItvjAP1UDhluUMq9UP5eb4COrLTxOoc3k3
	 tMiJxmCg/L+D9OGSKOCcmwS71y6E92Pb3M6I/V1ZRQGd9qb4pmtI+H7HOlIMDCGruCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Huqfi2zE;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCD9606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCD9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Huqfi2zE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797347198; x=1828883198;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=K2eaO5KthBm6xqXpWKBCvrCFiONFqgpc2DtBPnCprW8=;
  b=Huqfi2zE55/t9yIwgcOU0cNyy9EppqiJDB5obm5Nr+nJjBh69q+69pJK
   H/pPVVOJQ4P3ls76yfqEyOTFfowy+co0lCPPEmi13Yog5QXhGBBuqjO8G
   SNsW3KL08Z0Qoqb2K95uQg0xyXzV4esOE8Y+TmhFiYZrnVsIu0QQVJl/F
   GUVnXWHAFu6Eea3j/q6Zj+jDroqKB6oJsFhhV+O0Q30+eaFORgpPC9Lrg
   sRqRZttTD2FDQoCb6N/6W4zlKKic/EOJJZzVr3Aq8rxvlloANgD2jv+oz
   IYo1wxkdKfjkpyRGCniv2EnRgX+fqXDcr5D57X/MclwHPPyYJEJrnXsza
   w==;
X-CSE-ConnectionGUID: MKBn1smrS26Ezze2MSj/0A==
X-CSE-MsgGUID: ATLEJU+SQa+/cJJbe8NOAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6395901"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6395901"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 07:06:23 -0800
X-CSE-ConnectionGUID: 7RZbJoakQEW220aXokWlWA==
X-CSE-MsgGUID: V2kIt717QYOqDYVZoARD0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17698863"
Received: from newjersey.igk.intel.com ([10.102.20.203])
  by fmviesa010.fm.intel.com with ESMTP; 15 Dec 2026 07:06:22 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH iwl-next v5 1/4] idpf: always reserve one empty descriptor on XDPSQs
Date: Tue, 15 Dec 2026 16:05:20 +0100
Message-ID: <20261215150523.1754126-2-aleksander.lobakin@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
References: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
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

