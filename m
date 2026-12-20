Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787210;
	b=Ma+DFZbkhsnHj7AUAwcN2eO9BQS4OL7SS1ywjiqFNLYxZX5ZWhKjMRdtccZqVFwVGLPM
	 wayhmoRB7geZozn0ZUzR2F7hvgr604FsDy1Rze4JXeK/hk81zfDyA91yv+WNBAD65Qq54
	 QQliOaAXUs7gfoTQm1fmNoM6j1YRmMkm4RTvv5NYSKp4kMSIkwmEnbRoMTDRCmNPmRF5J
	 m+2R6Fa0xSB/k/TtXSoHC2+5ikAVwNgChuCzHOUemQA09ARcm2VLLrHKnXO/3G3iyV7Eg
	 NodwdeCaseftA4rm6VLlmaO7bu9JwY2r01997dzqjtf8zYHHNqYk0dY1+/dPn3HI49A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787210;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T3IswHNDHOc5LOmJ4Yjy6Pb2gGqjwhgFDDLfnuSzb/A=;
	b=N+XIx68QbprMkIeeYNEqkL5UD/YsrSnfyLwz+kJvV5DBqfz7VYMfrwErQlrKPKTuBoXU
	 PY4DLpuwD2skkZvJ3uY4z1Gdol1zVpt6VPOiWXJBRJPFef08t1Ih3+KbohvskgMOeynPv
	 tUG8O+mfgGd/mUX4WUYbulx8GWo3fWgXM1UvAaGL6Po1ip6anV0JicYXuVsYc+IPRunbb
	 JQUCus3EsiLVPRQ5ptIWoc+7xB6c7oBHvG76eVJDThX321WPTFFP+awTo0rjHO4xwNnyj
	 p6SGKkaPoeuByLNSZytUAE6gFl6JZfSD74Sw3Jvk/VlmYovyWD+W/hHaJMK0/gQuPng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Wsagc4J/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F63606A334
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wsagc4J/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E2731F000DA;
	Sun, 20 Dec 2026 17:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797787210;
	bh=T3IswHNDHOc5LOmJ4Yjy6Pb2gGqjwhgFDDLfnuSzb/A=;
	h=Subject:To:Cc:From:Date;
	b=Wsagc4J/tW/C0brLBYSvUkQ7XMQKgElvDQUc5/UsGQVkcMUblSO5vBGgV1IvTX/Aj
	 vkGtnT0UY6afVNC07VcGl5gjZYPw3WkT9wKL9/qvgdznZeBLkpkPj/bQI4twrezsKA
	 28s+CiqEbwWnWJBc6LIyldrpmv1qJ3/fAMmcZNUA=
Subject: FAILED: patch "[PATCH] pmdomain: sunxi: Unregister D1 PPU domains on driver removal" failed to apply to 6.6-stable tree
To: 202300460064@mail.sdu.edu.cn,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:16:02 +0100
Message-ID: <2026122002-coastal-fringe-e37f@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 9b3137eb3d70b01eb1d8c75d26515232620d12dc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122002-coastal-fringe-e37f@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 9b3137eb3d70b01eb1d8c75d26515232620d12dc Mon Sep 17 00:00:00 2001
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Date: Sat, 28 Nov 2026 19:02:22 +0800
Subject: [PATCH] pmdomain: sunxi: Unregister D1 PPU domains on driver removal

The D1 PPU driver leaves its provider and power domains registered on
module unload. Delete the provider and remove each domain that was
initialized. Also unwind these domains if provider registration fails.

This issue was found by our static analysis tool under development.

Fixes: 0e30ca5ab0a8 ("soc: sunxi: Add Allwinner D1 PPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/sunxi/sun20i-ppu.c b/drivers/pmdomain/sunxi/sun20i-ppu.c
index 6af1dcad4a76..7a539e09f614 100644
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
@@ -164,10 +177,12 @@ static int sun20i_ppu_probe(struct platform_device *pdev)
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
@@ -224,6 +239,7 @@ MODULE_DEVICE_TABLE(of, sun20i_ppu_of_match);
 
 static struct platform_driver sun20i_ppu_driver = {
 	.probe	= sun20i_ppu_probe,
+	.remove	= sun20i_ppu_remove,
 	.driver	= {
 		.name			= "sun20i-ppu",
 		.of_match_table		= sun20i_ppu_of_match,

