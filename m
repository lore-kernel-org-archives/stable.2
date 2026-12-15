Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366952;
	b=D1x4B+8FVtvYs7dxh3Fm0AP51nVHeEi775WZk6Pdk8jz6Ehk2/qrA7fHPZvKgb77U2qf
	 Ci70/kcoHc2iGJq9PfwilaRdz+j87x9FZLvg8/JHm7gA248ggLofdw/cQJwu4UxzbfmlE
	 C28wotU17nm3XRECH02F8oU6lh+buAyV1zRE5p+m6ZSm5g7eHekg3RNqBm82fXk1KrbCL
	 SkvOArApp39gUsMMCIHTDTyTQ9/4jdVmBZEoV2Bc3WVWxSy5NNU2w31elZgA52wUT07Yx
	 bx2uTLSXUwJsQ8JuqEgowOQs6YlRBomxkUy1uJ+A8F+4eyGjixL8NNqpXtZiUNpbbRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366952;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sAE/2ns2pA4cBL3AnYzCs/TcbbvJb+TredEz8D5xy7Y=;
	b=jGlh9oRQRaW9lkqYTW5PZLbynzY2vz3A81/r3ilikHmS8Vz5IPtPunM5bHPkuNHGY+o4
	 5hIpYPcuSx57RMYJNJIpnU5gF5wsPt3eYvTZOYmkETKsm0yMP6idKt4eqZTMsd+cS3xhm
	 fEGpeTcFnXHf6SSMF5kpse83XbH//BOkExC7DWBF4AA+/dK6b2EOiEyIF50sXFqvPll6b
	 /gtRLADpaHRBq3+Y4QzOqardACK22qMMpQqRVCnYUpUuSvfcFTbv9GTueGJT21pM/tY6q
	 b8wmOOlMrFL05ZDjLSszS9iFznd8sZJbWt5yx7Jf6lbBYDRG0iZrJz6qGJ+60jBNc+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhstqTUN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AA7606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhstqTUN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED8F71F01565;
	Tue, 15 Dec 2026 20:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366951;
	bh=sAE/2ns2pA4cBL3AnYzCs/TcbbvJb+TredEz8D5xy7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZhstqTUNYphp/CgHZMxrvz+gUyUguqgCOx/Qp2MDQbkf1hTYXVnr7IYxQs7LFyf6c
	 ulYUNFJYH9JmIa9yDrQdzHd4csv1s5aarJ2F8HfpAc6sSZeWVFRAB48F+UKd2vMdR0
	 us6Lh37wReryc2oWRgAIm8I3LutzRsVxqR/yBWc3yh77GGMajIXv4hDPOptOinKfzT
	 tS6/cJyMpa8wmpLL1SUCF4p++ImNbumh+2Qkg11azW517+TL3s4Gey3FmMlOPgIhHS
	 vSE4t42mJhE0zOWBrl3k3BT1LGYqxJhYAQxXSlVCvjohO9H5LnaIiE65xJBrVJ/At6
	 BDT2+q4i17xSw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	njavali@marvell.com,
	mkp@kernel.org,
	Sashiko <sashiko-dev@google.com>,
	Laurence Oberman <loberman@redhat.com>
Subject: Re: [PATCH 6.18.y] scsi: qla2xxx: Take the port from ISP control/status
Date: Tue, 15 Dec 2026 15:35:29 -0500
Message-ID: <2026-12-15-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215142907.2570489-1-loberman@redhat.com>
References: <20261215142907.2570489-1-loberman@redhat.com>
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

> [PATCH 6.18.y] scsi: qla2xxx: Take the port from ISP control/status

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
