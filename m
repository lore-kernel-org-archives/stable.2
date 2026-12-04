Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370028;
	b=IMtl48osahxWAdI71YM3iU+aLvdux9sH/H51A/+rqSbx4FXUHPFEKYGCQW9cR80clS50
	 zUys+xht4Au+5xrHufpHS+dhd9C9wFGOnm8wxUOT5rxyxRy+GWGBFJtykxC9bHJGqOs8J
	 FL9aqG0gX2TkQ7TTH6s1FpCWbkXBZ1kJ8agrGfEIVm1bRnTGV5rqcxA8tHZCc4vjRiFVs
	 9NgnKDUJz1Yq8hx62tBgFAsKy6f/CmzXOuB/bSzZJO7WeBBLfm8+r56kpYUTSfd0BKf5T
	 B0TMpNjNBRijA/EIbtm5Anqbg9FqpPxbkKvT9EZyKvltbBOaUKPnU51jaGr7K9ajjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370028;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/WRds+MjtidIcWYT2fQ50u/M5uBfVtv+xCTdbOy2feo=;
	b=3wnSg4i/mq8/Nua3WSUFpQ8ri0Qy8aOpkpIrBpZ9DFbZsNcdyxWeiiOHZv9vvAzQUPXG
	 Bu7yqnyw+so8uz8myr66QWLqLMU+OP4ooRrR5NnRJJKtzrNw6wa7U+8PokCYIMvb4MUKP
	 8KkkHVzAPo7MwYJXDxITvdhTG+GF0x06OWsFdKCHGAVh9/oS+H6fGisDsnjjHjqkUcJLa
	 CkCmjiB5E5TEVMKpPsmzdPGT5spwTORnoUX8crwcnw0hQOxSNCLwFd9LXgdeZvsaa8z5U
	 ZO5wHbly+/yeTLAHoMF7goaSxkqzRfPhfU/oWtnt73s/adwtg84wNEVGa5rtfY5yLog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 485C1606A322;
	Fri,  4 Dec 2026 07:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 485C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=/WRds+Mjti
	dIcWYT2fQ50u/M5uBfVtv+xCTdbOy2feo=; b=BHUdf3psXr4/1AWBtgkKRR8IZY
	nhK3UTuO7vOAd4o0p4t7W7MOD0/PK/xMSrAuNlz7lE3jcLsygkJHuGpxxzb1rRiQ
	IPCvJK+N3uZjVF2Xf6oLNNvTdAAgmIsU/kOvW24VwINzNdcPDnA155unMJcqlYw2
	FZCUuurfTUO12RA/c=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkBGjwRabhJrmHCKAg--.25133S2;
	Fri, 04 Dec 2026 15:40:10 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
	Antti Palosaari <crope@iki.fi>,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] media: dvb-usb-v2: keep dvb_usb_device alive until frontend release
Date: Fri,  4 Dec 2026 15:40:09 +0800
Message-Id: <20261204074500.kern178-v2@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BLQMCkBGjwRabhJrmHCKAg--.25133S2
X-Coremail-Antispam: 1UD129KBjvJXoW3AFWxJrW8ZF4UAry8CF1fCrg_yoWDGr17pF
	Z5KFW5KFWUJrn3Ww4DAwn8WrsY9a1vya4rKa47Kw13uF1fG34xGry8K3Z8trs5Grn7Cr4q
	qw42gFyUAF4UCFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5qPftUUUUU==
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQURD2sRhdp2DwACsE

A frontend character device that is still open when the USB device goes
away is released after dvb_usbv2_disconnect() has freed the
struct dvb_usb_device that hosts its dvb_adapter.  dvb_frontend_release()
then takes fe->dvb->mdev_lock and writes into freed memory:

  KASAN: slab-use-after-free in mutex_lock
  Write of size 8 at addr ffff88800aa30690
  ...
  dvb_frontend_release (dvb_frontend.c:2942)
  __fput (fs/file_table.c:512)
  ...
  kfree (mm/slub.c:6802)
  dvb_usbv2_disconnect (dvb_usb_core.c:1025)

The frontend and its struct dvb_device survive, because the open file
holds a reference to both, but nothing keeps the parent dvb_usb_device
alive.  The same happens when probe fails after the frontend has been
registered: the error path frees the device while a file descriptor may
already be open.

Add a reference count to struct dvb_usb_device.  Every registered
frontend takes one reference and drops it from a wrapper around
fe->ops.release, which the DVB core calls when the frontend is finally
freed, after dvb_frontend_release() has returned.  Disconnect and the
probe error path mark the device dead and drop the framework reference;
the I2C adapter, the driver's disconnect callback and the private data
are released with the last reference.  The transfer helper and the
frontend init/sleep callbacks check ->dead and return -ENODEV instead of
using a device that is gone.

The same signature was seen with four different dvb-usb-v2 drivers
(gl861, az6007, lmedm04 and au6610), so the lifetime has to be handled
by the framework rather than by a single driver.

Fixes: c79b339f9292 ("[media] dvb_usb_v2: copy current dvb_usb as a starting point")
Cc: stable@vger.kernel.org

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
Changes in v2:
- add the missing kernel-doc entry for the new fe_release member,
  reported by Media CI.

 drivers/media/usb/dvb-usb-v2/dvb_usb.h      | 12 +++
 drivers/media/usb/dvb-usb-v2/dvb_usb_core.c | 94 +++++++++++++++++++--
 drivers/media/usb/dvb-usb-v2/dvb_usb_urb.c  |  3 +
 3 files changed, 101 insertions(+), 8 deletions(-)

diff --git a/drivers/media/usb/dvb-usb-v2/dvb_usb.h b/drivers/media/usb/dvb-usb-v2/dvb_usb.h
index ecdc20d45132..35c24236387a 100644
--- a/drivers/media/usb/dvb-usb-v2/dvb_usb.h
+++ b/drivers/media/usb/dvb-usb-v2/dvb_usb.h
@@ -11,6 +11,7 @@
 
 #include <linux/usb/input.h>
 #include <linux/firmware.h>
+#include <linux/kref.h>
 #include <media/rc-core.h>
 #include <media/media-device.h>
 
@@ -325,6 +326,7 @@ struct usb_data_stream {
  * @fe: adapter frontends
  * @fe_init: rerouted frontend-init function
  * @fe_sleep: rerouted frontend-sleep function
+ * @fe_release: saved frontend-release callback
  */
 struct dvb_usb_adapter {
 	const struct dvb_usb_adapter_properties *props;
@@ -350,6 +352,7 @@ struct dvb_usb_adapter {
 	struct dvb_frontend *fe[MAX_NO_OF_FE_PER_ADAP];
 	int (*fe_init[MAX_NO_OF_FE_PER_ADAP]) (struct dvb_frontend *);
 	int (*fe_sleep[MAX_NO_OF_FE_PER_ADAP]) (struct dvb_frontend *);
+	void (*fe_release[MAX_NO_OF_FE_PER_ADAP]) (struct dvb_frontend *);
 };
 
 /**
@@ -360,6 +363,10 @@ struct dvb_usb_adapter {
  * @rc_polling_active: set when RC polling is active
  * @intf: pointer to the device's struct usb_interface
  * @udev: pointer to the device's struct usb_device
+ * @kref: reference count; the object is freed once the last user that
+ *  can outlive USB disconnect (a frontend file descriptor) drops its
+ *  reference
+ * @dead: set when the USB device is gone; transfers must not touch it
  * @rc: remote controller configuration
  * @powered: indicated whether the device is power or not
  * @usb_mutex: mutex for usb control messages
@@ -379,6 +386,11 @@ struct dvb_usb_device {
 	bool rc_polling_active;
 	struct usb_interface *intf;
 	struct usb_device *udev;
+
+	/* lifetime */
+	struct kref kref;
+	bool dead;
+
 	struct dvb_usb_rc rc;
 	int powered;
 
diff --git a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
index bd86d250433d..4a82590bd363 100644
--- a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
+++ b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
@@ -7,6 +7,7 @@
  */
 
 #include "dvb_usb_common.h"
+#include <linux/module.h>
 #include <media/media-device.h>
 
 static int dvb_usbv2_disable_rc_polling;
@@ -88,6 +89,34 @@ static int dvb_usbv2_i2c_exit(struct dvb_usb_device *d)
 	return 0;
 }
 
+static void dvb_usbv2_device_release(struct kref *kref)
+{
+	struct dvb_usb_device *d = container_of(kref, struct dvb_usb_device,
+						kref);
+
+	/*
+	 * Last reference: no frontend file descriptor can start a callback
+	 * or an I2C transfer any more.  Release what the disconnect path
+	 * had to keep around for those callbacks.
+	 */
+	dvb_usbv2_i2c_exit(d);
+	if (d->props->disconnect)
+		d->props->disconnect(d);
+	kfree(d->priv);
+	usb_put_dev(d->udev);
+	kfree(d);
+}
+
+static void dvb_usbv2_device_get(struct dvb_usb_device *d)
+{
+	kref_get(&d->kref);
+}
+
+static void dvb_usbv2_device_put(struct dvb_usb_device *d)
+{
+	kref_put(&d->kref, dvb_usbv2_device_release);
+}
+
 #if IS_ENABLED(CONFIG_RC_CORE)
 static void dvb_usb_read_remote_control(struct work_struct *work)
 {
@@ -556,6 +585,10 @@ static int dvb_usb_fe_init(struct dvb_frontend *fe)
 	int ret;
 	struct dvb_usb_adapter *adap = fe->dvb->priv;
 	struct dvb_usb_device *d = adap_to_d(adap);
+
+	if (d->dead)
+		return -ENODEV;
+
 	dev_dbg(&d->udev->dev, "%s: adap=%d fe=%d\n", __func__, adap->id,
 			fe->id);
 
@@ -595,6 +628,10 @@ static int dvb_usb_fe_sleep(struct dvb_frontend *fe)
 	int ret;
 	struct dvb_usb_adapter *adap = fe->dvb->priv;
 	struct dvb_usb_device *d = adap_to_d(adap);
+
+	if (d->dead)
+		return -ENODEV;
+
 	dev_dbg(&d->udev->dev, "%s: adap=%d fe=%d\n", __func__, adap->id,
 			fe->id);
 
@@ -630,6 +667,27 @@ static int dvb_usb_fe_sleep(struct dvb_frontend *fe)
 	return ret;
 }
 
+static void dvb_usbv2_fe_release(struct dvb_frontend *fe)
+{
+	struct dvb_usb_adapter *adap = fe->dvb->priv;
+	struct dvb_usb_device *d = adap_to_d(adap);
+	void (*release)(struct dvb_frontend *) = adap->fe_release[fe->id];
+
+	if (release) {
+		release(fe);
+#ifdef CONFIG_MEDIA_ATTACH
+		/*
+		 * __dvb_frontend_free() detaches fe->ops.release, which is
+		 * this wrapper now, so the driver callback is left attached.
+		 * Drop the reference dvb_attach() took instead.
+		 */
+		dvb_detach(release);
+#endif
+	}
+
+	dvb_usbv2_device_put(d);
+}
+
 static int dvb_usbv2_adapter_frontend_init(struct dvb_usb_adapter *adap)
 {
 	int ret, i, count_registered = 0;
@@ -661,9 +719,27 @@ static int dvb_usbv2_adapter_frontend_init(struct dvb_usb_adapter *adap)
 		adap->fe[i]->ops.init = dvb_usb_fe_init;
 		adap->fe_sleep[i] = adap->fe[i]->ops.sleep;
 		adap->fe[i]->ops.sleep = dvb_usb_fe_sleep;
+		adap->fe_release[i] = adap->fe[i]->ops.release;
+
+		/*
+		 * A frontend file descriptor can outlive USB disconnect.  Hold
+		 * a reference for the whole frontend lifetime, so the release
+		 * callback the core invokes when the frontend is finally freed
+		 * still runs against a live dvb_usb_device.
+		 */
+		dvb_usbv2_device_get(d);
+#ifdef CONFIG_MEDIA_ATTACH
+		__module_get(THIS_MODULE);
+#endif
+		adap->fe[i]->ops.release = dvb_usbv2_fe_release;
 
 		ret = dvb_register_frontend(&adap->dvb_adap, adap->fe[i]);
 		if (ret < 0) {
+			adap->fe[i]->ops.release = adap->fe_release[i];
+#ifdef CONFIG_MEDIA_ATTACH
+			module_put(THIS_MODULE);
+#endif
+			dvb_usbv2_device_put(d);
 			dev_err(&d->udev->dev,
 					"%s: frontend%d registration failed\n",
 					KBUILD_MODNAME, i);
@@ -840,9 +916,10 @@ static int dvb_usbv2_exit(struct dvb_usb_device *d)
 {
 	dev_dbg(&d->udev->dev, "%s:\n", __func__);
 
+	d->dead = true;
+
 	dvb_usbv2_remote_exit(d);
 	dvb_usbv2_adapter_exit(d);
-	dvb_usbv2_i2c_exit(d);
 
 	return 0;
 }
@@ -912,6 +989,9 @@ int dvb_usbv2_probe(struct usb_interface *intf,
 		goto err;
 	}
 
+	kref_init(&d->kref);
+	usb_get_dev(udev);
+
 	d->intf = intf;
 	d->name = driver_info->name;
 	d->rc_map = driver_info->rc_map;
@@ -992,11 +1072,12 @@ int dvb_usbv2_probe(struct usb_interface *intf,
 	return 0;
 err_free_all:
 	dvb_usbv2_exit(d);
-	if (d->props->disconnect)
-		d->props->disconnect(d);
+	dvb_usbv2_device_put(d);
+	goto err;
 err_kfree_priv:
 	kfree(d->priv);
 err_kfree_d:
+	usb_put_dev(d->udev);
 	kfree(d);
 err:
 	dev_dbg(&udev->dev, "%s: failed=%d\n", __func__, ret);
@@ -1018,11 +1099,8 @@ void dvb_usbv2_disconnect(struct usb_interface *intf)
 
 	dvb_usbv2_exit(d);
 
-	if (d->props->disconnect)
-		d->props->disconnect(d);
-
-	kfree(d->priv);
-	kfree(d);
+	usb_set_intfdata(intf, NULL);
+	dvb_usbv2_device_put(d);
 
 	pr_info("%s: '%s:%s' successfully deinitialized and disconnected\n",
 		KBUILD_MODNAME, drvname, devname);
diff --git a/drivers/media/usb/dvb-usb-v2/dvb_usb_urb.c b/drivers/media/usb/dvb-usb-v2/dvb_usb_urb.c
index 7e817ea506c6..c942a754aab8 100644
--- a/drivers/media/usb/dvb-usb-v2/dvb_usb_urb.c
+++ b/drivers/media/usb/dvb-usb-v2/dvb_usb_urb.c
@@ -13,6 +13,9 @@ static int dvb_usb_v2_generic_io(struct dvb_usb_device *d,
 {
 	int ret, actual_length;
 
+	if (d->dead)
+		return -ENODEV;
+
 	if (!wbuf || !wlen || !d->props->generic_bulk_ctrl_endpoint ||
 			!d->props->generic_bulk_ctrl_endpoint_response) {
 		dev_dbg(&d->udev->dev, "%s: failed=%d\n", __func__, -EINVAL);
-- 
2.34.1

