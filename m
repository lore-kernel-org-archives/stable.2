Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868923;
	b=M4hBu2AiFOuYaUox9gd+DGE+U0sZmcjNaG0qiGqv5QmxJheEH1Qw7KdtJVFyWi+I7WM7
	 wGPEMik8btLmY18FGXfZVmYz9TVq8MmBgxGK8SSXjnGci5Mh88i6mGmfmSMF2KO0h1xAQ
	 hJQiXQwMtAO/Da2LFW/6QL7BxQrGlejJKJpUOrI0H33W+Ezb7qEbnxP72VWidDJerjN3i
	 U2VfwHDQkxdBjgSuxcgFZYc/tCLTMnn9rKD/1vnZchdXztipZcYBaZPeL1tuorBttDddW
	 zU1QvcYRgL2RyrCfcmyDWW0Cv6dKurO+9/t3UCuElKOUqGDjTfV+6rGPRoGrTrZMnlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868923;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=tG1kWwfBAKwKarBYUNA3HsM9fhrfMsBUHzd6oOMLzrw=;
	b=lMWvJEO99RbPVDl79Nk6+mfjSI9M1aD9PnEHdXU0VD/IIf5tuNfqn5VPIx587exn7kvP
	 e18KUXDjJHzk3G/3/Z/kfO6Jf3BIhO9r5kOhK4rnt7sX9XHKkdrugoRvhKxdgXwNG6al0
	 5Nw1e/R89+mUuF6sbvp5QCnGaknCdLowmpFZDdeDIoctIQjv1Odh6B47+I0bl4ykJRTyl
	 yl2mufbKEsFYOk+EKyjxocxxF3Uu++/u/BQMHFukA1lyBQBUzI4W9CIp5VzGoZpF8nQzL
	 c2BXmLhGWoV6/ezULBUQgQJSnnlCwce5EX9cRgtG9yMor4sPjb1SRqYl2SivoQlEtpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Oc2OOuIP;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9D7606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE9D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Oc2OOuIP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868922; x=1829404922;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=tG1kWwfBAKwKarBYUNA3HsM9fhrfMsBUHzd6oOMLzrw=;
  b=Oc2OOuIP8Oz2o0NZC5NIH23U5Q1hnHkWiZJ20AvWrg+3Ui6TB5Ojt/nh
   fKbZ0N24+mOMC7roTHo05gBKpCrZ9D2vl20/8I3DK5JnfantyhY6yZddx
   nLfbL7jo0ELA/frQo7sCLJIcjNJWA5fmWeVA8kRPRvfj085Xu0fnEHldp
   g4adPpUynMND/uSFI4pnMJi+2PVzn1kf3BYtPgJsyNwt3VhALtgLNVRDr
   lsIDiUVNmLg+gbuYjQSNGPJsuOpar06iVq1S3ZHLOfwd3oFWftbIDSYUU
   /TncTDDOz9CfpKjAIW8eMNC1NhZUhDYmsd+iLUIiDQ80QESgXojbMC2Qa
   w==;
X-CSE-ConnectionGUID: gwBLA+eKT4CtjOYXx1vY4w==
X-CSE-MsgGUID: LjSDJybeTDW645VK26PPpQ==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37663893"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 16:02:02 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:26610]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id 6c23ca2b-6b66-4ed5-b284-d4f404608497; Mon, 21 Dec 2026 16:02:02 +0000 (UTC)
X-Farcaster-Flow-ID: 6c23ca2b-6b66-4ed5-b284-d4f404608497
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 16:02:01 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 16:02:01 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y 0/3] smb: client: fix out-of-bounds reads in CIFSSMBRead()
Date: Mon, 21 Dec 2026 16:01:56 +0000
Message-ID: <20261221160045.412190-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The fixes of the upstream series https://lore.kernel.org/all/20260902104207.1820332-1-diego@bynar.io/,
in its order.

Also in this series:
  - 5449fa133d3a ("smb: client: handle zero DataOffset in
    CIFSSMBRead()") from v7.4-rc6 is included because it fixes a
    regression of this commit, which rejects the DataOffset of 0 Windows
    sends for reads at or beyond EOF.
