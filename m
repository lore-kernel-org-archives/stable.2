Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181568;
	b=Dw94eeMNm3Bc9Bj/TRs/ssLxGf/YLmIc6dikAgA2/TGJMQ0nbQmPJIPmotBdC0EVpF4u
	 SHnB8wUk8eVEEJ5hO6wcNVDonCee98jw4B5DonV40GR7kuoPTUoFUsYQD6lMzXRB8XziO
	 05LNtsDasJJE390aZVARHvWVXz34BlpNTv9HIhs/0G/xjPUAnBC8XV/yPEFMxmL4BP8X1
	 UTIp4Y3OiG/Kth1cCvo8ifrNYBMBswiy2PWRTNxCUnqusYqbQSGpQBeqaMySpCd5cm2Cf
	 dadEquq9peu/4TaOoWKFa+I/3YVH4Tp/NbeakMP3JQnqnEkeo3+RvDoqiS3lcc+z8IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181568;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6iSEXAUgailqD5Lcv6BQik98W8CfNxq5OQvC1IqNVvM=;
	b=n4KxqlXHf33RkQKb0tEfVPMck1YHfM6oi3KUewrCJSvl5c0SS5XXfDu4BG7hT3oMsSLb
	 5Vtm+fNm73WIkQt7pV+ija+smvGFh6fnnMwJYJNBO6BpfvmkzRfKaNONXtIcKbHbrd5Yx
	 wESoYtvdhtUcIOvFyfz0/WgXmC+zPZLJcyIe2QZZRL9mZHTUnixNPHceRDB4td7ThHqHs
	 SuLYFw69kLsz8sDQAhJKYCmtNNVTD/7DOcBmSuyHeiBsDf3RmbK7O97TQ4uEW3s4sgSTm
	 RS0VtenTkCnuPSyQkaJZSew/G8F9Y68JsCVIUqojXipT05UCvQ+ZF9NDH3xZv0nXgzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BC6606A31A;
	Fri, 25 Dec 2026 06:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: c319c058002f11f29a56ed5b684f684d-20261225
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:4e2c643a-7eb2-4476-8574-9378ac00bd81,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:4bc98df9a39ed12ad235751eec725c49,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|850|865|898,TC:nil,Content:0|15|50|99
	,EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,O
	SA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c319c058002f11f29a56ed5b684f684d-20261225
X-User: zhangheng@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zhangheng@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 447526561; Fri, 25 Dec 2026 14:52:33 +0800
From: Zhang Heng <zhangheng@kylinos.cn>
To: Takashi Iwai <tiwai@suse.de>,
	Oleksii Voronov <alex0plays007@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	Zhang Heng <zhangheng@kylinos.cn>
Subject: Re: [PATCH] ALSA: hda/realtek: Restore mute LED on HP 250 G6
Date: Fri, 25 Dec 2026 14:52:27 +0800
Message-Id: <20261225065227.261655-1-zhangheng@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179815078385.17714.12568326150446907586@gmail.com>
References: <179815078385.17714.12568326150446907586@gmail.com>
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

Reviewed-by: Zhang Heng <zhangheng@kylinos.cn>
