Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712581;
	b=5egJIprDgHVFbFm5tfqX4+aCC9hQbQzQla2fEN/OE0cXSbPo19gOQ6RnBfHk9yFxaip6
	 IVIM0yCzEVLTrzzzg7ET1WdXIXl6j2UPscKEkjv1Kr+UZvHlAM3QwAhJ/fYaMbb+Y5GrW
	 3ATuYzViYrJPKJe7eWQ5t2Ea+OqnTX/V+El0tk6Sl+xby04GCRXbQR6Tl4t87+fCW0pmI
	 fT6Y8g22x393ldMsmOLB1lOB6e850ojeIZcn1sqJ16D8/VSvQkuQ4Y9BbhUIASWE6YdXp
	 +J6peki6gj4CFTbd8bXEV7qcpejPuOcX3resFAD8vXEpnd6m+3aOXpaHrg7TJW1eURw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E7tNKhCCyDKaGNN0vk7n0ZhRQVdCOhNo/vJr67cdxH8=;
	b=BWG1ygMCnRhr2OhiYU+wixAhNYboNPkz3Slo+fUwndQgYXZtA0m2Es8k6dzJhtWiX/tZ
	 2cQD6KuSI4ilBrNdwF8up7AbEQinZuU/GczL8oDRijx7ir2Yo/RzhqK8GHwyJtbO0mZSr
	 62sGni9XV+rg57Htn7tspAE0dtWxIcEnf5glj55i2xo/NnM/oDa1qOOZ8HCycPLBrZbIx
	 dsM8R9lA0Ye8xCTOtdYuTo5CrcnnB+Q6zBklfAokYwm6000+6k45G+NpYjXBLWif0OdoP
	 0lEtmHsAiXHwOinTju6aZJfrQrsm50RD0v0CM1JUwT3RPd6k9NDB1LhNZmuzUl92ewg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAZob3Fn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E704A606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAZob3Fn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2418F1F000DA;
	Sat, 19 Dec 2026 20:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712580;
	bh=E7tNKhCCyDKaGNN0vk7n0ZhRQVdCOhNo/vJr67cdxH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hAZob3FnFj9FMQnuEBxtDltnHtMI4EeHc1DlYa/jkTldjMNtek20/j81RoQnOndmF
	 RFcU+NfAQ9QZct3HpzAfx2fQ3JpAaOYbNPFKBfD/Q4pY9dYLIfg/AzCXMYtnAyjN1n
	 8S/t7Dvge/grNxeam6XqO9LwRWE8LlaITemlMC2htIrFeHyG912U/f3eqLDE8X70++
	 SxL8TBZmEfQKLOqKIO6UegjKCygKAE2l1yVH7wYHgtupXuRjuxZo1440pU3ikckXBN
	 rE5wMtqPLgUKFOUOyybTW4iaQfd3KuBh6QZL/2YpqtXoPuAXYL7BZVTsg1cbdsqbiR
	 9WmfDAc4Th/mw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Derek J. Clark" <derekjohn.clark@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/8] include: device.h: Add named device attributes
Date: Sat, 19 Dec 2026 15:36:12 -0500
Message-ID: <20261219203609.1965468-3-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: "Derek J. Clark" <derekjohn.clark@gmail.com>

[ Upstream commit 1b891f4c852817b3afd231712ab7e171932e1eb1 ]

Adds DEVICE_ATTR_[RW|RO|WO]_NAMED macros for adding attributes that
reuse the same sysfs name in a driver under separate subdirectories.

When dealing with some devices it can be useful to be able to reuse
the same name for similar attributes under a different subdirectory.
For example, a single logical HID endpoint may provide a configuration
interface for multiple physical devices. In such a case it is useful to
provide symmetrical attribute names under different subdirectories on
the configuration device. The Lenovo Legion Go is one such device,
providing configuration to a detachable left controller, detachable
right controller, the wireless transmission dongle, and the MCU. It is
therefore beneficial to treat each of these as individual devices in
the driver, providing a subdirectory for each physical device in the
sysfs. As some attributes are reused by each physical device, it
provides a much cleaner interface if the same driver can reuse the same
attribute name in sysfs while uniquely distinguishing the store/show
functions in the driver, rather than repeat string portions.

Example new WO attrs:
ATTRS{left_handle/reset}=="(not readable)"
ATTRS{right_handle/reset}=="(not readable)"
ATTRS{tx_dongle/reset}=="(not readable)"

vs old WO attrs in a subdir:
ATTRS{left_handle/left_handle_reset}=="(not readable)"
ATTRS{right_handle/right_handle_reset}=="(not readable)"
ATTRS{tx_dongle/tx_dongle_reset}=="(not readable)"

or old WO attrs with no subdir:
ATTRS{left_handle_reset}=="(not readable)"
ATTRS{right_handle_reset}=="(not readable)"
ATTRS{tx_dongle_reset}=="(not readable)"

While the third option is usable, it doesn't logically break up the
physical devices and creates a device directory with over 80 attributes
once all attrs are defined.

Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Stable-dep-of: b52d535e548a ("hwmon: (core) Only set show/store callbacks when permissions allow")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/device.h | 46 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/include/linux/device.h b/include/linux/device.h
index e0d1ff5f95f6b..8038a5f5c285f 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -194,6 +194,22 @@ ssize_t device_show_string(struct device *dev, struct device_attribute *attr,
 #define DEVICE_ATTR_ADMIN_RW(_name) \
 	struct device_attribute dev_attr_##_name = __ATTR_RW_MODE(_name, 0600)
 
+/**
+ * DEVICE_ATTR_RW_NAMED - Define a read-write device attribute with a sysfs name
+ * that differs from the function name.
+ * @_name: Attribute function preface
+ * @_attrname: Attribute name as it wil be exposed in the sysfs.
+ *
+ * Like DEVICE_ATTR_RW(), but allows for reusing names under separate paths in
+ * the same driver.
+ */
+#define DEVICE_ATTR_RW_NAMED(_name, _attrname)                            \
+	struct device_attribute dev_attr_##_name = {                      \
+		.attr = { .name = _attrname, .mode = 0644 }, \
+		.show = _name##_show,                                     \
+		.store = _name##_store,                                   \
+	}
+
 /**
  * DEVICE_ATTR_RO - Define a readable device attribute.
  * @_name: Attribute name.
@@ -212,6 +228,21 @@ ssize_t device_show_string(struct device *dev, struct device_attribute *attr,
 #define DEVICE_ATTR_ADMIN_RO(_name) \
 	struct device_attribute dev_attr_##_name = __ATTR_RO_MODE(_name, 0400)
 
+/**
+ * DEVICE_ATTR_RO_NAMED - Define a read-only device attribute with a sysfs name
+ * that differs from the function name.
+ * @_name: Attribute function preface
+ * @_attrname: Attribute name as it wil be exposed in the sysfs.
+ *
+ * Like DEVICE_ATTR_RO(), but allows for reusing names under separate paths in
+ * the same driver.
+ */
+#define DEVICE_ATTR_RO_NAMED(_name, _attrname)                            \
+	struct device_attribute dev_attr_##_name = {                      \
+		.attr = { .name = _attrname, .mode = 0444 }, \
+		.show = _name##_show,                                     \
+	}
+
 /**
  * DEVICE_ATTR_WO - Define an admin-only writable device attribute.
  * @_name: Attribute name.
@@ -221,6 +252,21 @@ ssize_t device_show_string(struct device *dev, struct device_attribute *attr,
 #define DEVICE_ATTR_WO(_name) \
 	struct device_attribute dev_attr_##_name = __ATTR_WO(_name)
 
+/**
+ * DEVICE_ATTR_WO_NAMED - Define a read-only device attribute with a sysfs name
+ * that differs from the function name.
+ * @_name: Attribute function preface
+ * @_attrname: Attribute name as it wil be exposed in the sysfs.
+ *
+ * Like DEVICE_ATTR_WO(), but allows for reusing names under separate paths in
+ * the same driver.
+ */
+#define DEVICE_ATTR_WO_NAMED(_name, _attrname)                            \
+	struct device_attribute dev_attr_##_name = {                      \
+		.attr = { .name = _attrname, .mode = 0200 }, \
+		.store = _name##_store,                                   \
+	}
+
 /**
  * DEVICE_ULONG_ATTR - Define a device attribute backed by an unsigned long.
  * @_name: Attribute name.
-- 
2.53.0

