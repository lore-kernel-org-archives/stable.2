Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629702;
	b=Nk4hQpSPvaImf48I0bnTkx6vkPZsCDb4aIk9UxiUeKMFAJX6K0Yplf8rNhMesLDcjNR2
	 SrZVQl4rpizeQTzWVkWZ5urEZ8AklKy1D57ze2SOWpecUMQadTcXiJFLQq4dsNxRigfZX
	 dOvTPUifDFI424eeHzq405n2K3vWX3P4D0Mg1cqvHjnsrK4mFScoxdgn3zDIr8pEYHCYa
	 mat3low8lI4lJTOZg0XadK17TlBPWUwbygOC+4ZQ4uRmfocdG1b9UGoQQ8DuZ2hoLDSgI
	 p/owEgtvdJTrh3NHpWj6cKFZfHmUHySRFHiK2ouHRjGefgZAYBQTt3Uz+ZJzHAc3xKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629702;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=W+IQmXFaFeyrggm17xK5jpPKHYy/glNA2wYyAMx9ZE0=;
	b=qGqR1poVSBvFMKKwW/NIamPfM4CYo5en/puhFoODKd++tYLuVECfSDEmqPKomJVJw5Ry
	 zF3JTbw8gwhzhGSJZPw1oUniyuK4OnbxuFE1OwpPgoKoMLhDMq0e+5NxAnSRzpeJRTzl4
	 xBIYDb0poB6DX8BZDTSxHDxFa4S7FCfV1BZQpXNGduWWL/GJ+6BflPPvYpjvT4QgWVHG4
	 bEReeydHU4I4xmtYcjqRMnx9IZgEJ6RgBIdxCXDXQQZrob7LQsFigkQngkTxR/+t9fTuu
	 2V1TWcNGeB+QQ8x175wg4K6ZbbuPF8U/sTb5DSJXh4RSnVXUT4XX3d0Ex1eYUi+7LRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD142606A31F;
	Wed, 30 Dec 2026 11:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD142606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 296bc95c044311f29a56ed5b684f684d-20261230
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:af73016d-0adb-40f8-983c-275587f15bae,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:af73016d-0adb-40f8-983c-275587f15bae,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:a4a10994c19c7df4536c0250ec5c2e9d,BulkI
	D:2612301534069EXAQ656,BulkQuantity:1,SF:17|19|66|78|81|82|83|102|127|153|
	865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:
	40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BR
	E:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 296bc95c044311f29a56ed5b684f684d-20261230
X-User: zhangminghui01@kylinos.cn
Received: from [127.0.1.1] [(123.119.146.167)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 536616381; Wed, 30 Dec 2026 19:21:30 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: netdev-bot+sashiko@kernel.org
Cc: radhey.shyam.pandey@amd.com, suraj.gupta2@amd.com, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, michal.simek@amd.com,
 linux-arm-kernel@lists.infradead.org, sashiko-bot@kernel.org,
 stable@vger.kernel.org
Subject:
 Re: [PATCH net] net: xilinx: axienet: fix ethtool stats buffer overflow
In-Reply-To: <179861603202.2435140.15249522542620579111@kernel.org>
References: <20261228073152.586872-1-zhangminghui01@kylinos.cn>
 <179861603202.2435140.15249522542620579111@kernel.org>
Date: Wed, 30 Dec 2026 19:21:27 +0800
Message-ID: <179862968763.51732.18165181705207285127@kylinos.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thanks for the review.

I agree that both callbacks need to check XAE_FEATURE_STATS.
V2 adds these checks. The separate DSA issue is outside the scope
of this patch.

pw-bot: cr
