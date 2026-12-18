Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598398;
	b=DLUm6yeo5PyRZ4cPJye4MJhr5OoWbgktyilUkRweP+I1Ky7UvTpymRRJAYEjKbJG0Bo2
	 uSxMa1MyKJPvizm5ABOk1RVj+DqSFyMKeRv7UxSmEpoJUVorf2yPrXHpCfiNsHtgfPBEc
	 RnXpdpr0fiuPHfhD72jvg6ut0mh4b/Lr+JgFLmw6vktcNxRu856xmaJLKLBRntAKC4Y8o
	 0QWg8Ii2D1ue8EXERoTKRHt7V4PZ8cRLzo+fDiibjbSR5raeb4BP2u3zMUADSugoPSC+F
	 CTrEniqe2D976FfS1uWzgJe6qbdIkviWfLA/6WxdL1nmMdgZXhza7wSYF4ahGJIaoUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IcoID4Xdo2hweFiV5oS4kC+gkqRWKuCLOPamsd0XttA=;
	b=zM50N0oePqAQpB9Elb2dep4N3FuVkXVAcFgaimZYhwNc6JExVRfQKnfX8qYc72XwzU06
	 VT+KSPuQK8zD7YGldJ4PMCw9amKwcjStFZ+NmTx7KyJpC4bqlqA5wpMbqk6QWrdxEfSme
	 elhJjkbU+BbL990F228QZCijqljDtaF3pP0cdRulJKUwLbz4etrR66rfezGE3AkEQlm+P
	 O6W/qxBoJY+eFP09KH7QPFWbS+3nh/YML347p2pr7xGzr7DCOzaoYCmoY0eaMpPo3w9rM
	 GtMS1sPwpzMfLe3hX5LZuc4kCL032YEqnUGckWAwpo3JtSRuhElntdGyYjlSJXDeMdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I60mMsM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B08E606A688
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I60mMsM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5906F1F000DA;
	Fri, 18 Dec 2026 12:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598398;
	bh=IcoID4Xdo2hweFiV5oS4kC+gkqRWKuCLOPamsd0XttA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I60mMsM9DFi9uV5ywN8FePq36V5hQq9GQahGvsLnB8qlDt49oRx5vsg7JDsAMbvUK
	 62yde8HTBzQyp8F6Fb2sMhrzHvmXvmHsJOPT2MJ4zTvE41g6oNqtKRRpn2OpwVNEWQ
	 ssMm43FO9M0XvITCw0MF0+Hs/mmEiX6Km7G7DcRQxrCXtJHAf8JBqxDyCK6mHZrbcy
	 tHn1u/Jvu2iZQGo6DuvOpkAlLuCDyMbEfWeYd1dnoCbxi0MSe6cdjGZLIKWxt5QLMW
	 k89qIHRgGfYYKmSjEoLgUjZtycs/GkzSKbA6+IyFwGNWPBa8FntuxJ1OB/27q2xXZd
	 sYDPBvMwmzdeg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Zakaria Belkadi <zakaria.belkadi@inria.fr>,
	Mike Christie <michael.christie@oracle.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Subject: Re: [PATCH 6.12.y] scsi: target: core: Reject emulated data-in commands with a data-out buffer
Date: Fri, 18 Dec 2026 07:52:32 -0500
Message-ID: <2026-12-17-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216091931.249387-1-zakaria.belkadi@inria.fr>
References: <20261216091931.249387-1-zakaria.belkadi@inria.fr>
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

> [PATCH 6.12.y] scsi: target: core: Reject emulated data-in commands with a data-out buffer

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
