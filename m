Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347200;
	b=qEzxXrI4s38ghOaeXvnWv3Tfa1ks1L//cP/f5pDsFdKYDt7hN2IHcoDElNOyHcaPBTqi
	 nWfm6ilgaE1EGx2reFlwvgxdiXaMZm+WpGxEImxYgwKsaAfGZ0KfPITKy6bMPyEf0uIkO
	 Jec9wkVFRvBfHnjYs3qBuJAeQ/e28sf6urixkAvHgQX+JHYkMEQAI7tzVoHw2Mj8iVa/i
	 BtroirbNJGsXx1EIpNiv8/Jbs5G9H2LM/w5Uuar01g9UlAYXX6gUqAK9ChjF3u1DibibS
	 /aLGYHusbOi8IG98lp61EFvBRu50K0ng9fSQhLk0VrvsEGRQsKXdbrz1SO5D/TDtFLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347200;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ByWK1YCGVSNc/h5YBvelTmidZVWgMT9x4ETZP67cNCU=;
	b=KOGJiCi/ZhTEZ9u6xzz4E7FVl8XluIttR7KUFvKbkkKf6ObCxGvr0ZZJlZwyhnbxsrdS
	 3nR7lkvydo7KqSGRO2CwKKzIBvdpw552LofmV96b9wo4srZXBLN4Jv78sfDmmTaLgzObK
	 sl/gaX9/0RCitnsH/z9kfRY9saB3sumFzqLBW6lXd6kUp6ptg3UXwS6nu6J44pu37Msf0
	 IE0VLahv6sLtiHmNeb4RdM/dg+37g/ihgyRnQvZOi9ndkAz3/x1vFeM4TdF1NdpSeLMfF
	 2NPgSd8k/c/XPc1rhc5sA4cZYcGKEwZRti1yz2rSEA9vW4A41yh+kLrhbBhea3Z514g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f5csUE5P;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43E7606A331
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D43E7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f5csUE5P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797347199; x=1828883199;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ByWK1YCGVSNc/h5YBvelTmidZVWgMT9x4ETZP67cNCU=;
  b=f5csUE5PDSlEnkqZAtrTx8rDEQ7sq2ay8HQuUaDxxuFMWLaUpJbGw3jM
   HL6tl6kajdGkBksJ/2Q5OZ7XFd1YO8vkJy7gC/NuVVNchKp7GESzFA6ti
   rGujFJ0XdhhMyKirzdzHq+e9uGmYTceTkDITx84alSp0U5ll7SrBs4dbn
   YEuaVBPXtqbVl/kXG9KS3J2ffNGHkOuQIxaecyF0z8n1Xz9SLJEhoUOGr
   mfrSPG5GBZrO6q5h+Fsb/CPbdX6ThgXfCpxc01j0lphYJrMgIMq4Il8GO
   1Txnc2ApTyKhBvEPEXLysw039gB0DaSd1V7/CFrslmdH1C6B/PV7FyD3J
   w==;
X-CSE-ConnectionGUID: r11Jq/cgQT+Ig9FYtFNkhg==
X-CSE-MsgGUID: wVi2f4QXRfaoDaJnU77reQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6395902"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6395902"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 07:06:24 -0800
X-CSE-ConnectionGUID: Q0Ov4800RmuMNxMOjISKfw==
X-CSE-MsgGUID: 2HWwlOCKTcOLwmkrcjiK9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17698871"
Received: from newjersey.igk.intel.com ([10.102.20.203])
  by fmviesa010.fm.intel.com with ESMTP; 15 Dec 2026 07:06:24 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH iwl-next v5 2/4] idpf: enforce strict ordering on BE when reading XDPCQEs
Date: Tue, 15 Dec 2026 16:05:21 +0100
Message-ID: <20261215150523.1754126-3-aleksander.lobakin@intel.com>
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

