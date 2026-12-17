Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492431;
	b=ePiHh3ZeIe5PC2QfmcGptrCCU6ZocTej99rYzkhdTxoghJIuJM2VTnyqEudqYI1Os6WZ
	 FS3XYXBckWcwy/34mSfQtvfkYkG5jOTdHMdTNyUg1Tt6eAjIfI/pzCVs4caHYwzmBAhi5
	 +b1Tr3Aif0wfo7MST/ZHf2vuSpEgXkfe0OR41mgmvzBLkspxcNEMgYF1rgwr3ZkJFBHJq
	 Wk9lWz1tEbw94U+uD9l2c/ncRWlEyRnwUBwtLcxhx4UpZmCCukvAaMU/Dugjt/PLaIWqE
	 lPTDWx1oLzb2RT7wv0J3DFW4dW+UktnbTQeMv2kcwK4DbMrSLgu49DCDkWIXjGXd0gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=aP0LQQLvMJuRx/iYRNVtwioUdmomDOSuv0iFgorlhaG1EwfCTU0OqOXs5VeKE0WhEpq+
	 rDKOFPdwCR+ApWnPPn6eHKjHncL96FyP2sThf5RYsR5/5zPU6mcANFhh6FRkbj0snP4OV
	 /rOtW/khHZq+zt3njOKHtITZBjVj0Iu+V6zRYoB1g8JuQjSQA5adRgWmYIBb6/GhHLUW3
	 Q8ubHYwYJSPeUA4pvyqZMth7KxjyF9fvPCAfEzuMO3OQ6LzwYmn3LlosKugzDlAJgstMW
	 hK2mUAbG88zpdSGGMeum4h7vgyS58NsWOb105KjTVInIBFk1gzCsLX45Vbpe5iL35bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fja8a1yp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABEA606A329;
	Thu, 17 Dec 2026 07:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fja8a1yp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1F31F01564;
	Thu, 17 Dec 2026 07:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492430;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fja8a1ypPr03TZ0y5BRmFcP11ZXGY/2vjbAosszQlk1uQ+Y2+Q2cb8cFuNidH/1AA
	 sGATiM4uWfnsUMo7QopvgOW7WCvBe4Cy96stLVLrwKyY18qGKSplL05gfD+mJ137gE
	 seIjn1yQfJje3y+lkH97eS8fNt9k1k8mVkKtge9EsJpaaI6foxQGrCLC0IDiW1WoPz
	 KNf+N8r6tX4WsspYMS/6FC8dlTym7fmp6AhUX7gEiJpAppk5zpd7KMkFc2yTIYGbIU
	 /FKSOuBF/YXFFiURV0vAGmEBaYjkntTisCybVs69H5wMQoBaZNYlMY1JAjahLtbxyn
	 L7/8smCZhn/Rg==
From: netdev-bot+sinfo@kernel.org
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: slicoss: reject transmit completions that name
 an invalid buffer
Date: Thu, 17 Dec 2026 07:27:09 +0000
Message-ID: <179749242947.3303.3491775114715261469@kernel.org>
In-Reply-To: <20261217072118.2322030-1-guozh23@xiaopeng.com>
References: <20261217072118.2322030-1-guozh23@xiaopeng.com>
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
