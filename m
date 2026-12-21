Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874334;
	b=JP9pNRJX/8olAi4NdjG1aaaFTQ/LiaH3nrZTHDXHtu8D3j1hj9x7bFEet/9o9lUsJGHa
	 U5tNLagT1swmwbRPhIJKf+ZrrY2XxiHohxNSoJVcvBhj7EAAKYp7Qp+6Fen9jT8cpi+OB
	 RW1//LiGbv1iCeJk09eo7+4VQ1LPEMSii9Nn13KdX9FYwY1KX29JD1+LDlcemayK9dbNt
	 FHUrquqqQWWMBW7GR5lM9ibbfc7LI+LQoD/q/o+4WGtniYUAlQdFVmbfI9/i/t+JvluZT
	 E2qLJPwh6oKrQrNwVXva+lS42WGKGT0fQtoWGmdZzcbMdTn+w9jKazRJXFd2ai/ToqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4tziA80OdGKW2ugGBBCM2hNwbT6twYqIY5J4ErGDn3o=;
	b=zUoenHl4hQJMpalepNVT3rjOABZSywsLH1wUcNKipKxWhjnqvvMnzj2eOqBckcq4dHDw
	 n7lZVVnp8NqaZfed+xYRGYp82lkris7XFdoi7LW3LTrGN8X1XuxL/wKr77cNsU1ZyUkUS
	 lPmtiacjJS6QQNe5xwSao+Oq7VrE2joXksnn7L9QvKs0b0HY5d5wRdiQ/K3/qjJlcUt35
	 IV5AOW7C1UEFTouAcMxHu5NrKJXAlIUjXJv91FM8VlemVT17u+xsXGr4VyRQQ5T7qY+GF
	 PJm8OHhKHvT6mYOvheLAl59O4SeoZCds0NLFnTASQBiGFsxyq5pYYpwCWiaIVj04NIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lD3X8YwX;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BBD6108EF7
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38BBD6108EF7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lD3X8YwX
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so129305e9.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797874332; x=1798479132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4tziA80OdGKW2ugGBBCM2hNwbT6twYqIY5J4ErGDn3o=;
        b=lD3X8YwXX5JhJnbr5spX6J/XlYfyCCMpjxtzkqBtiHx5jSCeNb9MW+nD23kdweBSVD
         IWMenMuvstIxnVCCPNv6Jhir7Ej5lD8wPtHCBHp7ZPrpWxRPA407QQXan4QrGm755KVX
         dS0a7DFpMClHTvPFGTwFqdVXlk+P220V48uWp8lrj0n819q80VpVOxooDBDEi+/9qbND
         kEs0btbAlxe9+f/xH2hZPb0D3TIUJtcmDwQY6OkcILPEOlDdh8Ihhro5yx/a7XBIdny8
         9m3NDZe+OQeGCLXBsxgLjg2WLkDnee9bDsA72mtc7HTKHtAgT4Lb/qFUZeAxOx0p40uG
         fcJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874332; x=1798479132;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4tziA80OdGKW2ugGBBCM2hNwbT6twYqIY5J4ErGDn3o=;
        b=vpdizgvRhitmvamHVq+Kw5jR7oJbc8tN7DMbX7Rp9VB+oy1j+MXZEhXjndxv0WVt0h
         RH5LJTDXsWKa+0/4+xLPz+kY7c4ulBsGHdRb7HfWcKLHf/MqS0+dsZzMa6YfoeOLAV/W
         ewhwG9jpQOzaIUBX55w6qNnzgnMcNH31HbUERRNgI0y9lbS3Z/6M7XhHAdxv90NhI0AC
         0QG4h+MlTk4/FqYGVs4aaR2kOPo3zDVTM7yGSNRE5ouySQcM+xfqVTykLy1zyFapr5ej
         woTa+NG2qmasp29Qp/eRudRLCFEB4eZOFDQIr0Ckhpz88/tvEbWe4vYQLvKkpejeXRAF
         slOQ==
X-Forwarded-Encrypted: i=1; AL+hErGZbx++HLCBsEOWMxIL1WNXW3OTHzjXFQ6iu92vcWG8S9O3TCVWoMxgOsnOshZmbABZmCE4/+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGadcwCoU4nvxksWY75T5XMxiePiSdSAkshcpfSOwFKO9K0xtJi
	AGARO6NTw47qeJ/X+Rn+wLdVjHev+d2RdZX53nbqjRxllsZh2na9FjIT
X-Gm-Gg: AZFdTZe5LRIKtF1Zm6WBbgT0fpC6+maxaSanov6DKAGf8HGMuiOB35DOc4DmxYwB9cJ
	Iq3NajYvOf7UGOcGavWgdVYM5CNcMYhifILxmOYnDyxt9EvUlCNCciSb1kfhjt5kmmxwVDH2Scw
	YRWKBpL0HUmok9xhdeR6P7bVo3Mtrp3v5JU4/Xyx1IW0VPjnoAh/e1t63y/ALgZfB7+153iWPRl
	6mCCWYnyimHsI3uyRpRHTc1oQmOtgYP57PAA69Aih3Ss2RZ7UnxQ/vGUxIKcktD7v7wTkSuvJry
	5SoRHE4pWbB5Pcab13SAklBskCR8anv5AJxqkpKKZrQOObcN6WmwFW5uPdMTgxG+ySTcL4wSpOB
	SNEaxxz0EKvjOLqZjpQ8UOE6Af7tsQdkTFo0n5ECH/itwl5aH7Q6AWU0kFWvPMeZxFheMF7y2LK
	pMstZUL3BEb7TeRnv6EVhaWEY7CVb3oVCCoLEMZ7EeouKbWSGLUTof2X+Yb30KLe7KWcGmxmhF2
	TKO/EnY+xqBSlmhkrXQpZ69VWVCRiLI/bWRaBwFsNo8uAwawE/MjoSjPkE28uv4hJNnVlVcNAT+
	zcTfTH9kyLc4Impa4K28bpsrIrPxHqUj0K8sVwK7KDgGuPKlFvKHlPDE/DB6CGaXcL3E2ZTPWX7
	/Ygba/0h9FlB8X5OJ7hjQLCzLeeGYpkY04yQka68=
X-Received: by 2002:a05:600c:698c:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdb7873e21mr106277585e9.12.1797874332265;
        Mon, 21 Dec 2026 09:32:12 -0800 (PST)
Received: from JakeStone ([72.251.215.29])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm902153f8f.26.2026.12.21.09.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:32:11 -0800 (PST)
From: JakeStone594 <bsnmyt594@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Chris Lew <christopher.lew@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	JakeStone594 <bsnmyt594@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] soc: qcom: qmi_encdec: bound decoder reads by the remaining input
Date: Mon, 21 Dec 2026 19:30:15 +0200
Message-ID: <20261221173015.381607-1-bsnmyt594@gmail.com>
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
buffers, reported nothing. The element tables were written for the test,
not taken from in-tree drivers, and the host was little-endian.
Compile-tested with W=1 on x86_64 and i386 (COMPILE_TEST), on arm64
(defconfig) and on UML x86_64.

The problem was found with the help of an AI assistant (Anthropic's
Claude), and Claude Mythos 5.1 and 5.2 wrote this patch, its
description and the tests.

Fixes: 9b8a11e82615 ("soc: qcom: Introduce QMI encoder/decoder")
Cc: stable@vger.kernel.org # see patch description, needs adjustments for <= 6.19
Signed-off-by: JakeStone594 <bsnmyt594@gmail.com>
---
The file is the same in v7.0, v7.1, v7.2, v7.3, v7.4-rc7 and v7.4, and
in the stable releases 7.0.14, 7.1.13, 7.2.15 and 7.3.7, so this
applies to them as it is. On v6.17, v6.18 and v6.19, and on 6.18.66,
the three commits listed above, applied in that order, give that same
file, and this patch then applies there too. That was tried by applying
the patches; nothing was built or run on those kernels except v7.4-rc7,
and stable releases newer than these were not looked at. linux-6.18.y
has had the backport of da994db94e60 since 6.18.19. linux-6.12.y,
6.6.y, 6.1.y, 5.15.y and 5.10.y have other versions of the file. For
them, or if the three commits are not wanted in 6.18.y, I can send a
backport.

The KUnit test and the userspace reproducer are not posted:
Documentation/process/security-bugs.rst asks that reproducers are not
shared publicly. They go to the maintainers in a separate message.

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

