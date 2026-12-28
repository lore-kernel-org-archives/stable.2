Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438078;
	b=xoSRp0xl0RLnlT2YVxcUZQlnRskr0zdxxoTQenq83qJPhPpFKHrAo23ChsiRFae+9shK
	 CJMfZH2c5lZ028CLhH5TOYPNoyYMJSrFjpIpo+LkHE83wcsuNlwHL9RKsMElEzGA4y1gz
	 6IqfE94knawCVTpAhbE7HZ8rjjU48vdt3ZlA060KdM7lIdzFmKMsIHagSzuH5Q+WwRiRL
	 dcFCvzlgiRPA00g1wY2NxqheDh4c7XB04Eo73Jccpwt3GZagWqCubbpXvAPNw8V5QK4F2
	 DvnxOpjHt1D5KWlJXlNv3GqWEee7ryx5RzmBtRTcR0nbL0cSJWOlgToWuGgsGFwMSxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438078;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RrpykDiDyVqB5eagUVUEbRh73z0sLFEQ+THEb0GCsfg=;
	b=2F6j6flSynA055MyjhtuCCBVJ69Kpo5xj/ntuf6YRXtov5pac011DReZXzM3AyQNDVMV
	 ET5EIDPgRb8tr+B6uj+wUG5xNSgrv69w2qytMWINy+2Gt64jwN9YjNUoKm2dMdBvAvR7P
	 744wXeHQ5NnCpcl0F/nIrmknGAFBSpOs9lGaiDRnM2rGGYCVNfoh8X4utJnGVPOoURWIz
	 dVOBmnJ84JnQmGHi4Saho60l8HQTVag7NlSrgvgwndp0j67OG3ulwaeGmxphCBVIA/JVm
	 1xhHw/P/oVmBGil1fOpdM8IuXIiDHfU3CLiwNImMcHmkAoHRI7X3s/VP6OOJjezCK1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=L2SDZFog;
	arc=none smtp.remote-ip=115.124.28.147
Received: from out28-147.mail.aliyun.com (out28-147.mail.aliyun.com [115.124.28.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32D3606A31F;
	Mon, 28 Dec 2026 06:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=L2SDZFog
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798438066; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=RrpykDiDyVqB5eagUVUEbRh73z0sLFEQ+THEb0GCsfg=;
	b=L2SDZFogNIGy6T362OK6Ux2tHLrMyHCuiRKuHWOta47qpltY4/aFMl1hpzu5MLxe/zCtbejEtQ1j+DTxrS2UJyW5yMlw0FcUQZoT7k9vBwTbOSMwFcStPNgUNVrycCUsrGRH3Fh+FplHIj+l7uPNhL5WA46GtgVsSN1QSKSKI2Y=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.3346836|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.653209-0.0270444-0.319746;FP=2684056946711695303|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kXQKHbb_1798438065;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kXQKHbb_1798438065 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 14:07:46 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Wolfram Sang <wsa@kernel.org>,
	M'boumba Cedric Madianga <cedric.madianga@gmail.com>,
	linux-i2c@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] i2c: stm32f7: reject an oversized SMBus block length
Date: Mon, 28 Dec 2026 14:07:44 +0800
Message-ID: <20261228060744.4082326-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ay44U1ZSexVTcJQ6@zenone.zhora.eu>
References: <20261222084021.896686-1-liuwb@xiaopeng.com> <ay44U1ZSexVTcJQ6@zenone.zhora.eu>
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

Understood. I've removed the off-list Reviewed-by trailer and will resend as v2 for review on the mailing list.
