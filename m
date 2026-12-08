Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746690;
	b=CnrZxKs8ml3T6E6cfVnucZrgEwehGApcFxrP/EUeiKHP5tjsLOWVNVVMnh82NHBIcV8B
	 B7LzIj/Bmpdq3c1rW9IsyEqOlxrKU8bj98j805c64Y5FASTzYQQzZAIrso0D37ixPnAI5
	 /ijH9OssxnJdvdDr/OlaNKohNIC5O8T92s2OPF//Q8EWSbqy5lu1/8ibCoyxBtCQcMj+A
	 iVA/Wgk/uxSKf64tPvdWJp+Pxb7mSP4s3tKPg+p43eXBfaTD1Vd0CHzoUTDa98FBkiEzI
	 Ve/UZxt+4UZ+MQAgGihgEopkM9unoxRd30Y05OFkuGF8N2AZVau7o+Xw5mAM3Rb607A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HCuXxJQAGkTJmrMLPrtv3BeBPTJYOWYbhIIB/+KFzkk=;
	b=OXBmp0uLsjJ7gUrEMyaPouhj/7FskonuzBZOtPlVYZEM59eHzSGrXDgNgF9n9eM2UzcP
	 9XTCrtwoODm1K8K5DHWfQ65eNn6ALKpeg95odi4KKJ4A4Rc3YOU07QCR8eKxz+Af2YB+f
	 nxrFhHN7a4oaiIh5gQwGaKqAOM807v8YbplKBPfIsolXR2Zf5414YpKaa2Q5OL6s9as24
	 iE4Um3DK0KwkZ2PwZF6vTB5kl/nKnDEhnY3PHpygQ1rDIGI53fn8VV5mFCuxGtozMRNra
	 vlIt6dz93IftDElQXxmpo8Q340xEciNwA3b+1N43iivUVty6UCsKo7ZRN6f2Z57Gdew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhXJm5K4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC823606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhXJm5K4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B213A1F00A04;
	Tue,  8 Dec 2026 16:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746690;
	bh=HCuXxJQAGkTJmrMLPrtv3BeBPTJYOWYbhIIB/+KFzkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VhXJm5K4fzaqYOUyDe8iGHugf88V3U9KaReTkxT7RkIQe0NTyp7XNH+9aIXEtnd49
	 dF2iPHFLzT7Uuhc8KXFfl0IASq2yX+0w84iAwj+r8rc77nGoCAhIFjWZDCubZw/5Cr
	 vwJv9gjb4kqDOmgwsr7Z3FizmIDi1dVJCYVPqhXSkiLm+jt4Y2Xxg9saPt+HLuO98N
	 v2I49pp8fgrkQBI5jzszzRufBrEUvqWx2qtwK1IQStfD2saooHxD5Rqndx7rxkl6IM
	 R790n4QSTizxZQtWqBvDuE6NKvHNbRvBEo06q9GpOO/n+eNv2lBc7G5iUBqoQN6Vfn
	 GY89Aejh4mg1g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Andrew Kreimer <algonell@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] net: hinic: Fix typo in dev_err message
Date: Tue,  8 Dec 2026 11:18:07 -0500
Message-ID: <20261208161800.2789124-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120739-sincere-unloved-6a28@gregkh>
References: <2026120739-sincere-unloved-6a28@gregkh>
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

From: Andrew Kreimer <algonell@gmail.com>

[ Upstream commit 6bb6ab852c19442285c50874954da454ae60c6c3 ]

There is a typo in dev_err message: fliter -> filter.
Fix it via codespell.

Signed-off-by: Andrew Kreimer <algonell@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20241209124804.9789-1-algonell@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: c712df600d05 ("net: hinic: Don't fail probe when firmware lacks rx-vlan-filter")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/huawei/hinic/hinic_port.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/huawei/hinic/hinic_port.c b/drivers/net/ethernet/huawei/hinic/hinic_port.c
index f81a43d2cdfcd..486fb0e20beff 100644
--- a/drivers/net/ethernet/huawei/hinic/hinic_port.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_port.c
@@ -469,7 +469,7 @@ int hinic_set_vlan_fliter(struct hinic_dev *nic_dev, u32 en)
 		err = HINIC_MGMT_CMD_UNSUPPORTED;
 	} else if (err || !out_size || vlan_filter.status) {
 		dev_err(&pdev->dev,
-			"Failed to set vlan fliter, err: %d, status: 0x%x, out size: 0x%x\n",
+			"Failed to set vlan filter, err: %d, status: 0x%x, out size: 0x%x\n",
 			err, vlan_filter.status, out_size);
 		err = -EINVAL;
 	}
-- 
2.53.0

