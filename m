Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936963;
	b=5CzPlOsNdfoU6xUnRR1vY2XrfIlBZjTXxVveWqT+xlb83LuyeQwJsDNlnsEDROHdFYei
	 V4phxQ5X8wlz7gO+X6dg17ChPbWFCrSewIRTUnxHYJFTJCi/GzLcqt+wmo5cZljWwFZ04
	 SoaUJeoM4+HpimHZDzluImYgyQtob5Dv+d3+M7EdUSc3UFi10EzAfQZXStDz019M4Lgxi
	 yImym98/ADoelUaqqKml7Xpx498Uh8DReUBVAziSLoboh82gn/1/n0lsV0wpcId4JDzOv
	 g52fQ1/AX3oaXsXTJMBs4DNWee6nx2m61zaOYrreERhurv87w+gExhYc1JLM9IoRH6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936963;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=or383E4A9GDgMdVu+bTefFCyw8rWcRjnCgZaMz0f4HM=;
	b=vtVo9yzbhf7IMqUOy5/Av5FEAx9Si/EcCfX6rGM+mpzbrBeG6YFFcxnnbBD6JTGojvSH
	 c+9NEUbhhjj1qTmHfPW/fH30QItZXk4yNorY9M4XbrztZwApm6sS3+IQjPZ/v6wX96cfh
	 jME737urNdEctExcR7Ec44B+i4QEGzhLo5NZcPFKIw/0156+EDuYhckX+Rv6lyLgoVGVe
	 IdL+OA9Sol5HKmqXM3o6NxuX9jiZUXDKmKjBK3opKSKjWpiKDwWNuuz1iNLN8mNLfk9u3
	 ezef+SIu9fp/umD2IUVvlHRcCj3Q/8ajTCZHSxclf/87dE3zlJskNHpG4L+Vc5FMcjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=rUWBdUHx;
	arc=none smtp.remote-ip=115.124.28.123
Received: from out28-123.mail.aliyun.com (out28-123.mail.aliyun.com [115.124.28.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67419606A31A;
	Tue, 22 Dec 2026 10:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67419606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=rUWBdUHx
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797936951; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=or383E4A9GDgMdVu+bTefFCyw8rWcRjnCgZaMz0f4HM=;
	b=rUWBdUHxEr5UQ/NFQCIW/MFwugJTCQ6B+9bnRnPFrcZLAs/sZCooXxPVnqCrHoEaYErKRv9kUWLFbtyXVLi9F/uWoIU5vdRLrLc5hTcNQo2q/ctc75M9vHZLo2pURkbqyzajH9nHVS1B4w6Y8H/OwXIAZLbB6ETWwU8c5lJiGHM=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.3401695|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0891812-0.00224781-0.908571;FP=15411308235009357943|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kTXYuT-_1797936950;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTXYuT-_1797936950 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:55:51 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: netdev-bot+sinfo@kernel.org
Cc: Michael Chan <michael.chan@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] net: b44: validate the RX frame length before using it
Date: Tue, 22 Dec 2026 18:55:50 +0800
Message-ID: <20261222105550.2246960-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179792903039.3287.18216470167584096479@kernel.org>
References: <20261222084015.895975-1-liuwb@xiaopeng.com> <179792903039.3287.18216470167584096479@kernel.org>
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

This was found during code inspection/static analysis of b44_rx(), not from a production or syzbot report.

A userspace replica of the RX length handling, run under QEMU, triggers the issue with an RX header length of 3: len -= 4 wraps to 65535 and skb_put() exceeds RX_PKT_BUF_SZ. The patched check drops the frame before the subtraction. No b44 hardware was available for testing.
