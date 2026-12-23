Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036743;
	b=Lx94b0mzWA9Oxezq5GSrFjXDY71xV2je3HCm3ZNO+sga3nAd8WhRDwO4Ix6awIfJQoF9
	 7BQUrQ6VIJNQC52TOdG5krtm4KcB35HmqdipOpmbkpqlLhjzGILQhFaLoJ+DPdLb58bS4
	 bHNbh1TB0youhHmSruvcsvJQtjKRAZDDveMOdT3QgM8yps5HoiRx7rV5Z5ZcMbWBP7ru5
	 VKnHSzLTN8UpBXnWAOX2vWvXuUWlvMg+XJ8+9zARsvDcaI6h8viiEeDCmeMOMLX2jtadc
	 61YEa9SVOgPC4IXUKijHxSWHTNKuGC4Erwen3G4vTNSHQimy81ATdOYgPhlH96dUHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036743;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=NXPymGltyEKsnprBxG6waXx4DlN0n6S/k6lUyGS0RS8=;
	b=qkkmF1+0TZkXgO4KOSwMNYCMe15jjqHeLfzA9hyWuQV8QQqTfcK0S9s0jwK2Zw5wnDGO
	 1XfWoCTLfmU1nreRaQF5lTDO/zBg7XWCbhl7Fz7ibSiuyw7bi/AW+XJALcC+IqwuaRhtO
	 LiJdEGyY9stQAtLV2O0AWCtR9y6R0JHlyaNCPx2BdZzVr7G31arBYq/MFfE0gUGDSHdm1
	 AOPWbGDx+iggdJLHzhlbRRsc4dw3Y37jQzvT7EXpCE4yxz9WlMa/mye24JAQ+g0qAPJCE
	 vl86eXH8eV57dVyIWjDq/r5TQin9Iq4tWLwaCH63myStLeIuyeCdgS4D/lZJyqRGe8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=buaa.edu.cn;
	spf=pass smtp.mailfrom=buaa.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B55D606A31A;
	Wed, 23 Dec 2026 14:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B55D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=buaa.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buaa.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=buaa.edu.cn; s=buaa; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=NXPymGltyEKsnprBxG6waXx4DlN0n6S/k6
	lUyGS0RS8=; b=KI4AOZAS1GSGIFTmo2gVyQxpp3foPEnKO59HRHw9vrZIUFTgAR
	vIPoQaA/R9+A45qhO9n5sxqQAu1BtRMPzXACYwfOB5VUsYTYl/AYkREZRSCo0IlG
	1qwb6zaRCiDVEXzSur9TTYkv/U4wJuVexZZLRpTvvGvBEB9fja0JKS9Lw=
Received: from avagnes-System-Product-Name.tail61c097.ts.net (unknown [10.134.99.1])
	by coremail-app1 (Coremail) with SMTP id OCz+CgBH08f03CtrL2kZAA--.17175S3;
	Wed, 23 Dec 2026 22:38:47 +0800 (CST)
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
Subject: [PATCH net 1/2] ppp: validate MRU value in PPPIOCSMRU
Date: Wed, 23 Dec 2026 22:38:30 +0800
Message-ID: <20261223143831.1180197-2-linwb@buaa.edu.cn>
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
X-CM-TRANSID:OCz+CgBH08f03CtrL2kZAA--.17175S3
X-Coremail-Antispam: 1UD129KBjvJXoWxJFyDKr1DKFyfCr4xuF4DJwb_yoWrJr4rpF
	W0kry0vr1kJr4jqanrJa1vgFyYq3yxJrW7KrZaya48Z3WYkryrW34F9FyYvF4vgrZ7W3Wa
	vrZxuasxZFZ0yaUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkI1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kE
	wVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcVCY1x
	0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7Cj
	xVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrV
	C2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE
	7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxc
	IEc7CjxVA2Y2ka0xkIwI1lc2xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v
	1sIEY20_Aw1UJr1UMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2
	z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUbE_M3UUUUU==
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

Triggering requires CONFIG_PPP=y, CONFIG_PPP_DEFLATE=y, and access to
/dev/ppp with CAP_NET_ADMIN in the target network namespace. A tested C
reproducer is available privately upon maintainer request.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Weibin Lin <linwb@buaa.edu.cn>
---
Notes for reviewers:
- Base commit: c7e9456f54e0 (net/main, 7.4.0-07980-gc7e9456f54e0).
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

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.43.0

