Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402458;
	b=4u1i32KWfGXNI2ES5RNyEa5/DH30oK9KuCAPPeOjlTcJ5Wo4qEzjbwMptO0PppNBmhrN
	 nLjhO3grdxJS8nsOU3gHEpVjUarzay0YHN+DCy458KwBT/y87b93VLAbiT4jAsW8eh3QE
	 OB3YSwjROlYn0EMydrYyUdZkaWv2YDaHnWWcFiDJRcvbiwTPZzWU+EeWyPbqpxfhEY+15
	 a/b4cdbstTkdZyK22eZ1NRsgENZJSixgnGRX5Ia/NoG62ClPaWVOI8+FPa2swBbh3YQG6
	 zXDwQLo19acEcfFmMmmOziYuY87F4nD3yEIreAYxtFJeZB+390fttKGqWV37tDqiXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402458;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Hhd0hQSIDX5WK7n3zaM8U9IVNSjjRhcQwmtbejDhnII=;
	b=Q72b0VezGdRg/Hl1roMkDoC4lmo9P4TEEKgXuCPG8nVr85sX+2VzqJJFB9JheaKXX3ao
	 2Nmwa0EM9uB1N537Pvj7LFtT0kxqsWsXJmgdlaWI1MTxUoHoIgS8ejuMXCYBH8Z6NpbrA
	 GMnILlCHB1nbjKVY+NRSnRmwhQNZiOLAHONOL/olsg0bUUYKodEe9UfUxI0y8MAkXzFti
	 Qm6w3uxejzoT0MsCauxlL4yeECjzuX8O8UpQiyDkNsShyzhx7CjFC40B09cVMxTUKoN9/
	 y29iR541jophsQLb2LkBZsS/slTi5CZuY+cEMO3vI/mgSa4VrMvG/xesEHpCFj8gSJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9460C606A31F;
	Wed, 16 Dec 2026 06:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9460C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Hhd0hQSIDX
	5WK7n3zaM8U9IVNSjjRhcQwmtbejDhnII=; b=08lIJow1jn1VpIaSnxDO+XB5Lc
	ni/UyQYPAaCMvAZ2bDA6wTDytX/G0ykdL+BbQZAJL03w3/+hLw8JrZvkhkJhoE+F
	y65pB2veYs5LC1wawRK8pd2rwOBF/WQiA83sjpr1xvRlANFh2cDL2AND/vPw+mur
	RsyfFo4HozHfcevcE=
Received: from localhost.localdomain (unknown [113.200.174.23])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDmDZQvLyJrE1hXAA--.1992S3;
	Wed, 16 Dec 2026 14:27:15 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Elad Nachman <eladv6@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] net: marvell: prestera: Destroy the hardware FIB table only once
Date: Wed, 16 Dec 2026 14:25:50 +0800
Message-Id: <20261216062550.2959-2-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkDmDZQvLyJrE1hXAA--.1992S3
X-Coremail-Antispam: 1UD129KBjvJXoW7CryxXr1rtFWxZr4fAr4xZwb_yoW8CrW8pa
	y0kFyakr1Utry8CaykJ3yxZFyFga1YqryUKwsYkw4Sv3WUJrZrCFyUZFyxuF9xJry8Zr1j
	qF42kw1Durs3Xw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHY14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
	ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
	M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
	C7M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW8
	AwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r
	1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij
	64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr
	0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF
	0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0pRMKZtUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUJCWshVOB8oQAAsk

Code review of prestera_router_hw_fini() showed that it calls
rhashtable_free_and_destroy() on fib_ht and then rhashtable_destroy()
on the same table. The latter calls the former again and accesses
bucket storage that has already been freed.

Remove the redundant rhashtable_destroy() call. Keep the first call
so prestera_fib_node_destroy_ht_cb() still releases each FIB node.
The nexthop group and neighbour tables have separate lifetimes.
AI assisted with review and drafting. Compile-tested on x86_64 only.

Link: https://lore.kernel.org/r/178952253180.22033.10137454952622538480@kernel.org
Fixes: 1e7313e83ef7 ("net: marvell: prestera: Add cleanup of allocated fib_nodes")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/net/ethernet/marvell/prestera/prestera_router_hw.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c b/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
index ccf6cf98920f2f5fbe93aae3b28e0c81610be37d..63d34468abe49760f7b587acc466523f088c5ce9 100644
--- a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
+++ b/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
@@ -102,7 +102,6 @@ void prestera_router_hw_fini(struct prestera_switch *sw)
 				    prestera_fib_node_destroy_ht_cb, sw);
 	WARN_ON(!list_empty(&sw->router->vr_list));
 	WARN_ON(!list_empty(&sw->router->rif_entry_list));
-	rhashtable_destroy(&sw->router->fib_ht);
 	rhashtable_destroy(&sw->router->nexthop_group_ht);
 	rhashtable_destroy(&sw->router->nh_neigh_ht);
 }
-- 
2.34.1

