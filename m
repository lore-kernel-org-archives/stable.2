Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420757;
	b=OG4TVJT17baa6FeoAl6pRqfK0xUxs98fCu6EVrwoW7meqUSsEH0AQa6HLXW0a+Ij5Fio
	 xG1oyAPIHckBcvyDodQaccqCX9Ufg6oBzSAS2X9FgTXg1G+iN4lxkXpg9GHRzyJ+UCf59
	 r3H2s8YxwNCi0SfVEBxWUTU7/hEoWH1UWXWE34xoSaUfY5zUiePGpxbcEaYWFiu+YypKQ
	 BYsrPPZcIRkU/kz1R1AikQ9m6cu/7NeIlWl2DktyQBs1WDVuAyCk+Af15mvI7SIrwDED1
	 0qCgrMVXMEgqU2hMbWyLdyJwSr3bE7mNFwLFY3aoycLWSIVgRK7lXS0M1j+Sh+rWwvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420757;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gvZ9XV7z4hesXO9mdZYZUmwM7KtfGflxglGeD0hLV2A=;
	b=HxSuc3EX5C2pwAmwe8DIN0wvrcWWplDyTD1yXaM8UFHu0kBg9vGpc3VW7DBUTA0hmldT
	 yaS+Y22MfGW0DxxfmzcSB+Pv30eNAsiFhQbpoKD4dkUBbMvFupq6vL5NUlRaseyPB7o1H
	 BHCQ0vDu9Ptma0sKArRsbrQTFmkbH0ViY3YnDwtW9qlxJ+0Y6Gsglt1k6dr5oCMTZclsj
	 m4gt5dOrOafjtkiEPWLMdyaKGWArYm2VpB3GCxeqqCCfnujZBAs0OBlzED4+T05Qnc4aK
	 tuESFRqHtj2o/8mw7blbp7XyxiE81yJJ/VLFjtBq1YrJDV43Mag2G355Bn5IzL+327Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dDEYhUeE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1861606A332
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dDEYhUeE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDF4D1F01566;
	Wed, 16 Dec 2026 11:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420757;
	bh=gvZ9XV7z4hesXO9mdZYZUmwM7KtfGflxglGeD0hLV2A=;
	h=Subject:To:Cc:From:Date;
	b=dDEYhUeEOc53P/t/EDv37yEgzDqCCyK7AfokDIe9JEq2scTHG+tUqjPAlbCWyMaiL
	 +vPaTRY82heP04k9w9UjMIbF9jL7lxsmLcnCSyXD2hTLTpyharpCbjZuiI9e0rWgig
	 QebYBL+81EY0n7nNGnMc5vbKs9meMcoN+Fo1+FYw=
Subject: FAILED: patch "[PATCH] pmdomain: samsung: fix device node leak in exynos_pd_probe()" failed to apply to 6.1-stable tree
To: 2522445001@qq.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:56:32 +0100
Message-ID: <2026121632-overcook-cursive-1fde@gregkh>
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
git cherry-pick -x 249b101e717607a60904d46101916133997e3ceb
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121632-overcook-cursive-1fde@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 249b101e717607a60904d46101916133997e3ceb Mon Sep 17 00:00:00 2001
From: Yuwei Chen <2522445001@qq.com>
Date: Thu, 26 Nov 2026 12:25:37 +0800
Subject: [PATCH] pmdomain: samsung: fix device node leak in exynos_pd_probe()

exynos_pd_probe() looks up the parent power domain by calling
of_parse_phandle_with_args() but never drops the reference to the OF node.
Let's fix it.

Fixes: c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular platform driver")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Yuwei Chen <2522445001@qq.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index c8c2ea06e990..01017c406fe6 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -153,6 +153,7 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		else
 			pr_info("%pOF has as child subdomain: %pOF.\n",
 				parent.np, child.np);
+		of_node_put(parent.np);
 	}
 
 	pm_runtime_enable(dev);

