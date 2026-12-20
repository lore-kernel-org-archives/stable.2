Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796101;
	b=MwSsTlyCIRbymCL6nEWidMBAOzpAEl7eC/UVwp7t0x22HQcA9wwKif/9Uv85VHNC7mnY
	 DfZQbROS2mkNGNNrW8V+x9fPPh7P12ma1Esawol5SxsJtnkl1swOfmES2I9MGztP0jw4e
	 BYVt7Qq2s9EoxAK9wVUc7eGuQ3JQoYYjn6ewChl1motf4xR+upZNhLEuDXGGU+K4ZEjVE
	 Wi0IQJ4RJWtZx9PQ1Oh9aATd1GFEICtUR1xES7++dlONLBwKsCX7AkhQxbexM9Q3SHVfX
	 Ftu+mMtsniy9BrIoZLhqru3LVIrM9qSiouHFRaOncWPsxqja0Ur9KJbXbLUXWjdFzMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JoHC7d89fcYC8PdSFz6V6Q83jSvbBi0DZJKhnQqHjaI=;
	b=0xWAgti4OG4FhDmLSHq6QG7xrC83+LRPZ4zwYcikDDN0j8bDsacQmaBLOWmcRG/a4TWy
	 oLkDKSBgNVLJbNix5RwwXKC3ifKZip8Wy/TArPdS7x+IXrLJvIH+ETd/5u0L4yXXyIskE
	 hiDMoA7Jjb/8gfNbuYiikPRQrTmAIuMaczKeXwEuI9v50JgoAkR2scvKMwrC47WK0w4BI
	 WitGDBGb2O4GiIstipVm26IPgqYf9NXgY0tEMiucuBJAmiUGGRgNge67oLp8t/4YScPvI
	 ILqON7d99SqPPzUR5Y+saQyT6UkD0Tjvfw1SuTezGdlKP1L1UXf0aDvh2WbZ69zuS4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiUrZ5jo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A98606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiUrZ5jo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80B891F000D9;
	Sun, 20 Dec 2026 19:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796101;
	bh=JoHC7d89fcYC8PdSFz6V6Q83jSvbBi0DZJKhnQqHjaI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NiUrZ5johvIDjTzxKkh+Ztw+XUmemYlpbLkVi7xryEHa7CFtFPB0TWBVNQXIZAB54
	 4Ae8K3Ht4dZxxk042JuyCY2N9mzXm8+G9huSidRxX5DY7shbLcV36sbf6d9NS23kYI
	 TnZRmlabNvvI7jhi6/4ToQem2j8jpMYrezmVQFVv+kO8XXTsPMwp801RxwEcQOMMnT
	 8sNqWO3ziPFW5z29ReIgkSPUYWZ0W96erQIiiVtuFFUrWwr1m+iCkFBTpPzskLG4S/
	 70wStks7lW7qtT90JU6zuF9mRFMujn3WW7phdQTJ+gr0rbB48/mWi9XKf5Av3vVsR5
	 L1zyyqXDH/QqA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sanman Pradhan <psanman@juniper.net>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] i2c: muxes: pca954x: free parent IRQ before dismantling IRQ domain
Date: Sun, 20 Dec 2026 14:48:19 -0500
Message-ID: <20261220194759.588385-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122012-morbidly-roundup-d7da@gregkh>
References: <2026122012-morbidly-roundup-d7da@gregkh>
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

From: Sanman Pradhan <psanman@juniper.net>

[ Upstream commit d4f750317ec2bee784c3ee64f598883b737ba622 ]

When the chip has an interrupt, the parent IRQ threaded handler reads the
mux status register and dispatches nested child IRQs via
handle_nested_irq(irq_find_mapping(data->irq, ...)).  The parent IRQ is
requested with devm_request_threaded_irq(), so without an explicit free
it is only released after pca954x_remove() returns, i.e. after the IRQ
domain has already been removed in pca954x_cleanup().  A parent interrupt
arriving in that window would look up a mapping in a domain that no
longer exists.

Track whether the parent IRQ was requested and free it in
pca954x_cleanup() before the IRQ domain is torn down.  The parent IRQ is
requested with IRQF_SHARED, so free it only after the child adapters have
been removed: this lets the child drivers quiesce their own interrupt
sources first and avoids leaving the shared line asserted with no handler
while children still exist.  This keeps the ordering as: remove child
adapters, free the parent IRQ, dispose the child mappings and remove the
domain, then disable the regulator.

The flag also keeps the probe error-unwind path correct, since
pca954x_cleanup() is reused there and the parent IRQ may not have been
requested yet.

Fixes: f2114795f721 ("i2c: mux: pca954x: Add interrupt controller support")
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Cc: <stable@vger.kernel.org> # v4.11+
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20260903234410.1896930-3-sanman.pradhan@hpe.com
[ sashal: Moved the existing i2c_mux_del_adapters() call before IRQ cleanup to match upstream ordering. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/i2c/muxes/i2c-mux-pca954x.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/muxes/i2c-mux-pca954x.c b/drivers/i2c/muxes/i2c-mux-pca954x.c
index a5f458b635df6..04c2c896227fa 100644
--- a/drivers/i2c/muxes/i2c-mux-pca954x.c
+++ b/drivers/i2c/muxes/i2c-mux-pca954x.c
@@ -88,6 +88,7 @@ struct pca954x {
 	struct irq_domain *irq;
 	unsigned int irq_mask;
 	raw_spinlock_t lock;
+	bool irq_requested;
 };
 
 /* Provide specs for the PCA954x types we know about */
@@ -382,6 +383,13 @@ static void pca954x_cleanup(struct i2c_mux_core *muxc)
 	struct pca954x *data = i2c_mux_priv(muxc);
 	int c, irq;
 
+	i2c_mux_del_adapters(muxc);
+
+	if (data->irq_requested) {
+		devm_free_irq(&data->client->dev, data->client->irq, data);
+		data->irq_requested = false;
+	}
+
 	if (data->irq) {
 		for (c = 0; c < data->chip->nchans; c++) {
 			irq = irq_find_mapping(data->irq, c);
@@ -389,7 +397,6 @@ static void pca954x_cleanup(struct i2c_mux_core *muxc)
 		}
 		irq_domain_remove(data->irq);
 	}
-	i2c_mux_del_adapters(muxc);
 }
 
 static int pca954x_init(struct i2c_client *client, struct pca954x *data)
@@ -502,6 +509,7 @@ static int pca954x_probe(struct i2c_client *client,
 						"pca954x", data);
 		if (ret)
 			goto fail_cleanup;
+		data->irq_requested = true;
 	}
 
 	/*
-- 
2.53.0

