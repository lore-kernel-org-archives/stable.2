Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541904;
	b=V8kw0KKokXsYp2sRuV8cKZGZGDAJBZW+eLiOkMhXSnP1f9hBHbfx1GBhjm/WuxJo10kH
	 yW76UZK2mQ3CHngjIwGIbeb7t5VneQ2WCJCZ2VwI1eMvL0lwMy/mT2yCIwDnT6nmW3ewe
	 MqezjGydO6NgVFeXVG2Y6E7KOvUC14pCF0NNk5cuUr5bbRwOQH0300slkZqdR5SW0gveG
	 Ug2uWheTYpTTm52vltPiLvfT4h0HxDLFe57byR/KqirarMRlAWJA9aS2fVGiL9KfkLetz
	 xe12lq+HwFclrvUKT/Ju46s3sBbK2FW1SJYvLOsY0yv4x6PwSoRXCmwPRzT5Sf7HLKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541904;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=O7YD7+X0ZjX2xK/VbpkwBdn99OM791Vfh1jOZTe0HTY=;
	b=utV4FhajuY5BswgimM40qL/kDAhFxQ1EaC/dyuiCycnLXNdX/nSFHXIcP0tUwlbItF5A
	 v11NyvH3Dg3kDFO0QtW2ZV7Q2PKLJ/4t8ktcMSF1w2QyniAldAqSiB0OfMjmzJNLXaNJq
	 gx6Aaj589fvqaETnP+VATU+VHxpxT1nbTjTYxEe290lo9Ng9kfRzhPs9Xwp0tIbfxOy+Y
	 LLPuFVT22j6Ob1cFQ1EyiQ+PwJrVNpBm7mExuipJDPI+F9bZuf5HKhWVIyCYM7RjnTnrA
	 uQ1EOvmKif8jhyaAfgWyEl33lceHZoAwdlfMpLNUd3v0vGE3z33BLIMuFV4FOunjY+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=L2JSfLjQ;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C531606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C531606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=L2JSfLjQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797541904; x=1829077904;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=O7YD7+X0ZjX2xK/VbpkwBdn99OM791Vfh1jOZTe0HTY=;
  b=L2JSfLjQzqqcnGGeE/TD/sGk1ACBhWI/oeaeo9JNNsreKi3Tb+Kcem2k
   HoulD/JyAWeEU0r59q3nIzJWFhAE/LUWbhbzveRebBUwwPLMI49hQ24or
   WK5tgqfLXoRkrM1tdr0WV4AcZZDZWLGZ/yjR+UmnrMg+Q/AsNHyvNXzWQ
   WNpBQzVtyyj24Bun6PzvY+gweesFFX5VoIuU4lwYtMIlOn6lcjHox4/nw
   VpbOoCvfyxmTl2aAetb9eHlWojVIwJTAICCg+cYSfGvNpOD4MO+B/W9XX
   JYtwIl4/PizA51vyoR/hZIt6n7dqCg7hc2iyut88x5KMndDXY/zGXdKmA
   w==;
X-CSE-ConnectionGUID: dPRsfmheRPuQJvZv5PtQFA==
X-CSE-MsgGUID: EWfPrjl0Tlayza7xh0P1Ew==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37131385"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:11:44 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:6623]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id 2b578d21-994a-45ad-9d1b-620fbef1203a; Thu, 17 Dec 2026 21:11:43 +0000 (UTC)
X-Farcaster-Flow-ID: 2b578d21-994a-45ad-9d1b-620fbef1203a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:11:43 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:11:42 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.12.y 0/5] Bluetooth: L2CAP: fix and annotate l2cap_conn::chan_l locking
Date: Thu, 17 Dec 2026 21:11:32 +0000
Message-ID: <20261217210721.595193-1-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The fixes of the upstream series https://lore.kernel.org/all/cover.1788013041.git.pav@iki.fi/,
in its order.

Also in this series:
  - 608e0b7a675b ("Bluetooth: L2CAP: add l2cap_chan_close_unlocked() and
    locking helpers") from v7.4-rc1 is included because it adds
    l2cap_chan_close_unlocked(), which the fix calls in
    l2cap_sock_shutdown().
