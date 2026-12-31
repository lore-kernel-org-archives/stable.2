Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681221;
	b=A987zWnUmjcazmEci4AsqKe/2YUY2ArQqhJVnRPIh/+L6UkHh8pWB6nY0hy6G7K7BcA9
	 FMftHm+NJFUD21LtZ+dD49/l/FP62//hUWt5eGS2JJTlNbmxc3SfB3xWwrYIFtGpk1Vs9
	 Obxe/1LBpicQXUG2xQmzx+J7movs+Ol0IAIURe4DOXnWRs3AeQ2WHWTDHpKxKUBaQBZTF
	 ctpZ9ldVJvsz+/Mi+a+gmU+LANqq9PB0u3Y3QOXOKK5LtAZrET4rDMDyBgRnUJ/FBQhL5
	 iVVyaBhyyGPhMMxenDrgwFk95guxuz4+vXFtFCQRWAPbAtJhr9/pNDhW/oJhyHU++cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IeS6IYQSUuenNXmQ6N83ibENdcaB2orNR+Y1HI/Dmik=;
	b=MJKcEGf+mpQ8A25pu5TGlyBY39mi873XofF1gmm/wyXJa/vRBbbgiLSju9T0ej6DKQ4o
	 Ngiv6ACR+/rS1SSHEZj9ORpyBFxjMd9sDj0KEm1ldg7DEEsCqx3MlURHijENDoPm50dxw
	 S7L49FnUZcO0newU3573gGqHhfv1SLI2HmELZ1vLPviSOJ7HwzUwzQYjzmmj2sEdXVs8M
	 hVPnnmYSz0Z/SQsWGZbPbzb+DFjj4uL6y4kGgnSHzY6vHebT6rZfISvpwCYKXBha79fX9
	 8dY7BnBoXbVA5wQ1KwW6cYViG+E9KAmvHulemvOWJy9vo7gmJoJPJoBDcuAwRVJYHYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wk470N43;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B675C606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 01:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B675C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wk470N43
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so4076781a12.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798681220; x=1799286020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IeS6IYQSUuenNXmQ6N83ibENdcaB2orNR+Y1HI/Dmik=;
        b=Wk470N43qgwisoeOFY1SncvadzBN3DAmaGovl4y/VNTZqvjSkhMGSs7muf/WYFTzIN
         0DmznUkmo002Sql6OwxuvpEaeGKJK9IhwPTWjttwnnfoZSMt2sBrHA73HSZbAAj2AmK7
         Y0W2EqvG94smxnnzwedJ56lvY+pfBM/0ihz7crFlMe+z/oagJPIOHI9JWdteqS8TLa6k
         KA7ALblMLeYLU3nSTKky6E58uJjJHLjc1b5/Z4ThNTEMjTAQl0FTFuJr/Sqj06mDThRS
         ZjD8nTzFfA5B0EcvESxh6Kddx9OPQZch87FTCloCbmFSsfr5C4ms7dtRDlbI8mpvAOCR
         fdkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798681220; x=1799286020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeS6IYQSUuenNXmQ6N83ibENdcaB2orNR+Y1HI/Dmik=;
        b=Wv8Exj9o4dixtguNba1p+jkQ5qoZgi/dWW4pB3LkPasl5uBuUMWyfAOvcNaelbqjYT
         DrsTwZvAgTKUlfArkJGnnpphPMfx868ToJPpapqPPa6FFRs6InliEc7YGRLL+t0m9yck
         o6EP7DIDl1s4KWnMv0pQyBjjC70/1z2hutxwsqLotdjWF2ZrofvNFoB/L8Lfwc9NIj0O
         tsA+yhvsQu+D40c3KjtRIYH8zN82GSl4Cd3LsQSkdW5tRf0bK0O1ITP5A5yLQRYevGyj
         RawI6yG97u1y2Gw7eeDWPXueZIU2t6xSm65w/T7znx0te3AiWUiGkQ2H8j3oT4Z7juY6
         EW1Q==
X-Forwarded-Encrypted: i=1; AL+hErE4UvhQSG7j+0TneJ50khFYgilKClx0jSU/Ou8kOyiUU1Gik5flD1VkktL144A0/HOIUY7kTuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR+gS05I77fZHXGH/xk2D2LtwyejsCOjTnfTYC9Q3r8izxze/7
	AHD3YaIr5QgLP7G11gCsj3VmH2ZIqfwKS0NIUkJfzJDhJ2xMtroZgW6U
X-Gm-Gg: AZFdTZeIBFGQgbSBvjBybRZtZy5HaBcky8SUTLgfSE3qQl5Eb4ewGxEPIF8YN77pMKP
	2DtWo8VFb6wrhIuC66xEzhHYlkqKCAJst23zoxeMlsi/38wGD0eOn35iF7weNhISLgABQj4sYPf
	oFT25I5+LA0zbqTCXtgnXxSEuUoEpJjO1NKLhLOjHsAdzJdNdKG3DFU8J4McfRegXCBRyivCaSZ
	7418QeEGDdx/hT1iNDG46s4r06bHn6POAGjo/QEV/oqOSf9pLB32rp2QNvq50CcFzjwTgC5kITP
	itaJgdFQvIkysRSp/Zn7/Kc04E5Nn3WgGtqThi3FqKv3cixV7xAccgffJBFwDe9y+yRSe86c/UT
	ZLIsjzVNw0zcjEIcsmsJEO161gsBKlvj1g2eFD98xM0eda08jWc0FXPtIcn8W+LEFFHn42EGaW8
	58EMycL1CCHB4HM1Y/DQZbgbsvRq+b9tunomBt461CeMTp1wSjdgZ9uHwFP38Nb07JUPTpv3JA8
	amDGl63+wi+4loaw5UYl0VlBrOr0lFhF9LOzBibY0LOPlKpKp6SDwagKFCD9rNkIcNGupe8fN7N
	a6K7V88c1KPFZWISwQDk61znCxMiM6pi/nR4lMvAz6MtF4V1xpDJUkE/h1amcTKlRb2x9W/Zxzz
	3YtBRc8pfj3BUpOSGf1jw+YFc/ScG5ya+onyZfOsJabMpbZR4TJZ6HOHZ
X-Received: by 2002:a05:6a21:6104:b0:42d:9516:274d with SMTP id adf61e73a8af0-430de1f5684mr25534672637.74.1798681219912;
        Wed, 30 Dec 2026 17:40:19 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm24327060a12.12.2026.12.30.17.40.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 17:40:19 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Stefan Metzmacher <metze@samba.org>,
	Parav Pandit <parav@nvidia.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>,
	stable@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/cma: Filter CM devices by network namespace
Date: Wed, 30 Dec 2026 17:40:12 -0800
Message-Id: <20261231014012.37086-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

From: Yifan Feng <yifan.feng@bytedance.com>

In exclusive RDMA netns mode, loopback and native IB address
resolution can attach a CM ID to a device in another namespace.
A wildcard listener can also create child IDs on inaccessible
devices. This can make loopback address resolution fail in userspace even
when a device exists in the caller's namespace.

Skip inaccessible devices in all three paths.

Fixes: 41c6140189af ("RDMA: Check net namespace access for uverbs, umad, cma and nldev")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested in QEMU on x86-64 and arm64 with rxe in exclusive netns mode:
loopback (IPv4, IPv6) and AF_IB address resolution and a wildcard
listener now use only the devices of the caller's namespace.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/cma.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a8723848dc83..fa24c91ab301 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -933,6 +933,7 @@ static int cma_resolve_ib_dev(struct rdma_id_private *id_priv)
 {
 	struct cma_device *cma_dev, *cur_dev;
 	struct sockaddr_ib *addr;
+	struct net *net = id_priv->id.route.addr.dev_addr.net;
 	union ib_gid gid, sgid, *dgid;
 	unsigned int p;
 	u16 pkey, index;
@@ -947,6 +948,8 @@ static int cma_resolve_ib_dev(struct rdma_id_private *id_priv)
 
 	mutex_lock(&lock);
 	list_for_each_entry(cur_dev, &dev_list, list) {
+		if (!rdma_dev_access_netns(cur_dev->device, net))
+			continue;
 		rdma_for_each_port (cur_dev->device, p) {
 			if (!rdma_cap_af_ib(cur_dev->device, p))
 				continue;
@@ -2725,6 +2728,8 @@ static int cma_listen_on_dev(struct rdma_id_private *id_priv,
 	lockdep_assert_held(&lock);
 
 	*to_destroy = NULL;
+	if (!rdma_dev_access_netns(cma_dev->device, net))
+		return 0;
 	if (cma_family(id_priv) == AF_IB && !rdma_cap_ib_cm(cma_dev->device, 1))
 		return 0;
 	if (id_priv->restricted_node_type != RDMA_NODE_UNSPECIFIED &&
@@ -3447,6 +3452,7 @@ static void cma_set_loopback(struct sockaddr *addr)
 static int cma_bind_loopback(struct rdma_id_private *id_priv)
 {
 	struct cma_device *cma_dev, *cur_dev;
+	struct net *net = id_priv->id.route.addr.dev_addr.net;
 	union ib_gid gid;
 	enum ib_port_state port_state;
 	unsigned int p;
@@ -3456,6 +3462,8 @@ static int cma_bind_loopback(struct rdma_id_private *id_priv)
 	cma_dev = NULL;
 	mutex_lock(&lock);
 	list_for_each_entry(cur_dev, &dev_list, list) {
+		if (!rdma_dev_access_netns(cur_dev->device, net))
+			continue;
 		if (cma_family(id_priv) == AF_IB &&
 		    !rdma_cap_ib_cm(cur_dev->device, 1))
 			continue;

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

