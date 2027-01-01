Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781777;
	b=OdWp6opA+A7+D5Fys53jMVxs6KuIZTE38ZmUvlBfck9V4tojGpwhrtHIWfHKIS49AOi6
	 do/tT2rg40GhNOkr0lhwyJsPHJmWClAcyIHeUsIOJK09v20Cff8AfVHy9iKzfXRkWh6ie
	 63Y9ul2ETlD4PP8Hu1TemK8UEXMKF7fUUfiTug4KSvFSXexFHjh4qx/y0aqu7gZ4aiV4v
	 CUNkn5H+5r78Fey4U2znblTt8NeZSwBTRlPNpfxHpJH9Sn/VqSpekrBsbmFc9psrmRgye
	 bgb9e9XjLD1drSJqfb935T24SqTsk2WIlIDY3xhNEXjYa6ArUDJy4kgbA4MNrA/29Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dxZIzvXQAsPjrZpnL9oZ7doERJ3nsDykXI8nMnXiVtA=;
	b=W2DAmxHa1Kb9vYt9zgWjbMRt4Li/h7vWmubbIzOyMHc1f47E0nLmI0DiAsJ0lognE0g6
	 TODnLOqV/HWiW70cUXeJbW5BLFZ+gH75O+Qf/YdVqCW8t2Jl20jEAAbT0eRbNuSHUsQsR
	 DyOQaxC76tBoaob4opAX7qiE/EE9ZSAPzSLEtN98jiqtgO1vbf/6EoTdei6oLpf5TT6sN
	 C3v9fBXL6SKY7OiBSIPw74q4Dr5rWvHjf1uZZZ/teXPLdOLIhD7Cu/OWpGHQCmwFsJIFx
	 X0xmfVSjlqa9343rHOclXSy6HDXogZh3/Vn02Y5fddrmHs/7PAERKGxGpLWhvq55EBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYriZK6k;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25077606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 05:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25077606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYriZK6k
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so20084730eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 21:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798781776; x=1799386576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dxZIzvXQAsPjrZpnL9oZ7doERJ3nsDykXI8nMnXiVtA=;
        b=lYriZK6kSMjtAsAH9LcBSFExBshl/Gn/2JcFPH8RPWC4phA5CWGW4Yah+73NGqSpE5
         07y7UCxxHYsRuRzeO70ryyDe2+3QcEkNTSnqtrcyYg2YYape6jmYtszeXYAOa6Q/wp9P
         fiAJa/8+f+EWL9t/KqHE5TRtwq4HXbWQ1A5FJXL6wt0VrzkPXetFicg+8W5o0FpaEwnI
         eVNTgeqmNh70FCEN2bT8rID22ZPJE/S25kGvTR2/nTiGeiRsZiO06oyU7wYhU+k8sArJ
         4ffo8WlVJE3auWH8l0CNKo/XzuKwYfSGyKBRzcVQdjNz/ESspHPrMJUi73+3Mstz/vRb
         2EWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798781776; x=1799386576;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dxZIzvXQAsPjrZpnL9oZ7doERJ3nsDykXI8nMnXiVtA=;
        b=dDS5O2+m7utCpirvB/sXqG7ztW0NazYy+7CTuKQO3aNUBoLRjo3eMi2RLzAAKGDKxi
         M8/OXNnVdnKkWTungwY+eT+eaY+kuksv9dZtxqmDY7rmTTVj3NlIOY3IAVmqqwQPaMTC
         NfkpW3M+4cfVV5JfUG8fB4H0ITwp8r1LSyCmnckicWXQJLPzBJyDmOQ8JMqjALUgTi/p
         4mg32PPoUtx7+qZaeQTnxsUCDV08IIm6PeiDFf947zMcLsKhkYG2xjHJJPuxl0YSJCvN
         KZUT4UKFnzVP/kIxFszrALoidrR777TLwNVRGUJksD0ybkq6LBua5BTr1Fe5ewy2Nil+
         cl/Q==
X-Forwarded-Encrypted: i=1; AL+hErFh2tkbRiHeP++2cTo2T1MDx1UxX4iWZ1wJl88X8oAbl3rfCziRv4ejOyDaKZ98EoEilxxNudU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8Ok1zeJCvGfEj/qdRkKG1V9J/cdnzeA638jLbPuu6BmcxOQeR
	k6tWNB+0aJfKmVtGTZfHSjrlLlAd5CJywTtyqlsJlHLnF1RcnBFV02Uh
X-Gm-Gg: AZFdTZfq1dpcisc+iOuCCFbT3h3LE24YDphj4y36eXFHDXbHkArn644tXSRar2ZOpMI
	8MijwtXX1gnX+0GETvJc7HN3T998f5+Rw2tQ3UaP9GFcfDTKkexz5vPJOsGUlCeYwRIXuuViLjp
	4a6vxR8YCajjtLk6ptVNAHlqji9tDK447OK1pebBPU6I7SVS3n+r1PzqgqjDorD7puLPCsYe1Mg
	tQpfmuUrLD1GOt6cXU2krUfogEPHvdJ95v0b/gdOtAFAq/N1BAnNvxzkj1zqEBAfqk6KZBPvbbl
	3WXE/7rU52W+d3EQiD3/09GDsBy2pEC4Xw4oIirTusppPHBx8lVKegtz07Td4MawV69gnouJ7yi
	qEFYzPPRk8IkibF54SDYfRneJrA6Ug9Ev7ezLBLA5+xQwKygjjXFcAKTxUGYPIwFRlLnTUqGPlJ
	sfhQ5unxEzend6eaMA79rijVHvgryCKloXWdUATNWup+1/ZfPja52qA2zZWp4xfCIoD0tpXAWo5
	jku/xYld7NC1e72BsacMr98AKsBwac0GD5btvwgtHcGDgmASJv+gLrSwHvsjWDDveI+xs3LIGa/
	pjf35qvMUh4sIpS03iySNRAl/VMR3Ehhkc74E2RRwQDYCNi79VpEgkkD0d6+cKJn13VBEMUtvMG
	WGGg7dUKlWPy5Yr1WB0bEGeCVvTlVvI8rahwZDfb8GzJw5oVSKokqgUB2M6heDhpc50aG7jjP9b
	+6Yexuw1GVtIUiMfMP/HhmGDqKpBGl431TYc1Vru33l0zdmMxoZNrJ7tbx/Pv+
X-Received: by 2002:a05:7300:4349:b0:386:636f:c25e with SMTP id 5a478bee46e88-38b278ce674mr41795788eec.12.1798781776147;
        Thu, 31 Dec 2026 21:36:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm63859241eec.6.2026.12.31.21.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:36:15 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Steve Lin <steven.lin1@broadcom.com>,
	Rob Rice <rob.rice@broadcom.com>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: bcm - fix reading the status of CCM requests
Date: Thu, 31 Dec 2026 21:35:58 -0800
Message-ID: <20270101053558.1773628-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The response for CCM is padded before the ICV, so the status that
follows the ICV is aligned. However, handle_aead_req() provides a buffer
for the same padding again between them. A part of the status then ends
up in there, and spum_status_process() doesn't see its error bits. A
message with a wrong ICV is accepted.

Don't add the padding twice.

Found with the crypto self-tests on a Meraki MX65W (BCM58625).

Fixes: 9d12ba86f818 ("crypto: brcm - Add Broadcom SPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/bcm/cipher.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/bcm/cipher.c b/drivers/crypto/bcm/cipher.c
index ec9fe0607f7e..b4f4e5f8713d 100644
--- a/drivers/crypto/bcm/cipher.c
+++ b/drivers/crypto/bcm/cipher.c
@@ -1276,6 +1276,7 @@ static int handle_aead_req(struct iproc_reqctx_s *rctx)
 	u32 spu_hdr_len;
 	u32 db_size;
 	u32 stat_pad_len;
+	u32 rx_stat_pad_len;
 	u32 pad_len;
 	struct brcm_message *mssg;	/* mailbox message */
 	struct spu_request_opts req_opts;
@@ -1449,7 +1450,10 @@ static int handle_aead_req(struct iproc_reqctx_s *rctx)
 
 	stat_pad_len = spu->spu_wordalign_padlen(db_size);
 
-	if (stat_pad_len)
+	/* For CCM, the padding before the ICV already aligns the status */
+	rx_stat_pad_len = ctx->cipher.mode == CIPHER_MODE_CCM ? 0 :
+								stat_pad_len;
+	if (rx_stat_pad_len)
 		rx_frag_num++;
 	pad_len = aead_parms.data_pad_len + stat_pad_len;
 	if (pad_len) {
@@ -1505,7 +1509,7 @@ static int handle_aead_req(struct iproc_reqctx_s *rctx)
 	err = spu_aead_rx_sg_create(mssg, req, rctx, rx_frag_num,
 				    aead_parms.assoc_size,
 				    aead_parms.ret_iv_len, resp_len, digestsize,
-				    stat_pad_len);
+				    rx_stat_pad_len);
 	if (err)
 		return err;
 
-- 
2.98.0

