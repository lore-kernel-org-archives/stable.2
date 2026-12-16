Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420729;
	b=uR5jTmixoop7LRVSxoVfgHRNN19SHegMeUULc6AVY3PAtcXcQHDByKfFnskZPVP4Ia+f
	 jiRS9OtmfM88jdos8M7s8vMFJ7m3z8Rh2q909YYyjSNl7SfVqab5WsUYl/s3rCFQMoD66
	 YG4A71BoopQg5om0jKZie6kPOVYeBYKqxkK/CIlLw54rECgWt/fG9ooi0YZ9FaefaPxeY
	 10pC++JiwbkqaxOrknNQ/rbl9c3ClTWcVb1HVk0WlaJbN1zBBU0FBcPFfld8AYywKX8EK
	 CJVZQT3XHCnpj7dmEZqYc6Sv4+Bh1hSpvjLDWzj94PzF7wV4PKt6S+ckLb5TDWOlNzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420729;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UmNCMHu3/KivgLHaXQBU+rC6d000r4y1qFdhj28IXiQ=;
	b=L93jmM0dZeHE6JE7WYplC/oNUF1kyTXm8MRqNg/iD/YL1BGlT4dscrC1CCbcWQeTaQ9h
	 ayXGZ+fSXFQNjFx97DdoPixlOgtbG/RT+Cnc27N7fEJxwTn20XD53d0kbuBdzGP+x2Zfu
	 Aet36eOaFSIZm2Z9uQUr8dqNrRIfi2f+CzQyh0EcFlO83QYK1PzAgXrtcTWjqEqj2dXvI
	 5rOkbhWGxFDYHXbsv/PXSNlHqS8bdrLqqtUTz4950vy4gtdcD01FDACpnssZ9RtVocmUb
	 CwWbIU2PrlCamUbaHK10qezVM9pUjbAP8VzJP4K8KrFTtnbCzzGSsilowNvj2pv6+Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=npmZas5k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABD9606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=npmZas5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC5F1F00936;
	Wed, 16 Dec 2026 11:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420729;
	bh=UmNCMHu3/KivgLHaXQBU+rC6d000r4y1qFdhj28IXiQ=;
	h=Subject:To:Cc:From:Date;
	b=npmZas5keNTXD8155JC6EN3IIpCjCeWIUag0LzdP+9sd7b2tfYcaGaBa7kufCRLqi
	 5Y5Rjo97qA5QupsNGX7HQZDYC4FghJyTE5dAQj1ChnTNSAyziQLnR8m+eGVe4p6WmQ
	 8dVX7ZYhP5VVKXG9PPpcwKatYn6ITmK4gSa8A8bs=
Subject: FAILED: patch "[PATCH] pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference" failed to apply to 6.1-stable tree
To: oss.patchbox@gmail.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:55:50 +0100
Message-ID: <2026121650-patriarch-rival-06d5@gregkh>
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
git cherry-pick -x 81b7efb1926f9a21cac85d906481830b9bb072db
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121650-patriarch-rival-06d5@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 81b7efb1926f9a21cac85d906481830b9bb072db Mon Sep 17 00:00:00 2001
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Tue, 24 Nov 2026 15:38:08 +0000
Subject: [PATCH] pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference
 leak

rcar_sysc_pd_init() checks whether the device tree has a
"renesas,cpg-mstp-clocks" node by storing the result of
of_find_compatible_node() in the bool has_cpg_mstp. The returned node
has its reference count raised, and the reference is lost when the
pointer is converted to a bool. rcar_sysc_pd_init() runs once as an
early initcall, so this leaks a single reference at boot.

Keep the node in a local variable and put it after the check.

Fixes: 1c8c77f52d10 ("soc: renesas: rcar-sysc: Enable Clock Domain for I/O devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/renesas/rcar-sysc.c b/drivers/pmdomain/renesas/rcar-sysc.c
index 3c8a44c6d772..20acc9dece6b 100644
--- a/drivers/pmdomain/renesas/rcar-sysc.c
+++ b/drivers/pmdomain/renesas/rcar-sysc.c
@@ -353,7 +353,7 @@ static int __init rcar_sysc_pd_init(void)
 	const struct rcar_sysc_info *info;
 	const struct of_device_id *match;
 	struct rcar_pm_domains *domains;
-	struct device_node *np;
+	struct device_node *np, *cpg_np;
 	void __iomem *base;
 	unsigned int i;
 	int error;
@@ -370,8 +370,9 @@ static int __init rcar_sysc_pd_init(void)
 			goto out_put;
 	}
 
-	has_cpg_mstp = of_find_compatible_node(NULL, NULL,
-					       "renesas,cpg-mstp-clocks");
+	cpg_np = of_find_compatible_node(NULL, NULL, "renesas,cpg-mstp-clocks");
+	has_cpg_mstp = cpg_np;
+	of_node_put(cpg_np);
 
 	base = of_iomap(np, 0);
 	if (!base) {

