Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688426;
	b=1w0pArGa7ITJyNtrgGitvnlDCO52i0uf0GCg/eHAh5NlMRVmaMhT52H1Oa/Bvpv6YGqB
	 VsO/cDClnx5Wfqj0z0LKK+W0bZZS6OCGXfUAmxzYthRjcVsVe//O/wrFSfaof3aXdyqBT
	 QGFWN2yykHqL+DjBkkfUxknrrbaUTvvwoZ7eZtsjZ2CSoMcrNTdM7Ym8bUGdw/dSfys4+
	 xgDGsiPArErbHgo8nPREgbl1Oe0aSvl3Zc5xSi+hP/6mYaE1vqHa1p23MZ5CG4Ka16gZ4
	 ZEhOM11Nmrzla8G0k+uZHDQGAyAdCMXXTfGKnddkOGVzMJpIOERIDHmgqoYrQcKEeCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688426;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wsxj7JNIgBbF9/jLAIN3PcQ68FXt3ei8Ej/hqQc9tCk=;
	b=gbh7rqS6HENQcrncPGQDtcIz9Evxs6oQQa6ettlQt31ED0C9RfmNZofh/L48sGhyKl2X
	 0JQ8aw2PJnuydLcu42WzbJ/4QIneukcDJtuhVDY+qU+1pMKgtMncuP4mEjDwhp9/O2Svj
	 +cUgW000NIJaeQnOtbNZLtcDQOX8dH56YWW3j0irHj6GaB+mjhmgR/d8v1UcmeYYHwkQi
	 /a4vo/MSZWeCQkAeM6jVA/X906jbPPSy/gha4bxW5uGzFdOCDARNDPk3wnvWfOASvd9mP
	 GyQl5Oonychwviaj1lUXljHDJS4pCcB/RKT2tceRYw/HtsHMhov3KYJBOqE6n6ACUBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PYJnJLHm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793D7606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PYJnJLHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C07F1F000D9;
	Sat, 19 Dec 2026 13:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688426;
	bh=wsxj7JNIgBbF9/jLAIN3PcQ68FXt3ei8Ej/hqQc9tCk=;
	h=Subject:To:Cc:From:Date;
	b=PYJnJLHm62o/5q6/H1cC5iMMCy9XTzQyN4m2tByIgs9FaGFwjAjkPj0TuH690Fida
	 tngQQMWWsomz5WcXadSQyTEBkqWv5AzTW04Vtxq4PMUiCeVTTCp3pHGPCuTBblCvoj
	 qNpNcp+1OYJgPuvQvKyMsPbvc24poh2ufbP/DcL8=
Subject: FAILED: patch "[PATCH] pmdomain: sunxi: pck600: Initialize pd->pck in probe" failed to apply to 6.18-stable tree
To: alastair@d-silva.org,jernej.skrabec@gmail.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:43:31 +0100
Message-ID: <2026121931-pantomime-varmint-d109@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 1f72ce5236bebb40366627962874512e1338e4ff
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121931-pantomime-varmint-d109@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 1f72ce5236bebb40366627962874512e1338e4ff Mon Sep 17 00:00:00 2001
From: Alastair D'Silva <alastair@d-silva.org>
Date: Fri, 27 Nov 2026 19:06:25 +1100
Subject: [PATCH] pmdomain: sunxi: pck600: Initialize pd->pck in probe

sunxi_pck600_pd_set_power() dereferences pd->pck->dev on timeout.
sunxi_pck600_probe() never sets pd->pck, causing a NULL dereference.

Assign pd->pck = pck during probe.

Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PCK-600 power controller")
Cc: stable@vger.kernel.org
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/sunxi/sun55i-pck600.c
index 81c3b18a38a4..46632278b8f4 100644
--- a/drivers/pmdomain/sunxi/sun55i-pck600.c
+++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
@@ -175,6 +175,7 @@ static int sunxi_pck600_probe(struct platform_device *pdev)
 		pd->genpd.power_off = sunxi_pck600_power_off;
 		pd->genpd.power_on = sunxi_pck600_power_on;
 		pd->genpd.flags = pd_desc->flags;
+		pd->pck = pck;
 		pd->base = base + PPU_REG_SIZE * i;
 
 		sunxi_pck600_pd_setup(pd, desc);

