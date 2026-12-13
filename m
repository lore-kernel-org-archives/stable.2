Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181012;
	b=SqGnbouKGq3bNGCyNygAIPItqbJMaoowXPW990kNHM7oqqsGjATlOXohlWGMHscJhAHl
	 Slm1GBrSBwG9dlp8d/1rAJdvoM2DCnKWM6LNOr9xnH0xp5a64CUw6q/OXoIfJNkO2XXAx
	 EQmBLEb5kNrQBt2CGZPcLAH6XeEw6XFf99y9twW+c+4B3tmKlODmVBgVWoNvgMrNkocir
	 PY8uuecXG1HSOhbh3VFtX5Bx8dVE2645sPJZrgERo69j0znVOP/Z09Q26LRB2snbtu+my
	 nyq5MQEQ5j2yIPQHq4SH0oSpIF/s6xqFKOl4t5Szy9xVtE8b94h8DDv9P3CoINT90yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5ayZyNK1K4lzWCAW88ffsaTpGR+OAJYDVY8qlzRsf/A=;
	b=FOoP1AOfOE89iGI6g+Vo7Qwc2qnUtRvvSjI6/C8A0ktQdrdmCmm92RRenQZuOHlRhV7Z
	 0mwq7Q5oK0nB2xO61jRA1f2yskqaK5oWOK1LCHf+tfK2Tubdg57ZG/xSa6ZeJ81lBezK9
	 hoW9QD8keara8LbX0QOdCG4ztBZBfWAUqbKJNit7v/cRgh6PUIDzCE7NlF7ip/f+6rHN2
	 UwE1eHfvlr9nGN54ALUwJlkC6BNgkFTdJy9igme+W+hvV+vuKaWG1JmPCqkWvJxwWUmao
	 8KtWxpObZNM4sMkuVrST+LOygTfdnmGa+7BSjW61ybOMxjcqQt/OtIWT4WO4e2mD5Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6pQu5kp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EE8606A327;
	Sun, 13 Dec 2026 16:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6pQu5kp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17F791F01566;
	Sun, 13 Dec 2026 16:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181012;
	bh=5ayZyNK1K4lzWCAW88ffsaTpGR+OAJYDVY8qlzRsf/A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q6pQu5kpeuL8stIMC4BKNP6qpeXMdvcnP8nt3T25oXUgZOqZW8PBe90t4afUGmBuj
	 0K9xA2v3aAONmA8XYMiVoAtghouHepjRu1eqS3c6141pRfkHVaUS5OdN7zh0n0uW7V
	 0tWosGwvQGgJw9mnKOu+HXic5uDOnsU2NhdfQiiO7GguSAFAAtbO4HxLNB+Bmlgw+U
	 Vt8PHyVWxTThDGdPgAsQtc5o1uft3Yp/I5xVSxC2DewxLxLoOPYAWjnRO67cwJnQCc
	 8A9AfI42/kGhaPVsxzZ4XfZRGpCo3RfZ1ncupzLde3V/gux821UucqU8Nmzy2C+L2E
	 JAAM6gLKzT6ug==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Sylvain Munaut <tnt@246tNt.com>,
	Grant Likely <grant.likely@secretlab.ca>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v3 7/9] dmaengine: bestcomm: Check rh_create() return value in bcom_sram_init()
Date: Sun, 13 Dec 2026 16:54:47 +0000
Message-ID: <20261213165545.3432049-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213165545.3432049-1-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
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

rh_create() returns ERR_PTR(-ENOMEM) on allocation failure.
bcom_sram_init() assigns this return value directly to bcom_sram->rh
without checking IS_ERR() and passes it to rh_attach_region(), which
dereferences the error pointer.

Check IS_ERR(bcom_sram->rh) after rh_create() and unmap the SRAM region
on failure.

Fixes: 2f9ea1bde0d1 ("[POWERPC] bestcomm: core bestcomm support for Freescale MPC5200")
Closes: https://sashiko.dev/#/bug/linux-c3caaf6f-9a88-4451-b40e-d061c1fdeabd
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/dma/bestcomm/sram.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/bestcomm/sram.c b/drivers/dma/bestcomm/sram.c
index d33e0f931682..24bdc06de250 100644
--- a/drivers/dma/bestcomm/sram.c
+++ b/drivers/dma/bestcomm/sram.c
@@ -88,6 +88,10 @@ int bcom_sram_init(struct device_node *sram_node, char *owner)
 
 	/* Create an rheap (defaults to 32 bits word alignment) */
 	bcom_sram->rh = rh_create(4);
+	if (IS_ERR(bcom_sram->rh)) {
+		rv = PTR_ERR(bcom_sram->rh);
+		goto error_unmap;
+	}
 
 	/* Attach the free zones */
 	regaddr_p = NULL;
@@ -111,6 +115,8 @@ int bcom_sram_init(struct device_node *sram_node, char *owner)
 
 	return 0;
 
+error_unmap:
+	iounmap((void __iomem *)bcom_sram->base_virt);
 error_release:
 	release_mem_region(res.start, resource_size(&res));
 error_free:
-- 
2.56.1.987.g2ec0ab4260-goog

