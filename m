Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448424;
	b=WhrQY6uZ3p+/Oyt1XZcONKDcRbtNak/OjvllN7zK2PMh2qXeo9o6UGE8zkIKhzfmY5SU
	 hw6l+LE2Fcnq3+tZWFF9QqI3+/ei28q6Q0b4m/74fAIFUvjZEKOvP56J/qyD7GTLdoc/L
	 AYZSNKPvEyjTE4zpHqpqWG8XkAEoeaSAIhox4NcNdVN+0M+vE0HhFvGfI4DWt/RsRCQUo
	 bba4A0hoIW+6rfGSY/f+Z//QZ4A8SZ3wVqT1TkJk1FoVy/ofXlCwEcloZCfJNKllLtWrJ
	 XhUVAaFfmIKRCshhtwKptas/ezvbEp/f5pelGnhLn8ceFTGBPigKflo6GIMnWlBxjcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448424;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=cTSgmsIPdBqOH8owqIx02S8u6qHMHAks7PNxRski104=;
	b=i06HTSPFSS5xjT8r15ubcQd1r3TlOvxxBX6FOJow93Iwoyp+QPdVPc00pEIZNJHxG6z3
	 07ZcjGobmh2/cTAZbYAZKpmYTFllc9yvCjKcaJ+ioD/7P6cBhXsIxXAg1F9C2nWG1AAsi
	 wHPQbXHn50fM/8Z9Qv8ugyrOlGmro7izLIAge5Clu34VOKEBMAVDxyTpKeETlSz3f4Dfj
	 nLDhbX7Bl5XF72RJsMhBdRBTeVlLqDGlAV4DcASXOoxAQQWJYs6wGPmzoKsc+4bg/pE0l
	 YW/BAUnewwAnLIuft1rtRJskkd4DM86mOiVbGPL0YGZkFVmKgfpbBbGddirW23UEl/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Dr0LwzQ0;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B33606A31F;
	Mon, 28 Dec 2026 09:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Dr0LwzQ0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798448419;
	bh=cTSgmsIPdBqOH8owqIx02S8u6qHMHAks7PNxRski104=;
	h=From:To:Cc:Subject:Date;
	b=Dr0LwzQ0FCn4eTuwr8cSpLZl8m5YlQx9GbiHtHhK2FaBpHNsYarvebSfT0zReZCwa
	 o5/3BzCIKOTij4HUVbLmkWzszOorS12cvQk00nkDsA3pD4Ji6p1rG0h17gZozJjbR2
	 VyaV2Suht/sFZRGCm3Ze4/G0RdnzjS4VoSwhgOgQ=
Received: from [127.0.1.1] ([36.110.14.157])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 108E4AE; Mon, 28 Dec 2026 17:00:16 +0800
X-QQ-mid: xmsmtpt1798448416t3p21h53n
Message-ID: <tencent_BA2A4918ED55FFB056326109EB005BAFB10A@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoevy8UFEq8kqo+fXbqwiDMbchOWK72fGDQC4xZf6VYYQmGoH1vK/
	 axTcErJwzU6riq6DurxgoEbmS01E30wcv1n3eoxL5ADuH5oBCLpSCTl0S+wDP6I0KyMxGuCuev2P
	 BR+hNDNnqL6zsSuUJj4kOXdtcCBv/wOMyD1r4bpDVwAoQcV1QUZmz5a3KLCqEpxwxmgtA2/6xY4T
	 xuK8Jx431l5HvZh4vtFQYuTrHKBliB1jcAapCpZ3wNqelNt3LirDeY1qyyl7GRYsZnX23sU6pQwJ
	 ICgBPcAXxVVtio/xQvgymkcRiwh9JTELk2+mwBiJ3S6vtQzQvlGwdJVtBsq73m4dIdazO0qBc0XQ
	 uwhJXmqu7+dKKYK7g/4TMynlp+vmjBRa5qkge7hvAlmKfbfsRFXKb6KyAqnQ/VHh7uxTCBneQhHx
	 qYpQotQ+lu46lBmfgJGLohDA2aDoYikJfbeqo9dqoUrS8Ps+ZeINBHnZNuPmke7X8gMSncXJk4Z2
	 GuKNEF137H3Pz3giy8y6SD1vPEiFYf9z4f/NarofAVCy85gz9BTxhZV77OBe4HCz3unjGeJUl520
	 MzTGBjQKuq1tx1U1BEBegN8mgzokiIO36ckoP+TI0yj5Q6WZ0lNR8FZmQ9ShsFriUu8zOi3rcv1j
	 dza7NQYsoqye6M8iddm1TgldMC12zXVK9kSAEcn5wC7Ql8bDCxjsbMc4bFR8iWmt6KOnsfQqnj/S
	 XvpXtfK/ilGZ1NWMZ7pOpXikAj/t49TGnC+WXCKlJQQMLQbQ+bGVY46bJmeYkXvxMwOIH+qR74io
	 myD7kwQ4GcivgzALbCxUqYvvlKSnBvqFb4jkggWVfpN6RQ4xs4IZkldmWx1A1iScIagcGgBXZbBn
	 rEQpPGuDlS2vXjUY0saLYjMqlb0EF1pBckVcOyv5zhcZxnUKdl3wrgwU/H+dk6Ikif8esP9340vz
	 H00Y8fVYyZbw7rQ1K2hKtAKOUTIvNnk2bWfX7wSvGQovwvO92y2YI17+9dxU/AlLk0vZ4FmLtftY
	 VYLDVmXDvqomPiVn6nmMAbD6oILfA=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Wencong Xu <xuwencong2003@foxmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] usb: gadget: configfs: protect cdev.configs with gi->lock
Date: Mon, 28 Dec 2026 17:00:14 +0800
X-OQ-MSGID: <179844841489.3247028.1969957060160509887@foxmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

In drivers/usb/gadget/configfs.c, gadget_dev_desc_UDC_store() acquires
gi->lock before calling usb_gadget_register_driver() and
configfs_composite_bind(), which iterates over gi->cdev.configs.

However, configuration directory creation and removal modify
gi->cdev.configs without holding gi->lock:

1. config_desc_make() calls usb_add_config_only(&gi->cdev, &cfg->c)
   without taking gi->lock or checking whether the gadget is already
   bound to a UDC.
2. config_desc_drop() drops the item reference directly, and
   gadget_config_attr_release() executes list_del(&cfg->c.list),
   kfree(cfg->c.label), and kfree(cfg) without holding gi->lock.

When userspace removes a configuration directory (rmdir configs/c.1)
concurrently with writing to UDC, gadget_config_attr_release() can unlink
cfg->c.list and free cfg->c.label and cfg while configfs_composite_bind()
is traversing gi->cdev.configs, triggering a slab-use-after-free in
string() / vsnprintf() (and unsynchronized list corruption):

  BUG: KASAN: slab-use-after-free in string+0x15c/0x210
  Read of size 1 at addr ffff888017d3d420 by task fuzz_bin/25705
  Call Trace:
   string+0x15c/0x210
   vsnprintf+0x61d/0xa80
   _printk+0x7f/0xb0
   configfs_composite_bind+0xb40/0xbe0
   gadget_bind_driver+0x1d0/0x5b0
   usb_gadget_register_driver_owner+0x92/0x1a0
   gadget_dev_desc_UDC_store+0x15a/0x1f0
  Allocated by task 25704:
   kstrdup+0x3e/0xd0
   config_desc_make+0x1aa/0x410
   configfs_mkdir+0x321/0x6a0

Follow the same locking pattern used by function_make()/function_drop()
and config_usb_cfg_unlink():

1. Acquire gi->lock in config_desc_make(), reject adding a new config
   with -EBUSY while the gadget is bound to a UDC (preventing
   unsynchronized list modification while composite_setup() may traverse
   cdev.configs in interrupt context), and protect usb_add_config_only().
2. Acquire gi->lock in config_desc_drop(), unbind the gadget first if it
   is still bound, and unlink cfg->c.list before releasing gi->lock and
   calling config_item_put(item). Remove the now-redundant unlocked
   list_del() from gadget_config_attr_release().

Fixes: 88af8bbe4ef7 ("usb: gadget: the start of the configfs interface")
Cc: stable@vger.kernel.org
Signed-off-by: Wencong Xu <xuwencong2003@foxmail.com>
---
Tested on Linux 6.18.68 (KASAN + UBSAN + Lockdep): concurrent configfs
mkdir/rmdir + UDC bind/unbind and fault-injection stress runs cleanly
with no KASAN, UBSAN, WARN, or lockdep issues, and mkdir under configs/
while bound returns -EBUSY as expected.

 drivers/usb/gadget/configfs.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -418,7 +418,6 @@ static void gadget_config_attr_release(s
 	struct config_usb_cfg *cfg = to_config_usb_cfg(item);
 
 	WARN_ON(!list_empty(&cfg->c.functions));
-	list_del(&cfg->c.list);
 	kfree(cfg->c.label);
 	kfree(cfg);
 }
@@ -748,7 +747,14 @@ static struct config_group *config_desc_
 			&gadget_config_name_strings_type);
 	configfs_add_default_group(&cfg->strings_group, &cfg->group);
 
+	mutex_lock(&gi->lock);
+	if (gi->composite.gadget_driver.udc_name) {
+		ret = -EBUSY;
+		mutex_unlock(&gi->lock);
+		goto err;
+	}
 	ret = usb_add_config_only(&gi->cdev, &cfg->c);
+	mutex_unlock(&gi->lock);
 	if (ret)
 		goto err;
 
@@ -763,6 +769,15 @@ static void config_desc_drop(
 		struct config_group *group,
 		struct config_item *item)
 {
+	struct config_usb_cfg *cfg = to_config_usb_cfg(item);
+	struct gadget_info *gi = container_of(group, struct gadget_info,
+					      configs_group);
+
+	mutex_lock(&gi->lock);
+	if (gi->composite.gadget_driver.udc_name)
+		unregister_gadget(gi);
+	list_del(&cfg->c.list);
+	mutex_unlock(&gi->lock);
 	config_item_put(item);
 }
 

