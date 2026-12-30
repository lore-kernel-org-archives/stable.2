Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663517;
	b=1wF1/gB087LgkiUroh7IEHphLPTPzHnQrUAOjoJbuVgceej+f7n5WEECIHD3EvJlo/wr
	 4lIqV1HvBqiK2Y8O/V8Wg0JbC1CuBlTrdVPzgj+/eUMd37brtt5OiSMgWtlSznyvNQrdk
	 aWqAFJXc2DXM7vlmgUkTRlki+1vdVNUu6jvdBiNk6QyGpJFJosjXv3HxJJ6frK8JKXJl2
	 LGXK8hQ/nlo3rpdTJEncGX4GwLvghfyf+fKTTUspfjl86e6XuVXpvrD6neBVctbofui83
	 +l0nRsiQjm8N4HDmCs4ptaFUVd/jos//Pbxudn5IzXItxrV9YPhph1FloZ141Oc9Rxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663517;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X5PUey4Ddj5fRAh1IxsuRAXCXKjfSRejY2+Onno7GQ0=;
	b=xDvZHnQF/WD5OpoCnLmpqC4Xy4Xc3UKBe8naOg8y53lNMiTHv4LauqFseQZX2NUqsTv2
	 eXtpNLbc10dthTSKgQYK9afA4PVMSA+jmF/5DJcDYQbOhgQrFJE+wikzJOopiwnoBhkHp
	 xPGDasSDbKxzVpdHXt3y5DcoUMoIdSwendJwKK8fsR8jEaahNJIAt4Jt5OVlTbjtAcbsB
	 Ff3bovzvlv3aFFD/HMVtEMpitKWgEeKO/boxQ2xjFOGFi01OoZfQcxUgShCsjR3lhWcaw
	 zS/ANsR39j+bM6X6uptFYPIaZQxbQ7+qotXVU8uEx0haMeYN8k3BAUbTbBuw0feEZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amWRe7eB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57626606A688;
	Wed, 30 Dec 2026 20:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amWRe7eB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA6D1F000DC;
	Wed, 30 Dec 2026 20:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663516;
	bh=X5PUey4Ddj5fRAh1IxsuRAXCXKjfSRejY2+Onno7GQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=amWRe7eBcsLtb15Yab4hqGDpeBH/HXCtfz7ZKEmOysMUD/pPXN+dZLPWpE716EQK2
	 RYUyc5i+vbZUlQbSy2mIpS9IHOee8g9L13ZCgJfK0xjKP4Ie+KI1h1c3+NuvZ3XLVq
	 +ffHm5v80bcym/gxNP7YshEH9mlDZntXanOY/Uxcq9Wh2+R9LAoDO6TtjaiE1osy/f
	 roBf86rYCV+7lh7N3PyP+1oWxet3Z2lzEqHfpcV6PTnOAoPTN47esaw5kMlqGv17u/
	 c2ZBGy1dEsi3HndN+SwkwH6RiYCT6a+TAu71RlvZ/929eMWRCFxLIr5KGQGaFkLB98
	 xvTzrT6hpCDXA==
From: Sasha Levin <sashal@kernel.org>
To: liu1298662399@gmail.com,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	doruk@0sec.ai,
	andrew+netdev@lunn.ch,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH 6.1.y] net: usb: ipheth: fix carrier_work UAF on disconnect
Date: Wed, 30 Dec 2026 15:44:44 -0500
Message-ID: <2026-12-30-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <nh-34c4c517-9b38-4700-b8a7-8d6c1a65c5d9@google.com>
References: <nh-34c4c517-9b38-4700-b8a7-8d6c1a65c5d9@google.com>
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

On Mon, Dec 28, 2026 at 12:01:47PM -0500, Jiawen Liu wrote:
> [ Upstream commit fde39b8a521780391fb4e5bda2c0aa4928947f12 ]

Queued for 6.1 with the wrapped Fixes: line joined, thanks.

-- 
Thanks,
Sasha
