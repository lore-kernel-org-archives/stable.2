Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261746;
	b=iAW0Omr3MO6bX1gEZQ/TPuvKHXbfoo4zQ+xCNdsZxkUN03Q6r14hYr/0tW2kVPISeIJS
	 LFFCVsz9/K5tPJGdQx7hqnIhD3P6Ohcme5POWFnW9R1YPtfN1b6CQ2NPBOFHuUFj6wYzb
	 rk7SUEq132xj7FjB0jmi7pubjTQeZ7DUU0RVv2sjZMLLEGxUSqK6kaT/VrZNZ0AzD2mrE
	 YcPvZyk4tZqAtiTv7S7IRnB3JIJHLTjgje5EsgCQIppVk6Sclm8P9uql6UrIp9X0vtZdY
	 WjBkuo+8LwcQuFoRahaeUNvhNBAKqgrE8e6dxiNMlQFBAIb9wT6uviR0VExWMMLHYug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YsrkcpGpZ2+Xv5X1tqRVFPg8fU1rYQ5MnV820cpaEl4=;
	b=es2LMVAfweKzN0kJPTMuqNyfdCLQwk1rQ1GecIopJ4Y+/HSRMrXgFUCwTnmEQNAD6uDT
	 bZQrp+AKD5Aiolc7lPguAgmOWnH1Mg6Sb9Cev2jZQZPEuRjXaJ/Q2UbcBAUzxGPNygn6g
	 1Pljx9nQNiYXk4NN+5zqqQOX9xHcGh9HCQvSpuHMlCNMzH8GUvGbAvGqK5BBe5VAXbqKB
	 gsiqJw9la0Jx0y3hWqvnKc7sQZzHKZ/bwCdj8kvFdDNFbzgSr8DVwRVnNTzVYsc97L1aI
	 MHUpGBNCGoR/8BUKBKXzohSOtMoKRiUcMRjhrzAXCRv/+BHy+RqQNr974MvzAWVxq0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZaNx0RvM;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF942606A337
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 01:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF942606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZaNx0RvM
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38692f62b22so4337817eec.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 17:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261745; x=1796866545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsrkcpGpZ2+Xv5X1tqRVFPg8fU1rYQ5MnV820cpaEl4=;
        b=ZaNx0RvMZcRLL5VZ5on/0h/1/uEvBpcelUDwqsTVwPuy28BZRiduT+ac4vmUScfKI2
         YbWKdjITzNXtLXqdq7EVGy+gF3atz0t+LMwbAhsbiTHlIFuneh6W+MLq5uZINzcbc82T
         zYmgWh32+FeG4Ic+47DyrNEA5AWA0ybSEdwFK5T8HT552uGKOkj9ktZv+sgdTxBEc3u9
         DLp+MbWF977UssWiyW/EPah+Q8huOSd50nMJmlbLq2WND76D6mwCeZkqUnhA/0tmRbwY
         lZylzUgeMIOIbhfhtU8T9VxPnUo14oNUXsKA4PYVLjsrjC2HLc/3d2GsgKW+wpQYysrf
         mRDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261745; x=1796866545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsrkcpGpZ2+Xv5X1tqRVFPg8fU1rYQ5MnV820cpaEl4=;
        b=i+6DfjKxr7E568t6e1N/WZzSBw6x22Co6eRHd5l2k1GBe0rlIIO2I8N5FSrNHVcebO
         /A3UxGAn/rVe92fyONpqZzJLkjUy+4xa9/zuo1s72oHTySoefczN4XtwLqD94fxPxHWG
         4O8zIvzFiTomR8ztxlemEUM/PgCMlljUxK8HzFz7EFIBVfq5MrTVAMbFD7/mfUzhB5gt
         vTjl+z+VTUDe+VeSVgt7Ce7ib5Wh5ESr19nqFk6sgzQWkyVN2Xdk86/BkmjVOa9zC2z7
         Ziey/6qQcIy3ASwAwJfZcIAmrwlqMpKeymPH2nzh8oI9/lNJiVwR8AXFWjrpfPsw+fLj
         pQpA==
X-Forwarded-Encrypted: i=1; AL+hErEbLPpIRBhG7Q+1in4OqA+6QwI9SjfVc+shcznaMSMfq6BxDKPl+WIPhwKSloKkmkJmhoWSmPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fZB+CJ1f3Gk8BOO2UVitO3Jm/ab/81DEe44lpxLBGlfZf+WiD
	h/nP5X+SNp20Ob3ncpEFsyYVXcB0VNjpPhjhx3kdUUhNzRCXd+e3lCLx
X-Gm-Gg: AZFdTZcndXS6i9DU0DYyZov4SI9ENMOZg1GecIa1iPhWr3h2JXu1LBR9udsu7svw54n
	t7MC9OWl+oCQ/F1IASiQsFoaGglPe0/B+g4ar+1Z6W/OcGZyGWj1B2sh3T2vPL1/3gswl8prldy
	Ag58+8NzjHLffsmb8MvmmQS+m0VbMMrTJ2UfZkMhCWyvJABeksCrfGe0yKvMZkc9JcQd2Gl61ik
	XnSjIqucN1+DfR+onZ1rM5cMdw51GfSz5v0IEk51WmParkx3dm6Rt3+9UdihS6HQEsmSlrwMAup
	y2dj0OFvK7MZqV7xFyqAt+Ps/dmUPyGUG76EU0sEo+A6+ldzyjvXFeNwowaqpk85fmHBfjyh4b2
	qdqvNQXYQMGTqg8nLsm7JbODHVty9sEei5iUEK/UX3Oz6DTPbHLoQzKZ4yvgNW9PJec1x3pSbG9
	vb9CggjnbLziANo75CNH/Mx6a3xffhz/VObISIzM9N10TMeyL3N4EXGZ3ZuUl0+w5ouYPi8UA5Y
	KOmZOXq0tFuIRl6TDbg41I6o1KeBHD5EsSXnI7xqgGTj6tU+9YZQCHPJCXuNTohIOVZqAxmcEbI
	Tt5bB6xNanpZvKr489FB2MUurf22l0dg7xwAt1Qldqc+5gEV2ttcY6cYuiiVV/FjT+dAnUO2LNI
	epvywvbGJFCvzMQt75tZPnBVgY+rxmRBC3EwMOQ==
X-Received: by 2002:a05:693c:87cc:20b0:358:3426:d601 with SMTP id 5a478bee46e88-3856c0d0961mr41617512eec.2.1796261744642;
        Wed, 02 Dec 2026 17:35:44 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm155432860eec.11.2026.12.02.17.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:35:44 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 17:34:49 -0800
Subject: [PATCH 1/3] driver core: swnode: only release owned secondary
 software nodes
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-swnode-shared-primary-fix-v1-1-7ff23caaa1ed@gmail.com>
References: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
In-Reply-To: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniel Scally <djrscally@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev, 
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

When a child device shares its parent's primary firmware node carrying
a secondary software node, detaching an ACPI-shared primary node via
set_primary_fwnode() leaves the child pointing to the parent's
secondary node without clearing the shared secondary link. That causes
platform_device_release() to drop an extra reference per child (via
device_remove_software_node(), or via fwnode_handle_put() even if
removal is skipped), leading to underflow and use-after-free.

When a non-ACPI shared primary node stays attached through release,
device_remove_software_node() unconditionally clears the shared
secondary link and drops one of the parent's references, prematurely
detaching the parent's software node and leaking the remaining
reference and sysfs link.

Track secondary software node attachment per device with a new device
flag. In set_primary_fwnode(), only retain a shared primary node's
secondary node on the child when the child attached it, clearing the
primary node's secondary link; otherwise clear the child's firmware
node pointer without touching the secondary link. Gate
device_remove_software_node() on the same flag before notifying or
detaching, and gate managed node release in
software_node_notify_remove() so calling device_remove_software_node()
on a registered managed device (such as during i2c_unregister_device()
or spi_unregister_device()) does not double-put.

Fixes: 99aed9227073 ("device property: Don't clear secondary pointer for shared primary firmware node")
Fixes: 7b5b51b2b05c ("driver core: platform: count references to all kinds of firmware nodes")
Fixes: 7d80509ff0da ("driver core: platform: unify release path")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/base/core.c    | 15 +++++++++++----
 drivers/base/swnode.c  | 14 ++++++++++----
 include/linux/device.h |  7 +++++++
 3 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..673dc5941019 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -5250,12 +5250,19 @@ void set_primary_fwnode(struct device *dev, struct fwnode_handle *fwnode)
 		dev->fwnode = fwnode;
 	} else {
 		if (fwnode_is_primary(fn)) {
-			dev->fwnode = fn->secondary;
-
-			/* Skip nullifying fn->secondary if the primary is shared */
-			if (parent && fn == parent->fwnode)
+			/*
+			 * If the primary fwnode is shared with the parent and
+			 * this device did not attach the secondary node, clear
+			 * dev->fwnode without leaving it pointing to the
+			 * parent's secondary node or modifying fn->secondary.
+			 */
+			if (parent && fn == parent->fwnode &&
+			    !dev_swnode_added(dev)) {
+				dev->fwnode = NULL;
 				return;
+			}
 
+			dev->fwnode = fn->secondary;
 			/* Set fn->secondary = NULL, so fn remains the primary fwnode */
 			fn->secondary = NULL;
 		} else {
diff --git a/drivers/base/swnode.c b/drivers/base/swnode.c
index bc51a92adcb8..da36f91f6434 100644
--- a/drivers/base/swnode.c
+++ b/drivers/base/swnode.c
@@ -1073,6 +1073,7 @@ int device_add_software_node(struct device *dev, const struct software_node *nod
 	}
 
 	set_secondary_fwnode(dev, &swnode->fwnode);
+	dev_set_swnode_added(dev);
 
 	/*
 	 * If the device has been fully registered by the time this function is
@@ -1088,11 +1089,12 @@ int device_add_software_node(struct device *dev, const struct software_node *nod
 EXPORT_SYMBOL_GPL(device_add_software_node);
 
 /**
- * device_remove_software_node - Remove device's software node
+ * device_remove_software_node - Remove device's secondary software node
  * @dev: The device with the software node.
  *
- * Remove a software node added by device_add_software_node() and
- * deregister it if this is the last reference.
+ * Remove a secondary software node attached by device_add_software_node()
+ * or device_create_managed_software_node() and deregister it if this is
+ * the last reference.
  */
 void device_remove_software_node(struct device *dev)
 {
@@ -1105,6 +1107,9 @@ void device_remove_software_node(struct device *dev)
 	if (fwnode_is_primary(&swnode->fwnode))
 		return;
 
+	if (!dev_test_and_clear_swnode_added(dev))
+		return;
+
 	if (device_is_registered(dev))
 		software_node_notify_remove(dev);
 
@@ -1145,6 +1150,7 @@ int device_create_managed_software_node(struct device *dev,
 
 	to_swnode(fwnode)->owner = dev;
 	set_secondary_fwnode(dev, fwnode);
+	dev_set_swnode_added(dev);
 
 	if (device_is_registered(dev))
 		software_node_notify(dev);
@@ -1208,7 +1214,7 @@ void software_node_notify_remove(struct device *dev)
 	if (dev_test_and_clear_swnode_notified(dev))
 		swnode_put(swnode);
 
-	if (swnode->owner == dev) {
+	if (swnode->owner == dev && dev_test_and_clear_swnode_added(dev)) {
 		set_secondary_fwnode(dev, NULL);
 		swnode_put(swnode);
 	}
diff --git a/include/linux/device.h b/include/linux/device.h
index 6b082c638d45..bdad371b177a 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -608,6 +608,11 @@ struct device_physical_location {
  *		device and took a reference to the device's software node.
  *		Indicates to software_node_notify_remove() that it should drop
  *		the reference.
+ * @DEV_FLAG_SWNODE_ADDED: Set if a secondary software node was attached to
+ *		this device via device_add_software_node() or
+ *		device_create_managed_software_node(). Indicates that this
+ *		device owns the attach reference and is allowed to detach and
+ *		drop it.
  * @DEV_FLAG_COUNT: Number of defined struct_device_flags.
  */
 enum struct_device_flags {
@@ -622,6 +627,7 @@ enum struct_device_flags {
 	DEV_FLAG_OFFLINE_DISABLED = 8,
 	DEV_FLAG_OFFLINE = 9,
 	DEV_FLAG_SWNODE_NOTIFIED = 10,
+	DEV_FLAG_SWNODE_ADDED = 11,
 
 	DEV_FLAG_COUNT
 };
@@ -844,6 +850,7 @@ __create_dev_flag_accessors(of_node_reused, DEV_FLAG_OF_NODE_REUSED);
 __create_dev_flag_accessors(offline_disabled, DEV_FLAG_OFFLINE_DISABLED);
 __create_dev_flag_accessors(offline, DEV_FLAG_OFFLINE);
 __create_dev_flag_accessors(swnode_notified, DEV_FLAG_SWNODE_NOTIFIED);
+__create_dev_flag_accessors(swnode_added, DEV_FLAG_SWNODE_ADDED);
 
 #undef __create_dev_flag_accessors
 

-- 
2.56.1.915.g69d5ec7298-goog

