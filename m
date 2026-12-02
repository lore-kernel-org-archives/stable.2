Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227012;
	b=lSpEMfEbKe2/GS0Uv9UNEeXdxkwA15GN2YndKVx8gLtS0vdO/LLA0BaU6cMWTDY4yTe5
	 BOeEbd3V8F4mi8Mhw/WeU7PP5Q5voSD5sJWENgW0ZeV6TCUunw4f6o2rAfA35VjQh4h23
	 Mh2jxX4XgNL0/uEXp6e6hYYMlU/Zgx6iIDzPrwW7L1EYp42OzhDSNdoSHjXfyxp8IWLyy
	 xnsYdOlez3xCKG0pw75lT+cpxAa87njyrYZ4F/kVSSqYQsc/XX+kr1TSlxjHGQ8PMpYae
	 IvqAR6bFZZviSgb7zZIW4pQAPv5DyUrkKdlGIQNBM22IZBGKF+soCm2fqh67CjV+ysw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227012;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=K8RxIJ7LaoJGx8xrq0Dtsj3lqDlfpfRe9U+70SHcnUQ=;
	b=W1E1bGw7YOiXa64jWy/pdvSF0ODzRylFVCmHONJlywf7PvLj77WPSZUQ++Jwk/tGL/Wa
	 m6Obu7X/b/OJ1+SPsVzs7y8Si0KJsDgRqw88geLQzRC0bl7gTo2IImT7wzj9k4+F0uIx7
	 laZY7K4Wy8RPPq33ngADeHpfFB8kmY9n3kJ2blYIqvpvhb0gj8ospdbhqeuN1dzWLw6Qm
	 7h9h7OR0Q6tHEgyD4s8/2Kno3OhdAJDnzh2EbCxGSLHxGz7sioBr5UNKgkm66xmSjlb+8
	 304k7+7HUthxvYmwVrabuQQ+IWimV6tkq2+y+52n8vx6JLu6wFcFg2YCdQQND3qFixg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZkMTVUo4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92041606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZkMTVUo4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227012;
	b=PAMlS55u6JgHnR4rMQx0sD/+5YgsFZ7dO0llvXFbovzh0DDHna6zgt8Kowl2nda0dZut
	 lRtoplJKXHPIhbXuqodUyrehmzNTOcaXf+Dh+eGBDSczd984T2bJ2TRulhWBNMWoV+GcB
	 lC/zopti1PxQKrkP6bx7HIYBdGacw6FLz9OXfP44gEp74ZwvAW+/A8LJyDOqmVL2IO/o1
	 YewAr2JsAJHKzZttvd7bFQpPLPX4YKgbwUANHe8ePcRjmtnMhViluABeVKFDOZh8Mt5pJ
	 ngeNCke1TH6OwRWcKx/1umLLxByPg/b+9wqco9rZcrH8/GKv6L451PLYC7zT/p5B3sQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227012;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=K8RxIJ7LaoJGx8xrq0Dtsj3lqDlfpfRe9U+70SHcnUQ=;
	b=GqYKPRU3b96qfqSqdjocoWBTAGfolWBN+q1AFlPzI0Gf0s4kh3yY+I5CjQCYRdwiURle
	 rhTV7Jq2XKLqMYUDZiF8f+KYBwJbv1tnC8WoGt0Oq+1PY0ITG8QamBtyY4W7cSc1v0YX5
	 IYKhnhulcJ6hmQgWiadwCkpiTnmmSeF0Fo9rWnbbPtBr8RKBpjchW2TGpiFI8clcjErsS
	 FOJ//+o3kZNwt6TJuWQdJ/wJIGLbm/6TpoqVOnBo3cQ9y7PoDxtP/RsOzMKBHBVTEe8Ln
	 doKRmI0yAdGL6nrEp4oSJr2yDs+qcpm6wEJl5eN4kchwqHzwj/ORK04YEb7rpVLDRRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8864D1F00896;
	Wed,  2 Dec 2026 15:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227012;
	bh=K8RxIJ7LaoJGx8xrq0Dtsj3lqDlfpfRe9U+70SHcnUQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZkMTVUo47ri79WT0lAOGkDCCUMK60F+ebxWKlw+oCQr/qrOI5Hz/JKM9p4A28DlWZ
	 o/kRyzIzm0r3WHFcBxiCOV87NBsldFWRcMYpQLFrCNcULS19RGfBvXKoIwY+cNWaXq
	 ciS8wTxzvT/DnYZUYJX2hL8KYY5+7+GVDK6AzMWvvK5BhDDwjUQkEcjIvJqYMl5eDA
	 KmgEIakLg2mvRQ6+wxIQPU42KWFn7iuO5BQRHZjLnfmm6TwZkkJ42bPg069R4Yzm/A
	 Lej/d/fHaST4N8yurrlAUNANhrtPPYAf+J7/2lECOTuNtjsUfK2+uegqhIpPKr1mgm
	 zDjdmgaiY4fNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC7864F4DB;
	Wed,  2 Dec 2026 15:56:50 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Subject: [PATCH 7.3.y 0/3] nvme-tcp: consume TLS records without
 application data on a live queue
Date: Wed, 02 Dec 2026 10:56:00 -0500
Message-Id: <20261202-live-stable-7-3-v1-0-a1c81558f118@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqCQBBFf0XucyPuLmj1K9HDaLM1IRo7JoX47
 635cuFcOGeBSVIxnIsFSWY1HYcM7lCge/BwF9JbZvjK1y4P9ToL2cRtL9RQIMfsjtUp+hgY2Xo
 lifr5Fy9oylB+cd1ve7dP6aathnX9AXDTQ4h6AAAA
X-Change-ID: 20261202-live-stable-7-3-1aa1809f2f3a
To: stable@vger.kernel.org
Cc: kbusch@kernel.org, sagi@grimberg.me, hch@lst.de, 
 martin.nvme.dev@gmail.com, hare@kernel.org, linux-nvme@lists.infradead.org, 
 axboe@kernel.dk
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227010; l=976;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=6UrYv+Cuo6Q+WKiAWSJETa4r8l9av7rHSyIgWq3Ngts=;
 b=zcFRolJD86Pvp471jmLeogQU2tZU5vfWZYjuAU/TQ9x6+u2CGIrIecH97bWpoh51njLyHpdjk
 cn0AnzI1qBPCFMIBQmnD09qFL03jkg4PzNwouXan+9AUwFYufIkNNyt
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
Reply-To: martin.nvme.dev@gmail.com

Backport of the three patches that failed to apply to 7.3-stable
(FAILED mails of 2026-12-02). Patch 1 had a context conflict next to
nvme_tcp_cpu_queues. Patches 2 and 3 then apply cleanly.

Tested on v7.3.7 with records injected on a live TLS queue:
NewSessionTickets, close_notify and a warning alert no longer start
error recovery, and the data read back matches. A fatal alert and a
KeyUpdate still start error recovery, as upstream.

---
Martin Belanger (3):
      nvme-tcp: use an aligned buffer for the TLS record type
      nvme-tcp: move the TLS record read loop into a helper
      nvme-tcp: consume TLS records without application data

 drivers/nvme/host/tcp.c | 170 ++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 136 insertions(+), 34 deletions(-)
---
base-commit: c75c928bb4af01748aa107d9fb254e7ac79c49a9
change-id: 20261202-live-stable-7-3-1aa1809f2f3a

Best regards,
--  
Martin Belanger <martin.nvme.dev@gmail.com>


