Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966603;
	b=0B7bno/4fKL/7+roL7XopUYmJGZOtWICYsDzr2+L+nP5IcHXW6wDvGTf6sx/q95F8QwE
	 BI9tSO+UJkQktRuH7Cyju8vwUNQThR6b8IENoSRwuXj7iTxa1Ppo9oU4LYpVzUwMvpuvQ
	 NtXqoD5XmsemJ3sd22h6tS8Knl21tocuQAO3Qx8zz7GCAJjXttAlQSg+WIGIXO8+k/mF6
	 zjWcUDCKyCQ96JzDBhmD6umBT3KnIMLcHt7hfjbAfN4sA5yWKXSJJeG5KvatG0n+2vUcu
	 rzwuDuW3WqEnSZ1UfglOS5vZYKA+RNNQM2U80PhN2LvegkB0a/Nl9rz42kVpehqNa3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966603;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ja/Kwgc8tSQW5aFO2o1vrsI0UAUU0yZlj5EX7STzbaQ=;
	b=GnD1q93LRnoyTEiCDGaFEF5Qvnb/gLTNr+vyAb52q6sMhbqE2A5M0QkXsYOFx0RufqNN
	 BwjTykgt/wD5PZ9wEoUx8wfCOWHLdzE014ZT8Uy9KGZAAxkPBmQAzFjmBAP9MUYM7ZcKW
	 mkI7+7kCqHE4e4nLwuNeT0LHeFKALNq/B+Ru/a5UAbM37/4kulFL4ohgd65FrXMozhdnI
	 kGPwCv4R8oVTQpZVDxq4tvqc2mv/PvENQzNI3y7sriW4xl+nNO4KJo9cwSMfKgoSxKcqi
	 OCVhfp4RucSPhdBpzcRBvvJNo3kE97rf0n6HbPvJn93n5IA+q7KA221Cw5SfdooRHOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Eqi6zzm9;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02751606A33D;
	Tue, 22 Dec 2026 19:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02751606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Eqi6zzm9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797966604; x=1829502604;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Ja/Kwgc8tSQW5aFO2o1vrsI0UAUU0yZlj5EX7STzbaQ=;
  b=Eqi6zzm9wbiuklTPCNrSjA2IMmgWPuX5wLA0QdiNyMEvaFQv1UiI7Qtv
   SaSU4QeXqgkQCavWv0vHH7D12cajkx0wnDFoZF1yAqvIsuk85Doyg8ss0
   TPoXt+1HcH6lLrs/nqbYx6Clea/y8Wj6Pfk19fytyPKKOy01i1qs4wAMK
   /vS15SgTWYGTcD4AzqjdT5whVWxLgceDcXnTIJ7bBr3QFHoe/TcX1pIvE
   Vgg1YZf6toxRm8AVcylZasJ/lWfWZcOWjRc35RCx68fvJQOSF79DD0nlf
   sJDKKGYMmH9olv4BvzjwcbouDfSCMKMVBZ/0V/EbyRxnXy3w71B4w3Yyp
   Q==;
X-CSE-ConnectionGUID: 1BaWzRCxTouNqFNXZN0gWQ==
X-CSE-MsgGUID: e/fPp6CyTJWKLpjAUwLYEg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7098737"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7098737"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:10:02 -0800
X-CSE-ConnectionGUID: 9nolxuc8QG+eVoqe4Xol4A==
X-CSE-MsgGUID: N4eg4lP7TzqsgCeeGrQNuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19000272"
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
Cc: Dima Ruinskiy <dima.ruinskiy@intel.com>,
	anthony.l.nguyen@intel.com,
	tactii@gmail.com,
	andrebrait@gmail.com,
	ivan.fedyunin@gmail.com,
	stable@vger.kernel.org,
	Christoph Groth <christoph@grothesque.org>,
	ghrafn <ghrafn@proton.me>,
	Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [PATCH net 3/6] e1000e: Add additional systems to disable K1 list
Date: Tue, 22 Dec 2026 11:09:50 -0800
Message-ID: <20261222190954.3459950-4-anthony.l.nguyen@intel.com>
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

From: Dima Ruinskiy <dima.ruinskiy@intel.com>

On some Lenovo laptops performance issues were reported with K1 enabled.
Add them to the list of systems where K1 is disabled by default.

Cc: stable@vger.kernel.org
Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Reported-by: Christoph Groth <christoph@grothesque.org>
Link: https://lore.kernel.org/intel-wired-lan/87v77ial45.fsf@grothesque.org/
Reported-by: ghrafn <ghrafn@proton.me>
Link: https://lore.kernel.org/intel-wired-lan/_kB6DUeC6oOmJnK0FobVVJHADewewO3wzeFw_GrempgMu6s5CUwHpkT16Bwn8tXRq0k_CN4b2NY6API37M6mVciEpH6DKbTqK7f13KMpmgI=@proton.me/
Signed-off-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 59c813a5bab9..5df8d88ce844 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -74,6 +74,20 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad P14s Gen 5"),
 		},
 	},
+	{
+		.ident = "Lenovo ThinkPad P14s Gen 6",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad P14s Gen 6"),
+		},
+	},
+	{
+		.ident = "Lenovo ThinkPad T14 Gen 6",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad T14 Gen 6"),
+		},
+	},
 	{}
 };
 
-- 
2.47.1

