Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516801;
	b=Q26HqojQa7S/9w2UDaxL5d6AVswO6KFBKsMf6Qoh/hNjixs5f0RSre332Y6Rd9ZvGaSI
	 rAZ8cwE3m6DTdEc+P7EG5Z1/CnfSDukTtH0YImmm8eD71MCaEPsx7YaAkyfG9h94OAmYh
	 16PMaHhjIElFk1Lzq6SXE/rsRDLOm2YqBJAufXwDaH87YFwgm12UirXJ06m/5tCMI12ae
	 u7Q3r3lS6+nxwj2CzIY7hraBBiJQa1KVssFaEaQf2/CJBk9taLHJH2vanpSbdvMq4fSzQ
	 rB4L49Q3JRtU7L+1WLQMmH6oLBQA7wfDm1MN8Lv98rCQpRULhxFzlZ8/uOLnFBpZghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lMnHo2BkdA1YtH0P4YPW8GCQh4HOVPVYgCoVvhmG6f8=;
	b=5W2WRHFIqx87+wYfaOjY5utApwrTLUUjUx75gd8EXFfg61HAykjo6qQP13eHYoRqZ6OM
	 ToM1TN/m3sXkS6B4UXazxSMcrTGlYYihajJiXVSpAvL9TOKT2PLgGZK3Kxw7GEDN0tUOZ
	 HMkxnxn4Z9+rOVLDk4vKbe0uQHz1srZnp7x50psFP+SAnojVXLMMpLOnpNDsZeYcgPdgG
	 P8M8XLIHWL06tYtiBFuccMbMS/3iqPOc/6yMGWLweAAh5d/XeN0xOLLWF7BnzrTqZ4+f2
	 7sq7Om+/sijyTqFm9MuJDsQ/AhMGqj+2R1FEpKrJZiD7d70sI3kKRt4L8TmAOviW5rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAsoGWhD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395CF606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAsoGWhD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FB021F01565;
	Thu, 17 Dec 2026 14:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516800;
	bh=lMnHo2BkdA1YtH0P4YPW8GCQh4HOVPVYgCoVvhmG6f8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hAsoGWhDOkF0748XXKWGSija1jo1ujMnp8odnsoqMMtz39Zr5c12hcBZ+FkSAABz/
	 0hlkclr9fJbftaUFDhQge3xv1vxwzGLJYZMYA5N3dFpbSSs6l+j/P+4YJhxz+nVeH4
	 MYKMWhy7BqJ7f0KAgQmWzMswMaXTFoDgLP0U3YvOJDCpCYwVJYMx233EGwQokpg8io
	 uvPWdt8Uql6gFFU5NEv75QF3rk7Zh0qdKh3ImQ8+8Y7viRMR2VKbwDfTZgfUSqyITD
	 J9c5pa+/5JjYkqVJXUkFYdYj9edpxgtlYfwThELrqeWZu0qtTiKeQOWHEMCHN6H0MX
	 C28w+WcOw6JSg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs
Date: Thu, 17 Dec 2026 09:13:18 -0500
Message-ID: <20261217141307.2906138-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217141307.2906138-1-sashal@kernel.org>
References: <2026121628-refining-evade-a5ff@gregkh>
 <20261217141307.2906138-1-sashal@kernel.org>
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
index 95291de274c72..52531ab1b8419 100644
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

