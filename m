Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524305;
	b=ITfBEz0jEkCwta/s/NVbo9t/pBUvp4qLn2f4kJViQKKjV3p1forc/vwFT6jezQ5LGThT
	 /aLheIugWY5l3Fd7movH3ZRnPk2HuND/6fACznJzEANXiFw685mEJ+eFFomRpocoqqGJW
	 0y5tNbo7cTdSydWiez5gYC9mpUX+8At1iWOLITKYJ/xZpiXZAFohMiEdnxdxXZu/cz7vl
	 BjFg9fmckPYK55lsnwT36+12Bul0t+Bd5Ca2kmV8ZJmB9LZdtGPtyVWypgliVh5w3FbIK
	 lAJCFAm+LI7GxC/hCrmL8mCfx2sgSAsc8TbKKCD+PM3SCw+gnu/CoHSU0FcgA0LGyEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CdEURcKurPyNL1cQLlPYbDzosurcyFT7SDbNOV558kw=;
	b=cjObYv4t09WtkT2k/NhXtTl5RN2wPdz/FF/M9RkbtP3ak6miUg++96xl70wAoDIupGyg
	 PBCqJnesQX9FYF+4j+xOWV8yJ/rQD6w7Yf8sYC4VmmtvrgfrHlmBXH+IxlX/rfCovvVL3
	 QhIIJlb2srj2lC9P5Bl7dE99QoRf+A8QuUzAr5v5LKDmpswqBB6OaajMZYp+f9gTFjiMr
	 KiJdQfZ78/TzRif74oUMiXsatnCv6ldFUdkMnv63lxvYW1IWmXGHUGYNFFuVCXuNJoAkK
	 sIVM91GNavvVsfv67UgDFLvdjRRIXNovmhqC8vP4DyWk/my4Zhh5sx4bI1wpFeoPsGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdlAjBeh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F1A606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdlAjBeh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA91A1F000DA;
	Thu, 17 Dec 2026 16:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524305;
	bh=CdEURcKurPyNL1cQLlPYbDzosurcyFT7SDbNOV558kw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JdlAjBehv8l3VTbf6Qvsg/VM5JazXPctpvSyQm79gt+NuXsrL2SJlzvcNK+UoGNjm
	 j2xdze7k34C9JTeEpLx3sFmGO9j1QY7EUAxxjvQUIrDhDf+DopZJFCVFoPsUKLsIjK
	 Y0lbePNgGe7qbcqX5S25UP2anD1J1pS9PynZh13oGoGc3UjUtAKmwV+z7vVXXDD9z5
	 b1shVQeS8iP+WoN9pFL1rh2b73U1XDDp0hvk5yXSh0uF+PtkjchR93Vz3Kqz9U7kBA
	 hoL7Mk/pU+AWJBQG/79yohxXwW/OsOPhZIhcj2r9ke/cs1eVege/9bC72Fnn1PY0UK
	 WhFlB0rojvKoA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Cosmin Tanislav <demonsingur@gmail.com>,
	Cosmin Tanislav <cosmin.tanislav@analog.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] watchdog: dw_wdt: stop on reboot
Date: Thu, 17 Dec 2026 11:18:22 -0500
Message-ID: <20261217161809.3315142-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121641-detonate-tanning-2369@gregkh>
References: <2026121641-detonate-tanning-2369@gregkh>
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

From: Cosmin Tanislav <demonsingur@gmail.com>

[ Upstream commit 7bfd2747d3ec2c400857084527448c172a720d2a ]

HW running watchdogs are just watchdogs that are enabled before the
Linux driver is probed, usually by the bootloader (eg. U-Boot).

When the system is shutting down, the mechanism for keeping a HW running
watchdog pinged is also stopped, but the watchdog itself is not stopped,
causing a reset, and preventing the system from being shut down.

Opt into stopping watchdogs on reboot.

Signed-off-by: Cosmin Tanislav <cosmin.tanislav@analog.com>
Reviewed-by: Guenter Roeck <linux@roeck-us.net>
Link: https://lore.kernel.org/r/20221118150809.102505-1-cosmin.tanislav@analog.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Wim Van Sebroeck <wim@linux-watchdog.org>
Stable-dep-of: 050604ae00f1 ("watchdog: dw_wdt: Stop ping worker on system suspend")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/dw_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index e3e09dc38c655..9ad36a380d48a 100644
--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -665,6 +665,7 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, dw_wdt);
 
 	watchdog_set_restart_priority(wdd, 128);
+	watchdog_stop_on_reboot(wdd);
 
 	ret = watchdog_register_device(wdd);
 	if (ret)
-- 
2.53.0

