Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544231;
	b=BRP1gzKEVAiL5MsL7aBdQA6AE5VGWtEfzBfJBW4JygsQCKaOIBQx2Ef/X7BoIOrk9mD2
	 /mLwXCsWHlK+dnVQR8n5zCZg22Q0ATg5sqftVQRLehjGX+ZJHlOSrhYeRMDrqh132Qe8Q
	 Ds7Fgja8hji1M9X0uFXND3jMgJoGknLLRfTL8S+KarpmXL2xlsCaBiIF+IGN/u/W1LI85
	 R+zPO8ZEKtfdU84oPRoChWA+D6t/joJcSpEGmMZqowkK7W6OpfQgYZmviFXdTrF2XnOoE
	 mB28RaUZ9xqlJO5r5uFzZkg9m1BIOCqakwdVC0ANkXemXcOfBvZH7b02zrQUX6hD1Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544231;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=O7YD7+X0ZjX2xK/VbpkwBdn99OM791Vfh1jOZTe0HTY=;
	b=AtrshY2R8TRBtej9hsnOMpijZGMWqjI/XXlSDWmEvQpuAKAM56eVSPu8g5gb+RN4UvmV
	 7p6LXi05LZtOA3+1AzFk/oX0orRfGN4OAT5Xwy1IA8iyt5yFztiaU+I4mugSeeifxzwkO
	 IkQ+HOztDODEth3N181H3TUWRl+edtH6zxk0MNkxvuCXXq9j7w2C0p1bg5j/fesnMOg/J
	 H4zf8oBX4k9wkhkFBbUrQieHZnK73MfKV5A/kqy6QUjYX6p2YKmd3Kk53CDIqqfOhPdaI
	 N3b12A0lWxIESLVF7juHcEsw6YIUy8S1rkU6D7XhXI+SXgxohUyuo8jZHeOIocei2JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=K7LN0GE2;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7AC606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=K7LN0GE2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797544230; x=1829080230;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=O7YD7+X0ZjX2xK/VbpkwBdn99OM791Vfh1jOZTe0HTY=;
  b=K7LN0GE2FE8FhRLIs3owN+eCsYj+3COEUpx8rvpwYBQrdpH3zyGhVy65
   xhpulq0HC4y62XqZFJMjQfE/YDiigweup/SUhiQ0jZ01dw+PlaVkeKI9D
   Ymgj8W4DkyMVsNfawBmcW1L61keeKPD94r7hyGt869i4tQdcx5djHdu2Y
   TBcef9s9gL1EWo5f3SS9Mo28egA0qiJq1fEEclPkHbw6pTq7HdKPmpla0
   9pBQ94rTEY4A/sXpCG73039G9A+Ke/nX9mjamtkucQ1qaFcwX92hrt1eR
   1ORn+dEvrZdkYSnN/5spoQol+cD+92gbaQjnCYxSowxa+F/qYyq1QVZvb
   A==;
X-CSE-ConnectionGUID: Zs7LzkT0Sfu5HQpnYgij8g==
X-CSE-MsgGUID: ejWH7dsXS4qhfGhhleKXzw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37126481"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:50:30 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:22336]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id abc4d9c5-131c-46db-a963-e3aa9c327089; Thu, 17 Dec 2026 21:50:30 +0000 (UTC)
X-Farcaster-Flow-ID: abc4d9c5-131c-46db-a963-e3aa9c327089
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:50:29 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:50:29 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y 0/5] Bluetooth: L2CAP: fix and annotate l2cap_conn::chan_l locking
Date: Thu, 17 Dec 2026 21:50:24 +0000
Message-ID: <20261217214957.907332-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The fixes of the upstream series https://lore.kernel.org/all/cover.1788013041.git.pav@iki.fi/,
in its order.

Also in this series:
  - 608e0b7a675b ("Bluetooth: L2CAP: add l2cap_chan_close_unlocked() and
    locking helpers") from v7.4-rc1 is included because it adds
    l2cap_chan_close_unlocked(), which the fix calls in
    l2cap_sock_shutdown().
