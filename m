Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375163;
	b=DjJ3mlBwkZpAEZIPqC2Z5XNg/WoNk4FrE+CMvnNuHlIchkWqW4Xo7d6e5rIsNfLSDvzC
	 a2C6biTmqXvBlQRPOK395UTLdRFSNiGO3bGr7B/lM8AdHqJCKlQV9QOG00S4PrdjpKxa/
	 cDpxnOpNwfqsaJyi16UAABKaFVgLw+6kkP27MYY/OqHWRjISZod/RuIliBnB/Gf1ZtlsS
	 gIKb+618plas117sQaCJL6fAbXCUQQ/rIiUBWuFWpVp/J+iE2+PdNrIFR7ptpAAjVYQkY
	 vdXsVCcYtTh7s6rxGcDzL3HHD2hy45lTtJ5pdDZaogEWQT2MIbytfN5VfUVU+h3KvUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CbLuRX24379/NRMSmdTJlhs9fwpj6G6T7L0B8fnDTNY=;
	b=mkuEKKU54okgj7cpJy4H/jRE/RHQNDUgw1UwwrlBoahPCdMJpAZweVMdoaS2CmQoCyrb
	 nlQGQ8Hs72oXFrFH2A4hKIECFnAOF3FtmBl8HjIQrpNofpGOnXlM1VwHjuVmBsHIi6z2E
	 fWdawVmqDA8RRJO9r7K9G3O1ZZZA5pVXXie4p/MttghVgnOdRCXNsT8HPQEWmYLgF8C3R
	 Xx9/XnvS6sXP3d+Pdsj5QY8LFa0IMaozZkYj+simycr54epkZvps12+E/w4Ecnor3lNbB
	 hSrUX68YOWv3FaBgfSTrvAp5QNI064fnajcjhJZH1WPZ3DuQrh1ugADrx9dJo2zM8aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkP5fl9I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6093F606A332
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkP5fl9I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EBA01F00936;
	Tue, 15 Dec 2026 22:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375163;
	bh=CbLuRX24379/NRMSmdTJlhs9fwpj6G6T7L0B8fnDTNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AkP5fl9IaopYAy1tMYX6TruxRpRd2R8DsNA4gFBZg5HXj94j4Jj/CS1nmKCiA65GU
	 gvfJEaTcGjR0xUrp9OuFHcHjKE9O3x42L9dqSMRwu5nT3acngzRLNj7yWvlK7rvaT2
	 1LysALMJki0K6zAzj9/wCkEBteY5Hq023U/lY72vrUH2ChBO8Ht7iOFIlwzes4tguK
	 /7KceBHJ8uZgksrBsc7ffwDdru2EkggrmiIpnfRyCkfCtdfn4b9WxEBRHVr3n1c8Qw
	 wyjOF1wJDXVC6BnmKkBzJp1lhGDtj0BewyfdxyHQbov7WeGey1OKha+WMSah7djbl0
	 8K9dZb1BXUmpQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pinctrl: qcom: fix a use-after-free bug in system shutdown path
Date: Tue, 15 Dec 2026 17:52:41 -0500
Message-ID: <20261215225152.3717910-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121531-valley-quicksand-49fe@gregkh>
References: <2026121531-valley-quicksand-49fe@gregkh>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 6c940958950e5df52831fb8c78a045d426b09f1b ]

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
[ sashal: Retained struct msm_function instead of upstream's struct pinfunction. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-msm.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pinctrl-msm.c
index 4f92078dc689d..3d5ffbb2d72c6 100644
--- a/drivers/pinctrl/qcom/pinctrl-msm.c
+++ b/drivers/pinctrl/qcom/pinctrl-msm.c
@@ -1425,9 +1425,15 @@ static void msm_ps_hold_poweroff(void)
 	msm_ps_hold_restart(&poweroff_pctrl->restart_nb, 0, NULL);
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
 	const struct msm_function *func = pctrl->soc->functions;
 
 	for (i = 0; i < pctrl->soc->nfunctions; i++)
@@ -1439,6 +1445,13 @@ static void msm_pinctrl_setup_pm_reset(struct msm_pinctrl *pctrl)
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
-- 
2.53.0

