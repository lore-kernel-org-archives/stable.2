Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105751;
	b=n5LNTWJc+nHiWtD/sWg8VvDjemMND3HGHbKlA/Qvv3jT3cSuojbJRXi+PFPC55ZkHm7a
	 w4roibx6z6CAmyC9A1ekMa6vdVElHfHjnndWh9FzfBiIrCsc1ttrtYIOsWr3mKpx0ZASN
	 ojGCTMU4CKdJGXItBVrB+h6kErae19UwLrYKCnPNNAzKLyeMgFCZWluTVSkWe8sX/aMoz
	 4n6lHy96B5VjoZW+6Jxrv1mhBmjzSLQYR4XECEpRQIL4HgjfiYsJ6fmTXWZbRkigGJ3+e
	 OFCuG2gfcBpMXY17wLUN9cBLh+ObD2MYbJNx2I+gPS1nd01csWOgZG1i/tC0E45dXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=baqNrBxKzjRgczxH8bn/oXAlywYUmSieEcOTYP5ffqU=;
	b=o+RNXzeZfKcHe0Muq+dF+hOT/pMU+Q+TzQMhqRGUrcAPG7Jrp/fObymkLOzA3n3LOHp6
	 dfrXB1AhDbHFCpIO8Brbwth80CfK5N5PPHstzEkySoq1hC+BE6UoUX0ZKNoODU6zeZBCt
	 QRuyFSPKNe6YcHlnj0ylLunW74MEwsQjwKol0JzOpShs51WlNXQMooXNdkt+OUrw6JQXb
	 ksfR9lAGaUSh5FRRF9LDjxQpfQ2AiPGkTYhloK9Kfcg81LhyYOz9dZugWCq/A99fFhJzQ
	 e3kGihR4CKqVcJUfwaic7sxrxe+HS8+VSlLdE2m9uODQGpMk5t4jqXUN4+10sPYANLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="owQgZJl/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4A5606A684;
	Sat, 12 Dec 2026 20:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owQgZJl/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE7F1F0156A;
	Sat, 12 Dec 2026 20:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105751;
	bh=baqNrBxKzjRgczxH8bn/oXAlywYUmSieEcOTYP5ffqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=owQgZJl//P3ATfxhE3jrsAbzi0mestJL+7qHg98Nm4oO+ROG6ftRtkXDVXHhshiAQ
	 DKeKi4NlGwJbeVC9MBuYxLkBdZbc/7rlEcJKZmyU4ut0I6tkh/lSVSY29svS6Ti0c/
	 8O4VbjjEJGaYdNEYRDDffak5qNiu6J/cLKMo3Ox1TBUF/L4mjI2UU1UX0oZNKEM5ob
	 7GnihY5NYSg5eptjN3udsHcrsVx5kUgj+M7GZGt5EprK0PTwfmSLcZoc4djmYbwYpV
	 asv5Of6vPwsS8DYaNU8SlOQmaa6GNCoDfK2d4BpwgXBwi1w1Hk0xxAkgyjt+tvnDQq
	 lR8p62LwgrRbw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] firmware: arm_scmi: Roll back partial protocol table registration
Date: Sat, 12 Dec 2026 15:02:03 -0500
Message-ID: <2026-12-12-1-daily-reply-0019@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-scmi-61-v1-1-554a2aa1fa3f@certik.com>
References: <20261212-scmi-61-v1-1-554a2aa1fa3f@certik.com>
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

> [PATCH 6.1.y] firmware: arm_scmi: Roll back partial protocol table registration
>
> commit 2224b622260ba590ab56ea1585d6bf7610be25b2 upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
