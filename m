Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918108;
	b=igClbV+kkcqyDSbdzgXo+pzKGqgU/RUBvc+KP3zvUvEVSheh0JjCPP1LqWPXMboLH724
	 0bhIbZPfGYcNdxVCHxo+kqbGoX6eYZRLGoflYcCwqXlh+BakA2dAgE28Nk5FHInoTt3Wg
	 jGaKeSpZSb1NzPwKgDRGLkV6ydGN+M6b7wkGLrS03LgQ5LL6egeNiGHfQT1t6NzUB2i49
	 WBuGnJ03GSmbiFqlfme/D4s+Bafuy7K+hvfgPzipX/kwMkF5jU6bY2h/Bl6aKNlD25MhI
	 NfU6gXu+c4psqN0Wch0kyajQpoGWKGu/Z9JlpP3IsSepYNcB5Hf1ww5DwvNERRgL31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=CSosha9ZEjfYEy5t0nItoEb1y5qdowSyxb7K4qjuE269BHVeN9gVCZCDI4bMDpCenG6+
	 Naf8nhv0nHRDHFySk6x4J7L1lQIuqqNMqmaP3Z8eizc2OaGW8eS72J2nHjw3hYODAMyXK
	 XNwBTGn15F9nD1hQhhgtLZHCONjlEfJI3hve8Lz3TGV92h/acsUw6qe1wPfa+EM9FRrDn
	 gGlhhdCGKAAY1ym2hMCB7rMz/XgCnXzGnbCiMlEuy+oik6UMWlt5JbliXU9yUPXFbWy2c
	 wm2Jzx26nU4yMZBzolqdx/j80SHPN+dSh9zKuSw+ciBkMheQlHd9x0dU0xIdHBtlwtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArQo9CVK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E410606A323;
	Sun, 29 Nov 2026 02:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArQo9CVK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD991F000C1;
	Sun, 29 Nov 2026 02:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795918108;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ArQo9CVKQaYd1eX3c7X21XmpAmG1/J+dJXJpItZzeeEoNG2N3xu4xt1XLQ9zaxb4u
	 qa4QccQvrTi/Eennq0nhyW4YNrl5RXQk5mNrMDoHOArlf1CPHABoVMcYb3cOK6R9wq
	 siYRTCTzmQI5ttsUtxdUDgwPxsDKTLfMh42lh+RH9MyHj9QdzRozXyz0wdi8VLNNmR
	 /p42G/HWvrqfzKXYHCiadSnVj1qGxZKR5DJwLM9AIFgKGaF1QOIt3vIoFGLCh8GP30
	 LDDTAuXVlxJdx7CbPlWPkDdwEA+6subZcyyEUOJC/H78wSmFys1fjnlYSOS25gODG1
	 Cn30ggV1VCYdw==
From: netdev-bot+sinfo@kernel.org
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: netdev@vger.kernel.org, Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
 Narcisa Vasile <narcisav.kernel@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] tun: reject oversized skb head allocations
Date: Sun, 29 Nov 2026 02:08:26 +0000
Message-ID: <179591810699.3294.15462851973224225151@kernel.org>
In-Reply-To: <20261129020508.70428-1-zhaogongyi@bytedance.com>
References: <20261129020508.70428-1-zhaogongyi@bytedance.com>
Auto-Submitted: auto-generated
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

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
