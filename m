Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366952;
	b=QdYW+tBxvYFbbZedNoS0lEZrtz5jpPotv5WNkxi3sPNTnLSlwa+Gyf0KjSebNHITgK5X
	 7xphXAIl23IkZ+nyEM9+ANpw9YbKlp58srzSCzsGC7VYBy9IoKt6h+fUwubZcxBiLVdet
	 mghuPHaXJuts5LH+1TBUH4Y7Z2tkJadLIWMkCfHXusLIG00hB0Xu3IsWSxwa3jaZpquQU
	 s8vRWqc0TbEDJDpNyFPdEVV9OOs5xsLpnnVbZUpB9O1BuR4B+GSZY1OCJC03Drcmy/3Td
	 r8wxu2b1K0/knXAVWj/fZBAvuqWRstinNt9WyXeH0OTEA5dXChN/1rEeNe+3gDnAxzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366952;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Toozs8rGMjFIgMeJk485zNZ0oms6oUEpjc2Wc4pTKdg=;
	b=DPjbVCUNveQctBUHIlJwoepOpqDj1pG2fZZEYu1nDFe4Cm9q8gIeKNO6YvU5CssIBMPv
	 syiI8WmV5D78m587+I3uluApjTLIL/6CDuNCObUPtohNpX27l2StGGj/37IsW2H0Ybpyr
	 lnc0l1U2o+ci98sELLbIqqTJ/9Wm6ZSPmDB1obkpaCCPucsxAFYP3mMORZ678ECXqwIxR
	 OoVNxjJiFlhdfzVofoAlBWv2sVRA4VeEE8F6RAo2vgO6vK7hyv/ReY6hhxVjKzghtvk+2
	 5HaFTiZQBr9KqseIFZlsPg+vL0WF6nkj85O93rZJe+3w21Vq01ZN5SGecb9UqOx+yfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEjG7Qf4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD080606A327
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEjG7Qf4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6B21F00936;
	Tue, 15 Dec 2026 20:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366952;
	bh=Toozs8rGMjFIgMeJk485zNZ0oms6oUEpjc2Wc4pTKdg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KEjG7Qf4PT/SXVpIbGDyjSlzXyeFfKAKukd2/6QI+dA3noHGwC8Bml3YpRmQG/IvA
	 vcYTtORg+zOPAW5nxau5lfc5mHAvjDHesNWYIJ7U5PnN9geFO9DUf0Zk45oSxwwTyg
	 6/jcIBVFIKoXPiNRG5TzSmMiR0tsd+wEntcZXvfz7PZoaunPKmdvmstl+YhOc59CyU
	 KxLB2sOIlYWoqfIx+yQubsWlqIsnqWikKqZkbTzjCiXiqkfryEx158zv50oy73OmDb
	 L6EZge6JJzjVejDY3Hcq3PcKrd1Be+0l0j4SIsjCtObVa3M4jOUE62YpAjVf1nZ4Bv
	 X60nMb3rF87Wg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	njavali@marvell.com,
	mkp@kernel.org,
	Sashiko <sashiko-dev@google.com>,
	Laurence Oberman <loberman@redhat.com>
Subject: Re: [PATCH 6.12.y] scsi: qla2xxx: Take the port from ISP control/status
Date: Tue, 15 Dec 2026 15:35:30 -0500
Message-ID: <2026-12-15-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215142912.2570520-1-loberman@redhat.com>
References: <20261215142912.2570520-1-loberman@redhat.com>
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

> [PATCH 6.12.y] scsi: qla2xxx: Take the port from ISP control/status

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
