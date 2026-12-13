Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168977;
	b=e49MXg9HLK/0PlY6aiGYM2YKGHATJQjUGSeYzlbz9yXgM68Np/gP/vq4qe5MxZXTrIiH
	 ucmgBAVB8xjP/dHIBnNSmw4zwJzTpsETo3ZQ/i/lMWvOMa+OBWSzDrHZ+Hc9+PpPXiSh3
	 R97OfMa/KbFKu7ecoJ/ihxUsu/TDvK/yFBhjwnEFmTfYIpW50AzG9+jpbC4etNbKs3d2I
	 kLx0V5uOm7IqbrCcmrkxjpJnbWEQhXnO3xVdIssrN8yl4zDnzKTlwH+kfT+H+fHWoIK1f
	 gvbUlhLyq/sqBfStJeF6ECsfYXJgLr/HM2X4rhorkM8MbVEABXhUSNsNr/GZF4bGgUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168977;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=6RVUw8GOUExNKL+wYfQVGwflMn4acGd6Hv6PPaeUmFY=;
	b=riT4vMtFL2sQcplTMVFXYcudfxNpc9/JIp4NL3fGzKuPu41927C77EMzJ9BSfLapB9Mx
	 7K78YqNnUfCAAF1U72TP9mTcbN/Pffwpp6jjYe7+HiN/WTJafUcE1MlsqJ4j6T5YuLEaU
	 064TiHmnNNtTwKF8HIbfYrdFNGFIE5+7nSOezfW94M6PURzW2doQTARs7ZhzePtibvner
	 Bt3ulckU9VFXro7jCJYkuipE+iYMWtYKjwYbFF+mz4ovpxpMbSKD8oj1aqz+B7nkxtbiW
	 lDVnYtlDbhALiVkhu4yQuxsg+6fFbOUtvFUynzrt15odVeV/mawvnJxMTYshIWuHy6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSDjI87I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5EC606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSDjI87I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0011F01562;
	Sun, 13 Dec 2026 13:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168977;
	bh=6RVUw8GOUExNKL+wYfQVGwflMn4acGd6Hv6PPaeUmFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cSDjI87I5q+JrSFohVCuCXUKazz7M8MmzwdOA6yVk95S62UzSuehyW/PilMRLFdO4
	 4H6Fl9ixsh6CO1YXUwJwryaeAZmusFhN/EqMMcnuD2abC836ObUhJd49wqmmUzG+Wz
	 ug5B5arKJsvxaa9lNqj34pTfJxlCeIHhcWFcp4iEMtPhr2bFlR1iocT+E0JOa5+h3p
	 THD64W0yLuUYBLfDiSS0c5l9ubOwNL1xtiVUdXXinP/sYO07AFsn1O+l/tYa3nLVWB
	 +uiXz/k57ceh4ZbRr0mQKLXsPxWoe/2PL7hmu32gdd8WtNgWZMHQfY2ZppGTBEZvCt
	 PpcacbKaD5yjw==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Sun, 13 Dec 2026 07:35:57 -0600
Subject: [PATCH 1/4] drm/amd/display: Add support for more PSP footer sizes
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-linux-7-3-y-v1-1-6b9575fc5be0@kernel.org>
References: <20261213-linux-7-3-y-v1-0-6b9575fc5be0@kernel.org>
In-Reply-To: <20261213-linux-7-3-y-v1-0-6b9575fc5be0@kernel.org>
To: stable@vger.kernel.org
Cc: Mario Limonciello <superm1@kernel.org>, 
 Ovidiu Bunea <ovidiu.bunea@amd.com>, 
 Michael Strauss <michael.strauss@amd.com>, Roman Li <roman.li@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>
X-Mailer: b4 0.16.0

From: Ovidiu Bunea <ovidiu.bunea@amd.com>

[why & how]
PSP footer size may be as big as 1932 bytes.

Add a check for this size so that the DMUB FW meta can
be properly located.

Cc: Michael Strauss <michael.strauss@amd.com>
Signed-off-by: Ovidiu Bunea <ovidiu.bunea@amd.com>
Signed-off-by: Roman Li <roman.li@amd.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Tested-by: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit a6836fcbb5b22968019256025321d655b78bc49c)
(cherry picked from commit 69a040c424309f8c18cbb8009c4ca0536af58611)
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/amd/display/dmub/dmub_srv.h     |  2 ++
 drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c | 41 ++++++++++++++++---------
 2 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dmub/dmub_srv.h b/drivers/gpu/drm/amd/display/dmub/dmub_srv.h
index d8a18cd97811c..985501910af78 100644
--- a/drivers/gpu/drm/amd/display/dmub/dmub_srv.h
+++ b/drivers/gpu/drm/amd/display/dmub/dmub_srv.h
@@ -75,6 +75,8 @@
 
 #define PSP_HEADER_BYTES_256 0x100 // 256 bytes
 #define PSP_FOOTER_BYTES_256 0x100 // 256 bytes
+#define PSP_FOOTER_BYTES_512 0x200 // 512 bytes
+#define PSP_FOOTER_BYTES_1932 0x78C // 1932 bytes
 
 /* Forward declarations */
 struct dmub_srv;
diff --git a/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c b/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
index 204375f1eff86..f46d0480a1ba4 100644
--- a/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
+++ b/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
@@ -173,30 +173,43 @@ dmub_srv_get_fw_meta_info_from_raw_fw(struct dmub_srv_fw_meta_info_params *param
 	uint32_t inst_const_size_temp = params->inst_const_size;
 
 	/* First try custom psp footer size, if present */
-	if (params->custom_psp_footer_size) {
-		params->inst_const_size -= params->custom_psp_footer_size;
+	if (params->custom_psp_footer_size && inst_const_size_temp > params->custom_psp_footer_size) {
+		params->inst_const_size = inst_const_size_temp - params->custom_psp_footer_size;
 		fw_info = dmub_get_fw_meta_info(params);
 		if (fw_info) {
 			memcpy(fw_info_out, fw_info, sizeof(*fw_info));
 			return DMUB_STATUS_OK;
 		}
-		params->inst_const_size = inst_const_size_temp;
 	}
 
 	/* Try 256-byte psp footer size */
-	params->inst_const_size -= PSP_FOOTER_BYTES_256;
-	fw_info = dmub_get_fw_meta_info(params);
-	if (fw_info) {
-		memcpy(fw_info_out, fw_info, sizeof(*fw_info));
-		return DMUB_STATUS_OK;
+	if (inst_const_size_temp > PSP_FOOTER_BYTES_256) {
+		params->inst_const_size = inst_const_size_temp - PSP_FOOTER_BYTES_256;
+		fw_info = dmub_get_fw_meta_info(params);
+		if (fw_info) {
+			memcpy(fw_info_out, fw_info, sizeof(*fw_info));
+			return DMUB_STATUS_OK;
+		}
 	}
 
-	/* Try 512-byte psp footer size - final attempt */
-	params->inst_const_size -= PSP_FOOTER_BYTES_256; // 256 bytes already subtracted, subtract 256 again
-	fw_info = dmub_get_fw_meta_info(params);
-	if (fw_info) {
-		memcpy(fw_info_out, fw_info, sizeof(*fw_info));
-		return DMUB_STATUS_OK;
+	/* Try 512-byte psp footer size */
+	if (inst_const_size_temp > PSP_FOOTER_BYTES_512) {
+		params->inst_const_size = inst_const_size_temp - PSP_FOOTER_BYTES_512;
+		fw_info = dmub_get_fw_meta_info(params);
+		if (fw_info) {
+			memcpy(fw_info_out, fw_info, sizeof(*fw_info));
+			return DMUB_STATUS_OK;
+		}
+	}
+
+	/* Try 1932-byte psp footer size */
+	if (inst_const_size_temp > PSP_FOOTER_BYTES_1932) {
+		params->inst_const_size = inst_const_size_temp - PSP_FOOTER_BYTES_1932;
+		fw_info = dmub_get_fw_meta_info(params);
+		if (fw_info) {
+			memcpy(fw_info_out, fw_info, sizeof(*fw_info));
+			return DMUB_STATUS_OK;
+		}
 	}
 
 	/* Restore original inst_const_size and subtract default PSP footer size - default behaviour */

-- 
2.53.0

