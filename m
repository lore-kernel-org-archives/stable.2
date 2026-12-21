Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823724;
	b=teboAXqjwoH0xs6oJUyVQWQM6pvE6WQsDLm+gsgRfkpyAwVHBk6qAxXCzOSraJhpINuD
	 wcQ7FYRe0nSpFAkaFraH3WdP3VXhVKNiHy0zQTt5tqEqlyTG7oOS1IFjToCtcpQEfTgqd
	 A3JoSQH72byYsfX/l3z3m54wp8DuZ1/7/CnaIYfgNIqMJui25uruHqQnmEHKDQTzOVZqd
	 g1mWas+ahCJmgtUgT4tDjquReSWrh7VI0XH3RhqszV76MWWn366zJAd+Mvr7SqGTye5sa
	 fui681dqOMwAqy8/15VwlpgW1teMV9gulIE+tH6KECcP/nBj8/AjSM9dBa4IJuW+2wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823724;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UeZSqLSjgqxzLFxvaIkptlodiOFLy9pdE0330GX3xtE=;
	b=tx9C5bY6x9cZZ8j72YweZ3emWsicqzea4/8oohOuAj+T+b5rmGTpPt7zVUbeR30jpPQL
	 Sqg04NiMNhwKeweCohCHqHGEBRviOSU84a8y68axPfnxpgp7PGGGyo2i/JT7DHkDpedAH
	 vSWOXn9zm9d/n/o5QRM8oJA5XRqCOfwvxLJ2Wh3+gVdAgY3C4eEpiVxFe7JCrugVx963d
	 XepPNpMwMlcgy2qFqvndjzj/j5ZYLRFWgSez/P8CgHbRJd2IhqjCbjIHNtejwFtEOuahW
	 +g03UaVDvA2RQqD1BMH4hyAC/iv8QKzGC9TUXDamApXbPSkMvoqStJG7Gdy7Sni3+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+OJFPcO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EF7606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+OJFPcO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48E101F000D9;
	Mon, 21 Dec 2026 03:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797823723;
	bh=UeZSqLSjgqxzLFxvaIkptlodiOFLy9pdE0330GX3xtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H+OJFPcOERAXt72xu/QB/0zvLNTPvkoxeU6hI4hgbl8HOYN8kR9YR/906FTzthZ4V
	 NKmriU02QXE6+snPUr20DaN13VVuvIVqHzuz2+uyrBi65NSAj2ZuK3raebjYBkBvBv
	 gL6hXAtUlbGW+IqXRCZkkSbMXnClKgr+RphxaJuaPlidXT+JPJjrwnjNiEQ4FLCc2D
	 vEhOFIBhS/2TBm6aJVCadNaCuf7I/mo1+KGTPpDQHVoMT7m//UOagu7rUCISU014Uc
	 KhZLVefUuVJhyJRWi0MLHAfGNtkP2DmvPvBeb2OObTk/bUBEK6mi1Y+IdQtRoC2aQk
	 7vz4piW4PKfNA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] pmdomain: sunxi: Unregister D1 PPU domains on driver removal
Date: Sun, 20 Dec 2026 22:28:42 -0500
Message-ID: <20261221031356.1689324-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122002-coastal-fringe-e37f@gregkh>
References: <2026122002-coastal-fringe-e37f@gregkh>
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

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit 9b3137eb3d70b01eb1d8c75d26515232620d12dc ]

The D1 PPU driver leaves its provider and power domains registered on
module unload. Delete the provider and remove each domain that was
initialized. Also unwind these domains if provider registration fails.

This issue was found by our static analysis tool under development.

Fixes: 0e30ca5ab0a8 ("soc: sunxi: Add Allwinner D1 PPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
[ sashal: changed .remove to .remove_new to accommodate the void-returning sun20i_ppu_remove callback ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/sunxi/sun20i-ppu.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/sunxi/sun20i-ppu.c b/drivers/pmdomain/sunxi/sun20i-ppu.c
index 8700f9dd5f75b..a626b50208922 100644
--- a/drivers/pmdomain/sunxi/sun20i-ppu.c
+++ b/drivers/pmdomain/sunxi/sun20i-ppu.c
@@ -99,6 +99,19 @@ static int sun20i_ppu_pd_power_off(struct generic_pm_domain *genpd)
 	return sun20i_ppu_pd_set_power(pd, false);
 }
 
+static void sun20i_ppu_remove_domains(struct genpd_onecell_data *ppu)
+{
+	for (unsigned int i = 0; i < ppu->num_domains; i++)
+		if (ppu->domains[i])
+			pm_genpd_remove(ppu->domains[i]);
+}
+
+static void sun20i_ppu_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+	sun20i_ppu_remove_domains(platform_get_drvdata(pdev));
+}
+
 static int sun20i_ppu_probe(struct platform_device *pdev)
 {
 	const struct sun20i_ppu_desc *desc;
@@ -165,10 +178,12 @@ static int sun20i_ppu_probe(struct platform_device *pdev)
 	}
 
 	ret = of_genpd_add_provider_onecell(dev->of_node, ppu);
-	if (ret)
+	if (ret) {
 		dev_warn(dev, "Failed to add provider: %d\n", ret);
+		sun20i_ppu_remove_domains(ppu);
+	}
 
-	return 0;
+	return ret;
 }
 
 static const char *const sun20i_d1_ppu_pd_names[] = {
@@ -193,6 +208,7 @@ MODULE_DEVICE_TABLE(of, sun20i_ppu_of_match);
 
 static struct platform_driver sun20i_ppu_driver = {
 	.probe	= sun20i_ppu_probe,
+	.remove_new = sun20i_ppu_remove,
 	.driver	= {
 		.name			= "sun20i-ppu",
 		.of_match_table		= sun20i_ppu_of_match,
-- 
2.53.0

