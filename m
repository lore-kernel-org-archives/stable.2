Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635257;
	b=Uicy8mJ1d3r/8RBoUGzFPGz8zRQkduRDU6jLX66KQ9DaS/cop7W4iXzQyIX+0NCPBpwd
	 PLeyIq/FTYZeStrGysmuG7PvEtOLfuPXS6S9asi3PLqpx5ml6AVExMPdISWYaU2cf3G9d
	 7Z0wQ2RMuqg9jnKmthwC3o0pQmZ/jXr5KPUmnUPCqmn2QhKVwrxhuBA6joa0h5mSSYqV4
	 e1Qbf4ugimuIpFH9h3UPS4liGAwx+UiVQLvMDSFy7qTeYWc9wU+h3/IcyubeXSEzHz1ki
	 UiA+MrBXEQZpN4Lt+U19QijYp9pCoS+l2AvrUIrfLd+m0FJd3RUePkFiBw9GDyOm3WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7WRmco2bzJyVYmf1gpAb4BMY1W5zoTg9Fk4wMV55kzo=;
	b=ennVmCF/q5Ppmg9G8Y9u+yCCa2QPZKegQ2109jI+obhHp1F8pjEUB7fl1R+wQzO/WbX+
	 MFUVCX83OIR3vW28MxQHZ2do0WAm/y0mqjnGUR1RivUBlNzs4P2XZiYhnCSb/R8KmU0/I
	 HWyXxPmOn2Vvx1QvicxC/rv0uHphMel5T20Q4bAyhWcqitu1NgpnJNkumz54wGeBGV+Be
	 K5i1AfwCNTAUIXCi3mIwD6JLEeowLqPuzwXec4lCXt1TttJmP1UhOWShAmSQ4f0UwRLEv
	 1klnS2O3QS/1VorBf5tyIs6Ok2ZaDrNrSBVHXd/ILGm56r/MSYC6QNVLsiMsB5V6KLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6HVKgiJ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480C5606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6HVKgiJ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so64371045e9.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 04:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635256; x=1799240056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7WRmco2bzJyVYmf1gpAb4BMY1W5zoTg9Fk4wMV55kzo=;
        b=x6HVKgiJAo8aG7XnD9/gLD6I4RHV589jefkJaZAIv7vdZ+do2UZ6IQ13E7QG88LaEX
         imbIY2hcdJb4KENvRJTOYCbiuQWkHnruHvb4HLqsPLHVvsrfVV0qcRG2K2hyNn9sGl18
         iTlQsJhMFv4vOhK1rGDpp1x8fkJVBmYgJSNzddlINMeYRy3SncthixLGQtK3lOFZ2NSL
         RcRkRPg/hQYtZM16ehkmK3AkKAS2zNtiZUl2HsleaGxQ3dvBVxH5DqkfAHqZAx0VoDLK
         GvYhsGtP088sbZ6loEArbBDVCXgatYJ1RLAwkdG7dbejJ2IYjJpEM936EgxzRrSnVBcy
         vw/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635256; x=1799240056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WRmco2bzJyVYmf1gpAb4BMY1W5zoTg9Fk4wMV55kzo=;
        b=tS2Iz3PYPFHcWIj0kVC0KrHVFh+Sh7JOutLlVtm3vLzTG/Il2ZDnU7U0zmXJeHHcE/
         9K0j4N7xfSlUhlkSSHl7QOTtdt8exH8g2B2SPx1IKEsp/D61MKpUBDolgjsUiwTUNlg3
         PWrF9ShVxgVDfo5tl6d++wf8wjgsrXHVNqbqZQvmbSrIqA9/wXxosK+edFJKAVFtUSin
         GY2f14hWpfST42QvJ3zjViK3FbIIyyKqjQX5lFE3BqzI9hSyXu25tzVF78geJv2q27st
         zdytgkIoIk0nLn3hdxS7V6cyO9F2WvuZGLaG7OTrm2LQku90rOsgVW0n7Pcw9+x+V828
         gPNA==
X-Forwarded-Encrypted: i=1; AL+hErFSbQjU+9dO3vbY9iKd2iatb8HKFQ76tw+VEnuhafqJxfjaBDgppRgF/utS/gzblEkU2iT31mc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiZBWkYIHlGT/9VeKQ0MZW2EAVd8QMVDvmBHjsdl6Q2dp1E+Sw
	O0q+Vpn2oylO641eBu/AeLXYKR+G75phRZzcV1BECVyKdbd+J/Kunous
X-Gm-Gg: AZFdTZdr1tqTkGm9KPvGokdRsDLKuxHtcnGGMddiTJ3tQCRask6nMPtm4BEuwqKKIjI
	J1wC9jaSa37QFXq7NibyFv5G40JKOehFm+iPloF0/uxb5EWgm0T+XDJhgK6nwpjCZw5+5vmIxEq
	m/y1J+m08iH9vVVsQZxnp2XMuWAGWDbV/YO2RS1q0Sr9Ctam4Vz0nXT9K9+JoDfbJ/0XqLKRL7v
	Hi/8cJcyMQv8UegGuXSYIF/Ojle8ggKTbTY72RGsUBRLvyzH4v2hdHgTI5tZ5EtRSyw70UmrGiZ
	roo56CVLjzzOJ+vdWLCdQEc0LzSEqI+pdwroBZ0p7aesKoINlNurxPUJM58H3/UnMBqLqPBjNjL
	zL7cRYJMtqIGm1YIvkuJja02d7K+INQXZccTPMokTVMCQlktN9gVIUYtrla69S/TGNXZzo1HKsz
	RS7oxtpTGGBtVGbKj/U2cxWEJYNI33b8zHUZP0V630SzG4iCek0rOFLiY6xTXfJ8vIxMZYdWS4v
	zH1ASVEE2Q/XMrWjDVvjK40Otx1PoVz6+JCFE4HM61uVtuAMFZj4sMA3BqRd0qaI6LBaqHo50iJ
	6z9MpEoOVWlZcPJB7iUQB+ytRZ3pp2c3hZrcr/r3fBKWMX8wHuHv/pDfmxXrTp2bwql8m0gcR90
	9/67IbyGqNU5G79PNMdwkapelxLfrOeC8ECOI+A==
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr390668235e9.25.1798635255231;
        Wed, 30 Dec 2026 04:54:15 -0800 (PST)
Received: from JakeStone ([72.251.215.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm735341565e9.11.2026.12.30.04.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:54:14 -0800 (PST)
From: Amit Bashan <bsnmyt594@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Philipp Weber <kernel@phwe.de>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Chris Lew <christopher.lew@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	Amit Bashan <bsnmyt594@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] soc: qcom: qmi_encdec: bound decoder reads by the remaining input
Date: Wed, 30 Dec 2026 14:53:28 +0200
Message-ID: <20261230125328.142311-1-bsnmyt594@gmail.com>
X-Mailer: git-send-email 2.53.0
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

qmi_decode() walks the receiving driver's element table and reads what
the table and the lengths found in the message dictate. It does not
check each read against how much of the message is left. The loop
condition guarantees one byte. A pass of the loop may then read a
three-byte TLV header, a one- or two-byte array length, the basic
elements themselves (their count times elem_size bytes), or a struct or
a string out of tlv_len bytes, where at the top level tlv_len comes
from the message and is not compared with the input. A message that
ends early can be read past its end, and what is found there is then
copied into the decoded structure handed to the client driver.

Bound each read where it is made:

 - qmi_decode_basic_elem() takes the number of input bytes left and
   returns -EFAULT if the read does not fit; all its callers pass it;
 - a TLV header is only read when three bytes are left;
 - a struct or a string is refused when its tlv_len exceeds the input
   left, which also covers "tlv_len -= data_len_sz" wrapping when a TLV
   is shorter than its own array length field;
 - the characters of a string are bounded by tlv_len less its length
   prefix;
 - qmi_decode_message() refuses a buffer shorter than a QMI header.
   qmi_handle_message() already drops such packets, so this only
   protects other users of the exported function, of which the tree
   has none.

The length of a top-level TLV is deliberately not compared with the
input for basic elements. The existing code decodes messages whose TLV
length does not match the element it carries, and this change keeps
decoding every message that was decoded from within its buffer, with
the same result. A message the old code read past is now refused, with
one of the new rate-limited messages and the existing "failed to decode
incoming message" line: a transaction waiting for it completes with the
error, and a message meant for a handler is dropped without the handler
being called. Some messages that already failed now fail with -EFAULT
instead of another error code.

A valid message that is longer than the receive buffer of its handle
arrives cut to the size of the buffer. If the cut goes through a TLV
that the receiver's table describes, or through the three header bytes
of any TLV, the old code reads past the buffer and this change refuses
the message. An optional TLV that the table does not know, cut behind
its header, is skipped as before. A cut between two TLVs is not
noticed, before or after this change.

Two drivers in mainline have a receive buffer that is smaller than
their longest message: pd-mapper (81 bytes with the QMI header, where a
crash report takes up to 333) and the IPA server (20 bytes, where an
INDICATION_REGISTER request takes up to 27). With its TLVs in the order
of the table, a crash report that does not fit is cut inside its reason
string; a request with four or five of its optional fields is cut
inside the header of the fourth. In both cases the old code reads past
the buffer and still calls the handler, and with this change alone the
message is refused. Crash reports of that size occur:
commit 641f6fda143b ("soc: qcom: pd-mapper: Fix element length in
servreg_loc_pfr_req_ei") quotes the decoder's error message for a
reason of 81 characters, which the table did not allow until then.

These two patches enlarge the buffers and have to be applied before
this one:

  soc: qcom: pd-mapper: Make room for the crash report
  net: ipa: Make room for a full INDICATION_REGISTER request

Stable kernels need them too, each where its problem exists: pd-mapper
has been in the tree since v6.11, and the request has had five optional
fields instead of three since v5.13.

With the two patches, both buffers hold the longest message. The
receive buffers of the other QMI users in mainline hold the longest
message that their tables describe, except the sample client in
samples/qmi: its buffer is 7 bytes short of the longest data response,
which in the order of its table is cut inside the service name and is
refused by this change too.

Qualcomm's downstream msm-4.14 kernel has carried similar bounds since
2023 ("soc: qcom: qmi_encdec: out of bound check for input buffer").

Kernels up to v6.19 need adjustments. Older kernels lack more of this
file's history; in v6.17 to v6.19 it lacks exactly these three commits:

  commit 5a6d033c4905 ("soc: qcom: check QMI basic element error codes")
  commit d9c83903be08 ("soc: qcom: fix QMI encoding/decoding for basic
  elements")
  commit fe099c387e06 ("soc: qcom: preserve CPU endianness for
  QMI_DATA_LEN")

The first added the error checks after the basic-element reads, which
the new -EFAULT return of qmi_decode_basic_elem() relies on; the other
two rewrote lines that this patch changes or carries as context. The
third also makes the encoder read a 32-bit length from the client's
structure, so a kernel that takes these three also needs
commit da994db94e60 ("remoteproc: sysmon: Correct subsys_name_len type
in QMI request"), which changed sysmon's 8-bit length field to match.

Testing: on UML x86_64 with generic KASAN, a KUnit test that decodes a
short message from an exact-size buffer reports a slab-out-of-bounds
read in qmi_decode_basic_elem() without this change and passes with it.
In userspace, the file was compiled unchanged, before and after this
change, against stub headers and run on 21.9 million generated messages
(well-formed, truncated, with a byte or a TLV length altered, with bytes
removed or inserted, with an unknown TLV added, with TLVs duplicated or
swapped, and random), each message and each destination placed against
an inaccessible page. Where the old code succeeded without reading past
the message (14.3 million) the new code returns the same value and the
same decoded structure; where the old code returned an error (4.7
million) or read past the message (2.9 million) the new code returns an
error. The new code never faulted, and a build of it under
AddressSanitizer, run on 4.9 million of these messages in exact-size
buffers, reported nothing. The element tables of that test were written
for it, not taken from in-tree drivers, and the host was little-endian.
Compile-tested with W=1 on x86_64 and i386 (COMPILE_TEST), on arm64
(defconfig) and on UML x86_64.

The receive buffers were checked in userspace too. The longest message
that the tables describe was computed for every QMI handle in mainline
that receives messages, and compared with the buffer that
qmi_handle_init() allocates for it. INDICATION_REGISTER requests with
one to five fields and crash reports of up to 286 bytes were run
through the old and the new code with the tables of both drivers. With
the buffer sizes before the two patches, the old code read past the
buffer for every message that did not fit and the new code refused it;
with the sizes after them, both decoded every message. Valid IPA and
pdr messages with an added optional TLV that the tables do not know
were run through both as well: cut in front of that TLV or inside its
value and, for pdr, also inside its header. The results are the ones
described above for these cuts.

The problem was found with the help of an AI assistant (Anthropic's
Claude), and Claude Mythos 5.1 and 5.2 wrote this patch, its
description and the tests. Claude Opus 5.6 wrote the checks of the
receive buffers.

Fixes: 9b8a11e82615 ("soc: qcom: Introduce QMI encoder/decoder")
Cc: stable@vger.kernel.org # see patch description, needs two other patches first and adjustments for <= 6.19
Signed-off-by: Amit Bashan <bsnmyt594@gmail.com>
---
Changes in v2:
- Use my real name in the From: and Signed-off-by: lines.
- Philipp Weber pointed out [1] that v1 changes only the decoder, not
  the receive buffers. The description now says what the change means
  for messages longer than the buffer, names the two patches that have
  to be applied first, and says how that was checked and which tool
  wrote those checks; the stable tag mentions the two patches. The code
  is unchanged.
- v1: https://lore.kernel.org/r/20261221173015.381607-1-bsnmyt594@gmail.com/

Please do not apply this patch on its own. Philipp Weber wrote [2] that
v2 of his series [1] will carry it in place of patch 2, after his
pd-mapper patch. The IPA patch [3] is part of a series for the net tree
and has to be merged before this one as well. As posted, the IPA patch
is not marked for stable.

Philipp Weber tested v1, which has the same code, in QEMU with KASAN
and the larger buffers for pd-mapper and IPA [2]. He writes that both
drivers still answer a message whose unknown optional TLV does not fit
into the buffer, that KASAN reports an out-of-bounds read with the old
decoder when a known TLV is cut at the end of the buffer, and that this
patch rejects that message. He also compared the two decoders in
userspace with the message tables of pdr, ipa, ath10k and uaudio: every
test message that the old one accepts without reading past the end gave
the same result. For the sample client he writes that the old decoder
reads past its buffer and that the response is rejected with this
patch.

[1] https://lore.kernel.org/r/20261229114547.322819-1-kernel@phwe.de/
[2] https://lore.kernel.org/r/20261230104810.549508-1-kernel@phwe.de/
[3] https://lore.kernel.org/r/20261228-ipa-four-fixes-v1-3-644f89377e7d@gmail.com/

qmi_encdec.c is the same in v7.0, v7.1, v7.2, v7.3, v7.4-rc7 and v7.4,
and in the stable releases 7.0.14, 7.1.13, 7.2.15 and 7.3.7, so this
patch applies to them as it is, and so do the two buffer patches. On
v6.17, v6.18 and v6.19, and on 6.18.66, the three commits listed above,
applied in that order, give that same file, and this patch then applies
there too; the two buffer patches apply there as they are. That was
tried by applying the patches; nothing was built or run on those
kernels except v7.4-rc7, and stable releases newer than these were not
looked at. linux-6.18.y has had the backport of da994db94e60 since
6.18.19. linux-6.12.y, 6.6.y, 6.1.y, 5.15.y and 5.10.y have other
versions of the file. For them, or if the three commits are not wanted
in 6.18.y, I can send a backport.

The KUnit test and the userspace reproducer are not posted:
Documentation/process/security-bugs.rst asks that reproducers are not
shared publicly. They went to the maintainers in a separate message on
21 December, after v1. The programs of the receive buffer checks were
written later and are not in that message.

The tests ran on x86_64 only. For arm64 the patch was compiled, not run,
and nothing was run on Qualcomm hardware.

 drivers/soc/qcom/qmi_encdec.c | 71 +++++++++++++++++++++++++++++------
 1 file changed, 60 insertions(+), 11 deletions(-)

diff --git a/drivers/soc/qcom/qmi_encdec.c b/drivers/soc/qcom/qmi_encdec.c
index 28ce6f130b6ac..a605face83a5b 100644
--- a/drivers/soc/qcom/qmi_encdec.c
+++ b/drivers/soc/qcom/qmi_encdec.c
@@ -508,6 +508,7 @@ static int qmi_encode(const struct qmi_elem_info *ei_array, void *out_buf,
  * @buf_src: Buffer containing the elements in QMI wire format.
  * @elem_len: Number of elements to be decoded.
  * @elem_size: Size of a single instance of the element to be decoded.
+ * @src_len: Number of bytes of wire format available at @buf_src.
  *
  * This function decodes the "elem_len" number of elements in QMI wire format,
  * each of size "elem_size" bytes from the source buffer "buf_src" and stores
@@ -516,13 +517,24 @@ static int qmi_encode(const struct qmi_elem_info *ei_array, void *out_buf,
  * function returns the number of bytes of decoded information.
  *
  * Return: The total size of the decoded data elements, in bytes, on success or
- * negative errno on error.
+ * negative errno on error. -EFAULT if @src_len is less than
+ * @elem_len * @elem_size.
  */
 static int qmi_decode_basic_elem(void *buf_dst, const void *buf_src,
-				 u32 elem_len, u32 elem_size)
+				 u32 elem_len, u32 elem_size, u32 src_len)
 {
 	u32 i, rc = 0;
 
+	/*
+	 * elem_len is a table constant or a count taken from the message and
+	 * elem_size a table constant. Neither says how much input is left.
+	 */
+	if ((u64)elem_len * elem_size > src_len) {
+		pr_err_ratelimited("%s: %u element(s) of %u byte(s), %u byte(s) of input left\n",
+				   __func__, elem_len, elem_size, src_len);
+		return -EFAULT;
+	}
+
 	for (i = 0; i < elem_len; i++) {
 		switch (elem_size) {
 		case sizeof(u8):
@@ -632,13 +644,13 @@ static int qmi_decode_string_elem(const struct qmi_elem_info *ei_array,
 				sizeof(u8) : sizeof(u16);
 		if (string_len_sz == sizeof(u8)) {
 			rc = qmi_decode_basic_elem(&val8, buf_src,
-						   1, string_len_sz);
+						   1, string_len_sz, tlv_len);
 			if (rc < 0)
 				return rc;
 			string_len = (u32)val8;
 		} else {
 			rc = qmi_decode_basic_elem(&val16, buf_src,
-						   1, string_len_sz);
+						   1, string_len_sz, tlv_len);
 			if (rc < 0)
 				return rc;
 			string_len = (u32)val16;
@@ -656,8 +668,10 @@ static int qmi_decode_string_elem(const struct qmi_elem_info *ei_array,
 		return -EFAULT;
 	}
 
+	/* string_len fits tlv_len, but behind a length prefix there is less */
 	rc = qmi_decode_basic_elem(buf_dst, buf_src + decoded_bytes,
-				   string_len, temp_ei->elem_size);
+				   string_len, temp_ei->elem_size,
+				   tlv_len - decoded_bytes);
 	if (rc < 0)
 		return rc;
 	*((char *)buf_dst + string_len) = '\0';
@@ -726,6 +740,17 @@ static int qmi_decode(const struct qmi_elem_info *ei_array, void *out_c_struct,
 			return decoded_bytes;
 
 		if (dec_level == 1) {
+			/*
+			 * The loop test promises one byte, a TLV header
+			 * is three.
+			 */
+			if (in_buf_len - decoded_bytes <
+			    TLV_TYPE_SIZE + TLV_LEN_SIZE) {
+				pr_err_ratelimited("%s: TLV header, %u byte(s) of input left\n",
+						   __func__,
+						   in_buf_len - decoded_bytes);
+				return -EFAULT;
+			}
 			tlv_pointer = buf_src;
 			QMI_ENCDEC_DECODE_TLV(&tlv_type,
 					      &tlv_len, tlv_pointer);
@@ -756,17 +781,19 @@ static int qmi_decode(const struct qmi_elem_info *ei_array, void *out_c_struct,
 		}
 
 		if (temp_ei->data_type == QMI_DATA_LEN) {
+			u32 left = in_buf_len - decoded_bytes;
+
 			data_len_sz = temp_ei->elem_size == sizeof(u8) ?
 					sizeof(u8) : sizeof(u16);
 			if (data_len_sz == sizeof(u8)) {
-				rc = qmi_decode_basic_elem(&val8, buf_src,
-							   1, data_len_sz);
+				rc = qmi_decode_basic_elem(&val8, buf_src, 1,
+							   data_len_sz, left);
 				if (rc < 0)
 					return rc;
 				data_len_value = (u32)val8;
 			} else {
-				rc = qmi_decode_basic_elem(&val16, buf_src,
-							   1, data_len_sz);
+				rc = qmi_decode_basic_elem(&val16, buf_src, 1,
+							   data_len_sz, left);
 				if (rc < 0)
 					return rc;
 				data_len_value = (u32)val16;
@@ -774,6 +801,13 @@ static int qmi_decode(const struct qmi_elem_info *ei_array, void *out_c_struct,
 			memcpy(buf_dst, &data_len_value, sizeof(u32));
 			temp_ei = temp_ei + 1;
 			buf_dst = out_c_struct + temp_ei->offset;
+			/*
+			 * At the top level tlv_len is the sender's figure and
+			 * may be smaller than the size of the length field just
+			 * read, in which case this wraps. Basic elements do not
+			 * use it; a struct or a string does and is refused
+			 * below.
+			 */
 			tlv_len -= data_len_sz;
 			UPDATE_DECODE_VARIABLES(buf_src, decoded_bytes, rc);
 		}
@@ -788,6 +822,20 @@ static int qmi_decode(const struct qmi_elem_info *ei_array, void *out_c_struct,
 			return -ETOOSMALL;
 		}
 
+		/*
+		 * A struct or a string is decoded out of the tlv_len bytes at
+		 * buf_src. At the top level that is the length from the TLV
+		 * header, which nothing has compared with the input yet.
+		 */
+		if ((temp_ei->data_type == QMI_STRUCT ||
+		     temp_ei->data_type == QMI_STRING) &&
+		    tlv_len > in_buf_len - decoded_bytes) {
+			pr_err_ratelimited("%s: element 0x%x of %u byte(s), %u byte(s) of input left\n",
+					   __func__, temp_ei->tlv_type, tlv_len,
+					   in_buf_len - decoded_bytes);
+			return -EFAULT;
+		}
+
 		switch (temp_ei->data_type) {
 		case QMI_UNSIGNED_1_BYTE:
 		case QMI_UNSIGNED_2_BYTE:
@@ -797,7 +845,8 @@ static int qmi_decode(const struct qmi_elem_info *ei_array, void *out_c_struct,
 		case QMI_SIGNED_4_BYTE_ENUM:
 			rc = qmi_decode_basic_elem(buf_dst, buf_src,
 						   data_len_value,
-						   temp_ei->elem_size);
+						   temp_ei->elem_size,
+						   in_buf_len - decoded_bytes);
 			if (rc < 0)
 				return rc;
 			UPDATE_DECODE_VARIABLES(buf_src, decoded_bytes, rc);
@@ -901,7 +950,7 @@ int qmi_decode_message(const void *buf, size_t len,
 	if (!ei)
 		return -EINVAL;
 
-	if (!c_struct || !buf || !len)
+	if (!c_struct || !buf || len < sizeof(struct qmi_header))
 		return -EINVAL;
 
 	return qmi_decode(ei, c_struct, buf + sizeof(struct qmi_header),

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.53.0

