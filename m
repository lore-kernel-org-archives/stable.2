Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711259;
	b=nHJ95m+1xehiBJETFujHFcCgEntS8bymXQ4kE150YjGAeh25egjjrbUJPQFkK6KQfb2T
	 X3vg3/JU4gUaG1CnW01E5NvpPMVRBj6ZtoWLmdRrqaMuUas7SUgN79PBg3cGwgV74692r
	 qZRBy/bY/4xLz0I+nAvogmKCTZsTK91iXEx0nc1pdVuXWzV8kdHmrXiffHT+DI7jdkHj3
	 ZiPm2qihX8oT9pjE3bzDSsGhZaT+wOgnKAqzDg0OSUJtK896lckPTX6adZa3McWYukv1r
	 F4DGOxt+tmoUp8OoxTw6uWX06SIpu3ENwNc44kr9I7qBjUr41c3S5bKzYqJDK1eu3DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711259;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=hBnrn6ZvDfCN2hQACNBGzYcobDFoiAehADnH9uCDR04=;
	b=NosOKxfbNiWmXDn5WefvYz1kZt0XnveGUV+gw9MGHESak+ihpeO/2wYrbWsFDY5ITjgx
	 +z3MFARGrPJBJ0OH7CN4c8nCkgi0Iprt9g+ywLqgsQzaIwKDUhs6p9yQfjqsNQkNoz6pv
	 JjE8ueEkIuKIJ+dStG74DO0QQWov6qw9l4SOscxg/DftGBq6EcH+pn42y+DFnWacuMEHW
	 q2IfaSN7D2YPEnfS8MFHKyI7XeW93xBzMC8rwV+U3ZiOdiet82DnTlJQN1z4nIOH5x8PF
	 N85xEgV/jGJTG6OUluHKJxPu1ChtGk6kA+SlUP5gxl0MZYXmGoM4iwzjTbnMOosLtFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E2WuPzjY;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EA2606A33A
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 06:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EA2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E2WuPzjY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=hB
	nrn6ZvDfCN2hQACNBGzYcobDFoiAehADnH9uCDR04=; b=E2WuPzjY97voSueU3O
	w+goSTYw1ygn7hjuc+3jLuZKrSwPhZ8PDpUPkPQ1h2a/SiLds8yJSMBz+rvRn0Ye
	1lt/ZrfLhLd94cPT7iojyOwBpI2T3QhBdhSXAN7hLK3vd7L5OpvUp9wS8XXPLkzB
	QU8vgwBsszZIZ2h8xFi7HPdwE=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnD+YQoxdrR7QANQ--.22904S4;
	Tue, 08 Dec 2026 14:26:34 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: nm@ti.com,
	ssantosh@kernel.org,
	linux@armlinux.org.uk,
	khilman@linaro.org
Cc: linux-arm-kernel@lists.infradead.org,
	akpm@linux-foundation.org,
	Ma Ke <make_ruc2021@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] ARM: keystone: Fix device_node reference leak in keystone_pm_runtime_init()
Date: Tue,  8 Dec 2026 14:26:23 +0800
Message-ID: <20261208062623.4105976-1-make_ruc2021@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDnD+YQoxdrR7QANQ--.22904S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jr4Dtw17KF4rAryDAw1fZwb_yoWDurX_J3
	4xGws3Ww1rJFWvqF48J343W3srXw1UuF43tr42vay293yrJr13XrnFkrWkArW7WrW2krW5
	AF4DAr1Yywn09jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRuUDJ3UUUUU==
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC0xqPmmsXoxpTYQAA3r

of_find_matching_node() returns the node with its ref incremented.
keystone_pm_runtime_init() uses the node only as an existence check
and never releases it, so the reference is leaked once at boot. The
file contains no of_node_put() at all.

Release the reference once the check has been made.

Found by code review.

Fixes: 8620d2c536dc ("ARM: keystone: fix PM domain initcall to be keystone only")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
 arch/arm/mach-keystone/keystone.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-keystone/keystone.c b/arch/arm/mach-keystone/keystone.c
index f63671a3024c..a7064d17adc8 100644
--- a/arch/arm/mach-keystone/keystone.c
+++ b/arch/arm/mach-keystone/keystone.c
@@ -58,6 +58,7 @@ static int __init keystone_pm_runtime_init(void)
 	np = of_find_matching_node(NULL, of_keystone_table);
 	if (!np)
 		return 0;
+	of_node_put(np);
 
 	pm_clk_add_notifier(&platform_bus_type, &platform_domain_notifier);
 
-- 
2.43.0

