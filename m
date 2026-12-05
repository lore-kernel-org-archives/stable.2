Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474939;
	b=fOmRUhqqqHJnlnwzM8WvK4KUlS2gG2tHIlXbkvN9nufpsDiTU7meh+mTZWMyKXjMs+eI
	 w3DlgbZjTVz9jOOR7QUNbkIR3m2axTu35B572xARM7K1Mpcdrh32N4YnBcaLw3XFknBbk
	 2pJMIyXgfILmq+MdVJCZY12Wpki21lezRMHM3LoV6KqAru7aJuI1CClm2ikfvodd4+h0E
	 br2aOOsNPUE+DBOUSKNew8hgEQ0MQcS0zrvdoa1uE0HbagQxOQYVXH6FI9JqKgr3P7cnB
	 HDNOs0Y9tD0MSxiy6jBk8CvO1ufAhlJ2ITcqcKFzvRGQZ8syD0iBCcY0S9kTgPBYWOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474939;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=w0yeMPWFkhGy4qDPScnxNcDKwvAahlltaIhdgCiroLQ=;
	b=iyu0eXSfhQLktMuwsYPzRSEV8QpfhgrGztr0vy0+elwgQwLv2e25slf7adi7kJC4CnFe
	 LbzQNREPOEAyQDaucESYMRBQESTbYyBrEnCM6I2BQR6PkZbIBt5B4mpiWsUuQ1MLknCPS
	 LFouq1X0N/HxuQ+4ojXoCBkJdpExL2VmqoNpr5wTacZRoQFcRo1cybQ8qxbrkVvlIDO/h
	 zdnlmf9boMzQSsttMFtkjn7OVOXLimTkw6NsAYnwdPlZOwmWvKR1vNZxhA7D6TdUkuR3O
	 lTpJhVYjc3aNY3hVb4sYpr5vcVzdN9jCCcuPekgHVE4pb5Geh8lt/pSiydYYuKGIngg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyPFDo92;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EC1606A680;
	Sat,  5 Dec 2026 12:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyPFDo92
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E08061F00936;
	Sat,  5 Dec 2026 12:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796474939;
	bh=w0yeMPWFkhGy4qDPScnxNcDKwvAahlltaIhdgCiroLQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SyPFDo92RtfGwRa+q/q5/6N3bjH0BkRc0tHuoFEOPXeI8Hpu2k95zuwLU1q2hpT/i
	 k7yVDmBM2FsvD7bzRFw9r1hQ4GCFKzFZryXR/xseIOa/l93L6MocheQFizWpmIDp7L
	 87XI37QFpad3SovGsthxwW0ZMaq5hkG3SKQ1evyXF/ceTHV+pU99DFddOD4cTQ5ohc
	 IMgOMuM5XtPAlv8iQSPafgOwivpxlM3dFv15EG+5LIvJfN8yM3AerWMq0pmJi2O/av
	 GF7y7QLqilB5pDJyrtTumI/xqUeIlLbJgn6OZUEAI7IcFf0F9uknYq+zSogycGtOfj
	 +Y+mqz09B8qpA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Jason@zx2c4.com,
	Jakub Kicinski <kuba@kernel.org>,
	wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] wireguard: device: use exit_rtnl callback instead of manual rtnl_lock in pre_exit
Date: Sat,  5 Dec 2026 07:48:49 -0500
Message-ID: <2026-12-04-2-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204-wg-exitrtnl-66-v1-1-3cd293142574@certik.com>
References: <20261204-wg-exitrtnl-66-v1-1-3cd293142574@certik.com>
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

> commit 60a25ef8dacb3566b1a8c4de00572a498e2a3bf9 upstream.
>
> wg_netns_pre_exit() manually acquires rtnl_lock() inside the
> pernet .pre_exit callback.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
