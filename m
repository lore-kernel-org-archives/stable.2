Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383551;
	b=GVdbUHJ+tm0GfNCRxkja5RydczvnJuBCsdvEGxn5OvCcbSWB8ZipR55XYd3K6Zi8hYWB
	 DRs1dqejPCZ2XoJpCNzLALqPxBcoTh1GadeZcaoU4obuvMJ2LnXj42UnQD5WW6CFWqOsP
	 wSyz7RiKyMs0xuFuVRrbTHoti97sHLDpOypx4IPG/TtjkM3Niwj8zK49AX5R45N8TrKQC
	 8lVwR+5z2JCkeNsaDkDNhKKXb8AbAOlbgvyEYms/Ml/uUJtlIXvRN5W97AP5wxy9fd0xD
	 GMWYMLhBsjehK9BIXuzGMxxf3Buz6mAqq0ImAWGzhh56Y24w0tKV2cpUSsvmQUxTIiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PzWMq9bG1CDIdBKb4L8Jrz4DdBBGLhS/oyp7ifAl3LU=;
	b=Csqx5WJHteSq7+mLr5YN0u/lAW9wvt+ZSMnsdnlvFsthh8wp3FbuQ4LUkoGRWN5zfZDL
	 Bw8huVguscOotHxxWwAdzFMFN+ZOkAmGvotOarN7n/X3mFHkxg9n3iOKBjrPG7CtNT53p
	 MMC2VJm5e0W928qOGYq9XJQrFiFp2F3VjFRHw5RRxZCSWrda/mI3EVeKtnue4a8Bc8CCb
	 tTmkwrbGi+E/k+co2Hi8nm2ciOs8sAOUDz2pJkq3uaZKgqO8TmeaVyqQr19yzXtZwh8vg
	 b2uhxmB57fD0n1MiKH/9190ehlXc1kUvZ+FPw2hp2jA3pdrR7jLV8c32SIWvsl7XJEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irblda9W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E77606A339
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irblda9W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ABF21F00936;
	Wed, 16 Dec 2026 01:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383551;
	bh=PzWMq9bG1CDIdBKb4L8Jrz4DdBBGLhS/oyp7ifAl3LU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=irblda9Wg2bQdRrEPXxBm6FR9pcVIc0iELjaRiUVu2v41w/NkRPWHtn6KBqxhKUau
	 IoWQOZDdHg2vpo+bES4hrt5/YWOZCaMclHTov0SX8vd6XTpkIrWYwEl9YIFTvEVt/r
	 k2CQnnDomMfQizNtRcbDL7EM0ESEjd5WxkVAMV5GnRXxmFY6wUFY+r92E4aHRhQd29
	 PpMgjg17v8Ypr80bvBFm3IlJr/cSaZPPXUEJhiKCSesMU2fzKM0Y9eeZsgB+P7OnJs
	 sH1mJjmiAsZAhu9hST1MVrQlP5ZQ5DFOV/YnV2oCB5kCQrL33JZnFC73EJN+Pr2p8Q
	 w5sJFUA6p/02Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY
Date: Tue, 15 Dec 2026 20:12:29 -0500
Message-ID: <20261216011223.1293580-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216011223.1293580-1-sashal@kernel.org>
References: <2026121533-heading-lumpiness-c6e1@gregkh>
 <20261216011223.1293580-1-sashal@kernel.org>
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

From: Mika Westerberg <mika.westerberg@linux.intel.com>

[ Upstream commit a026947e08d65375df593de2d02fbfacdf34b173 ]

The XDomain protocol retries the message when it gets -EAGAIN from the
handler. However, this also happens if the remote peer replies with
ERROR_NOT_READY as tb_xdp_handle_error() also returns -EAGAIN. This can
lead to infinite retry loop. Fix this by returning -ETIMEDOUT in that
case.

Cc: stable@vger.kernel.org
Fixes: 8e1de7042596 ("thunderbolt: Add support for XDomain lane bonding")
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thunderbolt/xdomain.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/thunderbolt/xdomain.c b/drivers/thunderbolt/xdomain.c
index 5dce306f48eb9..5b1b4a3e7c3f6 100644
--- a/drivers/thunderbolt/xdomain.c
+++ b/drivers/thunderbolt/xdomain.c
@@ -1241,7 +1241,7 @@ static int tb_xdomain_get_uuid(struct tb_xdomain *xd)
 			return -EAGAIN;
 		}
 		dev_dbg(&xd->dev, "failed to read remote UUID\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "got remote UUID %pUb\n", &uuid);
@@ -1296,7 +1296,7 @@ static int tb_xdomain_get_link_status(struct tb_xdomain *xd)
 			return -EAGAIN;
 		}
 		dev_dbg(&xd->dev, "failed to receive remote link status\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "remote link supports width %#x speed %#x\n", slw, sls);
@@ -1344,7 +1344,7 @@ static int tb_xdomain_link_state_change(struct tb_xdomain *xd,
 			return -EAGAIN;
 		}
 		dev_err(&xd->dev, "failed request link state change, aborting\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "received link state change response\n");
@@ -1432,7 +1432,7 @@ static int tb_xdomain_get_properties(struct tb_xdomain *xd)
 		dev_err(&xd->dev, "failed read XDomain properties from %pUb\n",
 			xd->remote_uuid);
 
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	mutex_lock(&xd->lock);
-- 
2.53.0

