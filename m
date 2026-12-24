Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101877;
	b=MzwPF6fi8nvN6tAOP1uttEZlALCN4ITl+gkXX+e72Er8aGaeEKJx7JOSpaSBUNDqiJOG
	 C5sFPessBtnF9PNNNb3QCI0jVbI/VROpXg1oUy4KEKo2ulL9Gh+Xhg8qWuSoX5K4o486y
	 c+504dU6eSQR19IuCo2bmWQKdB9wgVXjtm55TzQ4+juAqeGymLW2csh2mWGCsNoSenHk0
	 tKVQs8B42U/iR1yLRQKarhEI8oLyw51yZ4B0lIVObNc1UMVHVe6hXIQ+WUgMeeqRq+zwM
	 l1t8uuKEd4bp4nlltyzAMOTLN1pqqZdTSZOOYL15aw5wHCGH9Bp17m0rU5kA08WSpJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=tgg6vd1C2TruVmaWlWddK6W2xYm73FaB67+sw5Oui4A/NVRPtWq922krO2RDx3lGWqNw
	 773cc6Ld8F3hsghS80MSTGIV1QuzDrpSTqIof16MxjdBrsaGpwX+4jXAbcSoDC5oVYoeO
	 zk3AUVb7nu11q/mBRCQ1A5+qqwwkdtnV/HU7wpHsywdTmnK1n5oEvOzU1JH0qLUttFIX0
	 WdoYw8F3pyuyHYtk6AnRyY/sXZIbZRVPuLVCYVgMfFeXCJMCGa6dE0RILEeilUAJsHyJq
	 do5BW9lQQkzg7yMXCPDSpfaXU+bMjXiTjOUcxpFVJvXOkTeTF0bAHFh63EhUvKHR5vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgjHumwQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFC6606A31A;
	Thu, 24 Dec 2026 08:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgjHumwQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D711F000D9;
	Thu, 24 Dec 2026 08:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798101877;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RgjHumwQIeevMrCc9r6tHHL39vShKW5Fdj+KcB95VRx1gdil4uR6yTeIFrelzFuyY
	 /CkDTdW/TRfF5PYwP/5r5gmArsJh+LAxkDxrYyiX0IDF5VobE//3NipehoTnP31atB
	 gkQr9LGYfLySfsmnF4HwQ8Yp8upKnmXpwHGA5IL3EMdhn/VzWm+rAPHzD+69qSbnaM
	 LdPFSiOPozy+k9IxVPcmSDyOcZAqHGweAGvJAddnvP+V8E5FnLHgS9gtHkvcw8BF7/
	 sWjX0eZneQ+Ki0yrunzRmPieQOtnZtiXCHexSBwO47jz+Yrww+ZJiyZ0JbHvgdpQDx
	 FckL+StFPCuig==
From: netdev-bot+sinfo@kernel.org
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v3] net: slicoss: reject transmit completions that
 name an invalid buffer
Date: Thu, 24 Dec 2026 08:44:36 +0000
Message-ID: <179810187608.3287.1347052888376211537@kernel.org>
In-Reply-To: <20261224083823.2951452-1-guozh23@xiaopeng.com>
References: <20261224083823.2951452-1-guozh23@xiaopeng.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
