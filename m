Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937087;
	b=fYG5nHgIaeWWT+uSB5MO0fqgx7rbTUsT3cEqDCpXsxml7scWa/WnpPIbeKRzYiqaxc4R
	 gdXLlvwlFsrJmnAQpG4RWfU0EDs0kgpzqQLTvPXMCu+TzsmrVFLwVOydspUHzFPj5R60C
	 pF2CYBLikbIUntWFhDSTXpEwyHMuEdYyPyBkxlGRR3Igrq49p+yBgtOzbdeqq20RKo9OY
	 sdn1L6ZrwJND+Lx7x0d5MPZMMa9Q3LVdskcQt890bz/jn6anfjK3/Krq+/pkuBDaMB+J5
	 wEAuw5fzevuZ55EmszsaAvESRc2hX4jdmRC1vvQ0rcvoCnakE1qeFAnsTMjRjo5SJPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937087;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=V3k3pKkbV+OToNSWhSyo8ExSZ1EWsaxMt9X5VyI2YMU=;
	b=bkeU9IX/TVcvfcQ41SuhDcXw1rHLwgiej1VgauZHw/3mUTwYGHQADWNEjwcRk78e1Za9
	 TQmmE5zrzBQbL4v2yynSmu2Fnvx4zHKxbJh9DtWpIS1xZDQndBQ5O/qxgNfFgnPxPYsy0
	 MciOaNYgHUNGHldINLZjaskG3vQd5tj7wyvMXmwKCXjG01CZNKC4mbZ41np/D+11U5ZfP
	 Rk7CRhCesRQsRrxL+l3TFzJOWaIScEv9qSl1ASmqaDg2Lvfl8tzB3d4hIa66fuR/Fnnah
	 A7DVxeeJuOU7wG0IYwUlx6G6WEjPo32tauIw3RMq66Az8u72hm2sdULqDqDanoUWnLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=K7uVKDON;
	arc=none smtp.remote-ip=115.124.28.193
Received: from out28-193.mail.aliyun.com (out28-193.mail.aliyun.com [115.124.28.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C72606A31A;
	Tue, 22 Dec 2026 10:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=K7uVKDON
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797937074; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=V3k3pKkbV+OToNSWhSyo8ExSZ1EWsaxMt9X5VyI2YMU=;
	b=K7uVKDON0D1HhSmFdc7Ztahxcjm7W7coVal611ajw8CAXTl+VI/mD6URSlCkhIzC/qrp+8cvYy24EZbkp22Nxwsj6HQKOfRNr5Adwgmifahym624mvprmBgGkC1hEMVl341KyZFgtNstileLzVnh56ARi3Ei/C6ZP8g/2j3T2Y0=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2288866|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0292662-5.53496e-05-0.970678;FP=16696628445301484899|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=13;RT=13;SR=0;TI=SMTPD_---.kTa.O2O_1797937071;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTa.O2O_1797937071 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:57:54 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: netdev-bot+sinfo@kernel.org
Cc: Sudarsana Kalluru <skalluru@marvell.com>,
	Manish Chopra <manishc@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Yaniv Rosner <yanivr@broadcom.com>,
	Vladislav Zolotarov <vladz@broadcom.com>,
	Eilon Greenstein <eilong@broadcom.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] net: bnx2x: split SFP eeprom reads at 16-byte block boundaries
Date: Tue, 22 Dec 2026 18:57:51 +0800
Message-ID: <20261222105751.2265355-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179793143348.3287.2619105145348287401@kernel.org>
References: <20261222091826.1279787-1-liuwb@xiaopeng.com> <179793143348.3287.2619105145348287401@kernel.org>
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

This was found during code inspection/static analysis of bnx2x_warpcore_read_sfp_module_eeprom(), not from a production or syzbot report.

A userspace replica run under QEMU triggers the out-of-bounds stack read with addr=3 and byte_cnt=16 (reads data_array[3..18]); through the ethtool path, offset=1 len=16 previously crossed the aligned block. The patched wrapper splits the transfer at the aligned block boundary (15+1), while the lower-level check remains as a guard. No bnx2x hardware was available for testing.
