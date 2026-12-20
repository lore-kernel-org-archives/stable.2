Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733152;
	b=333rm5fxm+hP6kF+MeheYIwClbOrBVabBf7ZKLGp1lqvBiRKuTaBpAXHMHvolkIK4fhA
	 O7jpYbpmiemI042xmz1rmSoZ5zA97nSSOHQVlCqFqVaePp5KOjofFVvBtLbpN3Qd0CtLZ
	 uhnldPJmtGbdLa/7leM/Sq5ecxFWk8k59xcR1wbUUT1fhnFpCmNgHBkgtGbYndAYJOx0R
	 GhK2cdSHZ2rZtDBDZN0fsot4kTaPidyg9MM4NpVVdhH1z3xdODAabCVzRc0mrN9x+lB+0
	 i2rR6+XH7vG/lX2CpBWg31hKHvVwPC9EVABgR3NgyU0U7LwCSW+VHLgPym+IOOeyuFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ebLHA5PMPP89f8WElVhtyHHkwHp6b8AaCUPqm+J+kAY=;
	b=oTSWVU14AJGxea9yOr17jzt5WHTgfSuev75Pt2PksHa+nYIzGOY5Vm3jZjxoemhDrp1W
	 rcS5S4ZJGaJcmJY5Llu63f0kbQc9E7g40el6b3TTeuRlbvQ+TiIsL3nfgutzoA47BQJYs
	 NhC16TZDARPf0XRWpyriShPGKYB/lN6yE/oPXrsondutdWYue9p+nP4D6PsO6Sy1AgaoJ
	 ci+MKt+0/kosjwlWXuOIxX9PqSf3yFvq3mOv3rJ4Oz3XwYe7XJuISx+L+Lm85d2D5t2SC
	 IUSkLOAFio9XJmI5MIb1+7/sE3zvU+6XKcj9pyMvQ9Y/7T3WsCGLXU7ih6C8zZuGoMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T/xhOhKy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6195606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/xhOhKy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE3F41F000DB;
	Sun, 20 Dec 2026 02:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733152;
	bh=ebLHA5PMPP89f8WElVhtyHHkwHp6b8AaCUPqm+J+kAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T/xhOhKyOMp/3t7ggn+0+zDWDBsd2xQBt05tyR2uiJzrX1TFH9PoRQ633GRkLgT3G
	 WynIhTTnYOT/A1RedWgTerodFSOTYJe16+HOzntUCWMBNEHOuMrYStbYP0lrLxP8B+
	 Riuyd8qSsMeBnFEmDGRwCgrtSjqAQ9bnkGbz7rsv8yqxUY2O0TQnlQqWFXFrKyluhu
	 kSAYd02Uinwfa7odOynuWxJ5G87W/SH/VCQ4917jcPaLKWG46gOZSSgomLLHqqPM8v
	 wTUTcFxqXDOTIii0kPjQM0BVuBJfw3nH4fHvNF4qxm0LT2FqpVBquYfZ4xYi0q7dJe
	 weP2BocLBrrHw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Rolf Eike Beer <eb@emlix.com>
Subject: Re: [PATCH 6.6] sunrpc: defer rq_argp and rq_resp free until after RCU grace period
Date: Sat, 19 Dec 2026 21:18:39 -0500
Message-ID: <2026-12-19-1-daily-reply-0026@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <Rzqa1-rPS1qTcIymL-oJGw@emlix.com>
References: <Rzqa1-rPS1qTcIymL-oJGw@emlix.com>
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

On Fri, Dec 18, 2026 at 08:08:28AM +0000, Rolf Eike Beer wrote:
> This is the fix for CVE-2026-89545. It had backports to both 6.1 and 6.12,
> but 6.6 was omitted. I suspect it's because of collisions and noone noticed.

6.6 was left out on purpose. The use-after-free needs an RCU reader of
the service threads that dereferences rq_argp, and the only one is the
nfsd netlink rpc_status code from bd9d6a3efa97 ("NFSD: add rpc_status
netlink support"), which came in v6.7. 6.6 does not have it, so the bug
is not reachable there.

That is why it was dropped from the 6.6 queue twice; it was not a
conflict.

-- 
Thanks,
Sasha
