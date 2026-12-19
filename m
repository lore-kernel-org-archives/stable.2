Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688370;
	b=EKvlay6gcLVKL6iMYLVgD3zFOl0Qja5Gr1SRZY/YBDkM6/r3jEfPIJriBXyrmlrvIu2E
	 e36TjtIFJBNkhyzUpQEVwH0h/vnNKbVh/dvc7wVdJA/3JSS5f73kXq6flf7J9scGyL3wq
	 9//gr2jYOSGtJ++H/t9PgM+vyt2vYxFzQDgUivafBIw79hOFgfvOoTJAK1oySPewMEjyV
	 bvU384BHBpC9LTSs+3HCivCZeIjsDMwDcPqhBzWeQcpZO+Kj/ZgEXqKVnGVIb8fW9au30
	 zOCZDE5/ZMfynsrRbI+nXHZMtDoWpuhCttPz2ufg88agVUvUSRTMn7dIN0HR6M3aUhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688370;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+7g6qzlxwhMK6cmaSbQrnzrnRVtwDzV/DWnVMNVYTxk=;
	b=aSSUWFN4T4Ih4eArdvdJjJeXdtN3kK0H8BooaM5u0LQWQIlv/1hgfhyZGZrwq0KuJqWQ
	 jff06VWKQ4HuMDLwJKwD6SSrOL5aOTJZ6tLNoEykZDQxKB23BZNOA5TQ+Ul9Z0YH7QHn7
	 TkTUKtVQvIkN/zsP84dpdt61u/D0f8UbTbecSsidi8sh9ASFdiCBZJs1K7JCIYc+46cq7
	 hDo49jYDfaOaVHNoFAQWG75E3L+ldorubQZoBOOSWN5JuehVkirFmebT1RdS2hg+1mMXa
	 5dJskTCgHC5teTS8azb5KHpFa0wlI0NIjtxR7lhEsG3r355wbLB1t2BQ9AwUfcdS7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BoRnzqcA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190B9606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BoRnzqcA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD781F000D9;
	Sat, 19 Dec 2026 13:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688370;
	bh=+7g6qzlxwhMK6cmaSbQrnzrnRVtwDzV/DWnVMNVYTxk=;
	h=Subject:To:Cc:From:Date;
	b=BoRnzqcAIw/aa2yC4CvxzQ0ym77vfqR/gTrdKwisxOmO7rQWds3zwtT1W7PE94wAb
	 WRlO4dCnlbMLdWtgsucpigm25bv3wqokVVOg6oFOyhH0bO++acDaw6bXI9aVVPWMfp
	 AdHrHGrmKovD/nCQzR+1/Nj6k2GVNpiRbk9qTItI=
Subject: FAILED: patch "[PATCH] hwmon: (core) Only set show/store callbacks when permissions" failed to apply to 6.18-stable tree
To: linux@roeck-us.net,emfox@debian.org,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:39:44 +0100
Message-ID: <2026121944-freedom-enjoyably-0210@gregkh>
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
git cherry-pick -x b52d535e548a87ccb0fe8e3c263c22d6e6b41570
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121944-freedom-enjoyably-0210@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

