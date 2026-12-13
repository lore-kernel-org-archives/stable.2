Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797202765;
	b=zL3dwXHRN3eg3cjkzUsFMO96WZ8Bj0V6Nz8n9p25C/oeVPeB3bximceqxt43iDC81DNL
	 Be6t+d4jpZWAIRsE9fbNQupdrda9jnspPMYdxhDR9AZiiM31EB37mud5RXqIham+HMgw4
	 9bX5R56Vw4y+LfD+6z1JDH7xGBryyNczByPRB7hTeOS4IFJwLAgJ3z6hXajy5cCk57iC4
	 xTihWLF36MYj4SxTGMu7A4hw9svob48ORzIPKcyH5r76fMwx0RwQtM8K5rikdid8PuFlT
	 MfnNGppr5d1eMkD7iG0Tq1uog+YQ/iFkA8UJ6CKHpcIQihc+0YFGOJTxNR6tSljnpTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202765;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cfQ+VZxQEIJ8NXa74D8EPEx/M3N8iob0MxihP6ntDJc=;
	b=kbSsofR1cumXyzuaPMHtVMllAK2TIvDrlZDOGJEwmUJXg1nQeB431bvA79zWqYEWmo9z
	 f3jzOIZ5dEfzjycRAtUDLbkHjTALriShOGJEgSH0CGzFJREed9sl8ouAOpHs+UBYvn2wZ
	 2ITpCY/fmjZWDt6K/4gaCIIhWIWw7WfbHwJQYFwamRIfuPDHWnZVHlv1caFNGx6O3YxiB
	 3Ld2Ahk6Kq9B4RzGtZahD1qDV49lkxu6q2RJmLA7sJCgPE+D8oZyPRIWGNqAj7tXYfpop
	 mKdKVmeRGzGy3Jict0EirwmxtAmvJCqXWXrVrIZ3mqYiyBeVYQ8QUA62WMqDEskTPnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9uuVu+6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0654C606A31D;
	Sun, 13 Dec 2026 22:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9uuVu+6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797202764;
	b=xQtut4huPm5rZguedOMj4SVp1XbrD2zI+TZOgY6wDx/6XA4PCYdkA77hW+yhuvdri4oy
	 JJ8o25+4o6hJycCPGHqW/FP81SxJEADaUhwSNOoRYEoON3CJQIwhw8o4vbxuAeIfL4gRe
	 mj/A2eGrkf1v+pdWP2RG1Cf1RNzaeYPDyz3hoQRggigh2q5Y5lXLM9u3FcTK6zHlLB3cd
	 QRnSHKA5OV1khGevjGrHxtlE/RHjPfkMb2cIqGAtf4SHZQf5HrJT+bjfHvVtf0/Gq/f+N
	 jOAKNpEs6YBn3WtfRaEOhDatpy+xFSuCpFecnArAktIhycZ2ltuDV4KjMSirKG3WsoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797202764;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cfQ+VZxQEIJ8NXa74D8EPEx/M3N8iob0MxihP6ntDJc=;
	b=aIwbX2rtsil8GB5E3OX8BZX7/Gr0+Tq7cyMcE+VDgwuB26Fii3Kd6VbuaunY3J9w96qz
	 mNa6rO2Ee34g2EM+AVtT/dPmT5n6zlSOztXeDgK5KXkEOEvd/jhuEGlWP8o/1zQexszuI
	 c7po4KZKHxEUTIV/O0CG0+PjnJDqwQ/QfcDstbq3aKsW0ufVBwa75a9LEGyskwUKvKItR
	 et9raSc1q4iOVIbkYrZiWm7FJSmfP7G/VY8FfxtbWgCEPiJc8tp/vMfOot/kGW6aX2cIz
	 JlZFKc5kvZWO0YwZ9Bzs2MDdB78t5HIRkrdc6f9MMZtazk4QYeLSPK28LPSiUxv64Cg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1163E1F01562;
	Sun, 13 Dec 2026 22:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202764;
	bh=cfQ+VZxQEIJ8NXa74D8EPEx/M3N8iob0MxihP6ntDJc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=k9uuVu+6AqaymuEjjD4U9XQDRZyMfjLwQZmKY4euNHnD1y9AvRv7vL9Aom2obkxmD
	 R03r6/XHay/LBr8QlwhKCkaFsHLtJtXgQkty3905BkqJSDTWv5VoA6jD4i4PnlWEq6
	 tu6asdTq5hTvc9rrsA1EipYvbhe7UMZTfWYOVRR1WbJxT36akbwgDztYD6lxZjbgMm
	 8+CVXzuNn/VzKca8kifL+yRmMpN/Bj9q5+t8nJa0lUueBFx2fbY6liGe9vEh0xbQh7
	 +siRHg/tuVjMKMq3F6Y3pJWfLSmiSbTzFJXUyT4naQhGD5PFALwBoZA+Onw5GSUkPC
	 dT1X2RrrH2U6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 953AD53741;
	Sun, 13 Dec 2026 22:59:23 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:59:23 +0100
Subject: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
X-B4-Tracking: v=1; b=H4sIAEojH2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3eTE3OJi3eScbN2kUiBRkKtrYGpmmGKUmpaSZpmqBNRXUJSallk
 BNjM6FsIvLk3KSk0uARmkVFsLAIgvHhx1AAAA
X-Change-ID: 20261213-camss-clk-bulk-pm-0561d2efdf9e
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797202763; l=6073;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=2heCpj4/C1okxxeuWXtQeNVhXjKvUjzKFSLMsOllX+o=;
 b=i0XzrJPlqWnJZmiVspGnbH+fVazdfbtth97R506PkOnxwZ9H1pel1haFy0i5FpNalWNfh0fJf
 je8fl7grTbYAoC3vAS/y2vtSOGJxJGRqOlEtGHGlt7Ok0iA3gkTCdHx
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Commit e4a73365ec8c ("media: qcom: camss: Add PM clock support and
integrate with runtime PM") registered shared CAMSS clocks via pm_clk.
Because pm_clk_add() prepares branch clocks at probe time and
pm_clk_suspend() only calls clk_disable(), the shared camera AHB clocks
stay prepared while CAMSS is idle or suspended.

On Qualcomm RPMh platforms (such as Kaanapali and SM8750), keeping these
clocks prepared pins parent RPMh oscillator clocks (bi_tcxo) requested
across s2idle and blocks XO shutdown and deep sleep states.

Replace pm_clk with clk_bulk_prepare_enable() and
clk_bulk_disable_unprepare() in camss_runtime_resume() and
camss_runtime_suspend(), with a devm cleanup action and a
devm_clk_bulk_get_enable() fallback when CONFIG_PM is disabled. Also roll
back previously configured interconnect paths and disable the shared
clocks if icc_set_bw() fails in camss_runtime_resume().

Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integrate with runtime PM")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Tooling note: AI assistance was used during audit and patch drafting; all
changes, build checks, and runtime s2idle verification on OnePlus Pad 3
(SM8750) were reviewed and verified by me.
---
 drivers/media/platform/qcom/camss/camss.c | 69 ++++++++++++++++++-------------
 drivers/media/platform/qcom/camss/camss.h |  5 +++
 2 files changed, 45 insertions(+), 29 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 189f4bada..18c8fa66d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -18,7 +18,6 @@
 #include <linux/of_graph.h>
 #include <linux/pm_runtime.h>
 #include <linux/pm_domain.h>
-#include <linux/pm_clock.h>
 #include <linux/slab.h>
 #include <linux/videodev2.h>
 
@@ -5970,38 +5969,51 @@ static void camss_genpd_cleanup(struct camss *camss)
 	dev_pm_domain_detach(camss->genpd, true);
 }
 
+static void camss_disable_pm_clks(void *data)
+{
+	struct camss *camss = data;
+
+	if (!camss->pm_clks_on)
+		return;
+
+	clk_bulk_disable_unprepare(camss->num_pm_clks, camss->pm_clks);
+	camss->pm_clks_on = false;
+}
+
 /*
- * camss_init_pm_clks - set up shared CAMSS clocks
- *
- * Clocks listed in res->pm_clks are shared across all CAMSS sub-devices
- * (e.g. top_ahb, axi).
+ * pm_clk_add() prepares branch clocks at probe time, which keeps parent RPMh
+ * oscillator clocks (such as bi_tcxo) requested even while CAMSS is idle.
+ * Manage the shared clocks with clk_bulk so prepare/unprepare tracks runtime PM.
  */
 static int camss_init_pm_clks(struct camss *camss)
 {
 	struct device *dev = camss->dev;
-	unsigned int i;
+	const char * const *names = camss->res->pm_clks;
+	unsigned int i, count = 0;
 	int ret;
 
-	if (!camss->res->pm_clks[0])
+	while (count < CAMSS_RES_MAX && names[count])
+		count++;
+	if (!count)
 		return 0;
 
-	if (IS_ENABLED(CONFIG_PM_CLK)) {
-		ret = devm_pm_clk_create(dev);
-		if (ret)
-			return ret;
-	}
+	camss->pm_clks = devm_kzalloc_objs(dev, *camss->pm_clks, count);
+	if (!camss->pm_clks)
+		return -ENOMEM;
 
-	for (i = 0; i < CAMSS_RES_MAX && camss->res->pm_clks[i]; i++) {
-		if (IS_ENABLED(CONFIG_PM_CLK))
-			ret = pm_clk_add(dev, camss->res->pm_clks[i]);
-		else
-			ret = PTR_ERR_OR_ZERO(devm_clk_get_enabled(dev, camss->res->pm_clks[i]));
-		if (ret)
-			return dev_err_probe(dev, ret, "failed to set up pm clock %s\n",
-					     camss->res->pm_clks[i]);
-	}
+	for (i = 0; i < count; i++)
+		camss->pm_clks[i].id = names[i];
 
-	return 0;
+	if (!IS_ENABLED(CONFIG_PM))
+		return devm_clk_bulk_get_enable(dev, count, camss->pm_clks);
+
+	ret = devm_clk_bulk_get(dev, count, camss->pm_clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get shared clocks\n");
+
+	camss->num_pm_clks = count;
+
+	return devm_add_action_or_reset(dev, camss_disable_pm_clks, camss);
 }
 
 /*
@@ -6500,12 +6512,9 @@ static int __maybe_unused camss_runtime_suspend(struct device *dev)
 	}
 
 	cpu_latency_qos_remove_request(&camss->cpu_latency);
+	camss_disable_pm_clks(camss);
 
-#if IS_ENABLED(CONFIG_PM_CLK)
-	return pm_clk_suspend(dev);
-#else
 	return 0;
-#endif
 }
 
 static int __maybe_unused camss_runtime_resume(struct device *dev)
@@ -6515,11 +6524,10 @@ static int __maybe_unused camss_runtime_resume(struct device *dev)
 	int i;
 	int ret;
 
-#if IS_ENABLED(CONFIG_PM_CLK)
-	ret = pm_clk_resume(dev);
+	ret = clk_bulk_prepare_enable(camss->num_pm_clks, camss->pm_clks);
 	if (ret)
 		return ret;
-#endif
+	camss->pm_clks_on = camss->num_pm_clks != 0;
 
 	cpu_latency_qos_add_request(&camss->cpu_latency,
 				    CAMSS_CPU_LATENCY_US);
@@ -6529,7 +6537,10 @@ static int __maybe_unused camss_runtime_resume(struct device *dev)
 				 icc_res[i].icc_bw_tbl.avg,
 				 icc_res[i].icc_bw_tbl.peak);
 		if (ret) {
+			while (i > 0)
+				icc_set_bw(camss->icc_path[--i], 0, 0);
 			cpu_latency_qos_remove_request(&camss->cpu_latency);
+			camss_disable_pm_clks(camss);
 			return ret;
 		}
 	}
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 734023839..a3a4ccff2 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -26,6 +26,8 @@
 #include "camss-vfe.h"
 #include "camss-format.h"
 
+struct clk_bulk_data;
+
 #define to_camss(ptr_module)	\
 	container_of(ptr_module, struct camss, ptr_module)
 
@@ -126,6 +128,9 @@ struct camss_resources {
 };
 
 struct camss {
+	struct clk_bulk_data *pm_clks;
+	unsigned int num_pm_clks;
+	bool pm_clks_on;
 	struct v4l2_device v4l2_dev;
 	struct v4l2_async_notifier notifier;
 	struct media_device media_dev;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261213-camss-clk-bulk-pm-0561d2efdf9e

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


