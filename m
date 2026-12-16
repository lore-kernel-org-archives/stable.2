Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407714;
	b=e/SIhml9jiXZCsoEcRHaLQSs1gvhSuqrvj8ZbkApV6fjIlVtBTNkF320UrAsxihpQKoB
	 MYKRPv8j+HKPbn8FTCi6aAISWDf0T1HZhJn18E9rO2Hz8mZMDZGmnb7Rlx5vWusc0Yua1
	 kZALxMVCZJ1kGCLOHHCcy9bXsaKDjepB218LTXEgZVz+dZbh3II4rqzr9VsSSiVo4rgAt
	 QrOvpzbbCaMwhyCtr5tgP7i2THORVLJENKH0n82KOqrb8EY9nJZPz8zvkHBqNahCmn1tA
	 g9Nuoe8GSpJs5lUJ7LULdRK3p/ZliyEWD4g8UWAbLBISRrL0d/oQAlTEuQDTk3rbvGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407714;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Sg5H7yUIi1zKMy6/DI/leeiZwEWU/EdEtPzyQY2oZtk=;
	b=l/fYxQFcvPsYTu0miLFbOxScMR+tAEgurhOAoISpJGCj6YIh69qtLOJrtTqZDhpuadze
	 YW3RTacejBlgJT5XfcfkO/YZ6vMDRnfgWdDcahGeWW5TYSt55DFnjDyyXqzPLcnz2KEwP
	 7cVusLOYnZJRncAm13FO4tyks7erCevCNc4w6z1usBptOF79o0cr6wQhGjW9C4BQvzO6K
	 NhuTdYIXqGjJGyBNg236/HqTFiG+q2oisiAi7as6TKC5hmUOhjvoxtq3Kj6jkjYrwMHgg
	 VG21aLyDERs80zluvccn5+K/nCxRGKlFWEPzRjLZCVprnpT5HUFc14fw+fnPgO5ipCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rPtugwc3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E006A606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rPtugwc3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F15EA1F01562;
	Wed, 16 Dec 2026 07:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407713;
	bh=Sg5H7yUIi1zKMy6/DI/leeiZwEWU/EdEtPzyQY2oZtk=;
	h=Subject:To:Cc:From:Date;
	b=rPtugwc3psr8owtF/xeSJgwliuegtfL6sHzZO9+eRsWNpPybueolEPt9004QzLUBm
	 8A2E1yGnnEDQ7GLfZpbWKeO8duCR/x7fHYGG2xuKIru/uYVbON+ms4UIHT2bsySmGz
	 02hPIzR8nnjysTNSIzzfoi7r5VQm63j+uTMLBwe4=
Subject: FAILED: patch "[PATCH] Input: goodix - sync the irq controller while starting" failed to apply to 6.18-stable tree
To: l.scorcia@gmail.com,angelogioacchino.delregno@collabora.com,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:48:58 +0100
Message-ID: <2026121658-cope-quill-9179@gregkh>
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
git cherry-pick -x a74c1c7406d06839d0eb15b69bca344e62e729fc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121658-cope-quill-9179@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a74c1c7406d06839d0eb15b69bca344e62e729fc Mon Sep 17 00:00:00 2001
From: Luca Leonardo Scorcia <l.scorcia@gmail.com>
Date: Tue, 24 Nov 2026 09:46:22 +0100
Subject: [PATCH] Input: goodix - sync the irq controller while starting
 firmware

On the Lenovo Tab E7 (TB-7104F), which has a Goodix GT-912 touch screen,
the touch screen fails to come online after loading firmware, printing
the error "Error reading 1 bytes from 0x8041: -6".

Comparing the upstream code with the Android stock sources, the existing
call to goodix_int_sync should be moved between the upload of the firmware
and the watchdog restart. With this change the touchscreen is correctly
detected and working.

Signed-off-by: Luca Leonardo Scorcia <l.scorcia@gmail.com>
Fixes: 09182ed20c04 ("Input: goodix - add support for controllers without flash")
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Link: https://patch.msgid.link/20261124085058.128173-1-l.scorcia@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

diff --git a/drivers/input/touchscreen/goodix_fwupload.c b/drivers/input/touchscreen/goodix_fwupload.c
index 888da7538c06..642a632d363c 100644
--- a/drivers/input/touchscreen/goodix_fwupload.c
+++ b/drivers/input/touchscreen/goodix_fwupload.c
@@ -153,8 +153,9 @@ static int goodix_enter_upload_mode(struct i2c_client *client)
 	return 0;
 }
 
-static int goodix_start_firmware(struct i2c_client *client)
+static int goodix_start_firmware(struct goodix_ts_data *ts)
 {
+	struct i2c_client *client = ts->client;
 	int error;
 	u8 val;
 
@@ -168,6 +169,10 @@ static int goodix_start_firmware(struct i2c_client *client)
 	if (error)
 		return error;
 
+	error = goodix_int_sync(ts);
+	if (error)
+		return error;
+
 	error = goodix_i2c_read(client, GOODIX_REG_SW_WDT, &val, 1);
 	if (error)
 		return error;
@@ -249,11 +254,7 @@ static int goodix_firmware_upload(struct goodix_ts_data *ts)
 	if (error)
 		return error;
 
-	error = goodix_start_firmware(ts->client);
-	if (error)
-		return error;
-
-	error = goodix_int_sync(ts);
+	error = goodix_start_firmware(ts);
 	if (error)
 		return error;
 

