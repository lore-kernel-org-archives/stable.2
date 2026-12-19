Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688380;
	b=ajaowGAu9CKIoVDY0/aj6MVjxrfDQPf0k+GTgjcOMcTiC1kaoJ7Wn/22YenSYaDUSC6v
	 SNQKBmonPclTx4spFXXgeFI3M9dNdWPKbwAhP/Et3Lty6kGBAUwGqf/R6CCDQK6K5s3ZM
	 QzmRR4Wcg2hGuxi9kHtpvvng/jnXX0w22HRrHPjNt5wjIsEcemjquOegKGjF1vd8XB4kL
	 hpOSpvnZKvSkRkuuPc4IoTosKkOTK2ZnoMdEUxxoLEvdoh9LxFqu5PDdFJdQlUypsejyj
	 NNHtcnlhb1O2IRuI5Tq+oLoYMdE9dg6Gf5k5L8Og0sSJT0zMyethY3iwoH3TPgBWPzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688380;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ct4zrbFY36kvKWVyooGpM+uxHLwRluVHEzcQifMYE1Q=;
	b=Oe76imJup+FV+VSO/zS9S6Cu1gvpJiRY2SscWcvIov9NzcFoxCtIrCFwzSy5aYMeYywr
	 Vf//+QISo+rvpySytU49B89D2uz239QRYFBaQNhFlrRIh8acf/H1EDzLoNLtwK8wFXDY2
	 x9TdcGnc3+dZRdyzUs6RBomxKlLXPt4YaxzyGk7WScqJs95KcTN9VGFFjbka1zw2EdYts
	 lDr9D/BjK9LdzXJbi5xochj7qgbGB2/I79fDxfIyAUEmj8x2fTiKT6bSKZd9AM7jeGgtx
	 AVpiIFPA6P1s7bUuuuD3/SvmnGr+KafjFzCGodfUeOEbFFU55h66bfGTMnALlUK/Knw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x0cJaVAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77597606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x0cJaVAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36341F000D9;
	Sat, 19 Dec 2026 13:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688380;
	bh=ct4zrbFY36kvKWVyooGpM+uxHLwRluVHEzcQifMYE1Q=;
	h=Subject:To:Cc:From:Date;
	b=x0cJaVAV1HoG8zowAUHxgBnkRfesueCSi3Ul2zQ9coME+i2KPBZl3SwXzO3ZHNSZg
	 //GvHABp/6uj1kWAQs7/11fHTM4nBrUhungw//1vATwMtbK0erWCpBy3btjeSwI3jr
	 CBMumCfTrRexWfNwwA6Vh7VfRSHGjQwpOj93fro8=
Subject: FAILED: patch "[PATCH] hwmon: (core) Only set show/store callbacks when permissions" failed to apply to 6.6-stable tree
To: linux@roeck-us.net,emfox@debian.org,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:40:09 +0100
Message-ID: <2026121909-marrow-backlash-b514@gregkh>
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
git cherry-pick -x b52d535e548a87ccb0fe8e3c263c22d6e6b41570
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121909-marrow-backlash-b514@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b52d535e548a87ccb0fe8e3c263c22d6e6b41570 Mon Sep 17 00:00:00 2001
From: Guenter Roeck <linux@roeck-us.net>
Date: Sun, 13 Dec 2026 17:37:39 +0000
Subject: [PATCH] hwmon: (core) Only set show/store callbacks when permissions
 allow

When generating sysfs attributes in hwmon_genattr(), the hwmon core
unconditionally assigns both dattr->show_const and dattr->store_const
regardless of the file mode returned by hwmon_is_visible().

Sysfs and kernfs do not prevent privileged userspace from broadening
attribute permissions via chmod (e.g., "chmod 0644" on a read-only
attribute or "chmod 0444" on a write-only attribute). Because
dev_sysfs_ops always provides both dev_attr_show() and dev_attr_store(),
opening a chmod-broadened attribute succeeds, and subsequent reads or
writes invoke hwmon_attr_show(), hwmon_attr_show_string(), or
hwmon_attr_store(). This passes unexpected operations to drivers that do
not expect reads on write-only attributes or writes on read-only
attributes, and causes a NULL pointer dereference if the driver does not
implement the corresponding ops->read, ops->read_string, or ops->write
callback.

Only populate dattr->show_const when read permissions (mode & 0444) are
set and dattr->store_const when write permissions (mode & 0222) are set.
Because hattr is zero-allocated, unsupported callbacks remain NULL, so
dev_attr_show() and dev_attr_store() reject such accesses with -EIO
without invoking hwmon callbacks, matching the behavior of standard
DEVICE_ATTR_RO/WO attributes.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-hwmon/sashiko-outbox-266975@kernel.org/
Fixes: d560168b5d0f ("hwmon: (core) New hwmon registration API")
Cc: stable@vger.kernel.org
Cc: Emfox Zhou <emfox@debian.org>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 6cfcdb9f60b7..8ada16c61c46 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -560,8 +560,10 @@ static const struct attribute *hwmon_genattr(const void *drvdata,
 	hattr->ops = ops;
 
 	dattr = &hattr->dev_attr;
-	dattr->show_const = is_string ? hwmon_attr_show_string : hwmon_attr_show;
-	dattr->store_const = hwmon_attr_store;
+	if (mode & 0444)
+		dattr->show_const = is_string ? hwmon_attr_show_string : hwmon_attr_show;
+	if (mode & 0222)
+		dattr->store_const = hwmon_attr_store;
 
 	a = &dattr->attr;
 	sysfs_attr_init(a);

