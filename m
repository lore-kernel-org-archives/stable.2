Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419996;
	b=HuPeGu164jRSrhsX4EFrxvpT4EKS3UClxbUw1yUon+xy3Ka6aKSxmQ/5jE++EUgPnC0G
	 Rb4sOX1TKVsO7y7yxb2msMB0xppln30K4mXzVKGTQCwMMFeyEePuI2RXGl/lxZjzLrpwq
	 EIqclVH5pJ0yuSClVnTAcCsNmw8/2Q2ZNiPEwyis3sgSHGtUL+J+xJEfaR/qOvxtKWZ6a
	 +kzms4BXAeX3qMDed28r4Ivfs1JxHz5WV+vbww8EhHMoDYpNzUBSM9qrvnhKTVOWhXB5U
	 R59ofEdL51pzPc/jinH7f+rW5aX4Kj4ipdg1egU/vi9VkHzv1cDFc1LKpjsfBJH7B9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419996;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=xxq4b3OZEkzXQuLnq7zkKVTf6YxmcCoh0BTJ2//UCpc=;
	b=lZlsDij+f6xhqWQdjQi4H82/BP3Ll4Qy3heK3HAw8rgjnBs8rROLTh3BNC2pT59g87AC
	 dRW0ObD+cRTj4Spm/gi6AZqjMjk/fM7LVvb8RwkO3dH0uBf0QJfdostd9mvUemniPsvUo
	 SUfoeFgy5EeEPWmackuafot1s+Ka6LV2zWi1kWcuK4krupuLtxZ9NA2vktaZ/cqd/3COK
	 iRtbBOqLiG8xzF/adHUrNYQCe1or0Ckwq6pfJhL0Nmd+RShBq5Li8a0VLUs8pk1PsfLWL
	 5zjy3Y/Ezd5xd/FdiR261hncIhLkzIuPvyAwsvTP7z6yiFxIbqMQRhgbnwdn4M+m4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0Me7EAwz;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6778E606A322;
	Fri,  4 Dec 2026 21:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6778E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0Me7EAwz
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B236B4E418A0;
	Fri,  4 Dec 2026 21:33:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 87579603C4;
	Fri,  4 Dec 2026 21:33:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FDA811EA0CC9;
	Fri, 04 Dec 2026 22:33:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796419990; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xxq4b3OZEkzXQuLnq7zkKVTf6YxmcCoh0BTJ2//UCpc=;
	b=0Me7EAwzw4SSYyySgznl1xLTwIW5Dl/RYNHkaxMka4W7u5xP9BkiCSBZ6W5Xq0wivHAYsi
	vedlMfnPbQU4iKLJC2NKFcG8O6g2VM4xdKss1+SBTKrFPKzEd1pFCMtH9sgnCUPFAh9KJQ
	hdXr31Dy6euuRbQg1cvsRHSWVxWwZQ5tf1NplwXCqxU/oTVJoi52S9O+RfBmE0Djg2n1Z2
	ij0Eb1KVEDUFwr6lDtYCKDZPZhi0N4eO9yxHw8f86LtRLdKmmRxU+l3lmrnbjwcDoVpD2N
	tq+va5pwQnBY9oH7hm/N94qfTQJ3VxlS1W8k4IsjNb/RuAuGkY+NV5Q0hmfKlQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 David Woodhouse <dwmw2@infradead.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261108-submit-nandsim-page-count-v1-v1-1-63e961cc1dcf@gmail.com>
References: <20261108-submit-nandsim-page-count-v1-v1-1-63e961cc1dcf@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: nandsim: reject unrepresentable page
 counts
Message-Id: <179641998838.1379194.108439945639181004.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:08 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Sun, 08 Nov 2026 15:39:52 -0700, James Hilliard wrote:
> The simulator stores its total page count in an unsigned int and uses
> signed int indices to initialize and free the page array. A device size
> accepted by overridesize can exceed both limits even when the eraseblock
> count is representable. In particular, a power-of-two page count above
> UINT_MAX truncates to zero and reaches a zero-sized allocation.
> 
> Reject page counts above INT_MAX before allocating wear counters or page
> storage. This preserves the full page count and keeps the page-array
> indices representable, while reporting invalid geometry as -EINVAL.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: nandsim: reject unrepresentable page counts
      commit: b1d7586014476ee02fbb2677d75c378eb60b045a

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

