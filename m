Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343815;
	b=k8nwkCynLPoV74oS2tIcBIUhcHdgFMaAfWGagmqvww5KvTqbYWOKKFfvBPuiLJARTdCP
	 h3kvJTqFXMtmxriA7IwrlflhWl2/840NeJOZO9gpXr32+nFyKEFj+ClyKE1m0gjA7VwAy
	 s46qhErEo4x1vbzHeKPs144bYsm4VgJTabDGimSEqKqj+ImLgMLLs/P5scliVtUd0tVSB
	 +zjgNLF3WJtfiOB8CNmJYeV3140YHbvWoCmdFmofNSl8wRCYwUHEVJl7pPU/SCX7axoXn
	 JPIqKjcsa+fPGyuFBSLzhmWZnT5BFPu+EbDFDor1nxtXzMFVbhSLWqvKGtBS8W998gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343815;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4asPix1mKVKvGKLnSQzCrKtPM+OW4eakmjpfvNbZES0=;
	b=cKWj22O9LhttJLZkS4ZZl1JnQraNAIuPrXUkyLjLLsJLHUtUIrhUfrQ3uojYUtMPz0+X
	 fNlSUONLQ1NjtMUilabsji2E/t+JzcpScM66GrHROFhHAn5ZyQZXSk7founRxZjUHh0Wg
	 4z4CwqYg1qyIJpxXEmgT/wMqPmbItC2p2OQ5i0PBjvRLPYyHebiP4B+UnoSNflLdnno+W
	 gavOcSWC0icmwX2ldvWdbiAZO+20UAfOW1XLV+5vrn0bl8mvmeGaPS1TfcOLmhPXMBorJ
	 hqLXZH8BCvKv02gRFFwRMG03a4rFo1K0EsyEvXVHqqBujIO5z5R5onGJiX+OAaasrPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bkQtYsJN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93446606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bkQtYsJN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12BD1F01564;
	Tue, 15 Dec 2026 14:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343815;
	bh=4asPix1mKVKvGKLnSQzCrKtPM+OW4eakmjpfvNbZES0=;
	h=Subject:To:Cc:From:Date;
	b=bkQtYsJNWHl7labCAFxcqQyJys+KfxbOwwhOCBqzivGDYMAnJrsvqRNCSKr0NHK3E
	 KTu/p+PdSwK45ExPfy9TAv8EnNpROiRUX24VjRq6RImSVH0esxTJ4KRxAlrNsioRp2
	 9aZGyMNjC7wsV7qTeFFGMSNpdhkyE/4KspZn3oR4=
Subject: FAILED: patch "[PATCH] pinctrl: qcom: fix a use-after-free bug in system shutdown" failed to apply to 6.1-stable tree
To: bartosz.golaszewski@oss.qualcomm.com,konrad.dybcio@oss.qualcomm.com,linusw@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:05:31 +0100
Message-ID: <2026121531-valley-quicksand-49fe@gregkh>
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
git cherry-pick -x 6c940958950e5df52831fb8c78a045d426b09f1b
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121531-valley-quicksand-49fe@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 6c940958950e5df52831fb8c78a045d426b09f1b Mon Sep 17 00:00:00 2001
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 5 Nov 2026 17:09:40 +0100
Subject: [PATCH] pinctrl: qcom: fix a use-after-free bug in system shutdown
 path

msm_pinctrl_probe() allocates the pctrl structure via devm_kzalloc() and
unconditionally populates the global variables poweroff_pctrl and
pm_power_off.

If msm_pinctrl_probe() subsequently fails, devres resources - including
the memory allocated for pctrl - are automatically freed. However, the
global pointers are never cleared, resulting in a use-after-free during
kernel_power_off().

Schedule a devres action clearing the global pointers that runs before
the pctrl memory is freed.

Cc: stable@vger.kernel.org
Closes: https://sashiko.dev/#/bug/linux-0c3a18a4-3de8-489b-abc9-e9e3a8641ed2
Fixes: ad64498762dd ("pinctrl: qcom: Hook pm_power_down for shutdown support")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261105-pinctrl-qcom-uaf-v1-1-c9cbc0a93161@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pinctrl-msm.c
index 27f06bbc113c..0279aea617c3 100644
--- a/drivers/pinctrl/qcom/pinctrl-msm.c
+++ b/drivers/pinctrl/qcom/pinctrl-msm.c
@@ -1549,9 +1549,15 @@ static void msm_ps_hold_poweroff(void)
 	msm_ps_hold_restart(&data);
 }
 
+static void msm_pinctrl_clear_poweroff(void *data)
+{
+	poweroff_pctrl = NULL;
+	pm_power_off = NULL;
+}
+
 static void msm_pinctrl_setup_pm_reset(struct msm_pinctrl *pctrl)
 {
-	int i;
+	int i, ret;
 	const struct pinfunction *func = pctrl->soc->functions;
 
 	for (i = 0; i < pctrl->soc->nfunctions; i++)
@@ -1565,6 +1571,13 @@ static void msm_pinctrl_setup_pm_reset(struct msm_pinctrl *pctrl)
 					"failed to setup restart handler.\n");
 			poweroff_pctrl = pctrl;
 			pm_power_off = msm_ps_hold_poweroff;
+
+			ret = devm_add_action_or_reset(pctrl->dev,
+					msm_pinctrl_clear_poweroff, NULL);
+			if (ret)
+				dev_err(pctrl->dev,
+					"Failed to register the poweroff cleanup action.\n");
+
 			break;
 		}
 }

