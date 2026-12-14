Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232741;
	b=jp6yLbnF1P3GkVdZRVUALPdcduJU1jjcBvkDDqsAK0ASJSrwHpe53R0pelW5m1yQZUjj
	 H5AgpZjeshCoIT4FindPrFyrsxBC6g+ovg8kkbaR87NKo1t68Zj69oQcVeWkewVXOlp7q
	 m6WLGzY69VHE4xoQEsC1j5WVi36TKmw1TxBHBIKxP2AnpbPB0D9F39RHy27uG8D6qS/ve
	 oQQNy+b56mrHYmxmsenUSAdCY3dcz7OBf4+qR+SaUUOdC+zerLjwIlR5ca0R763OMMsgy
	 vc9oUi1xKrxKBhKdBeZAG84pb/7+yRrG53ewT6kc9VuQIykno2K0sviKlE9AriTcZ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232741;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FPDHNp+Vh9ru7J7+rbQaJVuTcTBr2QoCWCr4aslL/50=;
	b=4P6CyrNNOO3gz6A+UB5N1u9E+SAwGMJ2sKXOlmJ5F9LLLImusVXOyor9uG3ZzUyIYHk+
	 1gDVMOrQZAA5F01+8TC2nZwC3f0EAKAP4sDjMRQHGnz4ObPfBqZUS3Ze5kD/DIZb1Fjzq
	 eLeLZLni0YE21iErAoefsczrl7Sq86cJbI6nc/rsY2oMJddpYJe4ght2jdwEHNW158BTk
	 7ORdhhP5BH3EQFqW8a6B/Gf9XJQgeSihvch+ypm84luDyOvCUBsQaE68LSrOHSGVZfAPp
	 O4i0SrHHJgn6R/guGj1pVhRUtcgf72jjaqnJ6WEUOyUQQeCQ9UOodJtHRs33oVzeRuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Gez4LnIs;
	arc=none smtp.remote-ip=115.124.28.1
Received: from out28-1.mail.aliyun.com (out28-1.mail.aliyun.com [115.124.28.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7107F606A327;
	Mon, 14 Dec 2026 07:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7107F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Gez4LnIs
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797232736; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=FPDHNp+Vh9ru7J7+rbQaJVuTcTBr2QoCWCr4aslL/50=;
	b=Gez4LnIsd8zGL+yQcD3zGrEncGlkbdViZwOJmkJw/LvUB9OrAFHXxFIqxP8Pgm7nKeHmHmKSGnZs88pGZ0ir5sfpKhQLfdsFHD3rDQzTd0L1Eo4LmWcPlL63cg52eS2AT2p/aAUHXFrxvYRflvMgD5l8aP2r1HbvMJcJowg1lqg=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04436657|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0208201-0.000818836-0.978361;FP=7173170294575140602|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNLpYZ1_1797232735;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kNLpYZ1_1797232735 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 15:18:55 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: jason.wessel@windriver.com,
	danielt@kernel.org,
	dianders@chromium.org
Cc: kgdb-bugreport@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] kgdb: Fix rejection of zero-length 'M' and 'X' packets
Date: Mon, 14 Dec 2026 15:18:52 +0800
Message-ID: <20261214071852.78850-3-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214071852.78850-1-fangxy@xiaopeng.com>
References: <20261214071852.78850-1-fangxy@xiaopeng.com>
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

write_mem_msg() refuses a packet whose header ends at the last received
byte:

	if (ptr >= buf_end)
		return -EINVAL;

For "X0,0:" the ':' is the last byte received, so ptr reaches buf_end
there and the check fires before the length is read. Writing zero bytes
is a valid request, and gdb sends this packet to probe binary download
support, so the error reply is wrong.

Both branches bound the payload against (buf_end - ptr) cast to an
unsigned long, which only holds while ptr <= buf_end, so the comparison
stays. A header naming bytes that were never sent is still refused.

Accept zero-length 'M' and 'X' packets.

Reported-by: Douglas Anderson <dianders@chromium.org>
Link: https://lore.kernel.org/all/20261207173304.21665-1-fangxy@xiaopeng.com/
Fixes: 13962ef7021e ("kgdb: Fix buffer overflow in the 'M' and 'X' packet handlers")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---

Base: 292ac9b693fa0 (v7.4-rc6), on top of the patch before it.

Regression, not new behaviour: before 13962ef7021e, write_mem_msg()
compared nothing against buf_end, so "X0,0:" and "M0,0:" decoded zero
bytes and got $OK; that commit set out to keep them valid.

v1 deleted this check; Douglas Anderson asked to correct it instead, a
static analyzer among his reasons, so it stays local rather than
depending on remcom_in_len keeping pace with the NUL that get_packet()
writes at buffer[count], gdbstub.c:138, which buf_end is built from at
gdbstub.c:384.

Testing, x86_64. Both images come from byte-identical .config files
(defconfig + CONFIG_KASAN_GENERIC, CONFIG_KGDB_SERIAL_CONSOLE=y,
CONFIG_KGDB_KDB unset), gcc 13.2.0, QEMU in TCG, BUFMAX 1024. The
patched image's kernel/debug/gdbstub.c is blob ae493289126a, the
post-image on this patch's index line.

  image      packet                                  reply  splat
  unpatched  "X0,0:"                                 $E22   no
  unpatched  "M0,0:"                                 $E22   no
  patched    "X0,0:"                                 $OK    no
  patched    "M0,0:"                                 $OK    no
  patched    "X<addr>,0x400:" with an 8-byte body    $E22   no
  patched    "M<addr>,0x200:" with an 8-byte body    $E22   no
  patched    "X<addr>,8:" no payload byte            $E22   no
  patched    "M<addr>,8:" no payload byte            $E22   no
  patched    "X<addr>,0x40:" 64 sent, last one 0x7d  $E22   no
  patched    "X<addr>,0x384:" 900 well-formed bytes  $OK    no

With the check corrected, a zero length fails neither branch bound, both
decode loops test before their first read, and the flush is guarded by
1/2. The guest resumed after every refusal. The 0x40 row declares as
many bytes as it received, so what refuses it is the 0x7d escape read
in kgdb_ebin2mem(), not the bound; the two no-payload rows are refused
by that bound. The 900-byte row is what the first version of the parent
patch rejected.

Testing, gdb. That probe claim was checked against gdb 9.2 (Ubuntu
9.2-0ubuntu1~20.04.2) and the same two images, not gdb source: writing
back eight read bytes makes it send $Xffa000000001fc30,0:#f8, and it
takes the same conclusion from E22 as from OK:

	binary downloading supported by target
	Support for the `X' packet is auto-detected, currently enabled.

gdb only tests whether the reply is empty, so it copes either way; a
client that reads the error code is the one that sees the defect.

 kernel/debug/gdbstub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/debug/gdbstub.c b/kernel/debug/gdbstub.c
index 5612c71a4f16..ae493289126a 100644
--- a/kernel/debug/gdbstub.c
+++ b/kernel/debug/gdbstub.c
@@ -395,7 +395,7 @@ static int write_mem_msg(int binary)
 		 * ptr; 'X' decodes one byte per byte, and kgdb_ebin2mem() bounds
 		 * its extra 0x7d-escape reads against buf_end itself.
 		 */
-		if (ptr >= buf_end)
+		if (ptr > buf_end)
 			return -EINVAL;
 
 		if (binary) {
-- 
2.50.1

