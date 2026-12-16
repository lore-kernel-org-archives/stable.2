Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393196;
	b=htapvg8vuTUhmSCrqjZ02ryvrrbG2zxek9etifo23VDg9Iy9hDQ1Vyvgb1f8TPB6YiZR
	 gw0hRB/TDSmxOsnIL6LzDNzPlGqy6kn6FD7bSQZk2LENWDlVBu7XYpQcdwuvDxN0XbSwl
	 bKGqE3nYexQQduOgWXm9uHrIhhWNN5d8FNU5lbiBbnTo50NXuxbfSdmopIq1YY81map9y
	 wuZAnhJo1m+8Kn0SyAnU1F4n+XY3lknMt4p4+xaYPT/lNGP2ldtWSC4awcNaF54cjfz3K
	 yleXn6tnt6aDWX6nEKM8ZL9OYIduNhpbOLtLuH732XHNY3V41zN7nJv2Nt2GmdZ2HPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=85PMpy+JdklOlxXs9j0Z7JXVf799S+nrTf/5xYX0pBU=;
	b=UTPVZ3KpFIsv/0IZ+3cxmRBC8juy5mw9TN0ArVliD+NUZy0+M9FUqn95zEy3DTiw1lsv
	 vnDLslyOLoeiPEL0csFXVz6w1vxpjUtRaMQ8GMaEuGApUS8h78udj2Jmn2lLuZ2Br/sn0
	 hRb2stLeYJ/6DfuQGinw8Yili4+5PV+cnussrq66ddQyu7ojYtPtZuthiZl1yHIO9oWzm
	 PNP+EcJn2YsvrTHnGGtvx+9KwhjyIiybjUrEclIls5ySsohKKTBKnbRuJkzUbV16hyqLt
	 J5uzpH4jD0yoDE87i5+/zuEkl5zMDj7WPc3LbPEFKNCZXHtEY6UlIhMS5BRzqzAXXSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SV0TaYOT;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A6D606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SV0TaYOT
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-923e8083cc7so12170626d6.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393194; x=1797997994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=85PMpy+JdklOlxXs9j0Z7JXVf799S+nrTf/5xYX0pBU=;
        b=SV0TaYOTHCMZEQUfGRWXZzisRf6kBQ7QTvk6PBfektSC4uPMg7Yfk+Xy2XnNkYqcmA
         P74oZZgG8zGCBOVS0HzCH6Pxn5F8PTlxaEoqPFY/zrPEk1UeXjxsXnXai9xhaXE+p/sX
         haRHM/7Apl1vOT4RZsa9xrhpoBrjADSQpHOLqRi8gvqYh12IGdYNdJMtMunV7tNHaQiA
         F0VuJNzU/ZfDOdFt9Icl3nN2+s7sX/ZQXt344UusZzhteUv1kKB3p7d3rCziCuW2gRsA
         mroph7H3mi5rDiVxBkqeYMapzgM3D4wrNof4SlydbOlK69L11XXo0JC4LT4f3lWaOYiU
         xt0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393194; x=1797997994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85PMpy+JdklOlxXs9j0Z7JXVf799S+nrTf/5xYX0pBU=;
        b=Rl9WknLwUt7vDeolE5mhEBvVmDgZs6nxYDOoiBX9ZgcAeMPQKpdDeoQ2V1Aj1IiGgR
         EmQlchLeAKzZadVzMqwBKRdJTM1wI2hZgRfP5F0GQ7qbvVyZaKJmy1SyijTEm+EVmVz8
         encwQL0JKOAT5yTigIwWjqvZDKD7H9NzXxvsmskW6myJw6BJtJ02TSYP6aDwgx3RT9Y6
         2i48M1idpeuEaMvXKRH0qnpg5ZwsgErk7YJSigCLSx/C+xJe7ncJgf2pYyCRFi+aFAFA
         x25QKPIpjW246o5H/y6khxTNb7LkWwlQIUM+qTdJmeDRE4fJRmoLxy3f5WQzMdqE9xUg
         TlLw==
X-Forwarded-Encrypted: i=1; AL+hErFOKsh/B0YZqiYNgbCOMY6vBvpJclWJG0/cGXgvTInKekDnigwcGDaK476FtqX36A6pGwEeK+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEx/QdN8Js91SF8cb/qM4ST1DN6QGVz4Koz+qKxZ8UHXmYHIk9
	yVfz11QxDwYB8Ph6mbyaKhcpd0nJJkRhirpEELd9uGPaIEl/PmoGu37o
X-Gm-Gg: AZFdTZfMsakyGAqY6J0IFmHzToBHCm1P2oVx+krjTeaS35OkG3/krMUiOKDVcGAc/vO
	lPx1XzJbxnEMZ+enfgC0io29WGOxW7MRBxTry2dgkH8W7jC4PUTaq1xAoVkeqmvkRXS11NPR3rw
	6WCbQTOGfVT6H8Zg3cajAsWnPIrTBWPbHjitwO6jnojR15AcVF/oxDc/yyNcutq7fTUsKrxVPzM
	HYIN7AxzoeEPrvfGj+RW2rqXrSlTkQwr+5BN7nN2LdHws4Jy+nHdb02ler+uJX3hzOIFCAEXo7R
	TKEhK1fbGTsxJBXzz9Lr8Pw6BlCnOvNiTWOGiGTK7UAq3F3qAzI7ioO4hk5JJ1eqNZg90/gjMhE
	Jq35spBvxyshPyfe9B0bKZiTY9U7K3pCtEzWqA4kmsogWQe98fF8xajM/qf9Yoh0DfZfuiS1KCg
	aKhcJhhdgpywCYNvyI3o8BvrcrD71E7f4YxnM1eVo8Nfz9DmPaS1vfjuIkIzhayE6QSk/MkWAT1
	h6OfCZKdEph+bg1k532sgXKMeIvVpYvd70jInjguXVn939fUu3hLpn+NtNYV82fz4UNLSFA5kzt
	w4B3GNStldPObnq0N36uDNN9mQ50Slmqia+71+u3jpiexE8O4cyniqPVi++UK65LTeU05VteaQ/
	mkDkNqMMKzH5IssPa1DyhWhKIcdJwdFL2jAfiehasa7EKbb8v1qdCIJRiZj8SuhUWmQaQ+x7W+6
	+joqHZZNGTkowyGISG4A==
X-Received: by 2002:a05:6214:3bc5:b0:924:32ae:5ea with SMTP id 6a1803df08f44-924358f3000mr25981346d6.56.1797393194210;
        Tue, 15 Dec 2026 19:53:14 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243587327esm9769096d6.45.2026.12.15.19.53.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 19:53:13 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next] RDMA/core: Use the local IPv4 address for RoCE GIDs
Date: Tue, 15 Dec 2026 19:53:09 -0800
Message-Id: <20261216035309.96056-1-evanfengff@gmail.com>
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

roce_gid_mgmt takes the IPv4 address of a GID from ifa_address.  For
an address with a peer address, ifa_address is the peer and ifa_local
is the address of the interface:

  # ip addr add 10.9.0.1 peer 10.9.0.2 dev veth0
  # cat /sys/class/infiniband/rxe0/ports/1/gids/1
  0000:0000:0000:0000:0000:ffff:0a09:0002

The GID table then holds the address of the other host and not the
local one.  rdma_bind_addr() to the local address fails with -ENODEV
and rdma_resolve_addr() ends in RDMA_CM_EVENT_ADDR_ERROR.

Use ifa_local, both when the addresses of a net device are listed and
when an address is added or removed.  Without a peer address the two
fields are equal.

Fixes: 03db3a2d81e6 ("IB/core: Add RoCE GID table management")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On rdma for-next (54d968ac9ab7). Tested in QEMU (arm64) with rxe on a
veth pair: with a peer address rping and ibv_rc_pingpong fail without
the patch and work with it. The IPv4 GIDs equal the local addresses in
25 steps (addresses with and without a peer on the device and on a
VLAN, macvlan, bridge and bond above it; MAC change; link down and up;
scan at registration). KASAN, lockdep and kmemleak: no report.
Not changed here: if one local address is on a device twice
(10.30.0.1/24 and 10.30.0.1/16), removing one of them removes the GID.
irdma, cxgb4 and usnic read ifa_address in their own code: not touched,
no hardware here.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/roce_gid_mgmt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/roce_gid_mgmt.c b/drivers/infiniband/core/roce_gid_mgmt.c
index 4a2a4638b476..a652879b7b26 100644
--- a/drivers/infiniband/core/roce_gid_mgmt.c
+++ b/drivers/infiniband/core/roce_gid_mgmt.c
@@ -358,7 +358,7 @@ static void enum_netdev_ipv4_ips(struct ib_device *ib_dev,
 			continue;
 
 		entry->ip.sin_family = AF_INET;
-		entry->ip.sin_addr.s_addr = ifa->ifa_address;
+		entry->ip.sin_addr.s_addr = ifa->ifa_local;
 		list_add_tail(&entry->list, &sin_list);
 	}
 
@@ -883,7 +883,7 @@ static int inetaddr_event(struct notifier_block *this, unsigned long event,
 	struct in_ifaddr	*ifa = ptr;
 
 	in.sin_family = AF_INET;
-	in.sin_addr.s_addr = ifa->ifa_address;
+	in.sin_addr.s_addr = ifa->ifa_local;
 	ndev = ifa->ifa_dev->dev;
 
 	return addr_event(this, event, (struct sockaddr *)&in, ndev);

base-commit: 54d968ac9ab784aa537ba93b7732b1010904700e
-- 
2.39.3 (Apple Git-146)

