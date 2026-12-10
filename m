Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912495;
	b=Fn5YIzGqGgQCmyCgLsE6S25jtHZNzhV9gb7YKrRzcFJ5DWMquaEK+H9CyJC5nloJ0F0i
	 laBRZxMRvKa+na9cgfOuPN+Rl1FWC6v23irFdzc5OPYL8eSGggF/uRsRd7XeYZaMQ1Lyg
	 MusB2VXmTJK4mkoVTYPsocVpY7ZV7ZMtzq4x4BZQA8ePRKAuIsYDXhJMfKtKedcllKXpg
	 RDoYkiTkYX5QAgdCzn4r0rOh+tJgs7GocSscVXXRoQtS3HFL8OQXae4ldU6L4NB1Nq8P6
	 JMzeqKM/IrR7ftJ+wof78v5ZdIbIb4htkewC3uF5uQLbh5AUhaMUjIC6HNTHAYmbjNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jGcS4blkE2E1I1xiX49hQDI/EJr8GGo+Mr4VzK0YT/4=;
	b=330lqYSru6pN2uvYXg1xZRfYQz4WNjXYbVcXy1bP47H/6OzEjB6uYAA/G3QyXJ9TxTGA
	 5yLFBNFTGKhyriyzmhZtDOmTZuhdyWjVAmtMHlvA19BLNkzAfFYyMxL1RTOrcg+RiHah/
	 IEsN+tatChyLu/SBjj7pFz/D1XoMqoawAxyf3zFFjUgfiqZNgLlgnT9c+TnItw9ZcNwva
	 XV90FXUU68J4BqZQyq+ADJa1m3R3/EOQevdg8CjNafdFGMefQ5zJ6ORCKbolRkDgJSORu
	 1a1BDEDhyVYguIzTWKHMt59a50jwMpgSlgH7dbeBkLPo3zcknszWdcCsH4w5y6amzzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h38ufoDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F26606A693;
	Thu, 10 Dec 2026 14:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h38ufoDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251301F00AC8;
	Thu, 10 Dec 2026 14:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912494;
	bh=jGcS4blkE2E1I1xiX49hQDI/EJr8GGo+Mr4VzK0YT/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h38ufoDH0pQgcPnOa2i5Y3Bd4+gdFpgn+Ou3ekSmjIGI5Og2dCqLt8o2IUJeK8/K7
	 M48h9WVPhd7VsRwHQSJjNGDm4/2Zl1K8PfWEQPslKo/wKxe+HTLAto9s1wDtWk3Dii
	 DgPjsgrlFAjnKcmeOhZi3arfxu2r1qPh5IkvmQkfcCxR31D61hMeyv6WHAnNPEv/1W
	 P4NBQXJjAiZPE3xLg2oK2Y3J0dT6qbwd3jw6a7TuCV6jLIkfl5sVT5o11IfXAYopQb
	 qE6Kz2cbQEMdfObm5dNBU09ohkQd0QoGxR34yn4uf2mnC5VSrHt8qR0XlS2OOhMyqw
	 Wx+CTXjrdSKMA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v2 5/9] mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
Date: Thu, 10 Dec 2026 14:20:27 +0000
Message-ID: <20261210142101.2525555-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210142101.2525555-1-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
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

v1 => v2:
 - Collect Reviewed-by tag from Konrad Dybcio
 drivers/mailbox/qcom-ipcc.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/drivers/mailbox/qcom-ipcc.c b/drivers/mailbox/qcom-ipcc.c
index 19fea341bd12..7481f88527d2 100644
--- a/drivers/mailbox/qcom-ipcc.c
+++ b/drivers/mailbox/qcom-ipcc.c
@@ -287,6 +287,11 @@ static int qcom_ipcc_pm_resume(struct device *dev)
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
@@ -324,31 +329,23 @@ static int qcom_ipcc_probe(struct platform_device *pdev)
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
@@ -363,7 +360,6 @@ static const struct dev_pm_ops qcom_ipcc_dev_pm_ops = {
 
 static struct platform_driver qcom_ipcc_driver = {
 	.probe = qcom_ipcc_probe,
-	.remove = qcom_ipcc_remove,
 	.driver = {
 		.name = "qcom-ipcc",
 		.of_match_table = qcom_ipcc_of_match,
-- 
2.56.1.987.g2ec0ab4260-goog

