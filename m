Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407998;
	b=vk8ei0wLw4PO2Lajd1uUT0ctX2NUtFMTg6JSHPak1pPeBwFVuk1/ESAugE9TK3qr1sT+
	 LLCdV1CXn5G3nE5PUgpvis5FWNtf6DxlT5hdhJQ+qY37ZIL+6oiRqbHbusKgvyPI6yM4x
	 sNlVhATiJq70gRtYRYWeYeDJCG609Bba360cDfvORTC6la6uJwCtL65qeVXI+K79BtZVp
	 WpcIHGqwOUMT+rI7hbHAMN4wO1zHwxyA3KWa+YPWMkaL6g5RtQbG06kGW1b8gL1f4W0G2
	 qME0y/kbXsPbNX/giw97qJL/shH7NKaFogEA3DMzyI+c7vFaQm3qmresf7WfuEoUZ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407998;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=75YUA2+sCalPaN6gucleI9PZ11h+mqLmUcHB8P65pO4=;
	b=Vs6jqs5Uc3PtnA47DLc4Sc8Lhx/RJxGQ/582SMC3pobm+pOL8MpW6eQ+DybPPxK8DwxQ
	 axevLj7RoX40PrPNX50HodcgttVEKCVUdSkr63RzkwKPyUX42E3CWdTVPZavUAuhpLf0L
	 mkk+A+TMkPqDZiJA5Q6DeAcsRxe+CSJhBArOr4Z14alJ8sIC1uihdM7eh6j+7xx6N8ZI9
	 jgoKeZl/V/lNme14y83zgMzkbjMc1jAP1yQ6cyyQ3s15J6e7g+y/kRt7RPYg6eI24zat3
	 2b8ajXsakWImN/88Pg0HyGMcBqidN5mt6LhQwtL21/QvqyqRBvwg97CsFeAmvpn9XHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QjDaltK9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B126606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QjDaltK9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F15C1F01569;
	Wed, 16 Dec 2026 07:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407998;
	bh=75YUA2+sCalPaN6gucleI9PZ11h+mqLmUcHB8P65pO4=;
	h=Subject:To:Cc:From:Date;
	b=QjDaltK9/LBnrdevrC0eOQVFqIN3ywiFNQdohTQDyRYM9hZuSQPqcs1Sd/tVExwtw
	 FXZCD46HF3Tvc9700nj4bT5NfzIoosG5R8769sVxO7lbqNjCsShBCRRzV+7IB1TVXc
	 GEE4EaDQp6ZhyWkkdoEsZl4KCJnTbftCODK4ZM+8=
Subject: FAILED: patch "[PATCH] Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in" failed to apply to 6.1-stable tree
To: lee@kernel.org,david@ixit.cz,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:56:28 +0100
Message-ID: <2026121628-refining-evade-a5ff@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 82ebdcc2716d4d21acdc61fbe76bd3368f645148
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121628-refining-evade-a5ff@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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
 

