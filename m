Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688398;
	b=mPlLXKjmq7tIjR82ZzwE0DHxuNA2wdpujMPfchotnJB+Yc7uywae3Nu2gJ4yDcbv2u2g
	 nCIz08C2g8/abtXxf0Zo2WnpT9GvhPBeIxs8nORXuDR+/hnz3JIwzKFN1xYDH0MN4LTHf
	 sZfMOXnmJXwJEClYrf6QTJqWKpF58H1RZwhwk3rrBDybELFo1juS37CqV6ajOiP5o4F8x
	 O6CgGMvb4WJEDJHtF5NvpsouUBGCGr2oE5ygrWw/2RnmtUHkiOOz00ILidR/YHJd82shv
	 qc/itX9WENMZUcVY+s5ZOTCbCzN1i6IsKmNJTHIAUBFj1l+ysfwGTAYBvVtISiIxYZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688398;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IN8uQShM4RISxJe8lRj3iE6fdCVJMb8qDxB698HhDpU=;
	b=pnmPD6yILXikD4yf1yqUP2G2rTE3UqSTGJViYosD0FJ9nCLJlxa7myl7aeBqZCkUAHbP
	 Ggrh74LL2V2qXJFO6gSZZj/avoe8K5ebi9i7C9ql3riqaTCgZexEk5JfnMqCtcmLwoRXE
	 Z8SV8+3fNJuSoq2MDCfF2KnrQA6RzjUi7AV86iR4zaWsL04q2ImONotfBH1XuGFAGbkBH
	 3UYYRWVmCyVFp2wtwDM9jiHYuBZkuF0DVm1ybEME5Eaq+FpigBHhrJRuldufTuPzx7CPM
	 7NJVTdM+/6XBH+/DVqUCpJU0+EnQ3JXcCsd4zXpOMoPGXvSmA+2tdzqWLCzNAnNWgiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yMXXzf8W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C601B606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yMXXzf8W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EFD81F000D9;
	Sat, 19 Dec 2026 13:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688398;
	bh=IN8uQShM4RISxJe8lRj3iE6fdCVJMb8qDxB698HhDpU=;
	h=Subject:To:Cc:From:Date;
	b=yMXXzf8WApA5iSEWZbwTdUY214z7zUXJD7MMQ8JXrV9hEtrdYQz0O+yPYyu58BfKm
	 arUnMIszJ2yPUTT7CDqM+GnIj2lcvoghGqv987o/vHkuEED7H0CLJ8XeeZu/3OXtyz
	 BXKqII9ErTGk1fQFi1EQuygvRgOXFqDrCgey16V4=
Subject: FAILED: patch "[PATCH] hwmon: (max6639) Fix NULL pointer dereference in" failed to apply to 6.6-stable tree
To: nemu1.2500.o.o@gmail.com,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:40:56 +0100
Message-ID: <2026121956-line-quill-db09@gregkh>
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
git cherry-pick -x 4ed2256743af12f2f2912ab38e633c01078889ac
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121956-line-quill-db09@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 4ed2256743af12f2f2912ab38e633c01078889ac Mon Sep 17 00:00:00 2001
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Tue, 15 Dec 2026 21:48:06 +0900
Subject: [PATCH] hwmon: (max6639) Fix NULL pointer dereference in
 suspend/resume

The suspend and resume callbacks get their data from the driver data of
the I2C client, but the driver never sets it. Registering the hwmon
device only sets the driver data of the hwmon class device. Both
callbacks therefore dereference a NULL pointer.

Set the client data in probe.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.
The Sashiko AI review had reported the same problem before.

Fixes: 4e2271ea2751 ("hwmon: (max6639) Add regulator support")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20260905134840.424E51F00A3D@smtp.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
Link: https://patch.msgid.link/20261215-hwmon-max6639-suspend-v1-1-a5c282e3a844@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/hwmon/max6639.c b/drivers/hwmon/max6639.c
index 9858ac2d2a1d..a32e0722b27b 100644
--- a/drivers/hwmon/max6639.c
+++ b/drivers/hwmon/max6639.c
@@ -710,6 +710,8 @@ static int max6639_probe(struct i2c_client *client)
 	if (!data)
 		return -ENOMEM;
 
+	i2c_set_clientdata(client, data);
+
 	data->regmap = devm_regmap_init_i2c(client, &max6639_regmap_config);
 	if (IS_ERR(data->regmap))
 		return dev_err_probe(dev,

