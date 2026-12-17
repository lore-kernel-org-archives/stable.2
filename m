Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470325;
	b=ahfPBTpDf6zEiJEwnVk1LMNtAjhER6lL2DoyDXpYGSyMGFFOySkf90fdg47WxzT/jfP5
	 0ucNUvIE76/HRL2Jt3A0w6ZJwe+k0BjGUd69giP37/+g73f1ogVZ4yR8XV8nv6pKoG6n5
	 715yjk211Ju9i5sR2qzj1/W0PE+me+t5tPZxC5P2zRrWy1MCJkCvxcz1PW42no2fl3HdB
	 U/R/3yJbluF2zA1okw6pwq+gkKgkYcp+jKwmHx+r2dIz1/S8PPNLXJSCMm6EbzPQQNi7s
	 bf+Z9jpXyysKrs6R3rqJgbj0H0ExRgd4SWU87G7T9P7/uj8IV0YkHgDsNBDqUH94Yuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470325;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=IYu5CpAhIlRoRqTMGZ/C2q2AcCpzgg/5bRdUlH4yG/g=;
	b=sJ46D9tigyhpiLYAlfp0d5ftrxTUrcOfbUTGhkxb4O9FjcspfDQGzSPOrfW9+uUhKCsv
	 GsmqPJ4ORuWpVwWI34tdF9KXnDrWy2ijQkesEseiO9YJis6UMiFaRYJqXeywSTiUdrOFy
	 OivOvR05MFCwa6uJVE3LIOAIdBbtklgEM3dE1317osJhF0B3LohXPU4H9vCdWuPGqebwx
	 pIxDR9TMttufJf4Op5t3+xJMqfg0TKWD68PIUbzwHo8WmOpMZrB3Vp2jR59eXVbh+rOF1
	 BsKK9jnEUHtzhc8EagCDycl2o4BXAMhoEc2aCEs+ZoaBz8fKrzaC31WcKubLvNESYwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WFkBzi8g;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D4C606A32A
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D4C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WFkBzi8g
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-386d1859e1cso143340eec.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470324; x=1798075124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IYu5CpAhIlRoRqTMGZ/C2q2AcCpzgg/5bRdUlH4yG/g=;
        b=JOPtreOG9pMYEPW3lkuhEXvbDm0MEtMlUJhRPXwJgdvHy/GhG+dvqjVaDfusX2RQ83
         oaU5g5ajsrpaDujE5OEqX2CAlsLCAa8q6sAFqBBOZE4Q/5AddEJ7sP226c7umc3AALlt
         tTyYha8eIb2XCPOlk10RM9ikL2y9GAdcPnFFsY9ErymHn1lI9Soy/VxbD6/ppYBXVnLu
         JXF0qq0twQsUf79S8zH/7PH6AVtLbnbPu/UddXL6ftIBdyxDQOlDo8QgGJUKPh9m5wTt
         dG6PbaWGBbN851Ge8OVhoemmju8MFybMpj+PWLhFzMZWoOORb9wjTYb+zVG6kxu4MNwU
         WwFQ==
X-Gm-Message-State: AB4q+uEtBsJuDDe1JYnfH7aQrdRMGKP499Dvo5XcIAqc5L/Geay3v2EW
	sGEBabxsMx4zYyhRhGWUJQ2IbQ6+kxlPlOSb1XcPGuZC5xj/FKByl3uMeMkpiXg5m68qjsDYW9i
	OYDB+iIWr3MCAzkrFjHcIUDPTuhogisK6cDRWQsdJzoZrSTcyQdjEvWs9HebxbWS9SFE5A1eAI9
	OHo0tLQzQGFb6xn1CM4KhYlOpED2P54gbVFYFxgxXXUL0vWjzqCafwkFkKHCo9XgoKkw3tzxRH2
	ph05QZfyYDwFk5r
X-Gm-Gg: AZFdTZcRJzH6OHqyLSOzsvOWKlGl2Ua5DQNpg+U9N7EJkjCE7/8lAJ86pL5t9Z5vAJ9
	WXnDGUjTIhV8lMmTTn85mjUZMEc6QEM0OIxuVh1zFuQUUp3npxMdFWWnx3ptmSpT4s9K4SLqcIA
	+7CARSyQku9uHK9yt+YTMqNnI/b3UStpmfLi3nFDCPvPhJZKgfTXO06N8Fgx+dNZGY0+nHAr447
	+xvTVc8IuRKmADJY9wapbHu2W3RFVjA407Rw2UM1fw6mVU9ITbrAIcHTmYWj5Q7qRiAjmUqE03L
	QpSft6ZhlT9JSTA5SX54M3Okjze+QwCVYRxTsW0ovc80UU3cBh9AGxkdY7uXxEEcIdQ5Cwvx9rE
	jdH+CrzbjKgiWSuu0cTO/sZ8MobD0lIluuTUYNEglKXiYFEIXG1TH6joSm3P7woTEbYnuEVFM84
	6arXO+coWXirlRVDZGAxYqDLmeWkOtlHCj7JxbirHbz5FGgFlbeDI=
X-Received: by 2002:a05:7300:7309:b0:381:761b:f335 with SMTP id 5a478bee46e88-38a725d1892mr151275eec.6.1797470323688;
        Wed, 16 Dec 2026 17:18:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a419709ebsm688555eec.18.2026.12.16.17.18.42
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso115946985a.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470321; x=1798075121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IYu5CpAhIlRoRqTMGZ/C2q2AcCpzgg/5bRdUlH4yG/g=;
        b=WFkBzi8gyIpK00fa/9EakrumpFIOmDPpv8iqkMkvMF5rVH7CCptjy38BfImVm957UI
         ft7QsxSB1eUYgImwjEAvDeOWunskzlqMFBhMnhYd2lG6NH0xpVhVk/FHlTTZPmkyRl9T
         wCrCECqByQRaZVL7JRjrGorek7r4zUdJlbzYA=
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr369921985a.4.1797470321450;
        Wed, 16 Dec 2026 17:18:41 -0800 (PST)
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr369918485a.4.1797470320942;
        Wed, 16 Dec 2026 17:18:40 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm193215885a.15.2026.12.16.17.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:40 -0800 (PST)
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
Subject: [PATCH stable 6.18 0/2] tcp: fix __reqsk_free link failure with CONFIG_INET=n
Date: Wed, 16 Dec 2026 17:18:33 -0800
Message-ID: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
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

Please apply these two backports to 6.18.y.

Commit a8261bce6559 ("tcp: move __reqsk_free() out of line") moved
__reqsk_free() into the IPv4 stack in 6.18.67. With CONFIG_NET=y
and CONFIG_INET=n, reqsk_fastopen_remove() still calls it through
reqsk_put(), so vmlinux fails to link.

Patch 1 moves reqsk_fastopen_remove() into the TCP stack so both
functions build under CONFIG_INET. Since 3e88b9edddf9 already moved
reqsk_queue_alloc(), patch 2 removes the now empty request_sock.c.

On 6.18.69-rc1, the patched UML kernel linked with CONFIG_INET
both disabled and enabled. With CONFIG_INET=n, KUnit reported
636 passes, 60 skips and no failures.

Eric Dumazet (2):
  tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
  net: get rid of net/core/request_sock.c

 net/core/Makefile       |   2 +-
 net/core/request_sock.c | 103 ----------------------------------------
 net/ipv4/tcp_fastopen.c |  86 +++++++++++++++++++++++++++++++++
 3 files changed, 87 insertions(+), 104 deletions(-)
 delete mode 100644 net/core/request_sock.c


base-commit: bf93d52fcb62fc70dc6f5d1944057b487aed7ee8
-- 
2.56.1

