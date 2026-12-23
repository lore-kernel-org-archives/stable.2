Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036743;
	b=VfFIkzFCHcx/JpWfWm99Ko3RRNHU7hj5m43BmfDJpgos9VbPPpf7gcMbN++oYCunueOC
	 9Aft/aev3NWlvbG6wmsi66zAkjrdAuZsdtf4IgWqeaQSbuVIq3fsyaQgD8NO6aHdqoVz5
	 90VhmzDmbMRO72Qu3eo51PYLd396tlETx/bNOlDl5wUF9FVZvkhfHZ2Z5UZiKvOWzDQAM
	 JiOjKyzSu+LyJJt9VPA6KoNbBJcNJEShab5+oGgmHiYoOavnnoVTyx8ZykBE5FM3BhXUy
	 t10WurY15Es8tiC0fym6+p9er6bJsAxEeVhCc6foNHsDuGbbA4N7wQsTUcxUQk/qGWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036743;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=DoTgrWZqwVsRmzhiClyLAzSxTRDMETETMYezD9FUWkc=;
	b=TpfI3mic2gvpnu/CSVqDKNyRmDn6fhCJI8jc4CXwQcdIOP4qbdqsuEPNnUo9gBAtXLgP
	 deajbIVXS6YEHVWT+E07SNCMhz98y0A6Ksh1X1pB9Dwz5X18bQ+3ut94Ll5qyckZt768p
	 oepwfDRboh+gSKMn1Xck4fdjTcW3xWgf1TvieQ2nCwMmulv/M/+V+ncQ3IALlQzbDbpTn
	 YJ6F+czhqstIB9zcqMFHDehxlqyiPLkvrJy8sGjmej14ApG1zBb5jJlKg6iOS+dy8iswj
	 fhxuUPu05irdl1JhhJCCzlTLs6OLXBI9FC92wFdYOQtjDZF25qmCxJ7NPvdvwaBtOEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=buaa.edu.cn;
	spf=pass smtp.mailfrom=buaa.edu.cn;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB34C606A333;
	Wed, 23 Dec 2026 14:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB34C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=buaa.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buaa.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=buaa.edu.cn; s=buaa; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=DoTgrWZqwVsRmzhiClyLAzSxTRDMETETMY
	ezD9FUWkc=; b=KMtPcGAdNf9dn0JJWrh7JJhDzI2x5l6yEEFPIPCYx+37qv9Kqh
	HZqLxpUOJEsUo7HZL83ClMxGTEwax1++7PFZngWhPeJyY5cG4NjgBtFkMJGscl9y
	boRa99ck+XVm14izNNe3fuDnTd7wNtZXD9mTeKH8sW2syw0RlB/CPgHSM=
Received: from avagnes-System-Product-Name.tail61c097.ts.net (unknown [10.134.99.1])
	by coremail-app1 (Coremail) with SMTP id OCz+CgBH08f03CtrL2kZAA--.17175S4;
	Wed, 23 Dec 2026 22:38:49 +0800 (CST)
From: Weibin Lin <linwb@buaa.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Qingfang Deng <qingfang.deng@linux.dev>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	Weibin Lin <linwb@buaa.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH net 2/2] ppp: protect SIOCGPPPCSTATS against concurrent compressor changes
Date: Wed, 23 Dec 2026 22:38:31 +0800
Message-ID: <20261223143831.1180197-3-linwb@buaa.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223143831.1180197-1-linwb@buaa.edu.cn>
References: <20261223143831.1180197-1-linwb@buaa.edu.cn>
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
X-CM-TRANSID:OCz+CgBH08f03CtrL2kZAA--.17175S4
X-Coremail-Antispam: 1UD129KBjvJXoWxCF13Ww4Duw47JFy7Cr45Jrb_yoW5Cw18pF
	4qqr4Fkrn5Xw4Iqw47Cw4vkFy7WrZ2grW5Jr18Ka47CF15Kr4S9ryjgryjvF4qg3yxJ397
	ta9rCr1UC398taUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUka1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kE
	wVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcVCY1x
	0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF
	7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F4
	0Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC
	6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI
	8v6xkF7I0E8cxan2IY04v7MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AG
	Y7Cv6cx26F1DJr1UJwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r
	18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vI
	r41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr
	1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUp6wZUUUUU=
X-CM-SenderInfo: l2esjiatqriqpexdthxhgxhubq/

In ppp_net_siocdevprivate(), SIOCGPPPCSTATS reads ppp->xc_state /
ppp->xcomp and ppp->rc_state / ppp->rcomp and invokes their comp_stat /
decomp_stat callbacks without holding ppp_xmit_lock() or
ppp_recv_lock().

Concurrently, PPPIOCSCOMPRESS (ppp_set_compress()) or ppp_ccp_closed()
can replace or clear ppp->xc_state / ppp->rc_state under ppp_xmit_lock()
/ ppp_recv_lock() and then immediately free the old state via
comp_free() / decomp_free() and drop the compressor module reference via
module_put(). Because ppp_net_siocdevprivate() runs under rtnl_lock()
while ppp_ioctl() runs under ppp_mutex, the two paths are completely
unsynchronized, resulting in a slab-use-after-free when SIOCGPPPCSTATS
dereferences the freed compressor state:

  BUG: KASAN: slab-use-after-free in z_comp_stats+0xf7/0x100
  Read of size 40 at addr ffff88800994db78 by task race1/88
  Call Trace:
   z_comp_stats+0xf7/0x100
   ppp_net_siocdevprivate+0x612/0x7f0
   dev_ifsioc+0x11ac/0x1590
   dev_ioctl+0x158/0xe40
   sock_ioctl+0x49c/0x580

Take ppp_xmit_lock(ppp) around the xcomp->comp_stat() call and
ppp_recv_lock(ppp) around the rcomp->decomp_stat() call, keeping
copy_to_user() outside the spinlocks. All compressor comp_stat and
decomp_stat callbacks (ppp_deflate and ppp_mppe) only copy struct
compstat without sleeping or taking locks.

Triggering requires CONFIG_PPP=y, a compressor such as
CONFIG_PPP_DEFLATE=y, and access to /dev/ppp (CAP_NET_ADMIN in the
target network namespace) plus a socket in the same netns. A tested C
reproducer is available privately upon maintainer request.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Weibin Lin <linwb@buaa.edu.cn>
---
Notes for reviewers:
- Base commit: c7e9456f54e0 (net/main, 7.4.0-07980-gc7e9456f54e0).
- Tested in QEMU/KVM (x86_64) with CONFIG_PPP=y, CONFIG_PPP_DEFLATE=y,
  CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y, CONFIG_DEBUG_ATOMIC_SLEEP=y:
  * Before patch: KASAN slab-use-after-free in z_comp_stats within ~2 s.
  * After patch: builds with 0 warnings; 25 s concurrent stress test
    (18,269,950 SIOCGPPPCSTATS reads vs 2,056,949 PPPIOCSCOMPRESS writes)
    completed cleanly with no KASAN, lockdep, or atomic-sleep warnings.

 drivers/net/ppp/ppp_generic.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index 75e8bcef5e5b..1d6ae2181950 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -1512,10 +1512,14 @@ ppp_net_siocdevprivate(struct net_device *dev, struct ifreq *ifr,
 
 	case SIOCGPPPCSTATS:
 		memset(&cstats, 0, sizeof(cstats));
+		ppp_xmit_lock(ppp);
 		if (ppp->xc_state)
 			ppp->xcomp->comp_stat(ppp->xc_state, &cstats.c);
+		ppp_xmit_unlock(ppp);
+		ppp_recv_lock(ppp);
 		if (ppp->rc_state)
 			ppp->rcomp->decomp_stat(ppp->rc_state, &cstats.d);
+		ppp_recv_unlock(ppp);
 		if (copy_to_user(addr, &cstats, sizeof(cstats)))
 			break;
 		err = 0;
-- 
2.43.0

