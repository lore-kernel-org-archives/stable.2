Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560937;
	b=cEun1giYLhrB+/+tLnRS7G8uzODbTUS0HujElYXZAoUtzkYalhZcwicQjXFcE+tCr+RD
	 2OfZCgC9AWLoxsL/mvsrtqWJZvaYDiJ1IfT563XwUo3GnLN37Tn8meikdrGSxtlh2BjTI
	 u5fVr7kiuerp/69fWqsegbvmchvhU84AcfA321/O7DhFfsoaY/qJdTLTrKCsRz1PuZNFq
	 7i1y8BLA5EH9itGMVMmBsq22MwlOBfXmrtNVLvQMnpypzopyX7iEsuPGOLSGC97Ng3CQv
	 sUtqEnPylIpI//xa6QllWC3z1unA+qp3Utd4/d0YQBBWXhLNWm+GzwDthMklEH1ps4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=FxT9mfDddKQrM9Ci+zTpdoeOYAiOFp7CJQmvKQrdYpU8B/JZ7RBHJ3hA+EdiWpX4gWBd
	 xoSCgFumo29UtVzg2ui/0KhqiBjGug6BsuEj+SwvJ0dwovjTdRakQw/Qo6TiDijB9tY4J
	 y5BWOFdaDugSXthRmvAv7kMpE4aTBldId3viGxWfXSJp55qxMpd98xkUxe4qAPqDuzkay
	 TTbxwsxvY+Pv9cDvFT7g4iTyq4y2SQpTwm69r3ktX5isyAMS9/sZgaypUoFwNzdC8QNes
	 8U0/Wodu54IoS/JK2D2o1nzu3p55BwLCWanyb3ZTGpv/n6rJy5VsYi5/52RTqA53Q4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/RlQlSW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F2A606A31D;
	Fri, 18 Dec 2026 02:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/RlQlSW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B7CA1F000DB;
	Fri, 18 Dec 2026 02:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560936;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I/RlQlSWFEkhTXriAp/2CWBoPMQ8gi8ndTaUukniTTm7J1owjvE4Hib/WD+8MfQ5m
	 rY903jfp87J+CW4imouhWceFKsfcsO9/AwyDGZvbNU3710K9CxXJMM4QGMkx/kOpXX
	 APObyGFNFBsy0W601dS8GSnvzLAstbvZ3KqnaUD9Whr86htyBzlRUeJNUFVr6P138p
	 T5NyTzPgLdZ5afx10eNbB0qp8Zq+VQxtWTunPYeTWDQIAhC7RiZGvR19TFg/G6BvfI
	 gO16JesIwRNiaUU5Ovl7vx3MVOC3JDRHffHE4bKwOEb2MurmKSjJoZousC1B29iOE1
	 g0ADQOgviCFIw==
From: netdev-bot+sinfo@kernel.org
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: slicoss: make the firmware size checks match
 what the loader reads
Date: Fri, 18 Dec 2026 02:28:55 +0000
Message-ID: <179756093569.3303.2232478466754215349@kernel.org>
In-Reply-To: <20261218022405.136461-1-guozh23@xiaopeng.com>
References: <20261218022405.136461-1-guozh23@xiaopeng.com>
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
