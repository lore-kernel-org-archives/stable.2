Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939862;
	b=xE0e9qp9mLPzXLtK6hlEq7PoIhl789uXoWsAzs8f6FDUiS3FRh8LQs4iU9PVyG8sMd4F
	 HIPq8SMnp368tZP7IOJycuKsf3fTKZOBIoD+3zmmYelM8TEbNBqLe9cHx7sfiigApXCqD
	 iBAMjNBY/uSrVH27bfo+0mAt3JmPb/Mj2ZJL5u/vhwbARRuz22WPMci+vphu58Dt91UtV
	 B3D+CvPYIjjjIpXTdMJUIYgCRiS0N/gKoCSWPIeErlqebTRz3OR7EYp6zd4WUVG948r9K
	 nCOc6SOtYc9clYiWziKogGpimXbrSX4DGAQkmYFxsedFGosyJBs+g+wJ9m2v4roct4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939862;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3iFicPa2i92qJeiCFsUVyNJFf7yn/HRJ91UjUtSApOo=;
	b=DQ7KSg7G/ONjHTjiwedphMEEqa51jr1XO8AWkjx9TD7dl0dsBgzZnWLkY1KJmRB1tOza
	 YK8LR11mXdm9NYCsdc3cEHWUKxSBLwyutM4+p55do89yv0bWMaOsSvdJiidlZLhHt3BYb
	 xGCBLud2grYt4YhYI0PXfWHW6JMiNP+OiNJaFJvnziJ+kicxKm/NgVddIikVBr6qKzZ/F
	 auiYxKKgupkGZFCAt3pzBIfuq2N8Xb7uOFHw1qWFSEtP2azJiPQQhe211psEd55tI8iWM
	 VDI5TT9qW48VLdLv13W+o0wHi5jIViiEgxEinGs2or1bnloK+WvzD2Phws5z3EuJVrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Co9FJgbZ;
	arc=none smtp.remote-ip=115.124.28.123
Received: from out28-123.mail.aliyun.com (out28-123.mail.aliyun.com [115.124.28.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BB7606A697;
	Tue, 22 Dec 2026 11:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BB7606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Co9FJgbZ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797939855; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=3iFicPa2i92qJeiCFsUVyNJFf7yn/HRJ91UjUtSApOo=;
	b=Co9FJgbZODCPx/KXAejm6I6RxjrnUsa6vdr/7VTrBBP3eZ8PLjTA0gdK0B4UyvXBBu/cJq/0RbNQ+90n/0OwHeNJUyQ9aJxy8JP2U1HBELek0uWEmBd0awK/iNssqiqhZKGqf+y6znDWb6lRJvRRIAiWgO0HB6Pl8nNCKSK40Kw=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.3136127|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.081035-0.00255029-0.916415;FP=3879678353535677395|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kTaLJ-t_1797939853;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTaLJ-t_1797939853 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 19:44:14 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] clk: scmi: check the parent indices reported by the firmware
Date: Tue, 22 Dec 2026 19:44:13 +0800
Message-ID: <20261222114413.2700461-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <aypWdQx2e5VWV_Za@pluto>
References: <20261222084014.895803-1-liuwb@xiaopeng.com> <aypWdQx2e5VWV_Za@pluto>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Agreed, doing the check in the SCMI clock protocol layer is better. Thanks, I'll leave this patch and follow your fix.
