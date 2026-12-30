Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648580;
	b=CVK1SMUtQ7bphMjB+mcIQpLSeQHYqThRUgpItS8WgnTWYiNUTW8ctL0KBghluuWKC4Z5
	 637P40HixbhPDM4hKwVBsSCGdZYY+bLbLLC7k1+8t1tcr1FMT1KKxD88LKcSW/kIjCapI
	 exS3rB9IafVf/hKHimCEaOxPWBmENhML0T4j1Shd3bvfUKD/toUpTpt9DkYJTvlPkL1jT
	 PTYnBtJAZJ+f57Qkjd0ZPb9psy2Zzm1+50bHoTL4vuDo93Dek9DXZKw7TWN2hWDYP5TLg
	 mGA1qcH0nifHxXvd0wv8DtH6k1WnLQZljMoKxmARHrjznOpMxiHpJvAcaItlAeYGBVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648580;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=I5ohfMDh1DnW9A7w/pazoFisCLtkmBVsBfI3sL4jXME=;
	b=3+UJPCPYMi+QQvivjT/DbFeBmZnYwKuasUWClyN0sA2+FMCBbuvF5VdlC/CFQ6YYxWzg
	 O8J8114mdAdSrfmb3O7i4b4TvhHE5XYerDqKUSt4qkwfhcKELuGCxhWIoEGf1aozFOKA0
	 7bubMnGYLOLh1t7Cq76l8FVnRJ/EG87xIV0ouiw4Zu02FNzu7XI8GneisRnpFWkxx9rYK
	 AU+rM3JzrPVc8VXrPwQTbIw85+xdtodltnKLYyw/DPLlVfK895fYxAj0m5XJX5E8olssN
	 tZULJVSl6zKNP5hP4U13dscVw5HkWfViaXpIhHe8h4lO7k2kphE6zC3+8kY1W+hqtMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=WbRXu7Aj;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B045606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B045606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=WbRXu7Aj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798648580; x=1830184580;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=I5ohfMDh1DnW9A7w/pazoFisCLtkmBVsBfI3sL4jXME=;
  b=WbRXu7AjCwnzEcn01Dl0P0FBdZFjQab76RrE1cdA9TXVyBCMU3Y3xgAg
   Ds9woITapOh5LHWy1TmePKpqWvoq08bfj4if5HZg7yah9/m5+2HeMIfxD
   wlrFP7bKCce8BNvnGoWlYHgUADaTqU7evUD9M1EcvQmRHp7bVufTyJjmd
   W1Z4P5jYlL0buGAETGQk73jfwjq/Y8/7km14Bvlu+va6w553IIxG/FaSp
   FTurFVkA+eypDD7E+fmIclxEJlBHvS2R8UVtbxEuAwSY5tgZ7ac1NgiGU
   GTy0dvrHYsSMqUb4yWst8EyO1eAdkxGVw3IlqVenBqlKM50vunQvUXZAg
   Q==;
X-CSE-ConnectionGUID: I+b2nVJ6RlSYCkOB/M2tUQ==
X-CSE-MsgGUID: Wy3yQKFWRJuTh0bBygybcQ==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38297083"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 16:36:19 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:7295]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.1.42:2525] with esmtp (Farcaster)
 id b6e06b4a-96cf-439a-9bfb-36c73e9f7dbe; Wed, 30 Dec 2026 16:36:19 +0000 (UTC)
X-Farcaster-Flow-ID: b6e06b4a-96cf-439a-9bfb-36c73e9f7dbe
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:36:19 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:36:19 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y 0/2] tcp: fix request_sock use-after-free during Fast Open accept()
Date: Wed, 30 Dec 2026 16:36:13 +0000
Message-ID: <20261230163612.218173-1-mkbund@amazon.com>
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

Also in this series:
  - bc2550b4e195 ("tcp: fastopen: note that a child socket was created")
    from v6.16-rc1 is included because it adds and sets
    tcp_sock->syn_fastopen_child, which the fix's lockless check in
    inet_csk_accept() reads.
