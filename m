Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598711;
	b=RHaTh2iRz4+lUr9Lf0MbbAarNk9pGlF3qxBluWM48K+ImhQYGQUmNRFUnYQTEscY2HFz
	 Ucuad6HeE4D8CaqIilyIIQ/UIETUnCo6vBD6wsdR5VsXDSOBb80IjVQVnk8Roef70/wu9
	 XYHmfqRqMLMpXuO4LXkD6NgeiDMn5ITPVU4Dqt27eaRfprIF9tjv5W01zzM5n7D9Hm9z6
	 MHOk61T4mffW1C2wi/IXbVq3X3jxKlgtcy/vGwxldOK/N6u0CaucQT+YaYAFVtRHp1RPs
	 uNYJQf5whxwjz5fqv//fjZB6DuV354NFspaOhs+FFRN9BjYh4azMjPrUprV6BO9rltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598711;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=me7a3OWrdTgxpnUCv3YBY86YvIU9xSQRjSNWuUMKC6c=;
	b=BxNozisKgyHG239+UAfTd94SO8trAR3osd+bgUcOped8TbNFqk5sOaNxWWmAZ36zOC2f
	 PT+Vtj+YIcTA6kHzcGdTohY6ouxBusdr9qcVnqsXXFxs1fAIPqtJdGskCrnUWQYQpXU6m
	 n1sFVHVSHu1NHguXizpLTYrKUyDQD3zZNKfXTTA+iEq9tLteHaAvNz85EGPcMbQD3AwCj
	 ikEhcI2yYciFk2HqDFd0cQTve3mzN3LtJ0be6PnRW4iSo216h9IsUgkVWEOjNnqCFGhCr
	 RnzyKYzHmHEbU044F1ybqn9w564lrEtR4afy7T9LRqqGtfuBLen5StthVo9UdcUS2lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZuasrr2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03067606A686;
	Wed, 30 Dec 2026 02:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZuasrr2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 452B21F000DA;
	Wed, 30 Dec 2026 02:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598710;
	bh=me7a3OWrdTgxpnUCv3YBY86YvIU9xSQRjSNWuUMKC6c=;
	h=From:To:Cc:Subject:Date;
	b=FZuasrr2xGKaMTjaaXCrH/hy9LOMxLWdnd8ijj5+Vqw+SSvHm9xgRklGbzQ7xGygU
	 w5gumGGQqo9p43EBAcL/1yN2mkj7yplwAdKMUDLaIe5285LYdw/dForJ6O8xJ5WxLI
	 hm8noRGCNclGmH2ReX3ZDM1LDE6YrNZIl7JP+d6En0Agsoz4YfXmSd0nFDyEvKbZ9K
	 BRzUkwH0kyIyuHC0+pb/gT9cYNpoV9NaQP1mKxPXrgMCGQd/NV2q5jAgFpRbA6tAfK
	 U8sfdrWlt9dAN/iWHsg6+XqYjicGeLyhf59RHv8Yl+EmQAWyCStZok6PX34vIymQEG
	 lfJMVz/XaN/Pw==
From: Sasha Levin <sashal@kernel.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] usb: typec: Protect the partner's alternate mode in active_store()
Date: Tue, 29 Dec 2026 21:45:09 -0500
Message-ID: <20261230024509.1841013-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Writing 0 to the "active" attribute of a port's alternate mode, which
root can do, can read the alternate mode of the partner after it has been
freed, if the partner is being unplugged at that time. This is a report
with ucsi_acpi, and a 20 ms delay added to active_store() before
typec_altmode_exit():

  BUG: KASAN: slab-use-after-free in typec_altmode_exit+0x4b/0x250
  Read of size 8 at addr ff1100010974a570 by task python3/500
  Call Trace:
   typec_altmode_exit+0x4b/0x250
   active_store+0x1a4/0x280
   kernfs_fop_write_iter+0x2e8/0x480
   vfs_write+0x74a/0xa20
  [...]
  Allocated by task 101:
   typec_register_altmode+0xd7/0x8c0
   ucsi_register_altmode+0x91b/0x1090
   ucsi_register_altmodes+0x88c/0xe40
   ucsi_check_altmodes+0x26/0x1b0
   ucsi_poll_worker+0x9e/0x330
  [...]
  Freed by task 101:
   kfree+0x195/0x500
   device_release+0xbc/0x1b0
   kobject_put+0x142/0x1c0
   ucsi_unregister_partner+0x2c3/0x560
   ucsi_check_connection+0x109/0x1e0
   ucsi_poll_worker+0x9e/0x330

The partner's alternate mode holds a reference to the port's, but the
port's only has a pointer to the partner's. The pointer is cleared when
the partner's alternate mode is released. active_store() follows it with
no lock and passes it to typec_altmode_exit(), while the port driver can
unregister the partner.

Add a lock for the pointer. Use it to check whether the partner has
entered the mode, and then exit the mode with typec_port_altmode_exit(),
which needs only the port's alternate mode.

A reference to the partner's alternate mode would delay its release
until the writer is done. The release clears the port's pointer, which
may point to the alternate mode of the next partner by then.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 8a37d87d72f0 ("usb: typec: Bus type for alternate modes")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

 drivers/usb/typec/bus.c   | 20 ++++++++++++++++++++
 drivers/usb/typec/bus.h   |  2 ++
 drivers/usb/typec/class.c | 37 ++++++++++++++++++++++++++++++-------
 3 files changed, 52 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/typec/bus.c b/drivers/usb/typec/bus.c
index 587d3b06ee8d2..c0fccc2ee85ae 100644
--- a/drivers/usb/typec/bus.c
+++ b/drivers/usb/typec/bus.c
@@ -67,6 +67,26 @@ static int typec_altmode_set_state(struct typec_altmode *adev,
 	return typec_altmode_set_switches(port_altmode, conf, data);
 }
 
+/*
+ * Like typec_altmode_exit() for the partner's alternate mode, but it needs only
+ * the port's. The caller checks that the partner has entered the mode.
+ */
+int typec_port_altmode_exit(struct typec_altmode *adev)
+{
+	int ret;
+
+	if (!adev->ops || !adev->ops->exit)
+		return -EOPNOTSUPP;
+
+	/* Moving to USB Safe State */
+	ret = typec_altmode_set_state(adev, TYPEC_STATE_SAFE, NULL);
+	if (ret)
+		return ret;
+
+	/* Exit Mode command */
+	return adev->ops->exit(adev);
+}
+
 /* -------------------------------------------------------------------------- */
 /* Common API */
 
diff --git a/drivers/usb/typec/bus.h b/drivers/usb/typec/bus.h
index 7df5deb1dd3a5..9da6f376f05ca 100644
--- a/drivers/usb/typec/bus.h
+++ b/drivers/usb/typec/bus.h
@@ -27,4 +27,6 @@ struct altmode {
 
 #define to_altmode(d) container_of(d, struct altmode, adev)
 
+int typec_port_altmode_exit(struct typec_altmode *adev);
+
 #endif /* __USB_TYPEC_ALTMODE_H__ */
diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
index cbd90d36ea951..52f48e5118dfc 100644
--- a/drivers/usb/typec/class.c
+++ b/drivers/usb/typec/class.c
@@ -10,6 +10,7 @@
 #include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/string_choices.h>
 #include <linux/usb/pd_vdo.h>
 #include <linux/usb/typec_mux.h>
@@ -230,6 +231,14 @@ static const char * const usb_modes[] = {
 /* ------------------------------------------------------------------------- */
 /* Alternate Modes */
 
+/*
+ * The alternate modes of a partner and of the cable plugs hold a reference to
+ * the alternate mode of the port. That one only has pointers to them, which
+ * they clear under this lock when they are released. Take it to follow such a
+ * pointer where the port driver can unregister the partner at the same time.
+ */
+static DEFINE_SPINLOCK(altmode_partner_lock);
+
 static int altmode_match(struct device *dev, const void *data)
 {
 	struct typec_altmode *adev = to_typec_altmode(dev);
@@ -258,6 +267,7 @@ static void typec_altmode_set_partner(struct altmode *altmode)
 	altmode->partner = partner;
 
 	/* Bind the partner/plug alt mode to the port alt mode. */
+	guard(spinlock)(&altmode_partner_lock);
 	if (is_typec_plug(adev->dev.parent)) {
 		struct typec_plug *plug = to_typec_plug(adev->dev.parent);
 
@@ -279,16 +289,29 @@ static void typec_altmode_put_partner(struct altmode *altmode)
 	adev = &altmode->adev;
 	partner_adev = &partner->adev;
 
-	if (is_typec_plug(adev->dev.parent)) {
-		struct typec_plug *plug = to_typec_plug(adev->dev.parent);
+	scoped_guard(spinlock, &altmode_partner_lock) {
+		if (is_typec_plug(adev->dev.parent)) {
+			struct typec_plug *plug = to_typec_plug(adev->dev.parent);
 
-		partner->plug[plug->index] = NULL;
-	} else {
-		partner->partner = NULL;
+			partner->plug[plug->index] = NULL;
+		} else {
+			partner->partner = NULL;
+		}
 	}
 	put_device(&partner_adev->dev);
 }
 
+/* For the alternate mode of a port: has the partner entered the mode? */
+static bool altmode_partner_active(struct altmode *altmode)
+{
+	struct altmode *partner;
+
+	guard(spinlock)(&altmode_partner_lock);
+	partner = altmode->partner;
+
+	return partner && partner->adev.active;
+}
+
 /**
  * typec_altmode_update_active - Report Enter/Exit mode
  * @adev: Handle to the alternate mode
@@ -384,8 +407,8 @@ static ssize_t active_store(struct device *dev, struct device_attribute *attr,
 		typec_altmode_update_active(adev, enter);
 
 		/* Make sure that the partner exits the mode before disabling */
-		if (altmode->partner && !enter && altmode->partner->adev.active)
-			typec_altmode_exit(&altmode->partner->adev);
+		if (!enter && altmode_partner_active(altmode))
+			typec_port_altmode_exit(adev);
 	} else if (altmode->partner) {
 		if (enter && !altmode->partner->adev.active) {
 			dev_warn(dev, "port has the mode disabled\n");

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

