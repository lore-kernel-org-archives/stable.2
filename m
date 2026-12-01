Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113144;
	b=ObHo0eCocefXsBWPn20lOtjDf4m4ZcodOnv62fUSgINmfMBkxUWe0Gplam6eJK2C01bj
	 NvqLshuU0YEpYnUr/6qeT2Fy4ooPeZwMoKS1FHn0iHUFZXwik1BgpbJreNraT1mMMD7kJ
	 LUtw+dWqgaSv/MVwP+qb4451V2LSjEGcLLTG9RNS6owl/TU6WSbrZNK4du1kYVjiZ1gT+
	 4ujxEp8DGxDlEMhvjiTlQCecQ/Q7DuYdWwFHqyIk711jmOmc5Tx41xKf7CwSyXhVFxq3C
	 XuNae0/9aZ5q5P2RE6mPdU5u+bS9b93/mE37gqmUI5vCaSUNXVTA5MM3HJUxRTCqvqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=s1v+JzS0hSGlRXFOg849JjGbpK32q/Md62xMpKksvoc=;
	b=NoCqRSquaHs+xfQkYjxyFZ2BsBGSNxqUIXTJ7Q2WFrVI7R4Gg+IAh1lSzViw6VXXIFQl
	 A22tIS7VGPreV88fhdrwq0CJwx9BCzSO8TwH3l0UF8QJg3z0cfMPzPsxA7YQ1wDKvj4Lo
	 C73llX/V11pWjYOWxqFRpEUHws9fDTxrpSo5BeM25+Hl0w4fA2biElB3Irs58+Ho6rh0Z
	 5VxRKOAxSy3o7PQZ/KpjzIkq6HurcAIE3wF+8IgwY5KdDW6ZnBlGgQWqj9q6UL9qJ0HNu
	 rW5k1REtZ8OwFCLFoBiNZAXM2UvgMklCUS5yVFyF/y8S/7LSZHHDCUmSFFyY/0sdIMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DsB6KlGI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B1A606A334;
	Tue,  1 Dec 2026 08:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05B1A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DsB6KlGI
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9E3922020FE;
	Tue, 01 Dec 2026 09:18:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=s1v+JzS0hSGlRXFOg849JjGbpK32q/Md62xMpKksvoc=;
	b=DsB6KlGIxfp7Fi1Olik75FLi47fk/GZLvsKW2yBQdrYjYu/fbmTz5Ze+a9fisM92yt8Nzy
	MW4G/wDTALQYZSZ/yvd/uxmg5wxOiCOcCEOgaMtBDgspGDVleA3/AMr0KGUI4XSzWAAm6e
	RxSmQg9XIs2iUAwbe0Pos6a1PyzC2ntnq6yn72OcpEDcTzZGhcizjRepPV/rMtj5YLDQJO
	iCa+7tPX4Y/48lwd/FwRm0JT251vlh9TbPxA9f/eUoxjTD9otQ85avfnqXSYZqCj0JKY6n
	0yUf+VQVZOW0G7ksj08AFlcUojqAFn0fVjeRpov0l1o1r54JIXcGzMiRzPVWWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=s1v+JzS0hSGlRXFOg849JjGbpK32q/Md62xMpKksvoc=;
	b=aXf/zD4WpnU/pzV4yA5NFh4QB/3mnDlDM6mi8x75D/HfyRA6ydhPdcobohyU/ueLZEB80J
	x+XhL83ov22DUrIjcBkdoz5DwgAsbiO11HqqpPFPUmtZQ33GLUwG96irncvJbtD90CYrGU
	7IQ2t+4n7Xpd1e+U0tkAuay2tXZH5tZw8jWpVv3G6I1o/TBxIY3wOGvpwnceI7UwsqDX3/
	PxGcJa6wKkrR4FhQR39dcwPQv5clsnJQmVx9evma+DJMqWqpOVzEmSjTtzKCmQEcFzzJVc
	0Jnf4MRpbEWWaK+sESHhflWGJL0cFNzC7mgZWp0NYkDJYOWHhnC3Ms+InfNX0Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796113139; a=rsa-sha256;
	cv=none;
	b=LnaPJo1Q485nFdWgi7Ba5VmW4z0zc+ftwP7yzcXqln0b5S7ofGxiYFxjkAM4RNhOjA21Fr
	DUx5XFHcdsLg1SbDD5LtIvYStzGp0w/hOEAIyArLjgxp3Uw/afCnRQxGxlyWEB/Ly/PIfE
	MViypzmapQ/JUD57dY0evoX7YwP3VW4cfRGxIoEBgCeBCA8aJ4h4nhJeLeNRNIpb4ZGfM1
	PO2etgGx9wkKvpd24DwGgS+sTB0N2me7XEwLHc64RtSULOTs8AdqOZikxRVdpSzOHGkpiH
	t5Z3vecINMZPNJfbuMfhAL+eCp7Xe7mO3d0vTtPUmj1ZmR+Do8c1qfBgrYnUzQ==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 921B23803AE; Tue, 01 Dec 2026 09:18:59 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Subject: [PATCH can 0/2] can: j1939: fixes for net
Date: Tue, 01 Dec 2026 09:18:57 +0100
Message-Id: <20261201-ore-j1939-fixes-2026-11-30-v1-0-a40cb7bf9569@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAPGCDmsC/x2MwQrCMBBEf6Xs2YFsgqXxV8RDmq42HraSFRFK/
 93E47yZeTuZ1CJGl2GnKp9iZdMW+DRQXpM+BGVpmbzzI3vH2KrgyTFE3MtXDL0AM4JD8Cku45S
 nwGdqgleV/6b9r5ST0q3BOZlgrknz2r0qb3REx/EDnqRU4owAAAA=
X-Change-ID: 20261201-ore-j1939-fixes-2026-11-30-32a9d68c8315
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Piyus Kedia <piyus@iiitd.ac.in>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, stable@vger.kernel.org, 
 Kapil Vaswani <kapil@presceralabs.ai>, Hui Peng <benquike@gmail.com>
X-Mailer: b4 0.14.2

Hi Marc,

please take these j1939 fixes for net. I reviewed both on linux-can.

---
Hui Peng (1):
      can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()

Piyus Kedia (1):
      can: j1939: do not pass a NULL skb to the socket layer

 net/can/j1939/socket.c    |  2 +-
 net/can/j1939/transport.c | 14 +++++++++++---
 2 files changed, 12 insertions(+), 4 deletions(-)
---
base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
change-id: 20261201-ore-j1939-fixes-2026-11-30-32a9d68c8315

Best regards,
-- 
Oleksij Rempel <o.rempel@pengutronix.de>

