Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653988;
	b=CcPN291fUZkwSdJs2xgduOzcJlk/5U+RaoMcQ2EiEaBOs4aYPWCfvdvSZQsQLARK2OcC
	 8Z+mJ2gMdL1YADiGbvmfX8lQX177tbOtq7iWU8469OkC8Oyj29s1hv+NcKRy+3lcwm/UD
	 CHtsz1FXWmtPS12Uf7dWt6AXAm5Bv07aqtkwxn7phbxlD+G0gfdSqzbzTXowhjbviEr5I
	 d+Cyk/PgswVK6sYVki407+wVGzg+dEsofIreb4/yCcp/eZ4jg/1LVBU+T1UpI4cSJa+lT
	 +mrgyLDFph5quvmYBZKaw2fFJi0ASijrLratkziGsihXqJhCwDrAwCmVNsJI+WSlPbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=qSjPLamPZbn6yjCZbWx3y7L9WPhn/MEABc3sILEa5TE=;
	b=u+5FeWWnc3DKpPteGNGTLZRNkuxPQnHpZh5vPN+5qmhHhUScI2YR3Wh3TKQ7Ie5YVJSp
	 JcaMiHmvzkJbD4O48afopJJTnOzYIcDf/1vIJruciAB/Ux5HXBCTNhRZoIRHoNvC3r+eP
	 paCUc+ss8y+f/S/jw9Ttzb+PuNgBO4F6wAylra/+d308l72J8GMfNrW9LQOWsB6+yM5y5
	 oWih8+oCj69WorUiEnjsedGF1jhd+nExa6fYNSpv8uCc/LOaEOMH5444D7IOGHKyf3vkv
	 NpWpiCMUP92OnrFZyBvm0Yp+f4Ufc0ftkynter9QEuZRT0dGecUOcP2BTkaAjk+H6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=HvpMpbJP;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DB0606A324;
	Mon,  7 Dec 2026 14:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75DB0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=HvpMpbJP
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jjl2B6cX5z4yjjG;
	Mon, 07 Dec 2026 22:33:06 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796653986;
	bh=IAgHE7nzZqySqfLOvIWhed/M9TaEhCdJ9bjPB/9UbsM=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=HvpMpbJPloH6Vvv0TPVEOwqkifmjIP+wlVlR+nwhaZvFwG8hPK4AWK3jPhdq0uvgc
	 wXVEr6a/h2iftq/bMJcGwH59kIXeQ/r8/Q1yWBM4CM1t3YtzO0l1/0PPJBwGtBV279
	 D2m1PAZjD+L1gH5zek4TdvlcYxH2QsmLNs6fV/Uz/N2+lFuRGGP5KFYNkx/kpCEXYd
	 qcMHENk3HHLZAOXlb5UW6w6Fk/PhVUBZIoxcAfHc2LXxYv6tYzbd4dkcXupRj6SKlf
	 wPHKBEq86qzE5yWAmqNIDPnLq+dn24EiMJzSTKxV6VZtC+ZTt+X1xGcPKuupH8xTES
	 9nrOXPMNsepXw==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6B7EWxT4007725;
	Mon, 7 Dec 2026 22:33:00 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 7 Dec 2026 22:33:03 +0800 (CST)
X-Zmail-TransId: 2af96b16c39fa5e-0af5e
X-Mailer: Zmail v1.0
Message-ID: <20261207223303518hVcEQw1RB3tIjyctC0dYH@zte.com.cn>
In-Reply-To: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
References: 20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn
Date: Mon, 7 Dec 2026 22:33:03 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <linux-mtd@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
        <linusw@kernel.org>, <pengpeng@iscas.ac.cn>, <fthain@linux-m68k.org>
Subject: =?UTF-8?B?W1BBVENIIDIvNF0gbXRkOiBhZnM6IHJlamVjdCB1bnRlcm1pbmF0ZWQgdjEgaW1hZ2UgbmFtZXM=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B7EWxT4007725
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Mon, 07 Dec 2026 22:33:07 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B16C3A2.001/4jjl2B6cX5z4yjjG

From: Shao Mingyin <shao.mingyin@zte.com.cn>

afs_parse_v1_partition() validates that the 16-byte name of the image
information structure is NUL terminated, but the loop leaves i at
sizeof(iis.name) when no terminator is found and the check only rejects
i > sizeof(iis.name).  A malformed image whose name fills the whole field
therefore passes and kstrdup() walks past the stack structure.

Reject the unterminated name instead.

Fixes: 32e68bea9338 ("mtd: afs: factor the IIS read into partition parser")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with a RAM-backed MTD
device holding an AFS v1 image whose 16-byte name has no terminator:

  unpatched                            patched
  KASAN: stack-out-of-bounds in        parser returns -EINVAL,
  strlen() from kstrdup()              no partition registered

The name validation rejected only i > sizeof(iis.name), which the loop
never reaches.  The check now rejects the unterminated field.

 drivers/mtd/parsers/afs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/parsers/afs.c b/drivers/mtd/parsers/afs.c
index 7ab3d50f565e..ffe642a06dcd 100644
--- a/drivers/mtd/parsers/afs.c
+++ b/drivers/mtd/parsers/afs.c
@@ -195,7 +195,7 @@ static int afs_parse_v1_partition(struct mtd_info *mtd,
 	for (i = 0; i < sizeof(iis.name); i++)
 		if (iis.name[i] == '\0')
 			break;
-	if (i > sizeof(iis.name))
+	if (i == sizeof(iis.name))
 		return -EINVAL;
 
 	part->name = kstrdup(iis.name, GFP_KERNEL);
-- 
2.34.1
