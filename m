Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177829;
	b=XK6g77xk+2zoHWCwt5Vu29mlg4IMhqhDNPpic/ULIrg5QrKDFmtKcPX1pbuUSPZvtw9a
	 MOVIuVdSEWVf8HF/q1oHxyzQE1NcUZyVF8Pw/M/5WEH0H2y9B414PHiJLaahPCfMJwf3M
	 5Bys17OOg743/q/a+Qp8BJOK0KdycEVh0H6mOnT5CqUAqe585w4JCN+Vk6uWvGebxWWRs
	 LyE2f4wJYAOpfWXk0Ik3eFmmIP9p0PcyWAqZluSznJyiKczKFrxE4ojrN+bo6nf2ttvYY
	 ESzqx+VKl5ne3nmWoz3u4Fj69j5htDUxERL6ZIRzDrKBCW26L+sokJd7f/IVLvNwerg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177829;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gAZzbrZwpMzZ2sbVmE//m2AoZa9VuEsYJonVTa+MMR4=;
	b=k5AHUkXjrPFgZ5KQKXRhXiEqcE1otH5BbXd5PdCE3yusQS5gYNcT0nX8VFhrTFrida2A
	 +/w2glIwPZrrPXRaLdb4W0B+leTclRSSKjOjdBvJFwiAm+RTV6TIETBRShG5o0qxxexkJ
	 VJjXQ/08aDM4gJp0bAfhYAMXIJniRTOpun0K6+JUFB82UDr10I15aEKW3iAoCaFwUeJOd
	 Cnh5r7tnAhMPMPujMlCk+DntRey0w0yLmsxSqTVvKXf0jQ1esOvsUW00AqpQLTCcA31nD
	 u6RO+oQreEfLQ2rzrmf3SrykImobZdTUFhKacVq/w2smdEw7kCCjLpEo/HS01u4j7hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awIDcumC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64925606A31D;
	Sun, 13 Dec 2026 16:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awIDcumC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D9B91F01567;
	Sun, 13 Dec 2026 16:03:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177829;
	bh=gAZzbrZwpMzZ2sbVmE//m2AoZa9VuEsYJonVTa+MMR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=awIDcumCgvRtly+5+zDBUEXXaeSsuzlnpzn2UB+QFYmk3Aemnf6k1jsCvsMFcalCD
	 oH4BnYlZsFAKsrJeARBg/KSPkMO88sGEnAq6K5OxoskiOr9tRPq3IZCqS3hZ/A+qmW
	 qBn0kulr+/RvK9uITIpTLLi94PC6SnpE5b6NICwpr+VKp0asELl5dNbOtE5yjST174
	 U24SveTaYMNqT4I094ikqX0SfkMPCL8SRXsiIUEjjoSoCYaI8KG9c9+1y7L8xt8UbJ
	 Kh0gRqrIvmTcy7P7DFrX3G9EzQkq/Eu7ORKTx4bt9n/d/jFdiaL23f6cPmc9YJCjk7
	 9RaN/EJQUQJzw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v3 5/9] mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
Date: Sun, 13 Dec 2026 16:01:15 +0000
Message-ID: <20261213160241.3094679-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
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

qcom_ipcc_probe() registers qcom_ipcc_irq_fn() using devm_request_irq(),
but qcom_ipcc_remove() manually removes ipcc->irq_domain before devres
frees the interrupt.  If an interrupt fires during unbind,
qcom_ipcc_irq_fn() dereferences the freed IRQ domain.

Register irq_domain_remove() via devm_add_action_or_reset() immediately
after irq_domain_create_tree() and drop qcom_ipcc_remove() so devres
tears down the IRQ, mailbox controller, and IRQ domain in strict reverse
order.

Fixes: fa74a0257f45 ("mailbox: Add support for Qualcomm IPCC")
Closes: https://sashiko.dev/#/bug/linux-f9f9c7a3-ce00-42b7-9a78-843c2f3712eb
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/mailbox/qcom-ipcc.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/drivers/mailbox/qcom-ipcc.c b/drivers/mailbox/qcom-ipcc.c
index 34c7eaa3a192..268fd256633f 100644
--- a/drivers/mailbox/qcom-ipcc.c
+++ b/drivers/mailbox/qcom-ipcc.c
@@ -286,6 +286,11 @@ static int qcom_ipcc_pm_resume(struct device *dev)
 	return 0;
 }
 
+static void qcom_ipcc_irq_domain_remove(void *data)
+{
+	irq_domain_remove(data);
+}
+
 static int qcom_ipcc_probe(struct platform_device *pdev)
 {
 	struct qcom_ipcc *ipcc;
@@ -323,31 +328,23 @@ static int qcom_ipcc_probe(struct platform_device *pdev)
 	if (!ipcc->irq_domain)
 		return -ENOMEM;
 
+	ret = devm_add_action_or_reset(&pdev->dev, qcom_ipcc_irq_domain_remove, ipcc->irq_domain);
+	if (ret)
+		return ret;
+
 	ret = qcom_ipcc_setup_mbox(ipcc, pdev->dev.of_node);
 	if (ret)
-		goto err_mbox;
+		return ret;
 
 	ret = devm_request_irq(&pdev->dev, ipcc->irq, qcom_ipcc_irq_fn,
 			       IRQF_TRIGGER_HIGH | IRQF_NO_SUSPEND |
 			       IRQF_NO_THREAD, dev_name(&pdev->dev), ipcc);
 	if (ret < 0)
-		goto err_mbox;
+		return ret;
 
 	platform_set_drvdata(pdev, ipcc);
 
 	return 0;
-
-err_mbox:
-	irq_domain_remove(ipcc->irq_domain);
-
-	return ret;
-}
-
-static void qcom_ipcc_remove(struct platform_device *pdev)
-{
-	struct qcom_ipcc *ipcc = platform_get_drvdata(pdev);
-
-	irq_domain_remove(ipcc->irq_domain);
 }
 
 static const struct of_device_id qcom_ipcc_of_match[] = {
@@ -362,7 +359,6 @@ static const struct dev_pm_ops qcom_ipcc_dev_pm_ops = {
 
 static struct platform_driver qcom_ipcc_driver = {
 	.probe = qcom_ipcc_probe,
-	.remove = qcom_ipcc_remove,
 	.driver = {
 		.name = "qcom-ipcc",
 		.of_match_table = qcom_ipcc_of_match,
-- 
2.56.1.987.g2ec0ab4260-goog

