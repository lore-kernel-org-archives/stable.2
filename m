Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407995;
	b=ky30SYisfTCrXwOlXp2Z2AXwC0tYtdcS6uyWi+8vWvdY+2Zw5uG4WFU+RDklZ4pO6Dxq
	 qsFhIJFx5oWk4Qufc8Lr6vvrmUsmrr/bZspb/FMyXOup/sjxOaoWIjy0lr8n8M12xKhKZ
	 ukqDUj3NfXJfuEFxSwDAkbWpKMDB2aKie1VWgO4Jcc/46VakE5YnwfVLjd2OiAZr1MnCC
	 UMLSfvwjcm8Ea9LKSxmm8ReDTWTxa7xTK/1CJIUBnw+DA+PX500t2v08wVeb8vmJDesbU
	 eW7n3iHZdHP0AsGQJOXorbtCq2MuodpB3+Oqhkz9Mg0Tl9aRFwyLT7WaOnmHozGKLpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407995;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YSbkc7lmzc8MeL5xoPG8DV7AwTihxsVB46+3QNVAICE=;
	b=jucDbG5pXqJ6JgibxZ7mkzfu64B/VHzwJEH+0QYamHM2HCPnofQ5XSW4+uIM7xEUlN0w
	 5k4QQIEPM2C8U4fZOc2w3ckI4wQEubfMBrKk9qfBDz4WKwO4Xm/QfcpVeTBRvcI3XMYnm
	 jwn81WsKZtNYAgLRA3U8OE6+keZSoKErBZfC+c9KTsv90IWuRY7map4KGyxUwts8EdKft
	 rxch2o3JZsxScVWfeq8N+UnaetKjJXtPN0iagZ6gifcSUEPP3Fg5QRXXrtSaKWicMgRdv
	 Ok6x8D7bJ8C+rEOoPpLHXnp3MOuy4xmaIO2gaFy81cOgp7rDuHUgokPQDMaQ5PGUgAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2inPyT7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F4B606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2inPyT7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00A51F01562;
	Wed, 16 Dec 2026 07:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407995;
	bh=YSbkc7lmzc8MeL5xoPG8DV7AwTihxsVB46+3QNVAICE=;
	h=Subject:To:Cc:From:Date;
	b=2inPyT7HjUlLtLLQUX5ij3Y24LIzm11j9GRwhaDBZdGRRPh9To1zXH0PkLUHmMZqd
	 DCXygYDnMDVWOpBMrIpQyUyblMBJQCCNGbEHfeEF30vICSEtTNkVR3HQ8ySswZzRfq
	 aUACCYt08FHhWjrVWfWM5u4K4NwlflMADsYGrR7k=
Subject: FAILED: patch "[PATCH] Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in" failed to apply to 6.18-stable tree
To: lee@kernel.org,david@ixit.cz,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:56:27 +0100
Message-ID: <2026121626-viper-debrief-05cb@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 82ebdcc2716d4d21acdc61fbe76bd3368f645148
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121626-viper-debrief-05cb@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 82ebdcc2716d4d21acdc61fbe76bd3368f645148 Mon Sep 17 00:00:00 2001
From: Lee Jones <lee@kernel.org>
Date: Fri, 27 Nov 2026 20:09:59 +0000
Subject: [PATCH] Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in
 status sysfs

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

diff --git a/drivers/input/touchscreen/stmfts.c b/drivers/input/touchscreen/stmfts.c
index 972687797f82..aa6afc559ace 100644
--- a/drivers/input/touchscreen/stmfts.c
+++ b/drivers/input/touchscreen/stmfts.c
@@ -455,9 +455,12 @@ static ssize_t stmfts_sysfs_read_status(struct device *dev,
 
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
 

