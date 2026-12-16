Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383551;
	b=1y6Kgo8y3AvVzfY0yd+4geo0N2QSRjW/Z1dr7kZLdVwXRTEO+EYc1QW/1Ijj6+kP126E
	 GsiR7VkBRuIoC2X713/6C1hK8a1UIywmHOQ4CLhk2dogF5RXvq9lRyDsWVZGcv6pqRPSx
	 Wv0N3PxVkAki5mip7qu9jAXGLgIUtNRweItlHAwj8kwh2nT00uYjoc0ZPgX9wYF4R4zk7
	 R11CTci7OR5lDKvvnNiLCmdgcXUHXBAhFaAEXYS5CWvJyzYRAaHg0QBG+tpwnYu6+8ZhZ
	 KZ2nEkH7LUK0R9WsESPk0k2qPJfmwUn5p7qHKuhgWsQMFmPzhDhRp8xO+HAeR2GrUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OQ6xgfYQqzrsPcmSuyxuqTL5yJlyhHT4xixz5B7FZHI=;
	b=PdRykoQ6Cy3brpyBsVjHUKHrE1njm742p3ezZjmbEu0H1GPLtrnhJcDnXqnjiw+7pkaq
	 /nKXim7BZMSl+2iDdNel9ZdMfqXJFXq2JvKM/0hl5m8LX80FF61ZBJlh+QoLYH+CgdXH/
	 rPD5CaIp0u3tEdytVfU0iNlp1FUda+qh/RM9zeZ3buVTIecw7Xc++AJGJd3fweazLOBJ0
	 JOjZZArsMdvKaDzoENvoOVutk/iVjMb/NsU/KuD0Gc2OkaQwLmqlcloRX8N04cNhj73SH
	 q9MS6k0eeUFmriYIZ5aFllQt6c0LEc2vOjxJEVld/6q/6e5eTEzn54cwrHOZbcSAfFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZtawYBz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A75606A33D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZtawYBz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DDFD1F0157A;
	Wed, 16 Dec 2026 01:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383551;
	bh=OQ6xgfYQqzrsPcmSuyxuqTL5yJlyhHT4xixz5B7FZHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AZtawYBz4r1ECjQh54PsFmkOjLppBBQg2hiAMJALzti64uy6uz+f8SGqVHP9NTItu
	 0yv9a6hGYGY/PneVj28mLbY692JEY/837Y8tEmuNl2XSL5MNYEGUTXevHbFcCpbefN
	 wfYYucHehPrZKXIJ5muctx4LL+cBnimpvvsKn3sy/+ziJMesQE2jevxlgQ93CIdFAS
	 HalEaNsf6MrNV6F2rPEhcS8/OPvA8JbbJ1cPg7s14xscoT9N8dShnid6HEgrn0KvH2
	 KgZUDQhCvj4neCmobaNvicgdmFJ3uPGmsCL1gDCDjMv1ZSUjDbaxEJQ/J97UMOhrgN
	 pqgVXg9Y8fD9A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] thunderbolt: Get rid of redundant 'else'
Date: Tue, 15 Dec 2026 20:12:28 -0500
Message-ID: <20261216011223.1293580-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121533-heading-lumpiness-c6e1@gregkh>
References: <2026121533-heading-lumpiness-c6e1@gregkh>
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

From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

[ Upstream commit 4e99c98e3071bd7fd4d7f20440f1a5c3bf533149 ]

In the snippets like the following

	if (...)
		return / goto / break / continue ...;
	else
		...

the 'else' is redundant. Get rid of it.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Stable-dep-of: a026947e08d6 ("thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thunderbolt/acpi.c    |  2 +-
 drivers/thunderbolt/ctl.c     |  2 +-
 drivers/thunderbolt/nhi.c     |  3 ++-
 drivers/thunderbolt/switch.c  |  4 ++--
 drivers/thunderbolt/usb4.c    |  6 +++---
 drivers/thunderbolt/xdomain.c | 24 ++++++++++--------------
 6 files changed, 19 insertions(+), 22 deletions(-)

diff --git a/drivers/thunderbolt/acpi.c b/drivers/thunderbolt/acpi.c
index 7a8adf5ad5a09..fbb472acaa40e 100644
--- a/drivers/thunderbolt/acpi.c
+++ b/drivers/thunderbolt/acpi.c
@@ -348,7 +348,7 @@ static struct acpi_device *tb_acpi_find_companion(struct device *dev)
 	 */
 	if (tb_is_switch(dev))
 		return tb_acpi_switch_find_companion(tb_to_switch(dev));
-	else if (tb_is_usb4_port_device(dev))
+	if (tb_is_usb4_port_device(dev))
 		return acpi_find_child_by_adr(ACPI_COMPANION(dev->parent),
 					      tb_to_usb4_port_device(dev)->port->port);
 	return NULL;
diff --git a/drivers/thunderbolt/ctl.c b/drivers/thunderbolt/ctl.c
index fa8115a145f6d..cdf20012c25c6 100644
--- a/drivers/thunderbolt/ctl.c
+++ b/drivers/thunderbolt/ctl.c
@@ -1003,7 +1003,7 @@ static int tb_cfg_get_error(struct tb_ctl *ctl, enum tb_cfg_space space,
 
 	if (res->tb_error == TB_CFG_ERROR_LOCK)
 		return -EACCES;
-	else if (res->tb_error == TB_CFG_ERROR_PORT_NOT_CONNECTED)
+	if (res->tb_error == TB_CFG_ERROR_PORT_NOT_CONNECTED)
 		return -ENOTCONN;
 
 	return -EIO;
diff --git a/drivers/thunderbolt/nhi.c b/drivers/thunderbolt/nhi.c
index e71ad464b5c0a..c467cfdb16d87 100644
--- a/drivers/thunderbolt/nhi.c
+++ b/drivers/thunderbolt/nhi.c
@@ -550,7 +550,8 @@ static int nhi_alloc_hop(struct tb_nhi *nhi, struct tb_ring *ring)
 			 ring->hop);
 		ret = -EBUSY;
 		goto err_unlock;
-	} else if (!ring->is_tx && nhi->rx_rings[ring->hop]) {
+	}
+	if (!ring->is_tx && nhi->rx_rings[ring->hop]) {
 		dev_warn(&nhi->pdev->dev, "RX hop %d already allocated\n",
 			 ring->hop);
 		ret = -EBUSY;
diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
index 5f88feb7366c7..85b79a056df1e 100644
--- a/drivers/thunderbolt/switch.c
+++ b/drivers/thunderbolt/switch.c
@@ -270,9 +270,9 @@ static int nvm_authenticate(struct tb_switch *sw, bool auth_only)
 		}
 		sw->nvm->authenticating = true;
 		return usb4_switch_nvm_authenticate(sw);
-	} else if (auth_only) {
-		return -EOPNOTSUPP;
 	}
+	if (auth_only)
+		return -EOPNOTSUPP;
 
 	sw->nvm->authenticating = true;
 	if (!tb_route(sw)) {
diff --git a/drivers/thunderbolt/usb4.c b/drivers/thunderbolt/usb4.c
index b0394ba6d111d..57581193cccbf 100644
--- a/drivers/thunderbolt/usb4.c
+++ b/drivers/thunderbolt/usb4.c
@@ -835,7 +835,7 @@ bool usb4_switch_query_dp_resource(struct tb_switch *sw, struct tb_port *in)
 	 */
 	if (ret == -EOPNOTSUPP)
 		return true;
-	else if (ret)
+	if (ret)
 		return false;
 
 	return !status;
@@ -861,7 +861,7 @@ int usb4_switch_alloc_dp_resource(struct tb_switch *sw, struct tb_port *in)
 			     &status);
 	if (ret == -EOPNOTSUPP)
 		return 0;
-	else if (ret)
+	if (ret)
 		return ret;
 
 	return status ? -EBUSY : 0;
@@ -884,7 +884,7 @@ int usb4_switch_dealloc_dp_resource(struct tb_switch *sw, struct tb_port *in)
 			     &status);
 	if (ret == -EOPNOTSUPP)
 		return 0;
-	else if (ret)
+	if (ret)
 		return ret;
 
 	return status ? -EIO : 0;
diff --git a/drivers/thunderbolt/xdomain.c b/drivers/thunderbolt/xdomain.c
index 0e97abce163cd..5dce306f48eb9 100644
--- a/drivers/thunderbolt/xdomain.c
+++ b/drivers/thunderbolt/xdomain.c
@@ -1239,9 +1239,8 @@ static int tb_xdomain_get_uuid(struct tb_xdomain *xd)
 		if (xd->state_retries-- > 0) {
 			dev_dbg(&xd->dev, "failed to request UUID, retrying\n");
 			return -EAGAIN;
-		} else {
-			dev_dbg(&xd->dev, "failed to read remote UUID\n");
 		}
+		dev_dbg(&xd->dev, "failed to read remote UUID\n");
 		return ret;
 	}
 
@@ -1428,12 +1427,10 @@ static int tb_xdomain_get_properties(struct tb_xdomain *xd)
 			dev_dbg(&xd->dev,
 				"failed to request remote properties, retrying\n");
 			return -EAGAIN;
-		} else {
-			/* Give up now */
-			dev_err(&xd->dev,
-				"failed read XDomain properties from %pUb\n",
-				xd->remote_uuid);
 		}
+		/* Give up now */
+		dev_err(&xd->dev, "failed read XDomain properties from %pUb\n",
+			xd->remote_uuid);
 
 		return ret;
 	}
@@ -2254,13 +2251,12 @@ static struct tb_xdomain *switch_find_xdomain(struct tb_switch *sw,
 				if (xd->remote_uuid &&
 				    uuid_equal(xd->remote_uuid, lookup->uuid))
 					return xd;
-			} else if (lookup->link &&
-				   lookup->link == xd->link &&
-				   lookup->depth == xd->depth) {
-				return xd;
-			} else if (lookup->route &&
-				   lookup->route == xd->route) {
-				return xd;
+			} else {
+				if (lookup->link && lookup->link == xd->link &&
+				    lookup->depth == xd->depth)
+					return xd;
+				if (lookup->route && lookup->route == xd->route)
+					return xd;
 			}
 		} else if (tb_port_has_remote(port)) {
 			xd = switch_find_xdomain(port->remote->sw, lookup);
-- 
2.53.0

