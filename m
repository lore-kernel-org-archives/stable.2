Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413617;
	b=NXWTDKjqUlavX//i+nJIF0XZEH+tqOuPXomm8DMhEahwP6+Rc7Xtem5yrbucsc8NuQwo
	 upbskFZwZEqs3tp7DHjxcKUuisUglYpafVvSFcnfI5eGIZ0kqiTXrQB10jGPmtsYDpqIJ
	 HvkJi4OgkeRtYNNoHtAJqlXC1PzY/CT17VMmUW/tZz/Y8qqxh88nHdHpI3DhLSKwKiJx+
	 rQ/DokWGssM9HXRt5n0wA6bdXBObGksGOveUHpzI4mTKyQrrwhOY7716kgShYUe4zrEZI
	 L4MLPLFbxuvrtVEdvzPYZKXZ6dWeBiwvXF5/kta2VACNYdR5zfWOBGawp8uAW2TwfWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413617;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zY2DQ7jj0w5ASDwv4S0fgG2/n5QhZ/n3GYMGmtP9EG4=;
	b=QWB2rL9GuuLD4FICW3JORPJ7zQe7GwFjriraNrqbvFS4A3QTNRg4ZdmGo8WHjv6VruE+
	 qvfiqfAND3tNdoGiYgVeA0z8BKui4pX8En8Auu6G6OeK0G3MWrTGoOB1gnThh1Eui0nbM
	 Aa7nBYnO+AWUbwylKQQ9nAS9LSb1/l2SVnjc6SyCdbp75l46sRySXixW2KExt4DF2xV/i
	 JW/D2EHgLHbuG9mTHdJ+3GkymhI6PaUZeyAmbQwSaXmcEANdWWsNdMptEQ48NwcxnIHxh
	 MHfoRig4CSAWjrzPKZoayzBmkrfvamKE8rUN1qTNZKhZNFvuX82MtsV8dAO8HdX+IMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M9bETuvl;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E2A606A333;
	Fri,  4 Dec 2026 19:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E2A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M9bETuvl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796413617; x=1827949617;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zY2DQ7jj0w5ASDwv4S0fgG2/n5QhZ/n3GYMGmtP9EG4=;
  b=M9bETuvlkFYCHQChfyfsKvAJcXnVb4uIrAWrVQYfwJs+Iik1/5C+vQxz
   BBoav9qSqoZ2Lma196Ab8K7mzMfRpCcDTaJfTzqXbclsqD586JcVfbJpQ
   MGZ3j+QDZPrrgetRMw42bDMF02hsjoEXscYd41GnbOx0shlI9SICVvApp
   L0ztkHziVD9kKr3gCM5jSQ0++yKhAgdHsOTpNpA59M93vicUFmaJl1BSy
   6Ap+3rmyiWqqosg63Xewrv+D8j9KgsaLAI4m7CTn0RzJBf1zxDUtuK6Ly
   kogDs9SIivPsgXl2fV8FKZ2RwtN9uIibFW4/xWiZeYcTtwDzg7cpXYfxk
   Q==;
X-CSE-ConnectionGUID: gFLemJPSRq+DHnQx8t0Z8A==
X-CSE-MsgGUID: zBk5ZB0HRFGe9hR+kfvzYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5267135"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5267135"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:46:54 -0800
X-CSE-ConnectionGUID: hewbr9fYTgq28cjIuRgfEg==
X-CSE-MsgGUID: DQmb+NvgQ6icdC4boeGkDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5635518"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa010.jf.intel.com with ESMTP; 04 Dec 2026 11:46:53 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tian Xun Ng <tianxun.ng@bytedance.com>,
	anthony.l.nguyen@intel.com,
	oss.patchbox@gmail.com,
	luckilystar08@gmail.com,
	emil.s.tantilov@intel.com,
	richardcochran@gmail.com,
	milena.olech@intel.com,
	konstantin.ilichev@intel.com,
	stable@vger.kernel.org,
	Samuel Salin <Samuel.salin@intel.com>
Subject: [PATCH net v2 3/6] idpf: ignore link events once removal has started
Date: Fri,  4 Dec 2026 11:46:38 -0800
Message-ID: <20261204194642.3048406-4-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261204194642.3048406-1-anthony.l.nguyen@intel.com>
References: <20261204194642.3048406-1-anthony.l.nguyen@intel.com>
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

From: Tian Xun Ng <tianxun.ng@bytedance.com>

mbx_task keeps handling mailbox events while idpf_deinit_task() releases
the vports: it requeues itself, or is queued from the mailbox interrupt,
until idpf_vc_core_deinit() cancels it once the vports are gone. A
VIRTCHNL2_EVENT_LINK_CHANGE event handled in that window looks its vport
up in adapter->vports[] without a lock, and idpf_vport_dealloc()
releases the netdev and frees the vport before it clears that slot, so
idpf_handle_event_link() can follow a NULL netdev pointer or use the
freed vport.

Make idpf_handle_event_link() return once IDPF_REMOVE_IN_PROG is set.
The previous patch waits for a running mbx_task after the bit is set and
before anything is released, so on remove a link event is either handled
before the vports are torn down or ignored. Shutdown has the same window
today; the last patch of this series sets the bit there as well. The
window also remains on a hard reset, which tears the vports down without
setting the bit; that path is not changed here.

Fixes: 02cbfba1add5 ("idpf: add ethtool callbacks")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xun Ng <tianxun.ng@bytedance.com>
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Tested-by: Samuel Salin <Samuel.salin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index 348c7875134a..854eb1f1ada4 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -41,6 +41,10 @@ static void idpf_handle_event_link(struct idpf_adapter *adapter,
 	struct idpf_netdev_priv *np;
 	struct idpf_vport *vport;
 
+	/* The vports are released on remove and shutdown */
+	if (test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
+		return;
+
 	vport = idpf_vid_to_vport(adapter, le32_to_cpu(v2e->vport_id));
 	if (!vport) {
 		dev_err_ratelimited(&adapter->pdev->dev, "Failed to find vport_id %d for link event\n",
-- 
2.47.1

