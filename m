Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286507;
	b=RRBLIqzxHGzmjD9bhHJ2fzXNFtAU+wKkvXdAzsztwnJlQHWLaB7QCBy+iX9kkTvQ25kI
	 cHapjD/iUI+/j5sq4cvF+tbAJpMF0mudfvyJUCXfzsLyYZANFopKU+/ixUD8l3Xttcuy0
	 SZN+dKq31tzc00pX2cZytjc07Z6zb4fXxq8I9XW3UKgISoRvkSs8HmW1egQJDgqnMgZur
	 c3BmLaiR8ykAmEsV4pykdmPPHSumAgM/4pAsjzodZDfri9fnPKjMDqZkxIaLcHBzhyv+3
	 0lTh+/cztyt1eW1AQmEe0sj8Sc1CteLTI/eTF0TNl/pAQeuHhThaUg47PDr+cCMNt0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w+PtdFsy9KA2mWi6qHJJufCMSJAzRZY1eWPEB2puXJs=;
	b=o/DHx6iyYwNKIjJp9dcZa1VDGEby4cIywpZNEP3xnMk3ePNs6zFFW0Rzz3nqE9TePt1+
	 EY2+kjMhZEx6ZF6je4/MzwC/fpJb+bNHJxOQXiXu54VvpR0k2B1YiuHuTAeV/IHUSrz7Y
	 TLrQ7Jw0TXuB8dGUdVaa7YCGSLXjj3XUq5W301pz1j7j507DTUgjCj5T1MRwoBTw8fpAI
	 e0mleapawynZJEjVJeoxJL7CaJ7/sHGQ/ZR8D4Vf/AYY5C/lmKgy2h7LMI0jJVuo9rYdu
	 IKE6mIDRp95ZMKzoNBZj5pHzpreebVvxYEcnosF0OpMuWJjRjhA2s2I4wgBsxYmbo0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7W0k9DM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34F3606A338;
	Thu,  3 Dec 2026 08:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7W0k9DM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC3BB1F0089B;
	Thu,  3 Dec 2026 08:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286507;
	bh=w+PtdFsy9KA2mWi6qHJJufCMSJAzRZY1eWPEB2puXJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T7W0k9DMe1gpQ6ceIOIqfvugYL9U1XVKeiMFpvOxc/j7L0ILzrLKg2ZZ0VNZKkU2a
	 nTFrCVo6X8Jgnf9qfunUoyGPmrLYfsis7OsNzLx/MMMTXT+0UcUN4tswXV2pgpQfVp
	 +cxoDf7VjjqlwSauPmrBHQdBn45O98OoqCuje4Tte9GgVb0hOaBOUUDGFaqPPVd1cx
	 i0CVAighlgp3qrcJ7VSm6yVXZeyiU37YaiPo6A/gQNaqSrgscSjeGuFFDjdR8TMmOd
	 VlfdRKkafKr1qDXFi0kGlgYtWeuNJafOpLEsustBhQMKDt0HCt0APpyaCQvxZbmqdt
	 sKqHzIo4EOHHw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-msm@vger.kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>
Subject: [PATCH 06/10] mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
Date: Thu,  3 Dec 2026 08:28:06 +0000
Message-ID: <461b81989c852bbc9f1340e98f81dba49b828667.1796286447.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286447.git.lee@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Kumar Gutta <vnkgutta@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Raghavendra Rao Ananta <rananta@codeaurora.org>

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
2.56.1.911.g883d8bcb20-goog

