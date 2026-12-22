Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966283;
	b=dZeqa3piPe3rOBh3G77xUOHYzcU2WTJaeECq4CN7epTewCzaCOhxI8ofJSKH/ccR986s
	 VVBqJcO7rwIVWDaE/IzkHMLLhXKo13Sr2lQo99kDZlwy98l1E0JeEfJj4WmQp+G6rIiAU
	 VKyWHpIrITC4uX3STBUmAcSqj6twRr/zDSVDM4UtTdL0FY+A4dSes/b8RlJwfnbThW+T6
	 mCZDvGEACytO9VnlPlAEC1eg9N+4u0dW4v2TYi6b7KGRzlCvAITD1frsnFgJkpFsLa98P
	 uTEDabyaUFhrlvVIM8YIokWcp6P/kXf3VLLWv1LYBmL+lzDJRiIjKFndZEqEvvE/VUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GpLeYhW/ZWOQUbefuE+UOCM67sNoHEqzdH3iHQHdiD0=;
	b=SoEAa4SpCB/gyaVQHDrlCYt5PPcfOZQ5DyXyhHghMjgyzgmxSekzlN98uCON0TJKovrq
	 trE6Jc0mHNlR6UIFV/ul8NWiZiL6+zW3J7wg7Q+0vlXilPFt3yu7+wKsEgG5VaGSbIbH7
	 N11cm3mFTcVUyWRbVQ5gjaPpAEKL26zlezvIJqMNyuhilRr+quVIM6h2Yv0uvud22pRkK
	 3rtjPfbLJsIknErEyTcyvQ89G9lZEqYthJn0djTyexEKk9+VdXgWaCWhhfl/otBByV+ii
	 txISz9QNcHNWquVtCYsPcq66zF+DKKpfXsH55wZyupc6JsqmkzazznHuJiKU2DS34DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajNumqG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C463606A333;
	Tue, 22 Dec 2026 19:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajNumqG2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB7DF1F000D9;
	Tue, 22 Dec 2026 19:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966282;
	bh=GpLeYhW/ZWOQUbefuE+UOCM67sNoHEqzdH3iHQHdiD0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ajNumqG2720ASCZLGTRfUe6REiW7lKYEfiKVw2TjPZaHKPANe4C/6VfhSE6UU/Ck3
	 taJq1HHcHCQxm3PLj84LZJzv1TPcPL8SbcyRaIaPvzjkmRgacWppiYTPE+OXAgtm8X
	 yL6Oe1zZxDE9ZgRBOj4g/XkAro+lirhZ0d1Z70kjGb0rNKw1aGTwok+eeDbESbqsJR
	 lSKg72qz8NCIe8WhG7MPXPMnAnQngei/LjCaG2IIBX6MlldCpR2t15NNmPglXu+SO0
	 arj/niTm6/ZpEFVPoq9uGdfsGqqYq70SX/yKz8X9Hd3ezssB9sfJ8nSClX+NbjzTC4
	 YyEKFAU9zScTg==
Date: Tue, 22 Dec 2026 11:04:41 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: DeeBumG <d0b34y@gmail.com>
Cc: elder@kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: ipa: Fix programming of QSB_MAX_READS
Message-ID: <20261222110441.25d13349@kernel.org>
In-Reply-To: <179796339724.1050289.3659687903056901566.git-patchwork-notify@kernel.org>
References: <20261222085857.14297-1-d0b34y@gmail.com>
	<179796339724.1050289.3659687903056901566.git-patchwork-notify@kernel.org>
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

On Tue, 22 Dec 2026 18:16:37 +0000 patchwork-bot+netdevbpf@kernel.org
wrote:
> On Tue, 22 Dec 2026 03:58:57 -0500 you wrote:
> > ipa_hardware_config_qsb() builds the QSB_MAX_READS value from the QMB 0
> > and QMB 1 limits. When there are two QSB masters, the QMB 1 limit is
> > assigned with = and overwrites the QMB 0 fields, so the QMB 0 limits are
> > always programmed as 0.
> > 
> > Use |= to combine the fields, as was done before the commit below.
> > 
> > [...]  
> 
> Here is the summary with links:
>   - [net] net: ipa: Fix programming of QSB_MAX_READS
>     https://git.kernel.org/netdev/net/c/28180aece46c

To be clear the patchwork is confused, this was the (identical) posting
that ended up getting applied:
https://patch.msgid.link/20261214-qcom-ipa-sc8180x-qsb-v2-1-7d2f24402a73@gmail.com
