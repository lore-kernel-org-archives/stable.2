Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927491;
	b=SdESBUddVTHO1VZo+L2tSZIhIbLZ6sf/0ieyZJ36lg/IyXy+lrzYrFGn+iKuM/q/DdAC
	 8DrJPSw67u7AIsFoMkgv5IsxBFwms9nv3rppX+LSh9WW4w9+VBut9iQ9cbmFatHJYGLPD
	 8VspMrxVsblTCX3cX0IiTeFmG+976MGYMauTkT1HgsoNKAuHBSoo8oGmE/dGMFgZ7rCqn
	 33g8MGExNRTh2osEt2fWBBd4+XCyAVR65najH843UyCEcfjQgAh0sDz+33GjoOvHHRgDo
	 P2qj77xtrR82Gs7NE7ko/XARA1nbBbc72jiSyrwFdgWxLzmMJndWfOSxmM40rK5PwEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hEzQeBN7LKIzkDuQkMT81dEXC/3UfzHAY1QXHn3j7IY=;
	b=AY1aG4wtHOaCB4WLhuXUu9/rKDhScHUDt1AMdenfuP/K0HAuolWnt42iGh5bz2LzaWcp
	 ECJXhn9b8Nvlb7lKRd4RbcR/8cf9b7rlrW+jqp75P+dWHOZIUa1he0bSzkyedJ8Z+wOW+
	 arDcKAXcwKh4FxbdbjYXZXHeGuv4SWxQ9tnuQBSq/p0v7laFRvPGk4Y5+8YTEpGX48PYU
	 38+EU+ltGu6cJ6g4/9pGJsl6L7I4UmTmuSgBZSOf2Q84cUP/DZgqtfd1p5a5+nRn75Csa
	 VWSw7YTdAmT8rKSabGZd6qJ1+LSE41/8wxhMsSZ9gSFKop5aMWNF22sDt9w8qvVJxkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8MGGcbG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A2C606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8MGGcbG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99B3B1F00936;
	Thu, 10 Dec 2026 18:31:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927491;
	bh=hEzQeBN7LKIzkDuQkMT81dEXC/3UfzHAY1QXHn3j7IY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e8MGGcbGVYw0O3hFSLveR/xj8TpGiXUsffNBrQT+3el2mpWQX8gnqEWPbnUvoJGzg
	 EjlqHrpDfQhVGGHcxribBPTdkodYOup6aV4qq+ATSAsnSQwC5lESkcC9HBy6cifCSY
	 UBqxNUfuBfgJHYmx2puhLdQnJmPlzaUjJMUUmDEqCQlyMJ9r74yzlYJH/YchH5ReiB
	 5WXTlI7Szjym59joSdpLGE8TCeHRLb2ZWTbbSuTk1f1aAG6fCK6VI+HU8PdQ9Eb0Bo
	 6BUCf9B0rpiLbatRcPSvI3T0Dr6pNJ7CNZ+U2qoVE94HqbZsoEb5VfH2GhBxljUMHb
	 WvUyLSiKJO8kg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Javier Carrasco <javier.carrasco.cruz@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] usb: typec: use cleanup facility for 'altmodes_node'
Date: Thu, 10 Dec 2026 13:31:28 -0500
Message-ID: <20261210183118.4046354-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121050-altitude-prankster-9350@gregkh>
References: <2026121050-altitude-prankster-9350@gregkh>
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

From: Javier Carrasco <javier.carrasco.cruz@gmail.com>

[ Upstream commit 1ab0b9ae587373f9f800b6fda01b8faf02b3530b ]

Use the __free() macro for 'altmodes_node' to automatically release the
node when it goes out of scope, removing the need for explicit calls to
fwnode_handle_put().

Suggested-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Link: https://lore.kernel.org/r/20241021-typec-class-fwnode_handle_put-v2-2-3281225d3d27@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 7907f2113796 ("usb: typec: anx7411: zero on-stack alt mode descriptors")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/typec/class.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
index 95a026d3a0664..ea48d7e1ec78e 100644
--- a/drivers/usb/typec/class.c
+++ b/drivers/usb/typec/class.c
@@ -2138,14 +2138,16 @@ void typec_port_register_altmodes(struct typec_port *port,
 	const struct typec_altmode_ops *ops, void *drvdata,
 	struct typec_altmode **altmodes, size_t n)
 {
-	struct fwnode_handle *altmodes_node, *child;
+	struct fwnode_handle *child;
 	struct typec_altmode_desc desc;
 	struct typec_altmode *alt;
 	size_t index = 0;
 	u32 svid, vdo;
 	int ret;
 
-	altmodes_node = device_get_named_child_node(&port->dev, "altmodes");
+	struct fwnode_handle *altmodes_node  __free(fwnode_handle) =
+		device_get_named_child_node(&port->dev, "altmodes");
+
 	if (!altmodes_node)
 		return; /* No altmodes specified */
 
@@ -2185,7 +2187,6 @@ void typec_port_register_altmodes(struct typec_port *port,
 		altmodes[index] = alt;
 		index++;
 	}
-	fwnode_handle_put(altmodes_node);
 }
 EXPORT_SYMBOL_GPL(typec_port_register_altmodes);
 
-- 
2.53.0

