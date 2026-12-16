Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407992;
	b=mI9MMDEVXABHZca8yeHAoqMjB6cTToNocI+MitkL133dp9fooYkFu2X40rU4bSBUolbw
	 gemwIayu+vomtt4DgaJ26VmWclWAmF5ZIKdP25IHjTlqrroPeCWcHaZ5dTaRDFbbuc2zp
	 hf2wu2NmmMY7sSLvw8Vo01RxH4HpkfEBS1w8M2wM2Tdd3AcgkVAk0iuoHEaGt4Hw7e1lc
	 IXvgdbHaCy72p5YCPa61PeETtyuwO/16crOqaWNZZG4Inz0+B59wybhQSQtP7+QtF7lzw
	 5KVZ0Y8uYEujaJ0o44xApVio65ivWlQzdsFOQdUS7A6DmvmBNjY5hT9ijoDYJCnRFWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407992;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WNaFNQyZB1L0CH9UrFTYxpD+IIN2yfdBmwGgRsuefng=;
	b=RecBl9um9GZyPSlu0H40n3dnoFDH+y74lf6QATTu3+kw2MdAFidiohOpbj+h5Odq+jlW
	 KSbyjwJzU+dzFQ717ciicQXtWs+CjHrU/YmQKrORKmeDPnKHMGEY4W5layKsBatb195SS
	 7LlCIeIuy+mBwXEHGKEumvE9qV1BESf5NyjWmgQAv8k0xE66RcdIwW3WvZJOQTcT3+dX7
	 cc0Us5anAE5aLSTTQJRvWb8NI9GWcI98INV8AQPc4nNJFJpDbtvsfQ+HFLQGa0abMQVui
	 ta/5MFadPYERnpykFyN0vu+Un9rs/gVrKviJyOkxLM4CLb6HfrTmNcuLwyGf0EEGY5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZvTgL1yx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A64B606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZvTgL1yx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1E61F01566;
	Wed, 16 Dec 2026 07:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407992;
	bh=WNaFNQyZB1L0CH9UrFTYxpD+IIN2yfdBmwGgRsuefng=;
	h=Subject:To:Cc:From:Date;
	b=ZvTgL1yxEV3ZfJ4g7sUiq/225ozIU/kPCNCh3MYOz4l5WKodCyq09TrPDk1ueXP1N
	 VPbhESY9J4BqzugMpavKdS4lQDMC0D2KSaScvttwI+ihR73lc9ei9uIUQCrTsCntYi
	 7rWSK02zWnvzRqatviur5wYjz7B6yfu6EImuD5NM=
Subject: FAILED: patch "[PATCH] Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in" failed to apply to 6.6-stable tree
To: lee@kernel.org,david@ixit.cz,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:56:27 +0100
Message-ID: <2026121627-ending-buffer-0348@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 82ebdcc2716d4d21acdc61fbe76bd3368f645148
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121627-ending-buffer-0348@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

