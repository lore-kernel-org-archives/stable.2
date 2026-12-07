Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655302;
	b=HEJ9HcWXpGsaqYuNttG6YOMP8Je4iV//yw4VCWvsuHfp8kOBc0QEytKMGTveX+N3nGGI
	 TyyVuxEqJIH/wfIycsN3r/XT8gzT8/kkIZ5D7yM+tSBq9e02lVZ0qFz6h87FgS6aolTjQ
	 V7UorC7z3E2+b4lY2bNQ8y849O0UpPxKjy+5K1VfMN8mtEQdwJSqUM5pRTknaa1B8xjSC
	 tnrLtcGR5qzNhN7NSatl4gXhcxOkZggoWrEORt0AZIO23i+hsvbuDykyLu2j+3GfSsAHJ
	 ETmaSA0BTwmM/AF84gUbQkTu6oss4vpSZqHyGkuZBQ6JRVbHRrY1cNODRWvR2Vlov4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2XW62VV0URK7bOkEckkJpBsK3XHJ3YT/WLg51kiBmWM=;
	b=vKrgDb5U2/aw4xQmWR7YLAAEFQ8G3fm1SX/THkKXAAdmKrqeY7SSjWba+GnbZUSIX5XC
	 NJTleLXGis3iTK/IRG2OnMZ1k1GCiBDMSqxMf/L4mflVNPwVAS2kAlA7uXmpiLl6Nidqn
	 pdRalxPKSGshRBho4D/brYstEdi+0syKYRch7aGJRQ3Rex7QetfroScUxv2TBO0KpAIr/
	 N8s8l6tnmuz2naCipZvnvhDgFVe9aAkDjWBnnce8ylzVc2V7AYU5JWksrzsWf2XFlkM0u
	 oZPo2hSzybQN2kpH0cS+STlNzxdIOmWgSbUnhkP3XqaikHAaNSZ6LVbAn1SIBNvWaHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/bVlswU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BD1606A6B1;
	Mon,  7 Dec 2026 14:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/bVlswU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1DD81F00A15;
	Mon,  7 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655302;
	bh=2XW62VV0URK7bOkEckkJpBsK3XHJ3YT/WLg51kiBmWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A/bVlswUL2YHwMZWysmaxlvp364FEQa2ZI5SmKFIPpeHQGxN5aLmFY3RO5lshdod7
	 JlZqEZEsXqJIT2RElFDDIBtRB1fwEAVI6/j3te1FY2/rEdRr51OcA/zcWBZFtKuLeb
	 FQa9AZdypfraaAypqLZvQRoqgmtVgcrbMtV6QGE8RLYt1DGARsDln7S3vbwVH9MaIL
	 /3Y+tV1eQfBhk2iZu0jYGLFQQFUJbhu6o9YY0CwkK3CQ5okp0xsYlOrOzxVUp/XL1J
	 XpwMLJkpSqjrePjJacUogrJa58R6jhgMr0RDhkYG8iXJ6VmIISfGCLwuUNuzW/eB9X
	 gHoEN5niYmsvg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] nvmet-auth: Reject empty DH value when DH group is negotiated
Date: Mon,  7 Dec 2026 14:53:26 +0000
Message-ID: <20261207145416.3697979-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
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

nvmet_auth_reply() only computes the Diffie-Hellman session key when
dhvlen is non-zero.  If a DH group was negotiated (ctrl->dh_tfm is set)
and the host sends dhvlen == 0, the DH step is skipped and
authentication proceeds with an empty session key, bypassing the DH key
exchange.

Return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD when dhvlen is zero
and ctrl->dh_tfm is non-NULL.

Fixes: 7a277c37d352 ("nvmet-auth: Diffie-Hellman key exchange support")
Closes: https://sashiko.dev/#/bug/linux-7531dbf0-44f0-49fe-9d48-917996e69355
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/fabrics-cmd-auth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 34c2e14d0bd9..f2e479c23fdd 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -179,6 +179,8 @@ static u8 nvmet_auth_reply(struct nvmet_req *req, void *d, u32 tl)
 		if (nvmet_auth_ctrl_sesskey(req, data->rval + 2 * data->hl,
 					    dhvlen) < 0)
 			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
+	} else if (ctrl->dh_tfm) {
+		return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 	}
 
 	response = kmalloc(data->hl, GFP_KERNEL);
-- 
2.56.1.915.g69d5ec7298-goog

