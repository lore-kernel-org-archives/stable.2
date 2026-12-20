Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733146;
	b=uQ7zGxvarYbiH/4ElM7jelHLhWz0OV56VnIoBK+hknAIGAyPiWNXif0VfPF0SGQm2J3O
	 d2sI1K/CRvqlDk8fv3bQpK0rUa97O7eMjSWZ7XL19q5ET9srvniEKJ/Ex1y1w9WBjZTmy
	 zwcr+UHhY2CavbeZjE6nRQSkdejQ4vYO1aw/dQLBRrh2FZavIYjB7gKAgWkdY5jJZqJsV
	 JKeD5rulqwbqkxoYwX361Amg+Go6EQFialbgBF50h9t30GaICLpdqyJnbt69VDCUPM/fP
	 4yHisF5biFde1fpKCSm1mkkhiSiTEyUBCLi0+Hj5VwxLrsFi0vHFlIcQBiTAIc50yzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tQCG2NaR6JFIqSXXmeiOebj8sF/fdDnW7DxC4jdFl9Y=;
	b=J2jSq3J8yEueJvIcpYajCVePKyjp4cGo43/6Eo/Qvy7PysuOE79fltQY8zvEjqQDFcWp
	 zGly4ZWxLrqESCdnZ3jc/ezdG+HQ/mddwulVTNKcNbqARbiwXldE4LMK4trtqdsBG3svg
	 tByUnixIV1tqiJbsroBVBWu3WKEsMahopsEc86Q6A70wciHDld9zr4ThHfXtduLnw3Mq2
	 8SKusLCbqlxZ8A/D5ElavLx/Io4xkQ2UcN8XqpiULrb7oRe4sH0EI0PLnIhzgypnDS2Fn
	 dMtlyAadQty5eOEytH0zNE2Hm7HFk0tYFdiEVDC2dxq8i5aOvvRyz/dT/uZyUhhzeKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewjQaVCk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E9B606A337;
	Sun, 20 Dec 2026 02:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewjQaVCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C361F000DA;
	Sun, 20 Dec 2026 02:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733145;
	bh=tQCG2NaR6JFIqSXXmeiOebj8sF/fdDnW7DxC4jdFl9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ewjQaVCkWPdNvHSAWG2zi7YmjMfuJIkmSCuUoSwKCcyCoFp2Ch2p2ZmYdDerDJRnZ
	 35trF8fVkZh5WowGl8fhP78njuB8B/wzFHlxlyxZFjgSxGTTc0dVPwUN056pbLuxLA
	 6+CEjEBHy9BETqgMQ/M0zYr7omnF5fRB46uGZmtB6w8fJmqrT3q6fMduyrtSg/+g2n
	 U8Os6icqbvwMFxIraK1bUkJ98tYd6ovV72B9NRcQbkHCBvoytxv4/tGqUzBxlISENz
	 +luDB5q+B1f4FEdodPrtAFqTwmZ101ViH9N9ak6UkT20XXOgaKZdueSpjtXRdd8+yz
	 cYHnojrN8fYxg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org,
	Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH 6.12.y 1/1] io_uring/waitid: return -EAGAIN for a non-blocking pidfd
Date: Sat, 19 Dec 2026 21:18:32 -0500
Message-ID: <2026-12-19-1-daily-reply-0019@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218164734.4152225-2-axboe@kernel.dk>
References: <20261218164734.4152225-2-axboe@kernel.dk>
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

On Fri, Dec 18, 2026 at 04:47:34PM +0000, Jens Axboe wrote:
> Commit c82621eb2c9a00b514a459951609e04843d467bb upstream.
>
> IORING_OP_WAITID on a pidfd opened with PIDFD_NONBLOCK completes at
> once with res 0 and an all-zero siginfo when the child has not changed
> state, although WNOHANG was not requested.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
