Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470305;
	b=rWy438YtnF1eDAmwQ17eVqwzgD4sfERDtSBD3h3ELGq04eWIwLvbHg5UhjCnZ+xokyEJ
	 4vVFCOQy+UDXzZL8XrhnDK1+3ywdqT+W4E7Yr+iEVg1uwmVGtfuNNRyxfNMvlJ9WMkoRn
	 1RqOhueb9WrE4j7AKJRnKPrpNYZxFXcpk1Qjit5bsJLly5JGYKUJZH48vz/50Cbpr6jzP
	 3RPsVldkkyRqSyBnHJQDfQvB7i/MDgFn0t/mCYD83uXa/lufjXpNiVobGbF13l8DHmpDl
	 uJnQFm3Pt7LyTrb1kAnYOqQvVSAKhWHkeRV5CB1VesUaJhEX3Rt9PTXxJqWaGyajZbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470305;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=puQrKb1u9piF2RyocWgA4LsEVMbF75m1F4zWyKZ6Hi8=;
	b=ZblzaJt5Xyh6Nw/aJQ0bTtPlCCmmAbunEhBYSjq0ZpQCejZSRYrPlaf7ab0UZPy9Li/s
	 6qU8hq5LAvqsqtRcJUorperbmGe58bzLGgLQOnJNwmnYmkKS+vEDJjvYSLt7/eCm4pg6D
	 Qvy6SBRsxheckTKj48PhGGTWxCWh3Jt385pZUYMWnKSyoZJ7YNrmGUdcV7uqWgMHFXS6G
	 3kOEcg20jIYKM9ZDaLeeGp1VW22jRlavr/pK5OD3bwBV/vKwyiJwwmoATGsrflud2yYNS
	 ePtVljD1dszS7RMC5fMIXZIZIrpyd1XS3p10q5FwbxPxmJmqT7zfShsKU2I2XrRzpRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Pfm4sMfq;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9747E606A32A
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9747E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Pfm4sMfq
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38692f62b22so354823eec.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470304; x=1798075104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=puQrKb1u9piF2RyocWgA4LsEVMbF75m1F4zWyKZ6Hi8=;
        b=v0wom77S3Zi59j5clq/xV10aQL6SSAMFDJO9d6wXn6+dtf/1lmbbPbeQXBVNyyvyF1
         S4Iwh1az4sEJqHvFHnNhmFkcs0iNtG+/HnWi5Sj34dYOnZDOOC8lBeI6ewF+TbCn7fQd
         X8c5rjviyqE3XKN2dC9g929vtNLAiTrhHa3sfTpDMpj1LNW0dAd3amB7Jt9Q+5JEo1Am
         4MIA1Q/b9c+nzn4d+Lu7u7krT5IBnIMwlnSajXuSBjMmaRVd8tH+9GqecmNRU45sHRjg
         aXAFQXKJX5tTdlafrKUq4L/CE8QxeU3lgUTzY/tr00vNEmIWV8Z4rs5c1lF5hAWilxDk
         yygA==
X-Gm-Message-State: AB4q+uGJq5x48R+yeLYUpwqyEe2zr7RVKJ0enAcYsx3LX11oQrrUmqBK
	WeiBKhhe3SDP2Wh0tE7LM+bdiEj/5yhdSnNgtL98L1hQst3DcFVx14yx2vmUwuPtLZETXI98PHa
	3PXN6b7l5XdfoduRcnYpOg1lnqqp0dxhUI6YUrq8hYCnHrotSPlamgOYwB/Pw3SrRlh8oTkB1i9
	bS0RKnuGVfRSzZzoPHN9AojbTqLv6VnaFh+e6esUGaDN5mnAXCDWKkeIim8lYWYa7XUhvSPyeRq
	mP7/6dWUQZyPtOe
X-Gm-Gg: AZFdTZca4uIkLMkTdu0nb6A7DrSpyxbSrQXblR+iBkMd/2MQ5Gb3Rm2ZfCNiJUpxnY5
	6C7bqMrg+ZRb7b0mkEpYA4CDNpmyjHNbLwcmJQ06QgOJEp9tfYyFr5Yvt8WYh4JgmWO80kmx2Qr
	AQ3VuIaKD5lAHraRmjyjPusjtsXh42Q0pMVz5xW7bAPt9Wj1c1w+3Qf2QtSwW+bQvsi8h4+qW1k
	w33uhsvElFnqkdjwwOvDX1kusvG9Ga6M2EWPvZMVoywnM+dHd0gWHjB0OiJtGSSpcC8p72h5/yC
	rjgrxPUCeIaQFSgeODqzyx52xIvw8FAwO2oilGMReaiv8KMaU+x31ruhTcywGdib1zEp1Q1P7BI
	jaV5U0fu+xOK8mI5moJCsiJ3Np/tLBNrhfuiMocM6jHK9VMuTGWnsLInbjrZrFYZQZ9dHvZ84fi
	USO5v/z5rBStKaOEw4oBDKuVp0hjLfbJeGfq0NNs4bRKRCUqcDMq8=
X-Received: by 2002:a05:693c:87cc:10b0:382:61d0:f375 with SMTP id 5a478bee46e88-38a72598fa4mr122933eec.7.1797470303393;
        Wed, 16 Dec 2026 17:18:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a418b6120sm711749eec.8.2026.12.16.17.18.22
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dafa1ce6so2644166d6.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470302; x=1798075102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=puQrKb1u9piF2RyocWgA4LsEVMbF75m1F4zWyKZ6Hi8=;
        b=Pfm4sMfqK3D2xqGUihP27OFYpVNCN+r10EEq5kz/dCPmUWdcFAZo2+rJOzfAh+8cz5
         eYIfO1MgGmafFuXot4Tr/sGfVj9eQmjTDk8IuQJlAcwZeBUN0gqPATei8JOeHYFK9GTn
         +klwFYcoVGj2ty3MgsdH9LRHraXfo3Cuon/wY=
X-Received: by 2002:ac8:5dd4:0:b0:55f:2515:4a48 with SMTP id d75a77b69052e-56050ae52eemr1090501cf.63.1797470301416;
        Wed, 16 Dec 2026 17:18:21 -0800 (PST)
X-Received: by 2002:ac8:5dd4:0:b0:55f:2515:4a48 with SMTP id d75a77b69052e-56050ae52eemr1089761cf.63.1797470300455;
        Wed, 16 Dec 2026 17:18:20 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm33078501cf.2.2026.12.16.17.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:20 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.12 0/3] tcp: fix __reqsk_free link failure with CONFIG_INET=n
Date: Wed, 16 Dec 2026 17:18:14 -0800
Message-ID: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Please apply these three backports to 6.12.y.

Commit b6e268224cff ("tcp: move __reqsk_free() out of line") moved
__reqsk_free() into the IPv4 stack in 6.12.121. With CONFIG_NET=y
and CONFIG_INET=n, reqsk_fastopen_remove() still calls it through
reqsk_put(), so vmlinux fails to link.

6.12.123-rc1 already includes the reqsk_queue_alloc() move. Patch 1
removes a stale comment so patch 2 applies cleanly. Patch 2 moves
reqsk_fastopen_remove() under CONFIG_INET and patch 3 removes the
now empty net/core/request_sock.c.

With these patches, the failing UML configuration linked and KUnit
reported 360 passes, 43 skips and no failures.

Eric Dumazet (2):
  tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
  net: get rid of net/core/request_sock.c

Kuniyuki Iwashima (1):
  tcp: Remove stale locking comment for TFO.

 net/core/Makefile       |   2 +-
 net/core/request_sock.c | 105 ----------------------------------------
 net/ipv4/tcp_fastopen.c |  86 ++++++++++++++++++++++++++++++++
 3 files changed, 87 insertions(+), 106 deletions(-)
 delete mode 100644 net/core/request_sock.c


base-commit: 8b07409ae2fc334d1930d5c50e72176882a8865a
-- 
2.56.1

