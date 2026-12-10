Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897986;
	b=IITvxJ+ZFRC4m1/TGxw7KHCcXDlMtJZa3bBNEz7SRqb5MCgTk441AVEdsw5SsIwpIumC
	 R6JRFLnMXO3NHkimhUHqrD0MwlYyOD1x7k0n3Zha58XMJUeXSvaMMSPjWs89zFPtRS4tD
	 bjcROQck75e0CVdmSM8qMxkmA5BPHPBSaggi1knZ6ZhtRuFBeXOZIhF5/5pkWvS7PT08t
	 FVNBXIP0jSjtNotpEgSIGGvIqDi6pk2o5o2Ds/xwk2EPLmFch3P1PC9/YSj5hXNGmjWrr
	 1P0gEMpzt89oiTVOi1ToZW+XraPF8Pw5aVuk8h9aWAVgjUZppDvF80dlT902YbZFdUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897986;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DA+sjRCHrcn3Svzby0iDxP2D45Srp6kLDJxXd7Cq2+A=;
	b=nzEEsnS1TYb7iLkL5/QlTjKmnOdNvxOIKRGU4IuYPMGR8YwDx+p8xhZMrPGzjGgVkm1L
	 o2jBHBX3DyrJgKV2uEZPSM18P0OH6H8N9EMvl0X9scnor0WAOF9oh7un80hJhy5pnvLog
	 TCIrnQ8re/HFUfN2Uc2iHgqgVmvj33rLVl/hORPdO1EoHlhj+TtxgOL52UHV3+zjO/XvJ
	 PTcEeyzfEt0Wzlfb+mwiHcYZCXie7UWfb6lGTlPt1wOIyQ3kFjza1BqOZHsoZijUncV4/
	 jHiKBWt+TsAAaugheYowE6UOYAINLL4ZfrnFY4kLzU+BIxnpVNalxqVdaQIeWWC+fxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oSKPGMgD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24EA606A6AD
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oSKPGMgD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0B361F0092B;
	Thu, 10 Dec 2026 10:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796897986;
	bh=DA+sjRCHrcn3Svzby0iDxP2D45Srp6kLDJxXd7Cq2+A=;
	h=Subject:To:Cc:From:Date;
	b=oSKPGMgDCCuHsCIiM3kNJTTzuPCLublw92lqn5T0s49+Riwissf7XU71MA9nuoSCj
	 NPdGOYqloVL94SN6YuA6Bum+Tk+Cf6JFlZzcSUR5f7YFcxgE0J9DMRfyuzQxb54hHK
	 3TJ8kwxhluRSbl7uAWnuL8m0YZkCX6PxNcBkoFuE=
Subject: FAILED: patch "[PATCH] usb: cdns3: imx: fix kernel panic on remove due to kfree of" failed to apply to 6.1-stable tree
To: xu.yang_2@nxp.com,Frank.Li@nxp.com,gregkh@linuxfoundation.org,peter.chen@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:19:43 +0100
Message-ID: <2026121043-cherisher-hatchback-cced@gregkh>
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
git cherry-pick -x ce05cc49d8c4d41549f53c382a1588a43cb1c0be
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121043-cherisher-hatchback-cced@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ce05cc49d8c4d41549f53c382a1588a43cb1c0be Mon Sep 17 00:00:00 2001
From: Xu Yang <xu.yang_2@nxp.com>
Date: Mon, 19 Oct 2026 16:49:44 +0800
Subject: [PATCH] usb: cdns3: imx: fix kernel panic on remove due to kfree of
 static platform_data

When cdns_imx_remove() calls of_platform_depopulate(), the child
platform device is destroyed. platform_device_release() then calls
kfree(pdev->dev.platform_data), but cdns3-imx assigns a pointer to
a static global variable as platform_data, so kfree() on it triggers
a kernel panic.

[   56.809541] Call trace:
[   56.811982]  kfree+0x44/0x398 (P)
[   56.815300]  platform_device_release+0x24/0x4c
[   56.819747]  device_release+0x3c/0xa0
[   56.823413]  kobject_put+0xa0/0x120
[   56.826906]  klist_children_put+0x18/0x28
[   56.830920]  klist_prev+0xb4/0x1c0
[   56.834325]  device_for_each_child_reverse+0x7c/0xc8
[   56.839294]  of_platform_depopulate+0x34/0x80
[   56.843664]  cdns_imx_remove+0x34/0xcc [cdns3_imx]

Fix this by iterating over child devices and clearing platform_data
to NULL before of_platform_depopulate() is called, preventing the
invalid kfree().

Fixes: ff6d6e6c6778 ("usb: cdns3: imx: add glue layer runtime pm implementation")
Cc: stable@kernel.org
Signed-off-by: Xu Yang <xu.yang_2@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Peter Chen <peter.chen@kernel.org>
Link: https://patch.msgid.link/20261019084944.2051097-1-xu.yang_2@oss.nxp.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/usb/cdns3/cdns3-imx.c b/drivers/usb/cdns3/cdns3-imx.c
index 710334c3431e..5e92623296e5 100644
--- a/drivers/usb/cdns3/cdns3-imx.c
+++ b/drivers/usb/cdns3/cdns3-imx.c
@@ -218,12 +218,20 @@ static int cdns_imx_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static int cdns_imx_reset_pdata(struct device *dev, void *data)
+{
+	if (device_is_compatible(dev, "cdns,usb3"))
+		dev->platform_data = NULL;
+	return 0;
+}
+
 static void cdns_imx_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct cdns_imx *data = dev_get_drvdata(dev);
 
 	pm_runtime_get_sync(dev);
+	device_for_each_child(dev, NULL, cdns_imx_reset_pdata);
 	of_platform_depopulate(dev);
 	clk_bulk_disable_unprepare(data->num_clks, data->clks);
 	pm_runtime_disable(dev);

