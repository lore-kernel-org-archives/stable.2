Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515893;
	b=A1nIqQIMgNFOOV/3a/sl9MGEqFqWc19I6S9hcTwm5kMOtvHrmdMx61wa17sVAidoYbjz
	 AtnFDIULyS1ulkhYP6nqowgMEwKlKAA6x6CXeZrGZCGprmvinw3DtDs1qVzcvaZ7kypqH
	 FwjcoIN6ktqEYSwxcpfr9YVX3E6LWrgrsjDC22tdFFk5kkQRjHnexWcsE90NCtWNnvU7d
	 6Z4z0Ec7PXA/w18TB0Dkd+rdhn8zSOJsCaho/RMnceyutCGcXg7VsXOFwZYaToG2kCwbU
	 IjJz8IT43viIgaBmY1ZvOYrjiQJhj49l6WKO4MT5Lo1HeUDfItVQrjSPp7siELDO3Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WwIJj14Ih9hioFGeAjzreIOcYTs5WQipdHVWnsd6l5Q=;
	b=CMAN/++zmYINI9P8P6RbuDl8lmyrvUkrGs9jn/SMc4cgIHNGkU9Xdcn7skQjblg/z0mr
	 aEGulJcLlkKbVGdMQYHN+qdSKuRemO1BLXBOU/OonVKXD4L5mhKDd0Du8YuTFbWoMnEWH
	 yN0YWxt2iAQmeyDkvP1UqFNtExIyLRevlT3VsH0qNrXHLBXbsYzaSDl+zhdI/IwcQaHG8
	 Gbk+rdZwraavilnZpErENdflebR0Jqw1U34Qw8DJgjUmT8VOBmJWdRtnwALsHOKXXF4C/
	 ckGHu1102y/8cIvgsPOnCPB6cvGg5q0wf518iaAFXT/zLKh0+HoK6YIjqFGbgSNq5Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9slb6JK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A74F606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9slb6JK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922AF1F01568;
	Thu, 17 Dec 2026 13:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515893;
	bh=WwIJj14Ih9hioFGeAjzreIOcYTs5WQipdHVWnsd6l5Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e9slb6JKl3fch9NbuZlvhqtofJYEFt2VO6U9z6Qq246vdBPR+epsDDE0Wtx1p+Ior
	 sf6E85wkfq5hn8A54onte0ng+8/Z5ESRkES459zLNyFJuhlRGO8UPwXwqm6gNL/Rie
	 c5duV2KgITUS3ug7c29fvUaQBZT4lqAPv5CRHxF0CZ/8Czue9fYFlYCHT3ShvWd1H7
	 ll4FQw1KIlV23SU9XEi7MdQcJF3BdzJJY1scPCuswnP2AxB8lVFWqQuZBmRD0og3Eq
	 YDHq+kgVUPZSRVWYNStiPGF36eilv7cGVsBeW0sJr3Y4jmWJIMVKpeoJt5JOlXj2qf
	 /pzHBe+0ABkBg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs
Date: Thu, 17 Dec 2026 08:58:10 -0500
Message-ID: <20261217135759.2862904-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217135759.2862904-1-sashal@kernel.org>
References: <2026121626-viper-debrief-05cb@gregkh>
 <20261217135759.2862904-1-sashal@kernel.org>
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
index 6b8cd83e875f3..6157d213dd339 100644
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

