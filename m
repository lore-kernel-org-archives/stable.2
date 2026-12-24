Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130724;
	b=1PKN06ao9lHD7EPrqSERDwu/pJie0Yp3mflpuv9S5/6ampUbJChrVr/JgWd62vueAfxS
	 6vlWFDkTvQK1HS95p5InX93qwcAcNy82gJ9weN6kAmshb0jW5INPqrehCMbBNJUM9cXo5
	 RjAYxPgwmvUEtNGDk7rbPPULW4IxRCBdNOjZJ42x2JIZ67OMT/p8iQ15H+u81nTJXDCaQ
	 7mBkxhNq4lFKnKMBbA+IyhdEK/cGDT+DFG2DFLTEUmK83FlowZwVv8uojvLl1lhKEDfNB
	 4MEoMTrFH3oSS2VsBQZBedsjSILT78ls+h+KEU8lp9HRDV43cCr6ZX4a/IOI6NoeKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130724;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=KbgON00epjsdl3cw6eOKt3v2Rs6c6C1EmB1/dEJrPFU=;
	b=LhuwfBLaeIciC5p9UtelCbDYilrcX1Du5oZY55pmG62Dfn543Uz1TNOcmX86gSJlMvqQ
	 FlEfRP7ix9bTc2iHvemZpbof8cSzYNtdyhg2OUnNrxtx1P0ddDbx3SVVvBHQbhhInJX9n
	 Wb/Sw6FivspQ2atl6Y5jI/mHxvB1K+jMnxz/K0VEISViZ9wCMYoq7abnOgLz3C+nFj9NR
	 qCcKu2cDIt5GkYpISrO8WlQa2ZorOq3w+clJwTR3GLQoThLiN7neO28mSKVW+yH9E3ZUk
	 tpQoa+cdSNZYxX2d2/2qmSu0aMpggzoVgDpYNxilYNp+mZGsIWejJQoQXdBu0/2YFsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=buaa.edu.cn;
	spf=pass smtp.mailfrom=buaa.edu.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E120606A31A;
	Thu, 24 Dec 2026 16:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E120606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=buaa.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buaa.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=buaa.edu.cn; s=buaa; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=KbgON00epj
	sdl3cw6eOKt3v2Rs6c6C1EmB1/dEJrPFU=; b=fUwwz0kYn0pop4tCdXwo4MFRIx
	/glPvn/HHANLxzF56yrjSxsJf7ljC/fAHBW5BL8p5hj45qQkitojVqh2O5AYqpyL
	N1vv+kxU+TowKbwUDkqoYxKdOJPjyMf4vrusOl6MZPEC0nZms5wUWQgiHKoLwRgG
	aBLoDh/gfR44pVx3w=
Received: from avagnes-System-Product-Name.tail61c097.ts.net (unknown [10.134.99.1])
	by coremail-app2 (Coremail) with SMTP id Nyz+CgDXAOAKTC1raA8cAA--.35661S2;
	Fri, 25 Dec 2026 00:44:58 +0800 (CST)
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
Subject: [PATCH net v2] ppp: validate MRU value in PPPIOCSMRU
Date: Fri, 25 Dec 2026 00:44:55 +0800
Message-ID: <20261224164455.186624-1-linwb@buaa.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:Nyz+CgDXAOAKTC1raA8cAA--.35661S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJFyDKr1DKFyfCr4xZr1fJFb_yoWrCrW7pF
	W0ka4Svr1kJr4Uta9rJa1kWFyFqws7JrW7KFWSy348Z3WY9ryrW34F9FWYvF4qgFWxWw1a
	vrZxu3sxZFZ0vaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkq1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kE
	wVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcVCY1x
	0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF
	7I0E14v26r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I
	8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCF
	s4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFI
	xGxcIEc7CjxVA2Y2ka0xkIwI1lc2xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCj
	z48v1sIEY20_Aw1UJr1UMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JV
	WxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAI
	cVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VU1a9aPUUUUU==
X-CM-SenderInfo: l2esjiatqriqpexdthxhgxhubq/

PPPIOCSMRU in ppp_ioctl() stores the user-supplied signed integer val
into ppp->mru without any bounds checking.

When ppp->mru is negative (for example, -1), ppp_decompress_frame()
computes obuff_size = ppp->mru + PPP_HDRLEN (3 bytes), allocates a tiny
skb via dev_alloc_skb(3), and passes obuff_size as osize to
ppp->rcomp->decompress(). In z_decompress()
(drivers/net/ppp/ppp_deflate.c), osize is not checked against
PPP_HDRLEN: after writing the 4-byte PPP header, state->strm.avail_out
= osize - PPP_HDRLEN underflows the unsigned int to UINT_MAX
(0xffffffff), allowing zlib_inflate() to write attacker-controlled
decompressed data past the end of the skb's skbuff_small_head slab
object:

  BUG: KASAN: slab-out-of-bounds in zlib_inflate+0x468d/0x5e60
  Write of size 1 at addr ffff88800b379480 by task ksoftirqd/0/15
  Call Trace:
   zlib_inflate+0x468d/0x5e60
   z_decompress+0x2f5/0x900
   ppp_input+0x1bbb/0x2a80
   ppp_async_process+0x2a/0xe0
   tasklet_action_common+0x235/0x3b0

Similarly, an excessively large val (> U16_MAX) can trigger oversized
dev_alloc_skb() allocations or signed integer overflow in
ppp->mru + PPP_HDRLEN + 1, mirroring the issues previously fixed in
ppp_sync_ioctl() (commit c0a2a1b0d631 ("ppp: limit MRU to 64K")) and
ppp_async_ioctl() (commit cb88cb53badb ("ppp_async: limit MRU to 64K")).

Reject non-positive or > U16_MAX values in ppp_ioctl(PPPIOCSMRU) with
-EINVAL, and guard against osize < PPP_HDRLEN in z_decompress() as
defense-in-depth.

This issue was discovered during research on LLM-based vulnerability
detection, manually reviewed, and dynamically reproduced with a
standalone C reproducer in QEMU/KVM with KASAN and lockdep enabled.
Triggering requires CONFIG_PPP=y, CONFIG_PPP_DEFLATE=y, and access to
/dev/ppp with CAP_NET_ADMIN in the target network namespace. The tested
C reproducer is available privately upon maintainer request.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Weibin Lin <linwb@buaa.edu.cn>
---
Changes in v2:
- Drop patch 2/2 (SIOCGPPPCSTATS) as suggested by Qingfang Deng since it
  is already addressed by Jiayi Zhang's pending patch:
  https://lore.kernel.org/netdev/20261217090528.3993062-2-zhangjiayi1014@gmail.com/
- Resend patch 1/2 (PPPIOCSMRU) standalone rebased on latest net/main.
- Include the discovery method in the commit message as requested by NIPA.
- Link to v1: https://lore.kernel.org/netdev/20261223143831.1180197-1-linwb@buaa.edu.cn/

Notes for reviewers:
- Tested in QEMU/KVM (x86_64) with CONFIG_PPP=y, CONFIG_PPP_ASYNC=y,
  CONFIG_PPP_DEFLATE=y, CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y:
  * Before patch: deterministic KASAN slab-out-of-bounds write in
    zlib_inflate (and without panic_on_warn, overwrites skb_shared_info
    and crashes in net_zcopy_complete with RSI/RBP=0x4141414141414141).
  * After patch: builds with 0 warnings; PPPIOCSMRU(-1) returns -EINVAL
    cleanly with no KASAN or lockdep warnings.

 drivers/net/ppp/ppp_deflate.c | 3 +++
 drivers/net/ppp/ppp_generic.c | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/drivers/net/ppp/ppp_deflate.c b/drivers/net/ppp/ppp_deflate.c
index d6d5e656b3f4..887613bfc74d 100644
--- a/drivers/net/ppp/ppp_deflate.c
+++ b/drivers/net/ppp/ppp_deflate.c
@@ -421,6 +421,9 @@ static int z_decompress(void *arg, unsigned char *ibuf, int isize,
 		return DECOMP_ERROR;
 	}
 
+	if (osize < PPP_HDRLEN)
+		return DECOMP_ERROR;
+
 	/* Check the sequence number. */
 	seq = get_unaligned_be16(ibuf + PPP_HDRLEN);
 	if (seq != (state->seqno & 0xffff)) {
diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index bf8885314465..75e8bcef5e5b 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -808,6 +808,10 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	case PPPIOCSMRU:
 		if (get_user(val, p))
 			break;
+		if (val <= 0 || val > U16_MAX) {
+			err = -EINVAL;
+			break;
+		}
 		ppp_recv_lock(ppp);
 		ppp->mru = val;
 		ppp_recv_unlock(ppp);

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.43.0

