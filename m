Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484113;
	b=ZdhFmrULcyMm8ih4ZLl6JscW5BhlKvseoxGx50R+u23Utou7ZTwh40ppBvPQeI2uXRh7
	 2LoeXXT4z+Ruymo44cUNju3ckOAfvzJbNsa7WbIMsl9AE0N3LAPB3oWLM+tLNtm1Y0nmk
	 O+q0ysSpsMgCTNc4Wb2eeifmgb3HL/h/zpuOAPVJOLXUi26Fsenp4G/phq3P3+RagDwf3
	 2nqUjRsOMauc2h7BSTRxPipp+MrVLbY3maaanTA/uCuuAqUUL/+mSp5OG7iJQFd+2ws4i
	 K+R5KZCflCYVsNteN7jI723GPFDzTNGsJavGKJlnaFqPsa/5NWNviu8tIUUP69GadRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484113;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OTdIxTrucv7XwyKUpLZWLRdxgFEy4DzrQM8sRU5eT04=;
	b=L/fgbt4y8gD4zTe3NBiJe7aIFd627tDr10bHbSJMYgREaOKJpVFlRA2VobbWqJzwkLrW
	 txvXNkBz2LJnF3vSS5Bj8i4r7rhP60ia9bCsu5l/1jZUn9SlZ/0zGw5O+10eAiF5vHXG9
	 BBu/bbSn7o+VowsvuH/uAb8XzIqmMHoiZA9+RyVnFKQzhyh2gWIJ/hr6/26liDo4kpmnF
	 tw6yCZHV5iKAG5Ngnq5okQGyVFYrHo80aepYCudPuFcq2S5Vi/QHG7vI3uxcRzZJF17Js
	 X1qm0bhFfOqb1Ig+1X3GVzIP5AvrWfqYbvibzS0eBv08UXTM2EmCypuq+BrmLCRfffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ZCkjvefu;
	arc=none smtp.remote-ip=115.124.28.193
Received: from out28-193.mail.aliyun.com (out28-193.mail.aliyun.com [115.124.28.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09618606A31D;
	Thu, 17 Dec 2026 05:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09618606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ZCkjvefu
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797484107; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=OTdIxTrucv7XwyKUpLZWLRdxgFEy4DzrQM8sRU5eT04=;
	b=ZCkjvefu/O+cdsbxLzKN+P0gnOpa42CCofq8VolMGjZVUUwSrv5LK+GO2tBp4phSjH38qmUb+UBOHva5ibpu4i4rnOQdubPmqpz8ryzUr5jWf73f2Pg/5GFLJ8poXxDtZiGfJQ02tZCwZdAog82wkPaRlhuVlW1QDGPapgsm9gE=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1130106|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00465921-0.000376176-0.994965;FP=18366351315313382979|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kPmiE-r_1797484106;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kPmiE-r_1797484106 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 13:08:27 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] mtd: rawnand: diskonchip: fix parts[] under-sizing
Date: Thu, 17 Dec 2026 13:08:21 +0800
Message-ID: <20261217050823.22738-1-fangxy@xiaopeng.com>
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

Changes since v1:
- Fix the subject quoted in the Fixes: trailer (Sashiko / Miquel feedback).
- Add Link: tags referencing the v1 messages.
- No code changes.

Both patches grow a struct mtd_partition[] stack array in the
DiskOnChip G3 driver to match the number of entries its partscan
helper can produce when show_firmware_partition is set.  With the
parameter enabled the last entry scribbles past the caller's array;
the default path is unaffected.

The two fixes are independent one-line size bumps and share the
same Fixes: tag (1a78ff6b4114 added show_firmware_partition without
widening the caller arrays).

Link: https://lore.kernel.org/linux-mtd/20261214131746.53932-1-fangxy@xiaopeng.com/

Fang Xieyan (2):
  mtd: rawnand: diskonchip: size inftl parts[] for the worst-case
    partition count
  mtd: rawnand: diskonchip: size nftl parts[] for the worst-case
    partition count

 drivers/mtd/nand/raw/diskonchip.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.50.1 (Apple Git-155)

