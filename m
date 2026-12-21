Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868601;
	b=2TKtiZw5RBGKkI508CvpIt5LaIRj9yFh6Ly6Q34Gqz4+cT1vkqBLTohDnQEPI90GRZFS
	 9P8lMfO01Zu/O6N9jcaY986sKVe6WrZciJ2OU/ByNcxR68VmkfSlsftbsxxkft+r/dIv7
	 2vQpHPe+VY7rjcAvlyivAuvs8kVmlJYT6wuZJR73+lLTQ06F7HvogHlfZeww0UPyNnwyA
	 k0PVjTYB5ziz1AAYz7/2WdR8AojDjFLntP7obkkk8Gl4vAdf+4CB9odgWkw5v7Ap4fUZ0
	 +7BVTQL6ILd9WZUtL4uKSeQc8Rns3CsaKfKNSszvn9gyU8jc9rEKgRH0+fz4hHzs2cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868601;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=tG1kWwfBAKwKarBYUNA3HsM9fhrfMsBUHzd6oOMLzrw=;
	b=rL05OhGM8YGW/GI7aXYYmunrudpufivZitmU6fBcdgIpAem2V0RQMbqk2rKUFfIPvpf/
	 yEcLaG8v5hHdKgR1XayO7SB75pWkIDkwBvJIep30RFxzAaOPka4Sl2f9c9evzRSRwru2F
	 ORPPjIEBigir5B98ftPK1FFeoxHmxNsFtEpHsGaFyKt00/0tXaB14svleJoQ+neSDekr9
	 X3j77gLDKHoNVu3kvJNfvRciQxCZO7vL79DSTcToPT8FpiGXvARKaBZ7MVWNYJsvzPSUi
	 ciV+VhvQrLAtJiIMuwZ/jzSGMctZBsu2U1Oa+W6Qi1A6EDoJPQ+houpkbHLyXi8KN0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ciKBC0tk;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72846606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72846606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ciKBC0tk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868601; x=1829404601;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=tG1kWwfBAKwKarBYUNA3HsM9fhrfMsBUHzd6oOMLzrw=;
  b=ciKBC0tkM2xm/DL6/P/Mo48Smy3lA5E/4P71SieRHDPUtUyM5lZc/uo8
   1PieyUgSuYLVyBF8L0BLGLHEeTY5rj0M+K1LBlqVduEOSG4lR+dSUwy2g
   qSm8hrViUXN6pKIPnuVtiY4lpfZhM8wu3IY1nt0/9DrrzIZmq6LIIc2NV
   4WOiJWQEYosxo/i3lG88YMwnyx+DnKkebRYG3hgkwGuQ2z4VyGFFi5n+0
   zRxMJhggCb3aFvIdsglNZBY1KwhVdOukjqGsdbicceTD18ivDTI7vY4jn
   EbcnGyYNUg7wNWQOJ2IeyT6hDbLGgLIaJEHGrgGIlTCyR5iPKEV3uhKt3
   Q==;
X-CSE-ConnectionGUID: FwrUDZILQgW3R94yfmx9YQ==
X-CSE-MsgGUID: 6E1mlUbVSTWk26C9v0AItQ==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37524466"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:56:41 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:20811]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id 70048361-1d7c-4d44-9fc2-6253b03d9473; Mon, 21 Dec 2026 15:56:40 +0000 (UTC)
X-Farcaster-Flow-ID: 70048361-1d7c-4d44-9fc2-6253b03d9473
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:56:40 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:56:40 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y 0/3] smb: client: fix out-of-bounds reads in CIFSSMBRead()
Date: Mon, 21 Dec 2026 15:56:34 +0000
Message-ID: <20261221155630.185939-1-mkbund@amazon.com>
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

The fixes of the upstream series https://lore.kernel.org/all/20260902104207.1820332-1-diego@bynar.io/,
in its order.

Also in this series:
  - 5449fa133d3a ("smb: client: handle zero DataOffset in
    CIFSSMBRead()") from v7.4-rc6 is included because it fixes a
    regression of this commit, which rejects the DataOffset of 0 Windows
    sends for reads at or beyond EOF.
