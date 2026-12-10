Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912474;
	b=cirzLS2Fl9cFEy+t7tpIVBtU5bmNkjvPUi44ElIjt32ye5+ibH56C6ibHSKUk1CzhLf2
	 y8pzZ0m5m44YS8+2h/+aVSPb8JMGsw6eFP4pSr63TZDFjQhiMRrFk5G1QCDwJsAEwfHsb
	 EBazsNKK4yOrm2lpyxv/oNQXonOEDvBJTTnkjOtzQ94d+oAP3FvR4aT5tYVkOBdYXNz6l
	 ORaxMVRMrDm0+ZMlZfHx6i/dtQ1h30niKunJzinGyvgsanQxUp5trYyPeXBIKbsKGq0Uo
	 Kc52myfDcxZlCvcyxpSBDEFttxGk3lLCMdlDyDvjrxtyt7ghL2lxVH/j1fx143ePXJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/LKS1dO6Xme6XVENyScABFbH3+i6WDd9MB4TsBaTg7I=;
	b=f1fpffO3QmBbgYieDN72hbt/FuyFb865c+YrYLhSEIbzH7oOevzr9Ez+ZiuQMII9Crjt
	 y8EcWYFbFNxlIcHEed6D3ueqESJVZmuIdCWPGkbMVc55v0/p1T4V+EdnPpe2WsJ/0M7bn
	 pIL553pOVJzEVEAvEv6CMFO/D2nziAd5TJYODmQcvySH2bCU3ltpxWLg/FfZ6VPtlkHG8
	 Lv+5sD38H40D22vh49F1+IJp38klvvlTzNPKb5nnFwBoUUQWGZswdbRxvDiH1P7G2To0W
	 o2d46nFjTV3JCM2GKbjeGgVoMeFO4yPvtEOvs66ZVlwpeCiUrYlVY1ynU0E5xwxskbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMMDCuO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CA2606A330;
	Thu, 10 Dec 2026 14:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMMDCuO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5C21F00A07;
	Thu, 10 Dec 2026 14:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912474;
	bh=/LKS1dO6Xme6XVENyScABFbH3+i6WDd9MB4TsBaTg7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iMMDCuO8PdDd0aT/+iGmXWvg5aslhfJpZu0W7qWZXQ3Hgayn2FMTo4kX9dPt0TJic
	 lAnk+KVY3XdwBQ9Oi3Ll32PQczWiOzlRaXFk2uW6ujY7JsoFu9JMLypuw0wc+nXg4t
	 RTa2BDlXOV1GfCZX+i56yGipqO4pfFNxv5/HPZI7SdLZ2CLxx1aIQ0BWbyn/6Rh94v
	 UtGtKni2aePpuXbocjdKhuBdnfVbHQGKAeNPV0uA2VlCo4FopPxXfPWhySZHprzOca
	 UNUQkFxjzAhpdhqzbTjYA0N9QKDaugHRmCQuVooBtsmviUNv8HqCsByAdiRDAxxlCM
	 /4BPSm8TTC1BA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v2 1/9] mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
Date: Thu, 10 Dec 2026 14:20:23 +0000
Message-ID: <20261210142101.2525555-2-lee@kernel.org>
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Konrad Dybcio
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
2.56.1.987.g2ec0ab4260-goog

