Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712582;
	b=l4vPgLu6iHwqwYAgLcDM4av8DjvLpDCSCXSqNAhEEUEpDXvIsoGW7G2jIV3j8/sn1oVg
	 khyulCAOfPcIToIsGxNHvC4AWvwkv3uZiRYhehHT0j+HnjcYkVdCziiwKYUO9AFvFL7Yk
	 5ci2lW5++oRXKAvANwxAc8nqpW9uE0TiS3RUtkbew2rHiWmj2yYDuFSrSAspPI17rF/zX
	 ues1sNvxD1NyI/n21WW26AWaf75uNWPv4IvWHQufIJlX0jhjkWSFEICxT4T4So06ZWJy8
	 eoLwCKwNOUrZtabLI3a58hufgU40S8eunvo328IwW7MvIZvx77LrU4YqEiCWZcCxXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MmJF2RX1tXtU47cLTgeeQvRbcVBOaDn4fXHBASwNtgI=;
	b=NC3lkS/l8Espyvh3XFhj9fOYq2NYTdmExRJ1hYbuNO1xCusrgZVdy3EDkZSDL7gftQaW
	 y0pIedM+UnSv/S/J1UvTVzu2pwyWt9d8WNJY1qP5PWWMclmYYHm5BtSSNwWu7VsdZzboL
	 3geLZnyoPxVuwzFvVu0v8hU0fgk8z3gvFMOd7eY/YOA/n6GbIgLca1B0X5HlmYggjOdY4
	 jmKiHB/lyCHB2lx+4QbO9yyR0t+tGpiirRjEJM2Atn5XHQqi7I4NM+eM7WtnOhCrA78uO
	 aA8wYzMkkjXNVEZwdE12bzjVHfU8ogZFZZQCjXrLF4zhKAnS/aU7iPKfoNYwkXWjHPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UUc/dZGN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3F1606A334
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUc/dZGN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C81F51F000D9;
	Sat, 19 Dec 2026 20:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712582;
	bh=MmJF2RX1tXtU47cLTgeeQvRbcVBOaDn4fXHBASwNtgI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UUc/dZGN8KK8PjBwKGQL3zJi6y8/Ro98FI3gln2q6Vr+LViXX5DfwntIAmYVfZYAg
	 WYUosTpJbJ68Jl/VurSjfH3KX/BbPi7bXja8a4Inp11d+UmoZAW8Vf0hmwtaHtjZgf
	 rwtL3wWQbrykV4Gbzi3X/C+wDiek605T7sSMJhWrb5o4UQtxbcZe9aE26zQ7RxG3gr
	 KGTq6mUKyCNocq8ztylDN1Pd+G8tPCe2EMtYX3yWuFPU7VT09jHyQi/tctkQQgCJVY
	 LUOD9n3Kq00G98cC/q8S3J/VUP2262o/zp2gYNZHgIgvYiTJw+8dlDfYU2wxQkZM4G
	 Ifd8xeZef+zVA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 5/8] driver core: Stop using generic sysfs macros for device attributes
Date: Sat, 19 Dec 2026 15:36:14 -0500
Message-ID: <20261219203609.1965468-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219203609.1965468-1-sashal@kernel.org>
References: <2026121944-freedom-enjoyably-0210@gregkh>
 <20261219203609.1965468-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Thomas Weißschuh <linux@weissschuh.net>

[ Upstream commit 13443fbf62414e42afb1675ab2d3b767c6466915 ]

The constification of device attributes will require a transition phase,
where 'struct device_attribute' contains a classic non-const and a new
const variant of the 'show' and 'store' callbacks.

As __ATTR() and friends can not handle this duplication stop using them.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
Link: https://patch.msgid.link/20260512-sysfs-const-attr-device_attr-prep-v3-3-cb7c17b34d52@weissschuh.net
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: b52d535e548a ("hwmon: (core) Only set show/store callbacks when permissions allow")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/device.h | 32 ++++++++++++++++++++++----------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/include/linux/device.h b/include/linux/device.h
index b573a137e3183..3054bf8218952 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -140,26 +140,38 @@ ssize_t device_store_bool(struct device *dev, struct device_attribute *attr,
 ssize_t device_show_string(struct device *dev, struct device_attribute *attr,
 			   char *buf);
 
-#define __DEVICE_ATTR(_name, _mode, _show, _store) \
-	__ATTR(_name, _mode, _show, _store)
+#define __DEVICE_ATTR(_name, _mode, _show, _store) {			\
+	.attr = {.name = __stringify(_name),				\
+		 .mode = VERIFY_OCTAL_PERMISSIONS(_mode) },		\
+	.show	= _show,						\
+	.store	= _store,						\
+}
 
 #define __DEVICE_ATTR_RO_MODE(_name, _mode) \
-	__ATTR_RO_MODE(_name, _mode)
+	__DEVICE_ATTR(_name, _mode, _name##_show, NULL)
 
 #define __DEVICE_ATTR_RO(_name) \
-	__ATTR_RO(_name)
+	__DEVICE_ATTR_RO_MODE(_name, 0444)
 
 #define __DEVICE_ATTR_WO(_name) \
-	__ATTR_WO(_name)
+	__DEVICE_ATTR(_name, 0200, NULL, _name##_store)
 
 #define __DEVICE_ATTR_RW_MODE(_name, _mode) \
-	__ATTR_RW_MODE(_name, _mode)
+	__DEVICE_ATTR(_name, _mode, _name##_show, _name##_store)
 
 #define __DEVICE_ATTR_RW(_name) \
-	__ATTR_RW(_name)
-
-#define __DEVICE_ATTR_IGNORE_LOCKDEP(_name, _mode, _show, _store) \
-	__ATTR_IGNORE_LOCKDEP(_name, _mode, _show, _store)
+	__DEVICE_ATTR_RW_MODE(_name, 0644)
+
+#ifdef CONFIG_DEBUG_LOCK_ALLOC
+#define __DEVICE_ATTR_IGNORE_LOCKDEP(_name, _mode, _show, _store) {	\
+	.attr = {.name = __stringify(_name), .mode = _mode,		\
+			.ignore_lockdep = true },			\
+	.show		= _show,					\
+	.store		= _store,					\
+}
+#else
+#define __DEVICE_ATTR_IGNORE_LOCKDEP	__DEVICE_ATTR
+#endif
 
 /**
  * DEVICE_ATTR - Define a device attribute.
-- 
2.53.0

