Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544806;
	b=aUV/nmAz3bn8do68j7qCFMBDR/IwDyFQMvdhDWQhNTQCAeHHWx0Jfnzjhq+A+ZyzYFxG
	 4iABu2oA+vd7YdgG//Z0ilsbgxMQW1iX2sKVlXdOeoOMwfAiI6DvcJuhxoeHAG2d5bX8D
	 mqo+wS8oAQ+9lPr+kHC3aB1iEVgJeRG5qqGQdgEf4MoVXHtrrpETJFe22uFwAXkZxaqTb
	 Jv5LY2/4pO416JcZYuOE4ugQxYJbAuP6YUBnwH3EVPSOQhtYMvpKPG+mioIWCLCHHzfWz
	 UjctMwimjOKNJwuDh12Y/w0d9lp47nWH4Ngbb0PyBriygbqFdYYL6sY+x4LtQ6/fLdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544806;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-PPP-Message-ID:
	 X-Rspamd-Queue-Id:X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=z8ONVxVON0jp7Ic7il/l4DelZSuV9o2jFpdVSV/TeKg=;
	b=A/SKMWY8cfYUahU/bUacxY1pM2IkEUooGrcbH/WJW5mfU2vsh7LXJDRDWdaSA7DBVaXl
	 GVljwD7F/sV9ACwcxyvbm8dnfs6KCj4cv8qU4wKp41KoaqqozRFEd5APUCsmu/xOJK16J
	 AN0wJNHk27yoniqz7wElCGttFliHhkC19fPPoelxQbL6cIT9F320ntJWyODbGaWz7aTK8
	 ZXPo9dOHiNiKGa7Ulb1InlVyRe/hQdvkGuc4vLELtf3rmpF96kVXYb7ikYymvorT5B3PF
	 ToVv09KvOfszDY32z9uF2aLoxutrcJJ0UeaJsp3jNLVvnLEGReQRepbLjhDe8HTVnzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=CZ1tPxJO;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85621606A31F;
	Tue, 29 Dec 2026 11:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85621606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=CZ1tPxJO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798544801; bh=qRRgMTWdTl1vNA5yB5KwUI0ojlIDb4xQ76eQMp8ZWl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CZ1tPxJOUYsED+wBGOmoUVWVkOyZkuj+gqK/+dhnTyUeb0IFM/JP5/38o1YiqaSjA
	 p3wltZ4KGkep5Jo5CVAPgE2all4vcu6iAvszn5JxZErCT7SVPAFHALiEARBfUQ/fiE
	 uWwzF9clLlswJ2/M2GFAU6u+FAarNoxj8rsVr2UrHRvwzj+JXl+Zmrut10ipcy11ER
	 aCdI3kGTGu1KI8tKlQlvj8YN7+srwRtEhFtaovAX/UqxxWZ3tJO4xVzkEfCTbt7pyn
	 oVzuxlM1kzAnwvFjgxQk7I5TyHkqHn9wNV9QjljbOfy4eE8he7zRh9gC2c+atTXRlc
	 j0k+J4+lbfldA==
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jzBJ06pJ6z4GPg;
	Tue, 29 Dec 2026 12:46:40 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jzBHK6J4mz4Ht5;
	Tue, 29 Dec 2026 12:46:05 +0100 (CET)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzBHJ1D6gz8slr;
	Tue, 29 Dec 2026 12:46:04 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id E0E9680168;
	Tue, 29 Dec 2026 12:46:00 +0100 (CET)
Authentication-Results: mxe95c;
	spf=pass (sender IP is 93.210.86.22) smtp.mailfrom=kernel@phwe.de smtp.helo=mandalore
Received-SPF: pass (mxe95c: connection is authenticated)
From: Philipp Weber <kernel@phwe.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] soc: qcom: qmi: Don't decode beyond the end of a message
Date: Tue, 29 Dec 2026 12:45:17 +0100
Message-ID: <20261229114547.322819-3-kernel@phwe.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229114547.322819-1-kernel@phwe.de>
References: <20261229114547.322819-1-kernel@phwe.de>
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
X-PPP-Message-ID: <179854476120.2697675.3918606951417017716@mxe95c.netcup.net>
X-Rspamd-Queue-Id: E0E9680168
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Action: no action
X-NC-CID: Uc1kM/JmuQWU5Jo0ExuM7xhWG2r2tBkZcC7DEi8NUA==

The decoder only checks the length of the message before it starts with the
next element. The type and length of a TLV, the length of an array or a
string, and the values are read without checking that they are within the
message. The number of elements in an array is only compared with the
maximum from the message definition.

If the message fills the receive buffer, the decoder reads beyond the end
of the buffer. Any local process can send such a message to a QMI handle of
the kernel, for example to the one of IPA:

  BUG: KASAN: slab-out-of-bounds in qmi_decode+0x166/0x7f0
  Read of size 2 at addr ffff888003b10194 by task kworker/u8:0/12
  Workqueue: qmi_msg_handler qmi_data_ready_work
  Call Trace:
   qmi_decode
   qmi_invoke_handler
   qmi_handle_message
   qmi_data_ready_work

If the message is shorter, the missing part is taken from an earlier
message.

Check all of them against the rest of the message. The length field of an
array is also checked against the TLV, since its size is subtracted from
the length of the TLV. Values that are longer than their TLV are still
accepted if they are within the message, as before.

A TLV with a length beyond the end of the message is always rejected now.
So far, it was accepted if the value itself was complete.

Fixes: 9b8a11e82615 ("soc: qcom: Introduce QMI encoder/decoder")
Cc: stable@vger.kernel.org
Signed-off-by: Philipp Weber <kernel@phwe.de>
---
I don't know of any firmware that sends a TLV with a length beyond the end
of the message, but I can't test this on hardware.

 drivers/soc/qcom/qmi_encdec.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/qcom/qmi_encdec.c b/drivers/soc/qcom/qmi_encdec.c
index 28ce6f130b6a..109196bcab78 100644
--- a/drivers/soc/qcom/qmi_encdec.c
+++ b/drivers/soc/qcom/qmi_encdec.c
@@ -630,6 +630,8 @@ static int qmi_decode_string_elem(const struct qmi_elem_info *ei_array,
 	} else {
 		string_len_sz = temp_ei->elem_len <= U8_MAX ?
 				sizeof(u8) : sizeof(u16);
+		if (string_len_sz > tlv_len)
+			goto err_short;
 		if (string_len_sz == sizeof(u8)) {
 			rc = qmi_decode_basic_elem(&val8, buf_src,
 						   1, string_len_sz);
@@ -650,10 +652,8 @@ static int qmi_decode_string_elem(const struct qmi_elem_info *ei_array,
 		pr_err("%s: String len %d >= Max Len %d\n",
 		       __func__, string_len, temp_ei->elem_len);
 		return -ETOOSMALL;
-	} else if (string_len > tlv_len) {
-		pr_err("%s: String len %d > Input Buffer Len %d\n",
-		       __func__, string_len, tlv_len);
-		return -EFAULT;
+	} else if (string_len > tlv_len - string_len_sz) {
+		goto err_short;
 	}
 
 	rc = qmi_decode_basic_elem(buf_dst, buf_src + decoded_bytes,
@@ -664,6 +664,11 @@ static int qmi_decode_string_elem(const struct qmi_elem_info *ei_array,
 	decoded_bytes += rc;
 
 	return decoded_bytes;
+
+err_short:
+	pr_err("%s: String len %d > Input Buffer Len %d\n",
+	       __func__, string_len, tlv_len);
+	return -EFAULT;
 }
 
 /**
@@ -726,11 +731,17 @@ static int qmi_decode(const struct qmi_elem_info *ei_array, void *out_c_struct,
 			return decoded_bytes;
 
 		if (dec_level == 1) {
+			if (in_buf_len - decoded_bytes < TLV_TYPE_SIZE + TLV_LEN_SIZE)
+				goto err_short;
+
 			tlv_pointer = buf_src;
 			QMI_ENCDEC_DECODE_TLV(&tlv_type,
 					      &tlv_len, tlv_pointer);
 			buf_src += (TLV_TYPE_SIZE + TLV_LEN_SIZE);
 			decoded_bytes += (TLV_TYPE_SIZE + TLV_LEN_SIZE);
+			if (tlv_len > in_buf_len - decoded_bytes)
+				goto err_short;
+
 			temp_ei = find_ei(ei_array, tlv_type);
 			if (!temp_ei && tlv_type < OPTIONAL_TLV_TYPE_START) {
 				pr_err("%s: Inval element info\n", __func__);
@@ -758,6 +769,9 @@ static int qmi_decode(const struct qmi_elem_info *ei_array, void *out_c_struct,
 		if (temp_ei->data_type == QMI_DATA_LEN) {
 			data_len_sz = temp_ei->elem_size == sizeof(u8) ?
 					sizeof(u8) : sizeof(u16);
+			if (data_len_sz > tlv_len)
+				goto err_short;
+
 			if (data_len_sz == sizeof(u8)) {
 				rc = qmi_decode_basic_elem(&val8, buf_src,
 							   1, data_len_sz);
@@ -795,6 +809,9 @@ static int qmi_decode(const struct qmi_elem_info *ei_array, void *out_c_struct,
 		case QMI_UNSIGNED_8_BYTE:
 		case QMI_SIGNED_2_BYTE_ENUM:
 		case QMI_SIGNED_4_BYTE_ENUM:
+			if (data_len_value * temp_ei->elem_size > in_buf_len - decoded_bytes)
+				goto err_short;
+
 			rc = qmi_decode_basic_elem(buf_dst, buf_src,
 						   data_len_value,
 						   temp_ei->elem_size);
@@ -828,6 +845,10 @@ static int qmi_decode(const struct qmi_elem_info *ei_array, void *out_c_struct,
 	}
 
 	return decoded_bytes;
+
+err_short:
+	pr_err("%s: Element ends after the message\n", __func__);
+	return -EFAULT;
 }
 
 /**
-- 
2.53.0

