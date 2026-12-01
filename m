Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.198.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126829;
	b=nDAefpl6QevZzdkghhjyRg7tyL695dgLvDfVoROjzConLHMVMGc3cTjQ20uZJnpVGHE6
	 LslbOBsGsQ3i7CaPp3NIeSbnfSq/HZkRP9gLxgi/OTI3JKLq8cT+tKG/UcZeHhkPn3oih
	 bb9N/ULjyA9iMtorAeOwIltFfzuyliXVL8GgMF40HVsU9M4Q11jLypJuLab82mn54+awv
	 TUsWuYh3juMlS8uDRNnlqhGLJFjofrmRwfovRkSNIYgRc+DuzPPL7rHj/oQ3fVYTnC/Ht
	 x0S3+yjKE6DwXbaemZfhjhvcXp/qNcCd/KciwEGdKFZzzwIDiMDk6zkxZTIHM+jUYrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126829;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:Organization:In-Reply-To:References:Message-ID:
	 X-Sender:User-Agent:X-Spam-Status:X-Spam-Checker-Version:
	 X-purgate-type:X-purgate-ID:X-purgate;
	bh=OfnzcNbou//GBbNRxNC6vIzJFauonIkkLbtPnzlIdkE=;
	b=WED+hb0zN0LidZ2rAm2Mk1N/Uh+SZHSq3sl/2LEv2gH1ClMjTGkF3t9KyS4S+w/0tiEd
	 AKZ8vuGu3Y7Yl/FMryEBvn2Wugv/VagkbOxtJ2V4p+K3fKxMGtP3xszhVNtt2p/yNUJq8
	 v+nMMftX2T2ze4Nb4NDyH0Yo27+3DhZoDPJfZ0tG7/gRtERE0NFM73Z87Ntcpveqh3aSA
	 QkBYtzulYdT+uRNSnkMhzSZ9sKr6TKjhsrYJ/ODH/AgU05rrrB4Kq/xmPkMB5z4/iGGlh
	 7zggopM9s/CpcTzBm6Y3Qd3b+pBTZtRxCytPos87f+O99sHD+2ofqiqv25aYZkuwsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=ggYBA1cq;
	arc=none smtp.remote-ip=91.198.224.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [91.198.224.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE36F606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 12:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE36F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=ggYBA1cq
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6809d4f748=ms@dev.tdt.de>)
	id 1xYMdW-002HFG-OD
	for stable@vger.kernel.org; Tue, 01 Dec 2026 13:07:06 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xYMdW-0041Xg-D2
	for stable@vger.kernel.org; Tue, 01 Dec 2026 13:07:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796126825;
	bh=OfnzcNbou//GBbNRxNC6vIzJFauonIkkLbtPnzlIdkE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=ggYBA1cqIW4IwkjXWTUqPca1FHmdRXV3KfFnKJEpJpzYTMneuCcjb5xlLxe+qtCiA
	 UrcJU+j8pvceWIgsCKyjY6b9mUQfbNKAJF3WqHPnYKB42jTlKGaR3GrJN4YIy5npFk
	 7OnPDlcqrrrWeuZUSS3otstXy6yzxpdsvTyHeBr0I1iaeCWOseUc2Hps7/4WznIOLU
	 3AAEP4+AxQVQEHnatA/6Np2/0uDXFNi4+WixRPogAmnfv8rD3GBdggTm2TRxZoeLTe
	 6bs8wgfpTvCY/PGnMf8hdeezI7gcPW+f1QL24EcgoJxmMHznAmPDZ7vgygxLEgKBuX
	 t4GYag+ZQfK6A==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id D2517240041
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 13:07:05 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id C097A240036;
	Tue,  1 Dec 2026 13:07:05 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id 8946C2B315;
	Tue,  1 Dec 2026 13:07:05 +0100 (CET)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Date: Tue, 1 Dec 2026 13:07:05 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Hui Peng <benquike@gmail.com>,
	linux-x25@vger.kernel.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v3] net: wan: lapbether: validate the frame length
 in lapbeth_rcv()
Organization: TDT AG
In-Reply-To: <179612538976.3305.1172327481071345665@kernel.org>
References: <20261201-lapbether-length-v3-1-97ab596a6714@dev.tdt.de>
 <179612538976.3305.1172327481071345665@kernel.org>
Message-ID: <7b32a8fc710616b780af9f38127faa13@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-purgate-type: clean
X-purgate-ID: 151534::1796126826-62C14D96-8AA0A982/0/0
X-purgate: clean

On Tue, 01 Dec 2026 12:43:09 +0100, netdev-bot wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

Hui Peng found the issue and posted v1 [1]. v1 does not say how he
found it; it carried an "Assisted-by: LLM" line, so an LLM was involved
at least in preparing the patch. I took the patch over and confirmed
the issue at runtime with the reproducer described in the commit
message, without kernel changes.

[1] https://lore.kernel.org/all/20260919223433.3882618-1-benquike@gmail.com/
