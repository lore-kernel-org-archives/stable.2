Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058836;
	b=TMTeMZvvrKqqPQUp5TWkJSF0KRDOXN/Vkk60unTeckC9fO8oYx4gFnd5tEXL8/i17vNa
	 08YnvvSgXXAJB8FS7WSp7QoEcz5+5BYI8bR+j+cG/YbGz5fuj1EyLyncuYSpefEThwK1k
	 nn5w3UsBpLI9LnSZN3kC+5v7E7jarTpM9N8DRwhxTINHv2S8lyFBwKvFdNJY/bSZO3fqY
	 TT3HBdV7Qv0hnfJKYrHmGAOtQHAQU+dJ3u748epOGUqRerdavks1xy4aq+MIyWxdvH+kw
	 FO/A8XEPEHS0ALoQkZNz9lDudPuR+B5pBrh/0wn2cTnbXa39v3eSpM9+zltYmk5DP8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058836;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ByWK1YCGVSNc/h5YBvelTmidZVWgMT9x4ETZP67cNCU=;
	b=fNEn/kyMim0ZsIigGgS+TtQdsWCNDPylqtCNqGFYPMfMCPgQwUAir38U/e/4Chnbheos
	 9oWx+A0GVavhUmH5tmCsD2e2lu0oRVnjEYAAfho2jrR2+m/w6LQOLt9h6LGLSmNTKviNH
	 VGY2RrQKFkH237mylrX2Y8A9PqPciOZ3+/H74hSYDj9OR1vlKbzUPialaWGkup0noPqjT
	 7izXu+00RI4trGOx3nsJqa7tZkr8bUjWOHSaOU6titkvuOl4LEP6MuTWKBcywvlcOzWgH
	 zLmuP32fL2w5xQE9wOPjsTYPFAnnk5FwIBkJXoBj5inUNVg5yOuGPy6YuPGmCdFsqLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ektjiBbB;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFE8606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 17:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFE8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ektjiBbB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058834; x=1827594834;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ByWK1YCGVSNc/h5YBvelTmidZVWgMT9x4ETZP67cNCU=;
  b=ektjiBbBClLUVpxXjwQxvUfZcDVzuHA9HAk5+dsWygoo+TAcmMbt5fTf
   rq2vUVHoPesYNThK6IFwhFj2ooqflGWWiH5HjQTAAchkK9jATDdLBR7q1
   9YYb/BlU+IdcJitKR+JcBJ50ZP1jOiwAVnLmaQ9jnaKfWZeSEQlbQa9lS
   LI/ZeCp9z61XdhFVYvq3UF7F/eXc2dghXLiyS+pY3HzsuNjSPGSqjASMX
   CwdO6eajgsdskW4j/Ykyr20C57Ufm7mgvnq/c/YSufTu8vSAzdhZa0XMX
   PwjKdUrnTtXEQWO4fqXzjokEoeEJC8gkBDNnRxdZAPwufX9/Omu9/s1pQ
   Q==;
X-CSE-ConnectionGUID: GOR8XggDTmybVektVTMBIw==
X-CSE-MsgGUID: antudW7oQWyE7v12dxROXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4901033"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4901033"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:13:54 -0800
X-CSE-ConnectionGUID: 0WvpRXg9Rs2hrEKtMYnD8w==
X-CSE-MsgGUID: Aefr6sKoRHWLql5zB0HyKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13315506"
Received: from newjersey.igk.intel.com ([10.102.20.203])
  by fmviesa006.fm.intel.com with ESMTP; 30 Nov 2026 09:13:52 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH iwl-next v4 2/4] idpf: enforce strict ordering on BE when reading XDPCQEs
Date: Mon, 30 Nov 2026 18:11:18 +0100
Message-ID: <20261130171120.2847833-3-aleksander.lobakin@intel.com>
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

On Little Endian platforms, everything we need from the completion
descriptor is read at once, while on Big Endian we read it
field-by-field. Depending on the compiler and optimization settings,
reads can be combined or stay distinct. The latter leaves us with no
barrier and with possible stale completion index or tag.

Change the logic a bit and read only the "readiness" field first on
Big Endian, then perform strictly-ordered read of the cookie after
making sure it is valid.

The Little Endian code remains intact. Found by Sashiko.

Fixes: cba102cd7190 ("idpf: add support for XDP on Rx")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Alexander Lobakin <aleksander.lobakin@intel.com>
---
 drivers/net/ethernet/intel/idpf/xdp.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
index 1d8ed7ac3e17..48320ea004df 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -236,8 +236,7 @@ static int idpf_xdp_parse_cqe(const struct idpf_splitq_4b_tx_compl_desc *desc,
 #ifdef __LIBETH_WORD_ACCESS
 	val = *(const u32 *)desc;
 #else
-	val = ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
-	      le16_to_cpu(desc->qid_comptype_gen);
+	val = le16_to_cpu(desc->qid_comptype_gen);
 #endif
 	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) != gen)
 		return -ENODATA;
@@ -247,7 +246,13 @@ static int idpf_xdp_parse_cqe(const struct idpf_splitq_4b_tx_compl_desc *desc,
 				IDPF_TXD_COMPLT_RS)))
 		return -EINVAL;
 
+#ifdef __LIBETH_WORD_ACCESS
 	return upper_16_bits(val);
+#else
+	dma_rmb();
+
+	return le16_to_cpu(desc->q_head_compl_tag.q_head);
+#endif
 }
 
 u32 idpf_xdpsq_poll(struct idpf_tx_queue *xdpsq, u32 budget)
-- 
2.56.1

