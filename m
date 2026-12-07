Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664790;
	b=ji36jJVFCgJmXVeCKrigFs35EvPQ770VbR7Bz2Rd2rT9IbwJJCkStSLgIzkQh1Hcl2RO
	 TPHebTOQdBYySGBAnuciQhGmXLvealaY8w5yBk81kK1HOe2bW6u+VIPqJqWsI92i6JMnq
	 2RknNF+o3toizV+FQWr2Ok2bqTg5cmD0axGet35wo75xzU3Y8N1PhAQ17A5NMJWPNtbN9
	 MOJ1iwmlMup3C+UieAkC/EuWh/UYxe3cw4689Rpma+iDNJlnBHDBwDKgJ7BCNAtASIdss
	 Hwyz4nvVGUGrdoMfWVvn1sMRD+sS8eiaapKX2BJm4sNlvtgtnVeyyKWusb8AXCzKuCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664790;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yj5WBSwVOkBfUQfKlcCPRI5KOkO24pKrxJJUh+ZBm8A=;
	b=fnKFNoQrCp0GTXCUNgW+hSiKyAU99DKpUXkblNmBfEUxhewfTdypkM1QcOkRy75PyaSO
	 2t2OlW+Nf194xhyNAy7vHyqD839uiwpbuCKi2qbkdXFT6v9xewSeFETuDnn3wfeH3mJFZ
	 X+tSKe/VGhShlaC2J/U/xCy/6Vi1xFP+bDv6MRokO0tFo5xMMBRFFX+QgvUP8rB0Vs4rI
	 YMZIOx4fdZ/SE6hYycKJGX/ITTQfcKtAiE/sg+qIWpQXOJ/84IBjpm+PCcvdDEvOWcLu5
	 fWxNMv4vOaMXYuxWvwfiJO/bXJMw1CtarQwTjO2hVEpreSNPX8QdjBjOzaSxSXvbXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=jRugPWej;
	arc=none smtp.remote-ip=115.124.28.125
Received: from out28-125.mail.aliyun.com (out28-125.mail.aliyun.com [115.124.28.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849AD606A326;
	Mon,  7 Dec 2026 17:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 849AD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=jRugPWej
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796664786; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Yj5WBSwVOkBfUQfKlcCPRI5KOkO24pKrxJJUh+ZBm8A=;
	b=jRugPWejJtlk2unL+zN+rT0ffxg4wJ0JhwVg9wvfNc1Z35hBUo6titNtKeZhyYuZk/4JaBPpT2mx03T9wqskJXai+fAVhBGZjoGcEqW98k9zoJUBXbEo9xGCthy5g/Duwacqusxyyb3Lb49Lh6Ug+QIvUSu4KbL+WDM5qk0XRGo=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04439018|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0115211-0.000228458-0.98825;FP=14376680647333711224|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kIXtyFT_1796664784;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kIXtyFT_1796664784 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 01:33:05 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: jason.wessel@windriver.com,
	danielt@kernel.org,
	dianders@chromium.org
Cc: kgdb-bugreport@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] kgdb: Fix rejection of zero-length 'M' and 'X' packets
Date: Tue,  8 Dec 2026 01:33:04 +0800
Message-ID: <20261207173304.21665-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

The bounds check in write_mem_msg() compares the header cursor with the
end of the received data:

	if (kgdb_hex2long(&ptr, &addr) > 0 && *(ptr++) == ',' &&
	    kgdb_hex2long(&ptr, &length) > 0 && *(ptr++) == ':') {
		...
		if (ptr >= buf_end)
			return -EINVAL;

The header of a zero-length packet ends at the last byte received, so for
"X0,0:" ptr equals buf_end once the ':' is matched and the check returns
-EINVAL before the declared length is looked at. GDB sends exactly that
packet when check_binary_download() in gdb/remote.c probes binary
download support.

Drop the check. Both branches bound the payload against buf_end already,
and kgdb_ebin2mem() checks every read against buf_end, so a length of
zero passes the comparisons and leaves the decode loop reading nothing.

Fixes: 13962ef7021e ("kgdb: Fix buffer overflow in the 'M' and 'X' packet handlers")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---

Base: 292ac9b693fa0 (v7.4-rc6). gdbstub on ttyS1, CONFIG_KGDB_KDB off,
x86 BUFMAX=1024. The patch only deletes, so the question is whether the
remaining checks still stop an over-claim:

  unpatched  "X0,0:" header only, no payload        $E22
  unpatched  "M0,0:" header only, no payload        $E22
  patched    "X0,0:" header only, no payload        $OK
  patched    "M0,0:" header only, no payload        $OK
  patched    "X<addr>,400:" with an 8-byte body     $E22
  patched    "M<addr>,200:" with an 8-byte body     $E22
  patched    "X<addr>,40:" 64 declared, 64 sent, last byte 0x7d  $E22
  patched    "X<addr>,1:" 1 declared, 1 sent, that byte 0x7d     $E22
  patched    "X<addr>,384:" 900 bytes, well-formed  $OK

The first four rows are the behavior being fixed. In the two escape rows
the declared length equals the bytes sent, 64 and 1, so the comparison
with (buf_end - ptr) is false and the refusal can only come from the
0x7d read inside kgdb_ebin2mem(); the one-byte row is the shortest
packet that reaches it. The 900-byte row still gets $OK, so no packet
the unpatched kernel accepted is now refused. No console splat in any
run; the guest resumes after each refusal.

Dropping the check cannot make (buf_end - ptr) negative: get_packet()
writes the terminator at buffer[count] and returns count, so *buf_end
is 0 and the ':' only matches a received byte; ptr stays <= buf_end.

A zero-length write still calls flush_icache_range(addr, addr), which
predates the guard and costs at most one cache line op where the loops
are line-rounded. Skipping it for a zero length is a separate change.

check_binary_download() only tests whether the reply is empty, and both
$OK and $E22 are non-empty, so GDB keeps binary download enabled.

Both kernels come from byte-identical .config files and differ only by
this patch: gcc 13.2.0, defconfig + CONFIG_KASAN_GENERIC, QEMU with TCG.

 kernel/debug/gdbstub.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/kernel/debug/gdbstub.c b/kernel/debug/gdbstub.c
index fc6a7a8..d48a903 100644
--- a/kernel/debug/gdbstub.c
+++ b/kernel/debug/gdbstub.c
@@ -395,9 +395,6 @@ static int write_mem_msg(int binary)
 		 * ptr; 'X' decodes one byte per byte, and kgdb_ebin2mem() bounds
 		 * its extra 0x7d-escape reads against buf_end itself.
 		 */
-		if (ptr >= buf_end)
-			return -EINVAL;
-
 		if (binary) {
 			if (length > (unsigned long)(buf_end - ptr))
 				return -EINVAL;
-- 
2.50.1 (Apple Git-155)

