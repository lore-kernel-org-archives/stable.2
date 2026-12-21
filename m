Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868322;
	b=TO+V3OUoRrJBKMNg6r7z3E9xbSwElF8d9h9yiZadH34iz7DhSRsNDbZAOVOsdV6zFiln
	 /JpCegbqKdtCYl+5u9VGIvZBhyGvcfC4xMhSm/3h7t2VuqJFtTPU37Ny2Nmb99pZCU/pa
	 wCYmxfgjdBpfmLA6EW6pN7LD9jOaACyHoFtZRdY2Izd/Q8TVZN3rQLGTp+GLAunBT1RlJ
	 tckZLj9AshP0kYHdl1hEYi44hZ+3D3CFGa8nMl4/gJY/WS4jLUDpvJr2aFH7i4Uj4m1au
	 TW1n7p6+Lpbxo7Gg3HZTQYmDcH1XgY7vmlQvAvecarChEmVnPr4g0MwQhG+CStSmtDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868322;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=tG1kWwfBAKwKarBYUNA3HsM9fhrfMsBUHzd6oOMLzrw=;
	b=UAO2wurkXdOIO0RnZv8kq3U4WvejRHfdyliFEhEWaGv6TSCsn6iY090rtzYAw5GRg9Db
	 +UE+wJq0/c4cFa283OFRDe4VP5cfL6qEK3QkzD5g8X+gw1cA6Sn45kPzyF3FvaKFk36h8
	 OWZUou7xo2G29dmTkCu/iZS7ZUniqHpvrjm+ZKfp8MHVXNcgrPCvnudX5l+lqj/EN7GMb
	 zHMYbvAby+M3ZcshVCdprbD6Cql/xw3gfjFxAA6/lnzmBLmcvJyYu9wYRPpOx0pXH0WPE
	 /gt6HT0Zqo9C12dwI+wXoXchazz9nqHwIYeluZEjoDOxbrlhJma8pgIKf5DJ1kx62AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Kbzz0QHI;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DA1606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Kbzz0QHI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868321; x=1829404321;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=tG1kWwfBAKwKarBYUNA3HsM9fhrfMsBUHzd6oOMLzrw=;
  b=Kbzz0QHIOahyxF8cPjMco+0KktSZxhw7QfbIinEFUpCng7D+qiQXgLNL
   Ze63lgM1jH+X0CNuIqFecADRfVBMehIqPXemEyA0rgqWHkOnBsWS6f9jI
   lg/TPoXA+BVFzCZAtwuCUJL3wo93TREl/hxSfUKt868j6OtFCYQFP+xnt
   XrvlUtbaPthG898f8GZp0eBJPB8A1ZxTCKAvPasmjSCYUlETQP6ESokvX
   +smCqlwJDMlFBwIZwlw2bjn8ckiH7gCwUCYNDG4Zyvq2qXdWKg1AYByan
   jt5WyFEj5p2LZ2LLqq+UrqwEyecq9jjwHM+9QzvXP7bS8aD1PagfZNzt3
   w==;
X-CSE-ConnectionGUID: xCyDMWQjRnGIdlXre1D9LA==
X-CSE-MsgGUID: jVJFkmR7TVes1yvyJ//hdA==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37662849"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:52:01 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:3390]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id 9c68fe0b-fd9b-49c3-bcc7-428d49632e59; Mon, 21 Dec 2026 15:52:01 +0000 (UTC)
X-Farcaster-Flow-ID: 9c68fe0b-fd9b-49c3-bcc7-428d49632e59
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:52:00 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:52:00 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.12.y 0/3] smb: client: fix out-of-bounds reads in CIFSSMBRead()
Date: Mon, 21 Dec 2026 15:51:55 +0000
Message-ID: <20261221154943.773279-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The fixes of the upstream series https://lore.kernel.org/all/20260902104207.1820332-1-diego@bynar.io/,
in its order.

Also in this series:
  - 5449fa133d3a ("smb: client: handle zero DataOffset in
    CIFSSMBRead()") from v7.4-rc6 is included because it fixes a
    regression of this commit, which rejects the DataOffset of 0 Windows
    sends for reads at or beyond EOF.
