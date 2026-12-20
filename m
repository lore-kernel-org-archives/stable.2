Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785460;
	b=RRN/RzzjSh6sfp1UKnuaIp1wH2FeTPorxYFOcaWOIRIelpLeoDsc1H40AD87ZGCPozAf
	 nwfDQhav8CqAVsMvJ2TXVAFvBhLAyKJOCmLuUEsb1jN3lbLLR+Gm3ny1fe3SABYXTLSAJ
	 xLkupBCE+Dkq0DfYhrIj5toDoOYJVuOLtYc16UlBk54GL+8tQIdtrDk705zhRAV8RicZW
	 Wq1U8DHba2aUrhIoRfl1Oa0y+T9/yzyvTospzT0Kl5Dm6UuFxHOo8CtJq0CzMoXHYA9JL
	 ivt5Ma+V/7y+EXKui0mQqZxlXgArszeYdZKGj5mV+y+ioTD7yw+8L2pv+EGe4aGqWfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785460;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XtYpSac+8HMOySGAILxk0lI3znoO4UfiADz4ZfEpkoE=;
	b=Eas0jL1SXWllUAgNs/oECfQw9SpmT7jNhnQ80Irmfx9ioFWpmrD1DXNZ/BWzvDVS63fd
	 q8oNg6m1+xzVTZOiSoVhFfhSYN5XZ0R50MplntLmxdydksSIGaVn3zQ4U14NSUvijFLjN
	 +VzwoDAaeG+xAH75rjtxS20YfPnKw+SdGJEnJzeHk/Z2tmDeRoVetIoTPl6Cy4NYxXEYC
	 Ry6ke9BNkBdnwxq8IJqw4uy5xpmDz/ZC3nhkHsFgndQaNH4aXOxeqW7rlxWZcHfUdMphh
	 jMmLJt3v0WQPipFDwSgzB8MOtabxFzKqok0wXXqg6nTXRAY6ppELK6Ee4J5OS8+iLSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qgxyLRT7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0664606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qgxyLRT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5021F000DA;
	Sun, 20 Dec 2026 16:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785459;
	bh=XtYpSac+8HMOySGAILxk0lI3znoO4UfiADz4ZfEpkoE=;
	h=Subject:To:Cc:From:Date;
	b=qgxyLRT724YIfhWkLuXVzgf3wLWTYwFbhoEovT10hVn96aUnQlbh+p/k8xguUaBLE
	 pIdEeeTE5ECyrCJhynbeOsVpVyZkQPTRqQjTYNT9LLIEMOGMXZZQ/25AhLB9gmHU9+
	 oCMpPE8Xwrin1BAyItKq0MqHSd8P1QqENaioevEo=
Subject: FAILED: patch "[PATCH] pmdomain: rockchip: remove subdomain links before the domains" failed to apply to 6.1-stable tree
To: aiyengar1990@gmail.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:46:58 +0100
Message-ID: <2026122058-geranium-glorify-7c7d@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 7d60e6dbb7333d10e101095f7f0c36aa9fa34e44
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122058-geranium-glorify-7c7d@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7d60e6dbb7333d10e101095f7f0c36aa9fa34e44 Mon Sep 17 00:00:00 2001
From: Arun Iyengar <aiyengar1990@gmail.com>
Date: Thu, 26 Nov 2026 10:01:19 +0000
Subject: [PATCH] pmdomain: rockchip: remove subdomain links before the domains
 on error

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

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 563614a7bf66..81a9163b43cc 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -993,12 +993,45 @@ static void rockchip_pm_remove_one_domain(struct rockchip_pm_domain *pd)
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

