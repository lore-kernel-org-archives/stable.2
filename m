Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927492;
	b=MiF2dAmHORKh2kYD9ZCBHmMlwBi+u89cX0mQR94LlNVV8EGiXxm11x/MXpQwqQTTGiTI
	 N3iCMlcfS7LRREgsRfOdAnf+0oAc6vGgbZM9jO2zTwugzoVbu4HdoUJGqto97iUJgQ122
	 LIsZtuOg6CRrKe4bTIxS4+qLG3EESt8z3ONFxH9Qyi2lvy7Uxxo2mtENKZuI7v0SIylsa
	 KFoyvn9CRlVzlUz4H747iOUmotZZgOm9e8asAck0ebkLnrNkBH54m1yhokoUBD1xbx1lc
	 FjQchuNmXXp1S/u/wecplx++05cFe6ecxN/jQWAb+t5eLVl3XvGogkFmBq6+lQ5Nywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927492;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bWERI1p47jEKJLp12SvO1Tb968MTqV2vxv1b+5Lu7dc=;
	b=A/4krYM0DhnXCUUGiul6chYYcO9t+P7ERScOAWFQ1jpCTT6sWaqFnDORra5rytNYB8YF
	 +7At/HoEpcPMe0eYJmIkLQG0p8LXBDqPKyn/wY043cRKG3ELwIx6/ihlHy9xuKeWmUbpB
	 ebbLSmpGECvI3YtwuTw/1JJS5yjxMMnYUB1GjWYEt1rr9O9esLgUcDNV+Ve0R/GMzfapL
	 ryX6rDyT3Qtqt2yjJ23TwhzMW9XKtE1mw2JvndN3eUOflVmP6NALB9jruWsrsbyGwQzem
	 0qSDw3zHXBNGkVDBvnzsBfolyGCwZBw4968bOLJAGdWs3PknKGcMqMJn8f4tvIJpD5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRugE8PR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A437606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRugE8PR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72DE11F0092B;
	Thu, 10 Dec 2026 18:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927492;
	bh=bWERI1p47jEKJLp12SvO1Tb968MTqV2vxv1b+5Lu7dc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MRugE8PRUc91qZ6GprTnYqUVJPjyLtxv/SRoNxpjXTe2Y44K9NZ3WuDyjp2HJu1au
	 GNFfvy9Q3QV4l/mkl7QTKArIMqn0UBMELQAUmg7fLT2njzsZUYzg6RW88Qz4D7Tfir
	 w64G0IpYmjwReq1CKEW66WWVcT6pEjvPc4ZtxVG2go5GXcqJZdkkai4u4jr/yJgZJt
	 YtJpvBDWm/tZbArCKeWupIZgUo7WdItgTarwFXndN/+BCi/iqxuzal3zqqUHnqUVSr
	 NhBNff/ETA7hrwrh2cFyl0kBfYEJxqXUXrQ5zqOMNcoGSjJzpbNTPR/zuLDdElwIC8
	 /uou9XeXJevRw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>,
	stable <stable@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Benson Leung <bleung@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] usb: typec: anx7411: zero on-stack alt mode descriptors
Date: Thu, 10 Dec 2026 13:31:29 -0500
Message-ID: <20261210183118.4046354-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210183118.4046354-1-sashal@kernel.org>
References: <2026121050-altitude-prankster-9350@gregkh>
 <20261210183118.4046354-1-sashal@kernel.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 7907f2113796db7ef156911255e18976ec5db83e ]

typec_port_register_altmodes() and anx7411_typec_register_altmode() fill a
struct typec_altmode_desc on the stack member by member: svid, vdo, mode.
typec_register_altmode() reads three more members:

 - inactive: a port alternate mode is registered with active = !inactive.
   If the byte of stack garbage is not 0, the mode starts disabled and
   typec_altmode_enter() refuses it with -EPERM until somebody writes to
   the "active" attribute of the port;
 - mode_selection: the DisplayPort and Thunderbolt drivers enter the mode
   on their own only if it is false. For the partner alternate modes of
   anx7411, garbage there means that the mode is never entered;
 - roles: decides what supported_roles of the port alternate mode shows.

typec_port_register_altmodes() is what tcpm and anx7411 register the
alternate modes of their ports with.
CONFIG_INIT_STACK_ALL_ZERO=y hides the problem.

Fixes: 183b194d8fb6 ("usb: typec: Make active on port altmode writable")
Fixes: be727d400066 ("usb: typec: Introduce mode_selection bit")
Fixes: 7b458a4c5d73 ("usb: typec: Add typec_port_register_altmodes()")
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Reviewed-by: Benson Leung <bleung@chromium.org>
Link: https://patch.msgid.link/20261027-llm-usb-v1-13-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/typec/anx7411.c | 2 +-
 drivers/usb/typec/class.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/anx7411.c b/drivers/usb/typec/anx7411.c
index 02d6e44c94810..6e38c9602ef64 100644
--- a/drivers/usb/typec/anx7411.c
+++ b/drivers/usb/typec/anx7411.c
@@ -551,7 +551,7 @@ static int anx7411_typec_register_altmode(struct anx7411_data *ctx,
 					  int svid, int vdo)
 {
 	struct device *dev = &ctx->spi_client->dev;
-	struct typec_altmode_desc desc;
+	struct typec_altmode_desc desc = {};
 	int err;
 	int i;
 
diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
index ea48d7e1ec78e..fefdc48e29a03 100644
--- a/drivers/usb/typec/class.c
+++ b/drivers/usb/typec/class.c
@@ -2139,7 +2139,7 @@ void typec_port_register_altmodes(struct typec_port *port,
 	struct typec_altmode **altmodes, size_t n)
 {
 	struct fwnode_handle *child;
-	struct typec_altmode_desc desc;
+	struct typec_altmode_desc desc = {};
 	struct typec_altmode *alt;
 	size_t index = 0;
 	u32 svid, vdo;
-- 
2.53.0

