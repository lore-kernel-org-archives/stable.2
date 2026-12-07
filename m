Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662181;
	b=QaLKOnvAOZVFpA2//Ge4h6D30qLWw8Dqc6XnrxQ6vtAxij0UKSWmctiq5GRvzZsPYZmZ
	 a+gtbJ9pZ3vo9J3JYqUAbGHrqM6ul/Bwk+fONx/RRN0Jur6grh0BOOwmPg4zVb4Mvp0no
	 tSEXcpelQPfM5iylhWdAUwjxiSehV6feEcZ4FKwCYP7lZa7vhOXnAIB6QrnAM4QNv8vKs
	 Mjddny8tMXIMB/B7QOeKdt684oO2O1M5Wy7+cFPSD3p5YwXoaSvAvLWv/joIiH0yFlN3+
	 OWNsiitg8No9dsjMHY1z6P3raZQz0VhS3hQTE8YGKo+zYu+rjBjGJ5K7o7ciEwCxFVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662181;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=nyQj86LIrik7QzDstfPADxMcbHgYZRK9ExeGjHjG/4k=;
	b=XVdCjiNRBl2aHXd3h3Em2v5V+NLx47sXSG9JGW3xTSrl+hsg3XezHxqi147pNk6e3kSI
	 XNkcEbKDbtAt7t7max+i3BBE0fnyU2g+fAZGKQxYwKMq6n6DdP97cjv94HaIf5S7+D7lu
	 nH7332+ktnXBrHXNE+pybjib0EbAEyuBXwKlHfuzQhHlPTkGKHHEwfgIZ2A5rgcURf30s
	 Q9Rw0bWbFItPyl+t0bvzVeIdo1ULvJiE2I2YW5dVC15XSRQIwRpL9fgQ56/aix53e+SAd
	 I/Jd6ev27d/ZMtd4xQWJoFabocs0HEjk4lqB0g0qGSEyH7PghcIrxlGSZdTZu8uKavw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=Nr3jM02g;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3E9606A31D;
	Mon,  7 Dec 2026 16:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=Nr3jM02g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796662171;
	bh=58Hf6sgsmgVqVRvYTKyhf4ipPOt9mMakIqOfV+kzR2w=;
	h=From:To:Cc:Subject:Date:From;
	b=Nr3jM02gidmDqFQ9f2dNxVMFb5Oo6lqI+j7xAmQxc182ovNuHKcKjz0nM3FnnNPas
	 yBMwuXVUabmgIp2sqZv6b7bLoweCCS6ayGpzvLSTRbt46FIbV5D3DI4euHKCfE8QnW
	 0AjUzBTU55DkZkHQtodd+sB0s2uAWRKo1ouaXMOu1lSa6zHaSJXx86ojaBCutCSrRJ
	 kAOAP9IRDCJGhWIN2WvGLUbyKBehyx0ytKFiCk5YxKuWjpxA5acvjWTYbVjHvG7OnX
	 x9WH3rNWVdgTYGJ/dDUGrS27+HLaIEIv119jEzLaoccE4PeO9aQquAM4bdhlqjsqvT
	 zznHqINQAuG4A==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 063E725703;
	Mon,  7 Dec 2026 19:49:31 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 19:49:28 +0300 (MSK)
Received: from DESKTOP-D46TNHI (unknown [10.198.23.253])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jjp3W6H51zdM0;
	Mon, 07 Dec 2026 19:49:27 +0300 (MSK)
From: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Lukas Wunner <lukas@wunner.de>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Jori Koolstra <jkoolstra@xs4all.nl>,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH 6.1 0/2] Backport Minix bitmap overflow fix
Date: Mon,  7 Dec 2026 19:49:06 +0300
Message-ID: <20261207164913.893-1-mdmitrichenko@astralinux.ru>
X-Mailer: git-send-email 2.54.0.windows.1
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
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: mdmitrichenko@astralinux.ru
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {diag_burst_silent}, {date_rfc_vio_soft_silent}, {Tracking_from_domain_doesnt_match_to}, 127.0.0.199:7.1.2;mail.astralinux.ru:7.1.1;astralinux.ru:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208216 [Dec 07 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/07 14:09:00 #29052452
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 1

Please apply these two patches to 6.1 to fix CVE-2026-72369.

The regression was introduced into 6.1 by 66c7c239c653 ("minix: Add
required sanity checking to minix_check_superblock()"), the backport of
upstream 8c97a6ddc956. It replaced the explicit rejection of zero bitmap
block counts with checks using minix_blocks_needed(). The helper can
overflow near UINT_MAX and return zero, allowing a malformed Minix v3
filesystem to pass those checks and crash the kernel during mount.

Patch 1 takes only the math.h addition from upstream b16510a530d1.
The crypto helper and frontends changed by that commit are absent in
6.1, so their changes are omitted. Patch 2 backports fb3e566cafc3
without code adaptations.

Build-tested only, on v6.1.194 for x86_64 and i386.

Lukas Wunner (1):
  crypto: ecdsa - Harden against integer overflows in DIV_ROUND_UP()

Michael Bommarito (1):
  minix: avoid overflow in bitmap block count calculation

 fs/minix/minix.h     |  2 +-
 include/linux/math.h | 12 ++++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

-- 
2.43.0
