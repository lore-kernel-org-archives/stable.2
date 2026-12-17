Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516123;
	b=pkkN8kn9v5qzEggc4SOte+0C162ZQya8HvzssT5V7Q2xQLBAgysb7/rg2hdblwV5TJAM
	 rnODgcxt48ypPIL647OT1SqdFHz2ACJ/MFujjrlz1Xz/6ZS0+a6lb9i3dK+8W0vW4uTMJ
	 ibJSXrVTiGAhkdvwnZWqIGjEIWqxXZxfQQLtbRmyX+1Yuf8uK/DM9cjKZo+xFT6/a1W/9
	 LiMtKuhO99g2LfFhMqw++TWJOVAVsjiP0YUumIBUgoBXAVrWLnlyAXFtZrJ8k2eCqPPTk
	 /DX67AY2ZHz0rGK174lv3c7V/2zCJZhwNJqbl95E3PBE/vvSh1vBSKQqkNgGqpP+wjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WwIJj14Ih9hioFGeAjzreIOcYTs5WQipdHVWnsd6l5Q=;
	b=St4JjQ/oirGSMDDkXF0nue/DlpSTPTOfOf8RJSFCtwawILmVNxoSVz824vr1yerR1qQc
	 LDt6uPt+IQK1W8lVYVgbCbJccYdXeagg+SFAwNkMtqSSvbyW8479yWwVL+gcEYIuOMtan
	 KpZA2qNips0pgL1ue8BANL1yZqmmTxuOMGjz3WTLE3yO02Firuabn8hiREaorsqEpEVrg
	 FLYboHi4Zzqw/LRLzLjYYGQL6sk/4uUAKTTRgN4LbrWQC5ouYmYVQeeoquhpeuoRvuddF
	 dDFwPlr9cCTRisR3RoBpESrhRcPd+Q3jG707vJsofcamDve9VUydbAzrSa7VW58FGBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANAL7gP4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0F3606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANAL7gP4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 119FB1F01564;
	Thu, 17 Dec 2026 14:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516123;
	bh=WwIJj14Ih9hioFGeAjzreIOcYTs5WQipdHVWnsd6l5Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ANAL7gP4I8JTNMkjpfu4kHYZraGETIko0ua08mK0jz3HDMYOEEIRn26QfAu20BEtO
	 +MIzDmujiilY2MCWpMer+4gMOJ/31Yo2WhtZRFLBsBqMmdKXJP3LahezQAku2slzml
	 eX6pQp1zpkbjjwEspIzDws80WKe7GOzl8ifuhoRyAeyfogqdfYHrvgkXF/AJupZi3E
	 h1XuKjZU2aiWl1yJUu4j+izpGfjCzhWsYgUQ+pgiydOiwNMH7zgwvYmP5F4gmePxzH
	 x4umZYrzVZyTuvQ8sUPJ2o+78BGrocnYRYQtrJJ66Qf93jKzTVRooZJ7I09+l6wl1l
	 MU8k3cQnawCGg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs
Date: Thu, 17 Dec 2026 09:02:01 -0500
Message-ID: <20261217140150.2879774-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217140150.2879774-1-sashal@kernel.org>
References: <2026121627-autistic-flagship-8a0c@gregkh>
 <20261217140150.2879774-1-sashal@kernel.org>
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

