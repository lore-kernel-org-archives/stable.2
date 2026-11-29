Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978828;
	b=ghmi6cmwZL3AUkGAylvWGc4ggqm8MVEA7RtKB8vDhMinbUmpB4Hoem+5FphIQeYUI+8j
	 400QoKekAst0KLzR4nL8r7PeNRfe/n3iARSWhZ3OR9+kbcx7qlzMoRPLlN5MaVYYtXtQR
	 miWwL4uAjV26+x93ezQH9U8v4i3jH+bXPt15y1fWY0xTvi9lsnlGJ6kotbd/8xfNLSTOn
	 27YsHr7LxqFM5RdMu1Y2cUDJgeaWvLddtG+Jw1RcM583WdkjJ3O0/q7CQaQs4GoxVZlyb
	 6L84+rSYqzgja5oifNQpp2vBVMiqAUUE9ktxml3TDYBdu0X08d4bxy5CBs3Z27kAeUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Eo9lPKo9+FPFklP8pC5Bh+zxHZUPsZPAvWkNJyQkhMQ=;
	b=UyhlZPQed4h2dE9/kA2RjgK0XQ6PJPNllFjp3Z1F/CSLlajiF2BQO/ra5vW7y3TGarnf
	 DRvENqoiotAEvIrr4bJaQ1FLjUUahE2cRciAyoLGScZYmfgJy3eRCW7Hzal8j+HEApw5D
	 M017QZJD58iz+1bl6bhJkVMPez1rwkoW9Ja+a/C4EOnsyzLDOOJBT7qw+I/3MUCWdxD2k
	 zt5BYXy4/WTaS+bO45ywarTa76rheQhRqZ5eWjoZ3caiWXYhGxWpgPwYCWlV88nAbPa9R
	 0jRWAYTMxfEl/cZJDnlM97Z5Xt9juPMr9s+406ZgYOCjwDKZo0Zxl3xNpyY+rJ37R3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuJAtzW8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B3C606A323;
	Sun, 29 Nov 2026 19:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuJAtzW8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672801F0089B;
	Sun, 29 Nov 2026 19:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978828;
	bh=Eo9lPKo9+FPFklP8pC5Bh+zxHZUPsZPAvWkNJyQkhMQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FuJAtzW8ar5Q3yc3jG6+jAyrAYC8BwemF1EnDp5sggyFU3ghxeSr801iBmS9Ftw3X
	 aG2bbGjDI4Gcinb24i2otwIDZsSbzerzEcPOQWSBzQ21jyludOkQkgS4l6+0ZXDrOm
	 tbFiuW1BHAGr9nurAhlrtHqcHJeoKI3i9vaZoLsHBR6TTBlKoT8XcMazbMCCL/niih
	 W3wDpAgHSxGw3pICzpe0lbZ+7PePYpnyMQQda0xMT8/z6g13OV7Qend1MPndx+VCmW
	 BNmQMs4FfMJKC2rWLjxl8BJ9C7HZgruGLbHg6gAN6hlbgmV/acZP2YEFFgFV01B1sn
	 smkwq7rC7ChKg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Johan Hovold <johan+linaro@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-usb@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y 0/3] usb: typec: qcom-pmic-typec: fix late probe and debounce teardown
Date: Sun, 29 Nov 2026 13:59:46 -0500
Message-ID: <2026-11-28-1-daily-reply-0019@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-typec-66b-v1-0-6fe3a0983e5e@certik.com>
References: <20261127-typec-66b-v1-0-6fe3a0983e5e@certik.com>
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

> Patch 1 unwinds port startup and TCPM registration on late probe errors.
> Patch 2 blocks new CC debounce work and drains pending work on port stop.
> Patch 3 does the same if port startup fails before the IRQs are enabled.

Queued the series for 6.6, thanks.

-- 
Thanks,
Sasha
