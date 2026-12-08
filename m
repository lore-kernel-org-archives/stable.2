Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747026;
	b=FnJF+vA6IqDbMs6+ZdcXFlgBElSOZaOG5wfkwDQXISo24ygDVM06BxUCBAnqtQKR7z7K
	 olS7aVkqA32aMn3cKWW1eAmd5vcSgG2pcmWAzbuqp7qgQo+dRRl+oJ5SHJrXcpgjyXGU+
	 y1pzNmeBr+Qp6geWtH0+vXfBfz2/ADAoy1JqpqD44v3kXalGL2HuD4glcYmyayfd98XQ9
	 xh0hbGWqrsFYQX2jDsH9yHNdSzJYLkk0ojlv3UInm+q/8vc/zU1isV2sXktAK8/jyNM8z
	 S3fja54QUhIRSUzFElP7ocrp1DEltpGGSAOHkvJGY/hf0kdcD5nrLet5ylsmUAQF6TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HCuXxJQAGkTJmrMLPrtv3BeBPTJYOWYbhIIB/+KFzkk=;
	b=y8eOGDF00BKAHFDt/deJs7W/XQ2thQe12aHiaiOaJ+CuvD0Ed+MsvFMGCk88qomnJ8Nd
	 oClq49mZhejCpfzUoLeF5j0ybSb5zRP1ENPr03FL04yvJUuNPCafYuPc9JJlsD8dK9Dp1
	 tYMgh/Satx7t82ynhprW2vpoo4mIyfvT/c4pnQv5lwyplwUWl1JShFMgnayRXumjucsZI
	 axUKPpFZ1cUUNJU1MoOq5C6yNMhbn7JOCdTNHs0dotUFiH50U50PT21Bt2yPTe0b0BBjS
	 Ryv5JeYM6eo03eYmEBbKgqXH0n0k1oSLAKE/Pz4sOP/UPPyjtwFJeB2KBx4hUd8NPtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZqf4NOK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57842606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZqf4NOK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 963BD1F0092B;
	Tue,  8 Dec 2026 16:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747026;
	bh=HCuXxJQAGkTJmrMLPrtv3BeBPTJYOWYbhIIB/+KFzkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RZqf4NOKUcOjGq7JCmJfREP/qpVTrFbzUec9HbE/pjZZqSZ1xAB9qmFWJoEOzBh/y
	 VgrM3TormSQw849o7tL90P3QnRePTxRQnMr6JL+K52jL5zN5FCrEoJ2PvbJq0liFJD
	 nwxfKJCn7waDtdcJz7EywR5it7tui7qRVJAurAfGHTWsy7NSyMakHIzMfZWTRt2pOl
	 MUPW4op+NSjZlzKoH+Ck3qTPK8/hg4mMhtfWDOQCxGHTpZVYuSp25/LTJdbifWlWq7
	 NEL5YpcPjUoF1PJgKZc3vB4uhU52W9Kc/8rcnfmQbxE6lNAmJeqRSmNEF5+CZ8AjHY
	 g+yb3V/cHDTfA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Andrew Kreimer <algonell@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] net: hinic: Fix typo in dev_err message
Date: Tue,  8 Dec 2026 11:23:43 -0500
Message-ID: <20261208162336.2818577-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120740-defiant-lisp-bf8a@gregkh>
References: <2026120740-defiant-lisp-bf8a@gregkh>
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

