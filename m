Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533468;
	b=sPRmYIOJtdSXlf3AVky7rXtrI56peRMjnBVK+9eVRx5PzEAHLlLQ+rpdK9PCdy3CWZbc
	 ekTevy7elxsd6s7t0u49/A6ZYOeIBzXV6rzV99auvFYSDgvQdh2LeZUzfNgJkv6FJtUSi
	 mUms4DujN2XsSHzVe/YHnqiJYfVw/t7kedNqRnZof6+Jkw1ASYRsJCvY2JUcB+x44f+wh
	 CAbSt/XgCxDGkKBZCOD/oXlFDLuoEwYuFLVE7kdFlQ+zMbm2VAWlTY9pvteMze6fHbCKa
	 7fbPVwWaeONhnRMLX9r069Vw8CPu8C5/kpbRN+rzzYmQf1lJZVxi+LFlRzzrSjbMVMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533468;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Xyw03eKRUL+E1h8SXba5cHG7Z8VX2l9S9z1/UiTCOg0=;
	b=BJ2aLPMTPH5uFTWksvCAkbzpYmiMAVnKJRkxPewajcqkivzNHJ9y0nK0//R7qEeb1qjr
	 YosFF36c4Qu0pX0EG5cb+dRc9o9BS76QiDOHG++a4IEs6ZY/EbOf1qAHFhno6BH0+K806
	 PdZA3dLkfEgTWUN5Bbn6405LLQFlvDFVFSYKykvgtdij7vvqvMyN/Zd6Jj946FiQcf+x6
	 zDehvqeAgoBV5o3qHkg9P6LvjsdxxKVa5CJ952+wQ/ZdLttuWIz5UBbaQGlmf8TtgD0Xf
	 EwLHREYqUShE8BAu28kfgSRsr1HB/mBU9urD+Xpxn1TLz0DCM16sLfp0t0D7AF6YY8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aGMiuftH;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6229E606A31F;
	Tue, 29 Dec 2026 08:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6229E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aGMiuftH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=Xyw03eKRUL+E1h8SXba5cHG7Z8VX2l9S9z1/UiTCOg0=;
	b=aGMiuftHidsTkNsMH5b7nR84p7zUqVl74rrUv2ebcz9PlQo921RcAONLk+lp75
	VdqH8iMagn0GhAQ0koLkcdQ0+dVnLEQKtRSbKosFSH0IyM2R+dFhrz+oQGEjtzb6
	2K+Xljx3vfMLpvTRqQinBV9BD7/j/+0ccbtBhEpWFlQ8c=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDHpBAScTNrbFdvSA--.38914S2;
	Tue, 29 Dec 2026 16:36:35 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: Aleksander Lobakin <aleksander.lobakin@intel.com>,
	"Anthony L . Nguyen" <anthony.l.nguyen@intel.com>,
	Przemyslaw Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] libie: clear FW log state on init failure and deinit
Date: Tue, 29 Dec 2026 16:36:34 +0800
Message-ID: <20261229083634.2225025-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179844934408.179043.6308138078126940335@kernel.org>
References: <20261224090543.230473-1-junlin_0118@163.com> <179844934408.179043.6308138078126940335@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDHpBAScTNrbFdvSA--.38914S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GrWftr43uw43WF1UtF43Wrg_yoW3ZFX_ur
	ykZr48W398WF4DX3WrGr45uwnrKrWUZrn5Z3y0gr1fGrW8A395uFZY934SyF4rG34xZry5
	A34fZw45J34IvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0xHU3UUUUU==
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3BMIm2szcRNIvQAA3T

On Mon, 28 Dec 2026 09:15:44 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] The fix is incomplete for the 'deinit -> failed re-init ->
>   deinit' sequence that the commit message claims to close.
> - [High] The new NULL/size check in libie_get_fwlog_data() does not make
>   the event path safe against teardown.
> - [Medium] The new guard in libie_get_fwlog_data() treats a non-NULL
>   ring.rings and a non-zero ring.size as 'initialized', but…

Thanks for checking this. I looked at the ice_init_hw() unwind path and
the ring lifetime/locking across libie, ice, and ixgbe, and those
points are right. Addressing them properly would take a larger refactor
across all three drivers, which I cannot test on real Intel hardware.

Please drop this patch.

Best regards,
Junlin

pw-bot: rejected

