Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516553;
	b=q1oxclSuypu4zyQb9fCXEUIPbtjBp0MZ1TG8yqtnwpDGA5/V0H66qolLurAMjRIuBV39
	 bC2Ze7f6i+nRYkVwlUeCui4ieeRtriFHrhQ1X3AjcGk4Ptasw4KD+1rq2Bis2vVgHwV8c
	 oEl6dz7xorWsumRdsBg8Qo3sGkdq7ZKgTl+wkRH37MMpjE5Yz5VhjYATfHQZ5/BnvDw/9
	 PzmwZgZtrncafxEycfwbvbeYv+ih2K3PDFojD6jf5lSvNJn+JSZjW9SXTon2MY98lnwhX
	 pTZ3BgxpAH9xQhyqwXCDIdfaW8MjV5I2PQKCd1TXmYCK7Yskfpy8PzFY1DPmQhJLHEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vY4ncJbnuf9zvqK8pfan69OujrSgtTUBGwW1eKm0n0Y=;
	b=XoJV0o1V+MGpVPup3JcfRWdfY5xeuoy+C1nqMkJtQ7L4tDihBVluVflcRUna3Y3kcTXY
	 s9LRkaZ/Fe1tSW1dbSsfb5pzdfkS2kwL640oG7pWZLoq2+aBdbmgKQbPGllOHwQoX/H3u
	 HWeVVe16ZnIHTDKk234qpKep6f8itwTTml8HK6+pygSAiHp7P2kMDO0QyOf0UbqKTMay6
	 pHnxSXmEoZc4gPsE4GIqWB23lD2Nf6ySd721t5EKvgkmyHxjsaN+iVb+xUKAmFyhCceLk
	 9dzYu2t3TDT2mq1gxGh6uQTq7eqAChK5oXOaksPHwmI1fxz5lw4XYl62iPKJi0hdmLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFFgOEAc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C620606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFFgOEAc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47D41F01564;
	Thu, 17 Dec 2026 14:09:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516552;
	bh=vY4ncJbnuf9zvqK8pfan69OujrSgtTUBGwW1eKm0n0Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FFFgOEAc4EVECZWi70qMb2et7uDzyrWwpABs2rv82gevclD532VJq2Scl69rm5rD/
	 pqetPPADVtmSoVcoquR6L/wt1FrVvI4tHbU8gMViyvvN4YtbRLdAVHyiN5UicXqEQZ
	 JH3/gAWYwg8fiVnwTZAy6fNZIhh8zvAUYu/86fgcgV3g5+pbeSit+X8AGmtE6xEfSg
	 2gB+4wxiR1XRpDKD3Vig+zZ/qjEPVmBARv464+LlKq8c2gcPetGpYGh38c5RNRwMFy
	 rs/rSn2USErrUVV8PydNPLmaEEqPvcaF3ePmzDdETktN/upeDYBc4teh7wXiVUowEl
	 tCQZnC19jhtbA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs
Date: Thu, 17 Dec 2026 09:09:09 -0500
Message-ID: <20261217140858.2886348-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217140858.2886348-1-sashal@kernel.org>
References: <2026121627-ending-buffer-0348@gregkh>
 <20261217140858.2886348-1-sashal@kernel.org>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit 82ebdcc2716d4d21acdc61fbe76bd3368f645148 ]

i2c_smbus_read_i2c_block_data() returns the positive byte count on
success or a negative error code on failure.  stmfts_sysfs_read_status()
checks if (err) and returns err directly, so a normal 4-byte read
returns 4 without formatting buf (exposing unpopulated sysfs buffer
bytes), while a 0-byte read formats uninitialised stack memory.

Return negative errors immediately and require sizeof(status) bytes to
be read, matching stmfts_read_system_info().

Fixes: 78bcac7b2ae1 ("Input: add support for the STMicroelectronics FingerTip touchscreen")
Closes: https://sashiko.dev/#/bug/linux-bd87edf0-6f79-4318-8780-d69205787e7d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Reviewed-by: David Heidelberg <david@ixit.cz>
Link: https://patch.msgid.link/20261127201050.3532488-6-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/stmfts.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/stmfts.c b/drivers/input/touchscreen/stmfts.c
index e774c31d32e78..c7cf1f48dd658 100644
--- a/drivers/input/touchscreen/stmfts.c
+++ b/drivers/input/touchscreen/stmfts.c
@@ -454,9 +454,12 @@ static ssize_t stmfts_sysfs_read_status(struct device *dev,
 
 	err = i2c_smbus_read_i2c_block_data(sdata->client, STMFTS_READ_STATUS,
 					    sizeof(status), status);
-	if (err)
+	if (err < 0)
 		return err;
 
+	if (err != sizeof(status))
+		return -EIO;
+
 	return sysfs_emit(buf, "%#02x\n", status[0]);
 }
 
-- 
2.53.0

