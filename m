Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756377;
	b=Y3W0vIaFoBEmFqY9otc2P8JcEhhzDofLcGrQwIedDPDy4t7yfLSe6cV8fxLvqd2qvPKg
	 4xFSKi8MFkc1LUQ4iLaoQQjXqr8RgBVNCAmRXzVXY+wUSVReqS7hFEvPSS4Wq0b9ZD4W+
	 XCm6MeQcOROml5EXjGNjE8nWgNlOReUtg+gP6iMK54fSw4dyX9QdimBNEtzX9GrQ6alh+
	 F7dZ74tecOP5FeDWwaQt/zpfunTZD7ECOkFVDHdATVmrxcxb6/O9daYTeTfcOynSrXImm
	 59zuLL/Bze79vFsh8bchQfmUlW+sbJ5vgC+h4kirX6C45BudAelextcRTstLiNajC7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756377;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=TELauMxw9rzMO+5SrN75Sune7i9Quckcv8N7DxPSxbQ=;
	b=PxjhZ7f2lCFoq7PqNHLtJd6lAv0d+QFAJKKpW42U5VZX36S4l22LSBEalb+YbUEw7onp
	 oOOx2hDkrqMVuzGAVlPzTAdauJ5xfVKv7gG9Pj9MurJCwYFrvJPLN7p9dpUbwukbp335B
	 lnp9mAuSAmxz4aDlrogDMgcDjQ/BYPSNAbsrCE8MABLshel5nCkUQWCu9zHA/exaDc8Hb
	 IFWeskh8XqlAckNbth3lVLwSwxP0t6HJfr+bmK17Du7gCqr4ti9q10tWVe3VzJMEop9OL
	 TSXusD27QWa7Pg7NhuWi+ex4yQxL+v1/9vW+0/UO+kaEGtkPQPxPBczHhtOvEuvxf7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gCdkvse3;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB50C606A325;
	Sun, 20 Dec 2026 08:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB50C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gCdkvse3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=TE
	LauMxw9rzMO+5SrN75Sune7i9Quckcv8N7DxPSxbQ=; b=gCdkvse3v7+MNutOw+
	OOygsabVzgzsgwWoqPEoQySD4dIJ0c+RHx85YgvyrKPv9FhgMFfx5vuTpJiYW0Hq
	r1WQis3Q8u4RoceQHPqD2u+0m536wWq4FBDHAaVJYPvjtX6L33V6bqW9eF/KXJOs
	3yzHf6At862OEdMF4/7ksGfCw=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3v9S5lSdrfrsDPw--.6239S2;
	Sun, 20 Dec 2026 16:45:45 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: PrashanthKumar.K.R@amd.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2] net: amd-xgbe: clear skb after freeing on RX error path
Date: Sun, 20 Dec 2026 16:45:43 +0800
Message-ID: <20261220084543.83054-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179751418950.3147.12388514332602945369@kernel.org>
References: <20261214132926.228160-1-zihengw03@163.com> <179751418950.3147.12388514332602945369@kernel.org>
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
X-CM-TRANSID:_____wD3v9S5lSdrfrsDPw--.6239S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XFyfJr17Gry8Jr1Utw4Utwb_yoWkKFXE9a
	4qgwnrtw45JF17AanayrZIqrZrGF4jgry8XrnFqrnrW34rArZ5XF4kGr9Y9F1fJa1ftrZF
	kwsF9r15GwnIvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUHmh7UUUUU==
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Rk4iGsnlblX5AAA3X

On Thu, Dec 17, 2026, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> This isn't a bug, but this paragraph is above the --- line, so it will
> end up in the git history. Could the testing status and the v1/v2 notes
> move below the --- line?
> [...]
> It may also be worth saying in the message that CDA is only set when RX
> hardware timestamping is enabled.

Thanks for the review.  I will move the discovery/testing status and
version notes below the --- line, drop the inaccurate QEMU/KASAN note,
and note that CDA is set when RX hardware timestamping is enabled.

> [Severity: Medium]
> Would it be better to also test packet->errors in the drain check, so
> the context descriptor is consumed in the same iteration as the errored
> frame? The frame would then only reach next_packet after its context
> descriptor, and the save block would not see context_next set for it.

Yes, that is legitimate.  I will respin as v3 to unify error and
packet->errors draining in xgbe_rx_poll() (freeing skb, clearing
skb = NULL, setting error = 1, and jumping to read_again whenever
!last || context_next is set) so the trailing timestamp context
descriptor is drained cleanly too.

Thanks,
Ziheng Wei

pw-bot: cr

