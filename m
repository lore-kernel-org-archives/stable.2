Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526046;
	b=L/ZgFUoBmgtoFCgVuAdoJmtqPm7Hh6vhdeyd0n2EAEklEANaAqTYVTgv52yMpr6IZhMH
	 gdYlazJovCeprM6Gy07S2Vq/RQfU0eT5xew3IeRPhd+cp3bdA/bTjfDN24lP2JX8LHUlg
	 DXg3UimzzHrHL7MkDWjTeFwbuhmphlV2W7N98eCxDnoiZHtR3TEdGoBjkHUM7F72WyMRt
	 G3q7b9d7Pl/5KsIptK8VisFiIGaebUCraBimSevaq37LB15HuuGx6RPIgFEZWFGOWN9OM
	 /FihtPU3HwzX8u2qhfrSUi0ha8OYgxBEoAhEMzTHi/XPIa8l4Swy8uCh11o8DAz+Q9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QWixZPDpXlKIOH+lFoUchROYzfz+39dera596yR+i60=;
	b=k9Ewr/rdWNGHyaVHxx2M9rkLZxoDTqiioXCmmjOPzwHPrIbRWijVSObjR//Yt8FQtOtl
	 F6ouirkIdllyMMwestp2l3CDM01HTUQv7wSUClOyOZD2ribzOkUjTnU50SxSAqVEmhpkM
	 /TvA+JybMcT3pmBnWWsHEw8qVTZGjGU6zrBRIgkx7HzMpqIz5uEhBSgkvHIavBiOEXU4u
	 kcYm6BlM/ZWj0Xs4/xzvm4ZaF6Bj3T7e5uBZfejNg60zFH7SwE/EvRrRzJDA7BxP9fGrV
	 O9hh6IRfhiJ36RYo2lsvULC/5Rci4N9VG2T1eC62MbBf4vvAj0V3M6xwWfCjKRgnBlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a76MkR6u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39ED8606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a76MkR6u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0691F000DA;
	Thu, 17 Dec 2026 16:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526046;
	bh=QWixZPDpXlKIOH+lFoUchROYzfz+39dera596yR+i60=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a76MkR6u8EoEZfMz4OVnCLy7XQxiGN0ZBXNE/3RP3LYfUKbIXzzqAMSS+QyRcVE4q
	 RikD2q1fy50MeRTWBBJBYdt40kuAzzi9Tk4ytK5yBPf7FdDQHyNk7DadMrmXu0J11w
	 /aoGK8bvWGsJFj6EAFNF5W4/nzzJiEKPfsweUFwB/a+EE0bGNDvxa4JElJtxUgvFOQ
	 QJST9mf/QOjg0oQm69Jhb8sdnXZLpof1Z+H4G1OtCHfbgg99aNmAKeXiCyn0wrh0Z3
	 iYBFbruU0QzZbR1ZgzCYLDWBfqJaPgmzK+xyPQNbYgqvyp9W+4ce08O8mSqqwdvo1a
	 X5zNz2+WTA8ng==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wang Wensheng <wangwensheng4@huawei.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] watchdog: sbsa: Test WDOG_HW_RUNNING bit in suspend and resume
Date: Thu, 17 Dec 2026 11:47:23 -0500
Message-ID: <20261217164644.3337952-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121620-enzyme-length-a023@gregkh>
References: <2026121620-enzyme-length-a023@gregkh>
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

From: Wang Wensheng <wangwensheng4@huawei.com>

[ Upstream commit 74d6c68c74fac3e6bdc28fba69889ed7ef05a7f8 ]

If the sbsa_gwdt is enabled by BIOS, the kernel set WDOG_HW_RUNNING bit
and keep it alive before anyone else would open it. When system suspend,
the sbsa_gwdt would not be disabled because WDOG_ACTIVE is not set. Then
the sbsa_gwdt would reach timeout since no one touch it during system
suspend.

To solve this, just test WDOG_HW_RUNNING bit in suspend and disable the
sbsa_gwdt if the bit is set, then reopen it accordingly in resume
process.

Signed-off-by: Wang Wensheng <wangwensheng4@huawei.com>
Reviewed-by: Guenter Roeck <linux@roeck-us.net>
Link: https://lore.kernel.org/r/20230301113702.76437-1-wangwensheng4@huawei.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Wim Van Sebroeck <wim@linux-watchdog.org>
Stable-dep-of: 2c79eb9cc6b6 ("watchdog: sbsa_gwdt: restore WOR on resume")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/sbsa_gwdt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
index 058a0e08bb264..e35dc45a37db6 100644
--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -407,7 +407,7 @@ static int __maybe_unused sbsa_gwdt_suspend(struct device *dev)
 {
 	struct sbsa_gwdt *gwdt = dev_get_drvdata(dev);
 
-	if (watchdog_active(&gwdt->wdd))
+	if (watchdog_hw_running(&gwdt->wdd))
 		sbsa_gwdt_stop(&gwdt->wdd);
 
 	return 0;
@@ -418,7 +418,7 @@ static int __maybe_unused sbsa_gwdt_resume(struct device *dev)
 {
 	struct sbsa_gwdt *gwdt = dev_get_drvdata(dev);
 
-	if (watchdog_active(&gwdt->wdd))
+	if (watchdog_hw_running(&gwdt->wdd))
 		sbsa_gwdt_start(&gwdt->wdd);
 
 	return 0;
-- 
2.53.0

