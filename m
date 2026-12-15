Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338895;
	b=GFOsyKXrTBKSz/jIKhM0teZB8o4kDjATpkaT9TnuDch5+j1ZbuFZ8i2LLnASe647Rwue
	 m+4rB2DrEiDES3YLp1HATdeyJyXLDVVKuY/sc4fZQe2zl9Unej/0OsG/rjTTKetpu2Eac
	 Gn53TgeUTUCKdNKdJbVoQAhQondD+ZSvwY/TPHfV0EUR/7es92WqVwImJoibtFwYv21Ts
	 M9E5xT0U9v0YoqUt+wueZFwR/nTvDcDrg6e/qEqK+RphYfEskucNC1MHD7oMWmm2jTghb
	 gujWal897IPYhjgekg7kZXQT4NLJln9l7tVEm1VyTZZ6kObIoIL2qJEN7CIJMHrBKeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338895;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MOhsr7AVw81GzNkjXvNMqKve4HVywWmNJ1tOUs9MXi4=;
	b=zJxyQu6EQWd/2uBZCC+1EfjlDR1G+O4tMwB8QrvKdrZn+rQEx12Bq04F0PHbnj/khkA0
	 MOEe2pyuQLZctKuNesxCowoywE4cEzMto8bgo1tv23D1LQ+ACJqZj3sT9OKBlRgu1pL+h
	 xaoqDpnVVtS+JtUVcjkgGvFOx1oFtIgDj8t2Xa9vJSeadd902nUkJ0PpV0CUzfEvBvQaA
	 OFAK3EMIpcihBmWpnN8ZkDocXVuZa5iGQqjeDJepgtQm6gMBYywRkWaZbJL9bix9j0lvD
	 CCIBivXVT7fTNxTUqFZiHCvP90G6jOXsnq5WiLuMen+n8R+tTT6Hs7MrAGfCGsBNM/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=op215Nxu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A86606A31D;
	Tue, 15 Dec 2026 12:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=op215Nxu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797338895;
	b=vRw6DMuxMvLvnHRunHC1lIWCupJ6NCBRgt0BdK+9qzqp3hTWEpYEM1P0oE8azFtqrNkd
	 Rc/ln49H/VNMLZhKwBnN7Ffh6o4kgARcFCCACZ8D3cbzb7TFn+52Fz856pecwPY9JX/8L
	 v1OBil28oKVWMY3JT0yjU37OcNapVVOIcnv3ymYkm7e1YSpWsgHds4IjzOb/82aLJfWHq
	 9Zr4lrFLcLn1ejFVyp2rHqEJPzVMLEA0K6qr8kFVriP68T8/mzYYXJ+Yq1s0oMKnXqzTf
	 kImhA41LdFq7qb1YeVCbLwXu+F43qNLwh0LKdLPXCevUmxAjpAwzK0SQwGAgPzCa4hQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797338895;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MOhsr7AVw81GzNkjXvNMqKve4HVywWmNJ1tOUs9MXi4=;
	b=Qbpmo8gwB7bsknZkH37J95h+TYQONqIgtCG9EidLHtBbCKga+lT2YISNTp/60aJkRMIN
	 UvIkG/bAsbdroGh2ZUYU6pygMAO4BMSslzb+iL5FPt6zG6LAfNPMnTvObhMs0RRm9IGGw
	 Th33Ss40zLmwMGwi3lCXZWMjR1zS2efrdsOdhoiv6/tHYrHctl1NTbuLW2lt9BC73vE6D
	 1nzyr4z4GW3CrSoo0OONp6PRrnELNa9vxXY5IqXjj7FFJ4MqXCOS6Vv8wX2Jg/Q48JPH0
	 +W/HyUEFcXo6Ax8cIa/uGw0xW90dt4Z/6ph1OFKpUK+CRUNlCeD6pxf4KzPrkqQGOzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C6871F01564;
	Tue, 15 Dec 2026 12:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338895;
	bh=MOhsr7AVw81GzNkjXvNMqKve4HVywWmNJ1tOUs9MXi4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=op215NxuEqL3NlkHfIqBtH0IOEFhCYuC5OdMNK08IyYe+/ZUfJfapraofvT0uPF+y
	 aFIQ/rYyJ/IoHoqRyomlbSAET3tH0KoW18sTpvfSQN8EDecLxabco0T1pIipg8qi3s
	 0i2QCXpkLN/ZMdq3jZrVh6efMKYN30Q2VssdyzBLL78wd5FgPHxWLRar1IRq0XqWoC
	 KqvY8RE5OoMuYHKpELlIeUxDaCSGjUC1UFyCNEJLwSuBGPzUzVlwR7IrJD6JNgKR0O
	 gTO1zrW++VDPMZStUGrA2UW6lGVRBkcKCz0quGrDyVfuqzwJDOZsEzFUqZBHSUfaOz
	 o4bF/1pEMtGaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22A36540EA;
	Tue, 15 Dec 2026 12:48:14 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 21:48:14 +0900
Subject: [PATCH] soc/tegra: cbb: Fix AXPROT decoding for Tegra194 cluster
 NOCs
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
Message-Id: <20261215-tegra-cbb-axprot-v1-1-2d1daf582046@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7XUpFBQr1IxJMaAOwByQhUJc
 XcCjG/4f4PAKhzgU2yg/Jcg85RhHgXQ6KaBUbpssE/7NtZUGHlQh+Q9urToHLF8Nd5SQ67uasj
 ZotxLupbf9nZY/Y8pnh/Y9wNq/g8jdAAAAA==
X-Change-ID: 20261215-tegra-cbb-axprot-438b2c8ca7d7
To: Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-tegra@vger.kernel.org, stable@vger.kernel.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797338893; l=1506;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=4V8vRgdzR7riv5cpkT7Aj3P7OSwtcRwDQOu4R5K5W8k=;
 b=jMBtot9QY60/UMSp1XUsi43pPBsCAbzGsJnOktvHUEAKkn22jKkgWQKFKrRzs38Rm4dvSZCHJ
 d9kAEtpYB50ACrusHa9/B1tRk0plTyJkwvFDcIglX1xw4ucX8TPs3my
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

clusternoc_parse_userbits() extracts AXPROT with the AXCACHE mask, so
error reports from the cluster NOCs show wrong protection attributes.

Use CLUSTER_NOC_AXPROT, which is already defined.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.

Fixes: b71344221466 ("soc/tegra: cbb: Add CBB 1.0 driver for Tegra194")
Cc: stable@vger.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/soc/tegra/cbb/tegra194-cbb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/tegra/cbb/tegra194-cbb.c b/drivers/soc/tegra/cbb/tegra194-cbb.c
index 349db7a61..5ec1fd081 100644
--- a/drivers/soc/tegra/cbb/tegra194-cbb.c
+++ b/drivers/soc/tegra/cbb/tegra194-cbb.c
@@ -1655,7 +1655,7 @@ static void cbbcentralnoc_parse_userbits(struct tegra194_cbb_userbits *usrbits,
 static void clusternoc_parse_userbits(struct tegra194_cbb_userbits *usrbits, u32 elog_5)
 {
 	usrbits->axcache = FIELD_GET(CLUSTER_NOC_AXCACHE, elog_5);
-	usrbits->axprot = FIELD_GET(CLUSTER_NOC_AXCACHE, elog_5);
+	usrbits->axprot = FIELD_GET(CLUSTER_NOC_AXPROT, elog_5);
 	usrbits->falconsec = FIELD_GET(CLUSTER_NOC_FALCONSEC, elog_5);
 	usrbits->grpsec = FIELD_GET(CLUSTER_NOC_GRPSEC, elog_5);
 	usrbits->vqc = FIELD_GET(CLUSTER_NOC_VQC, elog_5);

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-tegra-cbb-axprot-438b2c8ca7d7

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>


