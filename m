Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811954;
	b=d3QAiP3TPEuDSGznojYS7WwUih1ikRqbvBHLORnOIX0IUch2PdsqKnkmXsHbFV0Pv+/o
	 sbwh2Tf5tS1gu+3ZWkULgWobiFPW3aqbyey5ZoVdKVjzp+hUP8YVy+qy/gWEMPIHQtxNE
	 UW0Oldr1xeiOuM8up27z+SCd+2Ev2vAW4uQQKUNsR8lpkla8Uda8DJ0WMJPVjkGp0XSvv
	 BCTm8r6PdK9Rrwnz9Mq3bbWt7dQcQu2EkMqd9hAz6d49M0w21upF9QFguN35mPWeZnBvA
	 LJ88lOAole6hfOB5voQNLvQy+hTNbf02pHCMPN2AhOK0lOevF3kC4EzJmGWCpswBoWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WseTN/PansjtNRcatkMuNq6W9C5tbdhMBlZaE/Obp+g=;
	b=buM9NTIPjspe0uWRTTFUXEFzMpqdg7WUa4CtcV6lHeyF6FAa9+EnjhAVDKVX5i309EIp
	 1BeVOWWeIjrw9HpieVF0eKXe5iq/Npva8UX2a5q9BPP/IExXwYuHL2JG9QwpEWMXec0TZ
	 YbPk2T0M++x98u13ZjAJWrs0Co43QdMe89eaZxlcEv+yClPuAhbq3wtW7YGWrjhwuroNG
	 v7bnJNIxcYUCR4Bbwu8NS4lpi9OrOzyA+iSHb0A7NFOn+Muq3ra9p4zz9H6AuWmzz3cp5
	 ydTBRCzUKeh10QZhPH0uQ2SVIqRWVu0hAUoFuO7qeAN/oBB8qRcYA1pfdtXV8dTH0Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHBhTYjh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6E0606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHBhTYjh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40A751F000DB;
	Mon, 21 Dec 2026 00:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811954;
	bh=WseTN/PansjtNRcatkMuNq6W9C5tbdhMBlZaE/Obp+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fHBhTYjhcyGwnJwf3U40iD4dsl336WGbgAUChCS6ymIAdDgsTZ5tvWzQS1IIYP3zW
	 KRXwZhwVFCDOnw6g0jLPxDZUYvL9FkIEC5dYQWLyhICI8LhqD7+enqkdgcMJbVLxyn
	 uBdrnlV0TJR/4XUnhMADPO9jyTquh8nzjm8AhOShT4Py+d6cm84c9OutzwG3tGWS4+
	 DlWE9Q+oqlai5ZusN0ha4gWR9ctOzJSo3mXBcviIJD57XH6u8CBtNVToeUdSbSNDCp
	 nf3w0MbZi4DwXyteSli9vCwJDGo8LDvSY6Hz4t/lRpQfLzfDjrvtmfdA1gOtuf0iad
	 0hDGL8pNJoSmg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] pmdomain: ti: Unregister TI SCI power domains on removal
Date: Sun, 20 Dec 2026 19:12:32 -0500
Message-ID: <20261221001204.87636-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221001204.87636-1-sashal@kernel.org>
References: <2026122003-attach-scrubbed-dae2@gregkh>
 <20261221001204.87636-1-sashal@kernel.org>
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
[ sashal: Replaced automatic device-node cleanup with explicit of_node_put(np) calls on both new error paths. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/ti/ti_sci_pm_domains.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/ti/ti_sci_pm_domains.c b/drivers/soc/ti/ti_sci_pm_domains.c
index 313c642be0f1e..8e052f1e9395f 100644
--- a/drivers/soc/ti/ti_sci_pm_domains.c
+++ b/drivers/soc/ti/ti_sci_pm_domains.c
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
@@ -212,7 +222,14 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 				is_on = ti_sci_pm_pd_is_on(pd_provider,
 							   pd->idx);
 
-				pm_genpd_init(&pd->pd, NULL, !is_on);
+				ret = pm_genpd_init(&pd->pd, NULL, !is_on);
+				if (ret)
+					goto err_put_node;
+
+				ret = devm_add_action_or_reset(dev, ti_sci_pm_remove_domain,
+							       &pd->pd);
+				if (ret)
+					goto err_put_node;
 
 				list_add(&pd->node, &pd_provider->pd_list);
 			} else {
@@ -237,10 +254,15 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 		pd_provider->data.domains[pd->idx] = &pd->pd;
 
 	return of_genpd_add_provider_onecell(dev->of_node, &pd_provider->data);
+
+err_put_node:
+	of_node_put(np);
+	return ret;
 }
 
 static struct platform_driver ti_sci_pm_domains_driver = {
 	.probe = ti_sci_pm_domain_probe,
+	.remove_new = ti_sci_pm_domain_remove,
 	.driver = {
 		.name = "ti_sci_pm_domains",
 		.of_match_table = ti_sci_pm_domain_matches,
-- 
2.53.0

