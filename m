Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809941;
	b=3+ApjyeOO2IMi+s/oZUmtlqKj2C8FpMoEO3c9N18m9P43OmArLlVnMcYyNYpfsHaS7Zk
	 NFDoLZs/lbc8InsxkqYV4pDsDD8RqbTxAIfEVGoW3suX0PWaxtXgduE31wXUvKrJZheLa
	 papr3XcImHmkEVShArjbVyO+M+2EXqG55lGQ7QHk4qqTOTboZRM9sQ2Yk5dQXGlbLF8Ap
	 bI7PjNrLFdFM2d9V8u3p+esZm3Uef8shzNoJADp4EqLPEo5esmDPqZOinJdixkrk47U57
	 TF/WVb8MuV9y8FVS9KHbzWyKe+kWezvzvhIvbQyxuBe1xJ1g0ki2S5akPSSCE4pTa9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bXV4oSWCRJOn/VS4XnwymbOEHr7IsQ/g+WcqbHVqDYI=;
	b=l2Lgv/Dq+JLD1KGTWkb/z5M236yKvucPmjCdTWCUh3hicvhDslwvfq4pbryK33XWsT+z
	 ageXcIwRsWGHf0hVKXPS+lLHfR1fM0bvgfOmjTerwVSCc/tswExEtdh4d/EeyrV5JskbR
	 5/Hve4FAiIbr2FhqJ+CdUp2OYMlKvouFC+7gHhLtV+qNjlz+LycHbJ4WKyVW9unhpvx3V
	 WmmwI6FtOAQfwkV9tPAOdq0NdcWvdyz/Vkx2ZlUGhXYhCVZFdnFsU8OQ/MVV9YEX+9W0G
	 cM8TXcMcdSA1jHQWTJZRnwWkNdJT6v6/Nao2NxIy2FbXZyUsTjuGlAL5DmfbTWuihuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+dMBwHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E100606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+dMBwHP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742571F000D9;
	Sun, 20 Dec 2026 23:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797809941;
	bh=bXV4oSWCRJOn/VS4XnwymbOEHr7IsQ/g+WcqbHVqDYI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b+dMBwHPPu5T6Ux6oD4fZ96YnLO3N+1oZW0dVsnueS1ecKGpTBwdm4ZKREdjwQOc4
	 As+VpakiPBECEqClSplReHucBpQKLeu7YCjZKfyjYNU3S0jZIN9fkLwQU/jJl7Xi+B
	 10gYk3RDnNYyURD/9YrYPq+h9CV1Z+aCWg+Uo88K5ElOSu5bvRXYUpzx40wcdFa4Xu
	 cA5oBViJleGaXDDTA9DBVi/fEQhuf75O+yVg9xJ2I6yqNB7+W1hkH5WQIYXsguFVxy
	 4066ANBwBfv+lzDrE7xvX6Sms+04u2WZrWSov5CUBI0nlbHgY4z5y+WNr8BsPS8nk8
	 lM47HgCgKWSTQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Arun Iyengar <aiyengar1990@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pmdomain: rockchip: remove subdomain links before the domains on error
Date: Sun, 20 Dec 2026 18:38:59 -0500
Message-ID: <20261220233849.3626370-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122058-geranium-glorify-7c7d@gregkh>
References: <2026122058-geranium-glorify-7c7d@gregkh>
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

From: Arun Iyengar <aiyengar1990@gmail.com>

[ Upstream commit 7d60e6dbb7333d10e101095f7f0c36aa9fa34e44 ]

When probe fails after some domains were registered, the cleanup calls
pm_genpd_remove() in domain id order. That fails with -EBUSY for every
domain that is still a parent. Reversing the order does not help: on
RK3588 RKVDEC0/1 have a parent with a lower and one with a higher id.
devm then frees those domains while they are still on gpd_list.

Remove the parent/child links first, depth first over the DT nodes.

Fixes: 79d12b7a7f22 ("soc: rockchip: power-domain: use pm_genpd_remove in error cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/rockchip/pm_domains.c | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/soc/rockchip/pm_domains.c b/drivers/soc/rockchip/pm_domains.c
index 7f20fea08dacc..8b17b98fd268d 100644
--- a/drivers/soc/rockchip/pm_domains.c
+++ b/drivers/soc/rockchip/pm_domains.c
@@ -695,12 +695,45 @@ static void rockchip_pm_remove_one_domain(struct rockchip_pm_domain *pd)
 	/* devm will free our memory */
 }
 
+static struct generic_pm_domain *
+rockchip_pm_node_to_genpd(struct rockchip_pmu *pmu, struct device_node *node)
+{
+	u32 id;
+
+	if (of_property_read_u32(node, "reg", &id) ||
+	    id >= pmu->genpd_data.num_domains)
+		return NULL;
+
+	return pmu->genpd_data.domains[id];
+}
+
+/* Remove the links depth first, so each child has no subdomains left. */
+static void rockchip_pm_remove_subdomains(struct rockchip_pmu *pmu,
+					  struct device_node *parent)
+{
+	struct generic_pm_domain *parent_domain, *child_domain;
+
+	parent_domain = rockchip_pm_node_to_genpd(pmu, parent);
+
+	for_each_child_of_node_scoped(parent, np) {
+		rockchip_pm_remove_subdomains(pmu, np);
+
+		child_domain = rockchip_pm_node_to_genpd(pmu, np);
+		if (parent_domain && child_domain)
+			pm_genpd_remove_subdomain(parent_domain, child_domain);
+	}
+}
+
 static void rockchip_pm_domain_cleanup(struct rockchip_pmu *pmu)
 {
 	struct generic_pm_domain *genpd;
 	struct rockchip_pm_domain *pd;
 	int i;
 
+	/* pm_genpd_remove() refuses a domain that still has subdomains */
+	for_each_available_child_of_node_scoped(pmu->dev->of_node, np)
+		rockchip_pm_remove_subdomains(pmu, np);
+
 	for (i = 0; i < pmu->genpd_data.num_domains; i++) {
 		genpd = pmu->genpd_data.domains[i];
 		if (genpd) {
-- 
2.53.0

