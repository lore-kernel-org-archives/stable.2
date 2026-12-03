Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286498;
	b=i/uMuZkESwvyfSkv3MmP6TEM+fQF/4jWZIbU0fw0/AseSK9AQDo3y7IcvqwB34ERVDPV
	 QFEdtQsQYsLOcMNq9uV7qje2sJild9SV83dq2VlEbZMxKYj9UpnnEOrZWN18xr+wqizPB
	 vDCN1sgVpKyQMmoNL3w0Y55ZMijjApzphAjxfz/TyTcA66chMKqc1rEE1x+mYRZPAYpED
	 p818kQy09EZ8O6x+hM2p+ZQ1hVyNY4PAWM7XP6Yf1sVxGqSNeVjprmQleXGDtX03IseLa
	 xlwG+OCQL0288279x0gJ9I1T5a63QYg82BETzfANLJTl/48Vw7OQ2ep9KNKA7KUxYlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AO10cJocNSMspVPaLeqZLJgQ8irTVJRwH7XrAQ73QAw=;
	b=oiLgNXIGYJPofaUxo4JIUoDryj6npXKY1rj21BCAcgFA3t/7cCwSjWOUuJujCoEb11UA
	 qTZWDgg7d/UpkppfSH4cfqygwtNjBGAA2Hi7KOemYso4IZELzRi4SaAZ2em8zXlja7Thp
	 5L7cJ/gd8D5i6VD2eKjgYgfSf9PFtyy+LzaDDZ4FKb0d7QOaqIbwevDJFMAaRTrmki3MV
	 Dd31i8ygXv49GjltrvvWBUTXV+17p8aEH7T1WBl8XY33RhwL+XhaNJAcQol69y5Kbhhxa
	 Y6iO9PqJAJmgu17j84F2EPmlP24XfBxzhKknn8swzQcDEZpkV8BYeZwLAQst5WMKkqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tekzc97p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DC7606A32D;
	Thu,  3 Dec 2026 08:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tekzc97p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25EC41F00896;
	Thu,  3 Dec 2026 08:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286498;
	bh=AO10cJocNSMspVPaLeqZLJgQ8irTVJRwH7XrAQ73QAw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tekzc97peXtTLXpolopDgAo9ygg8pLXgsXGR7tkFE9Wyn//Tcp0UeE0avZM1kK1kL
	 2CXMOFWlKLSa8FRHMuQ1GXOvo/OGUigz7IhPAupwOLmWBs55qPCzd40eY9uap+0tKd
	 2QgNR1pWCCwRGXEG/1v1jnpFLBs5J4bHxKq4P6HkVFCkAobvLygoJ0bvmFPhskLSX6
	 o0iJ+puwlIvlCL9da0GT6XuN+/T/d0uVAotX54aWWfWTuIPYFx/id8kAQ6BxIhQQXr
	 W2foXpXmXVlTpwMdWVgQzcnY2tnZE0ogsu2IURNToP1ro1YbgXLHLYU2nKVbo6G/s9
	 3cpuna9348/3g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-msm@vger.kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>
Subject: [PATCH 01/10] mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
Date: Thu,  3 Dec 2026 08:28:01 +0000
Message-ID: <07e8f9f574705f164bcbe11e6842c8aec50242b9.1796286447.git.lee@kernel.org>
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

qcom_ipcc_setup_mbox() declares curr_ph on the stack without
initialising it and unconditionally calls of_node_put(curr_ph.np)
immediately after of_parse_phandle_with_args(), before checking whether
the call succeeded.  If of_parse_phandle_with_args() fails on the first
iteration, of_node_put() dereferences an uninitialised stack pointer;
on subsequent iterations it drops the reference to the previous node a
second time.

Skip the remainder of the loop iteration when
of_parse_phandle_with_args() returns an error, and only release
curr_ph.np on success.

Fixes: e9d50e4b4d04 ("mailbox: qcom-ipcc: Dynamic alloc for channel arrangement")
Closes: https://sashiko.dev/#/bug/linux-2052db5b-c6e1-4da3-aab4-7612dc67c78b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Huang Yiwei <quic_hyiwei@quicinc.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Kumar Gutta <vnkgutta@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>

 drivers/mailbox/qcom-ipcc.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/qcom-ipcc.c b/drivers/mailbox/qcom-ipcc.c
index bb54295e03ce..19fea341bd12 100644
--- a/drivers/mailbox/qcom-ipcc.c
+++ b/drivers/mailbox/qcom-ipcc.c
@@ -239,9 +239,12 @@ static int qcom_ipcc_setup_mbox(struct qcom_ipcc *ipcc,
 		for (j = 0; j < i; j++) {
 			ret = of_parse_phandle_with_args(client_dn, "mboxes",
 						"#mbox-cells", j, &curr_ph);
-			of_node_put(curr_ph.np);
-			if (!ret && curr_ph.np == controller_dn)
+			if (ret)
+				continue;
+
+			if (curr_ph.np == controller_dn)
 				ipcc->num_chans++;
+			of_node_put(curr_ph.np);
 		}
 	}
 
-- 
2.56.1.911.g883d8bcb20-goog

