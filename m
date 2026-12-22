Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966603;
	b=bOtpA8wrJ4ErfF3d90+CKXBcSibW5xIWnO2cvMyjfPsufVRBKOpOMUPDN6gj5DnX+3OU
	 NjoC1ZrC5eP5DMbf4vPx+VbSRzhfJgyWR0xnqI9TJcN2l685P7yKNJTb094Vph7dn/SvS
	 bEp/dyFZ4ec0OWxXGA8Axdem5LJdlY8LjVNLyqIveA0ERk8dVFNtE5jUPyL2YZ5YkmjhE
	 QOEo3rKxtKNlLVaq5S9qJjRb7Ty9BesQ48le+tVjaMuahbrHN3oBAFBu0YOJx9JGlX1J3
	 qp3JELka/FDiRzGN/oUrFWs/PyVGRPOqMF0jqu2/vnOeKcZ8wmalm448AQ9u/UXvp5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966603;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hyHY71hUC+4oeUJtw7L3SBHek/YWcNbCG8Gw9PU7FD0=;
	b=uJqQcbZoSSwBVEZrzYsm4z8j0JSoRz5yA0fnlgPw3Zin57Xd6PUdr2ob5D9UDAXVuBp7
	 tewuRux1ujStOkYkG8zpkLEPQ3fZKadLP3ubf7RBTMITSPoH6gNU7Rmi6hWetFA2td7Zb
	 C9BiVIrePne1NSfsNOlZG6KSh/Fi+kMqtUDaaKEIcftZX8C/UPWuqg1dFLxvMzOS75HUb
	 1Odr7ZEMKPtINMFQaDZ8vOYT2BV1+zK6oYEOeENrN1MKpywxvVfjkAgqRbyCjMqgmjfgy
	 yaTCwxsNTzAqxZ5kRoIaPuJZZYzd36ewENoiJXk6P6AQ03Eg8qrONwf3c4jXcGgN8EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=evQ4ek0n;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38338606A683;
	Tue, 22 Dec 2026 19:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38338606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=evQ4ek0n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797966604; x=1829502604;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hyHY71hUC+4oeUJtw7L3SBHek/YWcNbCG8Gw9PU7FD0=;
  b=evQ4ek0nUgAx+RZcAerMGXlqWZT/ulGVsQpPYAUellYiXWNr0UQCLZ+S
   BWziHUcG2EJ+Utw7Sk03rY091NBcIDAxLJj5sGdogdO9Uk+bJc73154rN
   XO+UB0g7bbBOjzJlzU/nd/KTrkb3Eyj0EvuqNp5xX+wHeogwUadNiJ4Fz
   fMraOhizKN7743+qKf9oaHvjv1UcWqUNrCb+ByK5/HfakCgTGNPUmDE8u
   dburErcHng9m8vSlnaAUNW/x0pgJ1EMCz4kUFNut3IJ/OKHGSxaGMl24V
   zkWWwQdiEBkH6fBk9dk155aK1xF2a8Mcmt2XPyoDIE2GrwhsJtGX6px3u
   g==;
X-CSE-ConnectionGUID: KOWjnyCZREyjNwQnkUWMRQ==
X-CSE-MsgGUID: rbHPU9GfQBqmm4GVBN2Cnw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7098747"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7098747"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:10:02 -0800
X-CSE-ConnectionGUID: 90HLco1WSeybYuIRP0GEfA==
X-CSE-MsgGUID: kH8b+phmSc61AdlYubm3Ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19000276"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa003.jf.intel.com with ESMTP; 22 Dec 2026 11:10:01 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Ivan Fedyunin <ivan.fedyunin@gmail.com>,
	anthony.l.nguyen@intel.com,
	dima.ruinskiy@intel.com,
	tactii@gmail.com,
	andrebrait@gmail.com,
	stable@vger.kernel.org,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net 4/6] e1000e: add Dell Latitude 5450 to disable K1 list
Date: Tue, 22 Dec 2026 11:09:51 -0800
Message-ID: <20261222190954.3459950-5-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
References: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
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

From: Ivan Fedyunin <ivan.fedyunin@gmail.com>

The I219-LM [8086:550a] in the Dell Latitude 5450 silently drops about
half of the received packets once the link has been down for ~25 seconds
and comes back, until the port is reset. Drops of ~2 seconds do not
trigger it.

Packet loss after a 25 second link loss, on 7.2.12:

  K1 enabled:   42-64%
  K1 disabled:  0% (0 of 2500 packets)

Disable K1 by default on this system.

The problem was diagnosed and tested on the affected laptop with an AI
assistant (Claude), which also wrote this patch and changelog.

Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Cc: stable@vger.kernel.org
Signed-off-by: Ivan Fedyunin <ivan.fedyunin@gmail.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
BIOS 1.16.2. When it happens, the link comes back like this:

  NIC Link is Up 1000 Mbps Half Duplex, Flow Control: Rx/Tx
  NIC Link is Down
  NIC Link is Up 1000 Mbps Full Duplex, Flow Control: None

Disabling EEE does not help. Same loss with two link partners
(AX88179, RTL8153).

Built and loaded on 7.2.12: K1 is off by default with the patch and on
without it.

 drivers/net/ethernet/intel/e1000e/netdev.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 5df8d88ce844..4bab059dff24 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -60,6 +60,13 @@ static const struct e1000_info *e1000_info_tbl[] = {
 };
 
 static const struct dmi_system_id disable_k1_list[] = {
+	{
+		.ident = "Dell Latitude 5450",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Latitude 5450"),
+		},
+	},
 	{
 		.ident = "Dell Pro 16 Plus PB16250",
 		.matches = {
-- 
2.47.1

