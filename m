Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543742;
	b=uLnpzV40ZgmRO1Iv5ga1kNNBR88niuMCT7U/WD66/SgYa0mc9ZbVGD0UYx5fqVkFmzEf
	 6lm9Li6jPOijmiEeBdL4d7/dKi5A/uxuFW88cPS/Jt/o/NFeyWSIYDaB9HHdk51Wx1AlZ
	 pXxrwkvU08TGJO/UsJdvLlYUhoLqYDjaZqf175tNiuyctExZasJ1UWdSVqtd9n4zRyylr
	 6jZ0t7pdiLq+nLWVVS/uznw0+aG5fkGYFysMN9SgcdS6sbJveb1n5kF5lDqmHaUia88xk
	 b6OH0fhpafebg5Z4W3kQLh4CF2NiNjvjiLVQJtA2S5Oty/x8u0iXm9D37a8usD2yX/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543742;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=O7YD7+X0ZjX2xK/VbpkwBdn99OM791Vfh1jOZTe0HTY=;
	b=jiqOKTXNyacPA2eQ+2yaRIdFVBCUXK+Ow3MRIv/Y/gp4aWMM1NNWiSHLS1WpPIFZWhgA
	 5vODGIVeJQQRXFKGbuCoQ5YmcDYdq9JRK3W3Sk/RaajtSUJbn7QFWUEpiwOPo1Kcta3Dq
	 dxBfsvjDxgIzXlqaQMiDiXZFvZOXtopMxurfuBGseP9jgcPVmxAOMuetSnK/lCiry/qQj
	 OphGibXbOTbEZZB32Be5sDoXJJ7Vduq2VMPxRzjr85/XxwD/9Fru5U7ykaAtG1kDkMqaQ
	 PYjv/px7MnBhs5fk1Y+ezZOFTFPBF+TrnAKloVYS2vsllPUIDLbhaTkoCdeybkP3OpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ZAGhoYTI;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5BE606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ZAGhoYTI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797543741; x=1829079741;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=O7YD7+X0ZjX2xK/VbpkwBdn99OM791Vfh1jOZTe0HTY=;
  b=ZAGhoYTIPeigIlInBHBbj/nPiu0mjbiNoOe3s8X3tuHTVznmkICwl5zj
   Yd8gH3XA06L2fql4IE5BlUnFv8Ugdo63OCnCJ0KwSagz9e8jL22wAw/kV
   UgS48EZyZjMCPSQoLBri/o4rk4+LiGZ7R1penw3AqTMdfDLSnVw+qJmdD
   3+Sq/IXgSfdJmq3oaNaigf10P8uslqreMsDj5wYnMvNSDjUaOv76TJOFL
   gjMvlHkmVdf7smhhu/XFvsHhs1y8cmIRYTiutO0yZBFyK7slnkZU43ocA
   QPhnLVMVlZSnYIajr4aQmJiLhSEJ7h6OuGI1RkBx6Ru7NTurOrw/YfthC
   g==;
X-CSE-ConnectionGUID: gf27LOqJT3a73OiIjuw4sQ==
X-CSE-MsgGUID: g4Ahu+5BSQ+WSxSvU6xe7Q==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37037288"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:42:21 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:18607]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id 1c6eabbf-3896-42f8-b6df-0e1f29ff61d5; Thu, 17 Dec 2026 21:42:21 +0000 (UTC)
X-Farcaster-Flow-ID: 1c6eabbf-3896-42f8-b6df-0e1f29ff61d5
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:42:21 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:42:20 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y 0/5] Bluetooth: L2CAP: fix and annotate l2cap_conn::chan_l locking
Date: Thu, 17 Dec 2026 21:42:15 +0000
Message-ID: <20261217214155.754337-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The fixes of the upstream series https://lore.kernel.org/all/cover.1788013041.git.pav@iki.fi/,
in its order.

Also in this series:
  - 608e0b7a675b ("Bluetooth: L2CAP: add l2cap_chan_close_unlocked() and
    locking helpers") from v7.4-rc1 is included because it adds
    l2cap_chan_close_unlocked(), which the fix calls in
    l2cap_sock_shutdown().
