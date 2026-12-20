Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733151;
	b=4L0lOiZDmECdxJMOBaqL/sPivbT19h5UFWoB+Cksae0rT7MIkot5N8Kp0V7qKHldl4g5
	 1KV4umIxy2ILvZoiq8xgSsC2FYsnAJG+UBSSVfTkOrh3u3PLAC22sy63sz+jHSurOtPhb
	 p7i+dA+naWK6ajAtX/CYiKXasUXcnjoMwVV/huAjL5XUIzPs/gd7f00vbsMe9kp9ywzfD
	 sBaNircISvOBWSBnHPfSmOb27pCFfR5RUr5rL7cBKeA9aFTtgU8lkUVylZ7D+IZGRRMMS
	 66+BhBO09OfLnuOUa9AYeMgP0RcYqn24VmY+EjI0/MlfkL4xhfaYtUqG3mZWVOWC5RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SnARYG6T3NpGUjbD/WiFshQB9OemXn2k+zV7TLJTZrQ=;
	b=mBwaGjedwSD/jHqQ0REI8yVompHQlIKNBiOj9fcyghW/mftlTMu50nK5+b4LGiwiBU09
	 VHPOayvvzNQo9EvtvVI8RNSgKgewuAjT9VCB3A/tCAnq7ZzV4SX0ib8UIMvNMXKghYEpO
	 pxZ6B0pEdPmHSoC+Lr0/nu3tQW6EuZ39PQhn2bU7FwXIx8bvyL5W1YM4kqWGb9VFR58Ge
	 ZlWRxCpYwpf1W+NM75dD+A/BZcFjDpufRMjoVREnwMxVg84XGACYHyByh+jr36s0HuU2w
	 jq+X5Z2x1kI8cQKZuUhK5VBqFLY9tYljBRa4QbetA/8ebdtX0yXdDilcbbTWXDer4WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqDJwATc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15633606A332;
	Sun, 20 Dec 2026 02:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqDJwATc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1271F000DB;
	Sun, 20 Dec 2026 02:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733150;
	bh=SnARYG6T3NpGUjbD/WiFshQB9OemXn2k+zV7TLJTZrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QqDJwATccfjBpfHBIP3ekj1VqjdAmuAoyXaB0fZwd9aZm+HNtSRUrqSblVbs7dsl1
	 PHGiUaQGDUw1tFpl9QHBu7+Q7p/f4JSEuiG8eknJxusy3RsdJfb+aDvc2TnyuRK04B
	 NgjqBVaRW0ZZPGMOOyrmhg1Mtg1k+kssWWr+Q1+moQPT9e9TO0yoY2kEYd5B33O8Kk
	 SSpI66N++wnRG8sWSTQgKR146Ji8KVWNdI+2Tzbd6jpNEcLqYart0EnoiMEi9H34U9
	 LYByeQIJ3JUMPSuRddYZ9jGMIQj6xohUNYdX4G7Y5bvlQ540xlSCrvFoxuGR8g155f
	 OUdklnhp8A6Sg==
From: Sasha Levin <sashal@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sasha Levin <sashal@kernel.org>,
	linux-sound@vger.kernel.org,
	broonie@kernel.org,
	Vijendar.Mukunda@amd.com,
	stable@vger.kernel.org,
	=?UTF-8?q?=D0=93=D0=B5=D0=BE=D1=80=D0=B3=D1=96=D0=B9=20=D0=AF=D0=BA=D0=BE=D0=B2=D0=B5=D0=BD=D0=BA=D0=BE?= <realbloodik@gmail.com>
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R G10
Date: Sat, 19 Dec 2026 21:18:37 -0500
Message-ID: <2026-12-19-1-daily-reply-0024@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJP3crWEd20zk4uaEZy+yBbeMdvOG89x+Wxzwbudz2Ze5yfH6A@mail.gmail.com>
References: <CAJP3crWEd20zk4uaEZy+yBbeMdvOG89x+Wxzwbudz2Ze5yfH6A@mail.gmail.com>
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

On Sat, Dec 19, 2026 at 07:11:04AM +0000, Heorhii Yakovenko wrote:
> As that commit was merged without Cc: stable, it would be nice to
> have it backported: on 7.0 the internal DMIC of this laptop does
> not work without it.

Queued for 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
