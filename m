Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810896;
	b=yqgoEMIWQ/k26flTmNSxWhHhp+STE0juazz/UFEMM+F8Yu9HKJYCmC7v/NQjO9y0SSOf
	 X2CeJB8aNXBcg6zZJt/LXySDfXfIwzOhfFUkqOZJZoT7yQx9IORvTH5eXjhVrtG/9xhdl
	 pv6iMGdomKjfQALTTnHb5KzJbKv1q6jCccn/kMthCpZFYt/f4dlTZKXCGS4mJCM/weVlu
	 8Mpuz83sXE8vDZg0dzB5ueZIEf45UcratBubw0Hha1L2fE076mCbHFxDprrootGNRkhj+
	 R4HbdrjSA4SvuGoE+z9vwp7WFMfU4j8/4jpi55dGzZ98QudNMarOP45WOxIsAzAy1ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=za+0OPV/MA6Xw3dMmfddFWs0LO9zUG0MOiDd6jZ8cSQ=;
	b=VjuKYD637gumWVigKWdD5H3jp2Je66WI5KJ478Y47TP4+520HgWTuCbEt69RGZqZg+6S
	 h0eXML9Sa3DmHmd4CJ8VYbOht7/jLdNHSCsHoxJxSDJT9bZkkil5ZJPdwJ6nF7f3WXv/a
	 B+4WgeVaQqO9HKL7D7BYXHKb47qNqWNC5otIDpCy/JXxZgxXLFqJ3f6Pz5Lq9bAs0HlyI
	 NFw48YNgFQozN73vMIF2zx2FIRlqWo/QxM2yG0xo7HLYRUtTSe1PBYufssCay8E7nXEU0
	 5i9QlGUxHzvFOOxfqSezpSYMBeUYnaE7cv8IjaLGb2wKuKz+N6H2EmeBBpsAPgEo+9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tlxe9wXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C066B606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tlxe9wXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217671F000DA;
	Sun, 20 Dec 2026 23:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797810896;
	bh=za+0OPV/MA6Xw3dMmfddFWs0LO9zUG0MOiDd6jZ8cSQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tlxe9wXZ8PCA4H5ooyQ0mj1iNO699LgOaWoBmH8XF7/EDzWnqB2mwndAn47/bboGZ
	 U/0WRUDSg9jQFxK13q36MGadXfiRs+87XPUZ5lruTPwRVqCblWNpB3dq3QCPKXN0Um
	 wCApf4UPLyl5d7V5A021zVPH1u90HICe/VAsZJ5b5pR1UwtOhWBg4XGNlyXU1QKEn4
	 19iAbFKowvAUBVXAyXhnMLH6JaBrI3ed5TcV3X4Hd/YrwypA2AENw3iWksDBPoMPWA
	 PJYhZQASiBBU9KE7ZSw5095XJDPvOSZhTSqe72R+iAw9cr3JhuWLQq/k+wARYO99S8
	 ZcCYZwkhOr/dA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] pmdomain: ti: Unregister TI SCI power domains on removal
Date: Sun, 20 Dec 2026 18:54:54 -0500
Message-ID: <20261220235354.3956487-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220235354.3956487-1-sashal@kernel.org>
References: <2026122002-subsoil-grandson-d5ba@gregkh>
 <20261220235354.3956487-1-sashal@kernel.org>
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

[ Upstream commit c98b3663acd34ecda3c1e983932b43750d129be5 ]

The TI SCI OF provider and power domains outlive their managed storage
on removal. Remove the provider first and pair each successful domain
initialization with a cleanup action that also runs on probe failure.

This issue was found by our static analysis tool under development.

Fixes: efa5c01cd7ee ("soc: ti: ti_sci_pm_domains: switch to use multiple genpds instead of one")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
[ sashal: Adapted probe error handling to reuse the existing ret variable with explicit of_node_put(np) cleanup. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/ti/ti_sci_pm_domains.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/ti/ti_sci_pm_domains.c
index 06c6042c82af2..46f1735c071c7 100644
--- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
+++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
@@ -143,6 +143,16 @@ static bool ti_sci_pm_pd_is_on(struct ti_sci_genpd_provider *pd_provider,
 	return is_on;
 }
 
+static void ti_sci_pm_remove_domain(void *data)
+{
+	pm_genpd_remove(data);
+}
+
+static void ti_sci_pm_domain_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+}
+
 static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -212,7 +222,18 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 				is_on = ti_sci_pm_pd_is_on(pd_provider,
 							   pd->idx);
 
-				pm_genpd_init(&pd->pd, NULL, !is_on);
+				ret = pm_genpd_init(&pd->pd, NULL, !is_on);
+				if (ret) {
+					of_node_put(np);
+					return ret;
+				}
+
+				ret = devm_add_action_or_reset(dev, ti_sci_pm_remove_domain,
+							       &pd->pd);
+				if (ret) {
+					of_node_put(np);
+					return ret;
+				}
 
 				list_add(&pd->node, &pd_provider->pd_list);
 			} else {
@@ -241,6 +262,7 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 
 static struct platform_driver ti_sci_pm_domains_driver = {
 	.probe = ti_sci_pm_domain_probe,
+	.remove = ti_sci_pm_domain_remove,
 	.driver = {
 		.name = "ti_sci_pm_domains",
 		.of_match_table = ti_sci_pm_domain_matches,
-- 
2.53.0

