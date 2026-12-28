Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798420194;
	b=elFcc/HZuD+aUh+ojqI2ArYh3zGGhXzT1gcqtsHOeco5Krr7BRUl9r/6JtQlXVKEH54c
	 /ybI1KRZeCo1SWi7OZCVdxl3WSYMVsOvasXgLKaMlyXwcZIRLBxiSiVl3TkBnt5dTmp2j
	 pP80lWBfu+WL/s9SCyutrWJDA5eFoeu5tELyWTiNeRTq62u8+E6Pzl4nJ9qFSkagkKyUY
	 WhnygOtCl0rV48l8YXkmwxge7C9L4lgS0jOOwiUEeFTaCBnbzdD0Cs2K8UQQ16WSC6XuF
	 J24rAnA0DuwuI7dOvy/IYHq4kEdL6LI50ym6vsMwVTOPodgcJoVXYuB8CVk9d2VuAYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CvkUjxGPobBGgZSQzmNHXWNkEy5qDyANMcb2nPN/jeM=;
	b=s593AJLqjDMyGgEm/1SRlm780bkuHSyT7Os/W7qxl8NvEI3B6gXxkMxvYHrG3X/NS1BY
	 FlgT0vGfvGzQtLwR1cdvn3vsBn2oSh3Rgy+c3dOYE4mofYci08vTrseSPB8bthgsr9Bd+
	 BZnQdOM7oipZmhFjkDl7g0VmiE4sobjfyXcKq8tlyKWfliQN6Vtzj9NYkyeQyEMs2f7lT
	 UIPGpTvUKhsEWI3qfgLdSrP4oPO8SkLgi1AKpG1nCSUQ8ZPEXRqUaGzvwAcnr5T0Aao+U
	 sHgYOW5o7aVDnMs+BmswG8Y9t4nSoVQEiix+nRXd+zbvJrHim1Efq3H4aq8iszIQ6dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ8BhKMa;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E913606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 01:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E913606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ8BhKMa
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso2854213a91.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 17:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798420193; x=1799024993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CvkUjxGPobBGgZSQzmNHXWNkEy5qDyANMcb2nPN/jeM=;
        b=dJ8BhKMaeRSdGDs5XGpnKdFxkk4WZZs2xy6Ik562q5yydk9EgvBEf1zQfsx7K4ycyX
         MyFiBZLER7CfsvAdSu6inj1tDE7kR6i8/nmx1hT0+1KEPeZI9tBrFHIpNShv9Aj3W+Q5
         bApJ4wnDrGCQO0anhjceJ7pP3xh6yKVOtPsctY2HJqp87Qcuw9JQY0niMrf+NTkei4tL
         IhJQvxzEDv+C25GOOQvZf7nLCP7u9dh5OrktITmZp5D4wL+FdMConn16bZv1R05U9Yoo
         gMZMv49Q0KBFwE1xzL+fjLtZkaJh/tMmF/k4MWJDaaUkTQdF6a2Y0UCoGzSzMpbMHJQt
         pn8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798420193; x=1799024993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CvkUjxGPobBGgZSQzmNHXWNkEy5qDyANMcb2nPN/jeM=;
        b=shlbiz6uHYJ6PJY6W62sJOwORcqfaHkYrSJ+H04/pLPK+Oj+i0GDs2hNj4tHth5Y6x
         Vd7zB44hra2vmgpdUDTF0Em7lHfc1oQeQmdHQCdjJc8qDHH2w1I2If7WZkaUVQwj2LCI
         fQlLtMn8IwMgbEoU+ZdIpVVrmXbEktwywDitgzEKLm73o3CsBtsVDxVPD8qfR03lHYUQ
         2zLlNBBX+5Ql0qpkob1LxZ6lJ5qTPmhH+7bAMKXFZSO+w9ie6iK0B88DMjpnGS8lgphq
         W5WhrAnc36CBR0HBcNOwMgDQEGYv5NB6IQWAYtH94U9GicN37x/3+A4P6ETosvUbhgR/
         rfAQ==
X-Forwarded-Encrypted: i=1; AL+hErE2Mr/gD+ba04OFi2OdC4sXfiIcOIBxf9OUjvgIxcGZCzBIpM7+dQSHhKXc8wi/6qD1duH8ABA=@vger.kernel.org
X-Gm-Message-State: AB4q+uESyzgWvkANvgxJzE0MSaw1MhEC5Sf4UyMfOXDgxHpYpVL9XKK9
	hib5yF+4OcoOH06ZLSVgjt8211OsQ3oo+hCZ3iOYqAWK65FsOjgQ/RNr
X-Gm-Gg: AZFdTZfEwHj6IvfF2sRtBov86JUkzn3T/dG+7nHXZHbHVvCjc5Pli8934dbhWrjwHum
	AGv4CLMoal+0Us+075cqAP02SpTNzI+U9EvtmA7JXhCTS6ssoYJOM65iWD2DoY0/a2VuCjM8DLP
	1PLBjvds3IM6BGVuebaADW4V4EpfNWtPVM16D8UUmEUazYljwAo7uUwLf9qPRrS+vv0Or5breV2
	7u0qBR6jQLI3jreN67QEk245vv4qdOtPCLgioVbu7fb51gkFKWNDwfJiyZ4WmXO82eJ13yLtSgB
	du94EVZMaRFu2HTXqSSYGAepcM35f/tienCJQg6T+A4Zjd7VtsowmUcV/bo2Jbyh2IfKZcAHTir
	CuCTvKzMLHFqHIQIOHtWFxpJZOX4XQL62Ehh8lAA8JxOX8ksRgK7S3OXFdtiE+HZasx36fN44wr
	mw4173gx9VX9gdpLMPx9Ta3dt7igx9v4dVYxCLFafzUFdFvzc6QoccczZQQORSBedxbAVRaUEcA
	O7ua3YtgQz/LoLGJKZ2YQ8Hl6PBvd4hJ8nKJW+pcXT+QmToCWWX8r1OFagUY7z0G2/PkCvjH4eR
	XqAW9zhR1jCncN9rlP9qU8cttwnrzIluw6C74f0gBRAhak4rQmG/vY+IJ3b8MK0RDtKdRvo1AMe
	h7Vs6gJe/3gQDJSZWaKSAgX52iTBJpPxG7khJ1XzjIzxSk4CkmJCo
X-Received: by 2002:a17:90b:3c41:b0:3bb:6ba2:4b11 with SMTP id 98e67ed59e1d1-3bbbb8df270mr14740475a91.65.1798420193254;
        Sun, 27 Dec 2026 17:09:53 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm1561275a91.12.2026.12.27.17.09.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 17:09:52 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>,
	stable@vger.kernel.org
Subject: [PATCH rdma-next] RDMA/cma: Balance IGMP joins and leaves for RoCE multicast
Date: Sun, 27 Dec 2026 17:09:48 -0800
Message-Id: <20261228010948.72225-1-evanfengff@gmail.com>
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

RoCEv1 multicast does not join an IPv4 IGMP group, but leaving a
full-member RDMA group decrements its IGMP reference. If a UDP socket
joined the same group, the RDMA leave removes the socket's membership
and silently stops its traffic. A RoCEv2 join can also increment the
IGMP reference before an invalid MTU makes the RDMA join fail.

Record a successful IGMP join in the multicast object and leave only
that membership. The leave cannot repeat the join's test instead,
because the default GID type can change between the two. Skip the IGMP
join if the MTU is already invalid.

The flag is set before rdma_join_multicast() adds the object to
mc_list and is read after it was removed from that list, so the race
that removed the earlier field of this name does not come back.

Fixes: c012691508f5 ("IB/cm: Remove cma_multicast->igmp_joined")
Fixes: bee3c3c91865 ("IB/cma: Join and leave multicast groups with IGMP")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested with rxe over veth in QEMU (x86-64, KVM), for-next with and without
this patch. In every case a UDP socket is the only IGMP member of the
group.
RoCEv1 (rxe changed for the test to offer RoCEv1): after an RDMA join and
leave of the group, by an IPv4 address or by an IPv6 address with the
same low 32 bits, the socket received nothing more before and still
receives after. The same when the default RoCE mode is switched to v2
between the join and the leave.
RoCEv2, netdev MTU 300: the failed join left an IGMP membership behind
before and leaves none after.
Unchanged: a RoCEv2 full-member join followed by a leave, by a leave in
v1 mode or by the destruction of the ID, and a send-only join.
A kernel with KASAN and lockdep gave the same results without a report.
Not tested on RoCE hardware.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/cma.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a8723848dc83..058b19b1558a 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -352,6 +352,7 @@ struct cma_multicast {
 	void			*context;
 	struct sockaddr_storage	addr;
 	u8			join_state;
+	bool			igmp_joined;
 };
 
 struct cma_work {
@@ -2005,8 +2006,6 @@ static void cma_release_port(struct rdma_id_private *id_priv)
 static void destroy_mc(struct rdma_id_private *id_priv,
 		       struct cma_multicast *mc)
 {
-	bool send_only = mc->join_state == BIT(SENDONLY_FULLMEMBER_JOIN);
-
 	if (rdma_cap_ib_mcast(id_priv->id.device, id_priv->id.port_num))
 		ib_sa_free_multicast(mc->sa_mc);
 
@@ -2019,7 +2018,7 @@ static void destroy_mc(struct rdma_id_private *id_priv,
 		if (dev_addr->bound_dev_if)
 			ndev = dev_get_by_index(dev_addr->net,
 						dev_addr->bound_dev_if);
-		if (ndev && !send_only) {
+		if (ndev && mc->igmp_joined) {
 			enum ib_gid_type gid_type;
 			union ib_gid mgid;
 
@@ -5057,9 +5056,10 @@ static int cma_iboe_join_multicast(struct rdma_id_private *id_priv,
 	if (addr->sa_family == AF_INET) {
 		if (gid_type == IB_GID_TYPE_ROCE_UDP_ENCAP) {
 			ib.rec.hop_limit = IPV6_DEFAULT_HOPLIMIT;
-			if (!send_only) {
+			if (!send_only && ib.rec.mtu) {
 				err = cma_igmp_send(ndev, &ib.rec.mgid,
 						    true);
+				mc->igmp_joined = !err;
 			}
 		}
 	} else {

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

