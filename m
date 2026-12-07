Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671193;
	b=YISxWR843Z3DkDP9VsLqeyTl7Qx3a2TJrROv28/VAlIQJe5jI7x2iQeBITcfn2eW291e
	 sZtCeWWn3BZ/sh/sj/bSPYbOEyUYCUx3IsINNgj2Zeq7UctfZrKCHg7iAIXIvY9U+ODND
	 6HzB0nO6gNlL9cpCQYUFSbjq4j5eN/8TenDGKG/sbYQMq7Vc7VOqQigKViM1rW1FDpK2y
	 oAjN4YpEUQEZMhz4CHs73GI/iuWFj9s0ZwpkFWBe09oFtLxH+zdv50K6b3Lk8gGgYDsf6
	 VN8y5O0MVcTO6eyg7RK9EkJJ8yP5w1zh33WI2SuKMh35qHm651lCrGtYAZGGGsQvllg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7q3nIHTcNNxsYRl+h0/rh1lFjBVfvpFM4tm8ySHAjVA=;
	b=IQxjncFyGRtUE/xlLecMdxXNoKIHZefCsoG1qyOtaUJ+dkTpvZzZVr6CCkX4QXZjfsad
	 //g6pImJb+ErtK1PfypjMHD32Gahs3UaVlBZYSHvAfj3WiapT/7+b0KdaEgLEcKq31uVb
	 DWWmfgyRCe3ne1EbuuvALuE3zeIntgkYrRPULVAZikQNUSTetJSV9ICwiLTEXMwib460h
	 3Xa/ioH8ioalUOgMu1fwgGhJ1WxMnByW/PxmQHh5LUr67PAhOOF8xZvXRi4hLsL12FBd+
	 6/8WrFMog1oGsdDtD/FmcrZNKoLKQBhrjnIe5vr92mgKm5ESSfWmrCD4Jmk1ayIEnwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z74jq9Yr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FC9606A31D;
	Mon,  7 Dec 2026 19:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z74jq9Yr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5401F00936;
	Mon,  7 Dec 2026 19:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671193;
	bh=7q3nIHTcNNxsYRl+h0/rh1lFjBVfvpFM4tm8ySHAjVA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z74jq9Yr3wMKnMnQsXodvQNg83pai6jUcVwj1SYiZ0GU9sZL5j5sREINFYLKz561h
	 mlgVTOpaCkFoHVRMv9SEKzorG+definaBxBpwZFk85NlZtZUQv9+AvhwPXqn1rHdSv
	 1rfpUdiKo7zUau/EGBNb4aEl/JfRD0+N6FLWgBdvV5VpazC+AUpP6dOrxM19NZyrXd
	 caI4JIYfqHzgeEmPo1S9Y8R3vjWCmzCyFFeQKWhkfASEgnjRjljR/2y3l6e4dS4gVL
	 NC6YquHG0CIHNAAj/2apRaszBvHMR1vtPySblzzCrkXli+dhMgVIdn4hW0OXMokq5H
	 czFSyBWGhvixQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/14] EDAC/versalnet: Validate RPMsg message length and offsets in rpmsg_cb()
Date: Mon,  7 Dec 2026 19:17:19 +0000
Message-ID: <20261207191843.1919506-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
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

rpmsg_cb() reads header fields from data and copies length u32 words
into mc_priv->regs[offset + i] without validating len, offset, length,
or result[TOTAL_ERR_LENGTH].  A short or malformed RPMsg payload from
firmware can read out of bounds of data or overflow mc_priv->regs[].

Validate len against the minimum header size and ensure offset, length,
and result[TOTAL_ERR_LENGTH] fit within both the received payload and
REG_MAX.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Closes: https://sashiko.dev/#/bug/linux-55979c4c-6ad8-41de-b293-06cf2ada335d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/versalnet_edac.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 729cf66c5c79..70cc35acb4d3 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -597,16 +597,27 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 	const char *err_str;
 	u32 *adec_data;
 
+	if (len < (int)sizeof(struct cdx_dword))
+		return -EINVAL;
+
 	if (*(u8 *)data == MCDI_RESPONSE) {
 		cdx_mcdi_process_cmd(mc_priv->mcdi, (struct cdx_dword *)data, len);
 		return 0;
 	}
 
+	if (len < (int)(ERROR_DATA * sizeof(u32)))
+		return -EINVAL;
+
 	sec_sev = result[ERROR_LEVEL];
 	error_id = result[ERROR_ID];
 	length = result[MSG_ERR_LENGTH];
 	offset = result[MSG_ERR_OFFSET];
 
+	if (offset > REG_MAX || length > REG_MAX - offset ||
+	    length > len / sizeof(u32) - ERROR_DATA ||
+	    result[TOTAL_ERR_LENGTH] > REG_MAX)
+		return -EINVAL;
+
 	/*
 	 * The data can come in two stretches. Construct the regs from two
 	 * messages. The offset indicates the offset from which the data is to
-- 
2.56.1.915.g69d5ec7298-goog

