Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933321;
	b=SaCouBXZ/Zriz1IE3VYEttnjA5CWmpSXFJsdkyBHFrR0BW/yX9yROMHtFOC+o1nhS1w8
	 b7/oqx9QoaFjJI48VXcJovcJ4UjraybdkQ1NWNZbqkyqey2/KXO6c54xC71jLyTCmOcap
	 6XP6KIyEG2R/YmiUSOxlIHMUB8JnMDdzLx03ixcXn9q1XztANE2E/31IP1f9667oxoF8M
	 BB7yuRnlqTfnSk2J9kzOmdhcXkvSVf9Hmvn7e/707hXNiTfHD7sZCopHtyIHo/QsnTy3n
	 9P447EIMkzD1PLrKpq50km7ne3hk4Ex3gVzpdp4TNPM4U6lXHY182ZUNF3+dlBuyA4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jky81szbKHB+En0RMyC3+XMX171ux2Bfu3zXf2qVorY=;
	b=GNbhrzs4AMQ7UjsQYBCTnb8UzAs4AyaTCqgYdRFtTG1xB6ij6glc7QCB+rrZsfKW7vUm
	 G95+ja8GLfLdSPW1d8m3mIzok/ygmVa1+aofG6VN0MUl2axdi23I/SDb5tRvV7yMAHX7L
	 OqzZByVWoCBo6nuf908x0CfSYJLqnAk49CNZVXeYD9hpjZFz/7pQzWIry+14C3kmtpZmF
	 fxEpmohoPe4890/b+IHzEUhCJYFnhfnecRkWQUKkWMcIyxOp3EpjSxQMV89Q9cfp75eVR
	 jwATS36zj6WFwRMNkPcrpEdYHawEisVV2Lj2kGwGOzjGmIptnowC8TYsGRH0nbJcaYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVRRcPhG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020A5606A31D;
	Thu, 10 Dec 2026 20:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVRRcPhG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F141F0092B;
	Thu, 10 Dec 2026 20:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933320;
	bh=jky81szbKHB+En0RMyC3+XMX171ux2Bfu3zXf2qVorY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eVRRcPhG5rmYoPlLfXe1/RH21oEv60IuorcG/ueNTvI9vhdhIpQMRPa2TTaZDtRtj
	 TvClsS/lb6lMn7Kb8CH6arzbcVj/6obl8hL8uvIx/jarEtcju4vjyZuyJfeNQp8vS4
	 wRVQv3VQz9cNcf2vbU7AS/BzH3+IMyk+3e1Z+yVoGy7lGZd5ED6iExWCOUM8LE4J5i
	 CXXeXDK2qwmps5m0F7YEsosm1b0+yZ3F5Z07ac1FqmxKtnWJvOhDplItwuQUY3dwsV
	 LOitzV8ShzCuDKi9wiO6lrxV/CeicPaWLtcdwxnSAKherrsyHOO2sNzr9CHb26FLdz
	 uMHw4NgRuUK1g==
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
Subject: [RESEND v2 09/11] dmaengine: bestcomm: Check rh_create() return value in bcom_sram_init()
Date: Thu, 10 Dec 2026 20:06:11 +0000
Message-ID: <20261210200719.3541000-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200719.3541000-1-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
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

RESEND:
 - Collect Reviewed-by from Frank Li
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

