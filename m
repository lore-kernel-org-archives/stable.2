Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355741;
	b=Ktz309bX5tgQY1ol5tIf5ePFEfzmGgFJTTj/Vzsj3nkwtQlgaHU/fjQgNT6y/LMp72a7
	 2bVIblYy7W+W7gCVGPUaVlowairAhOTjou7gKDjKy4ONd+UJK+iGb3klMFTkKFtTOX6Rt
	 XyD/3SrYq7uqqdxQ4gPIrj6gj2KCg5tKgf9+GXr07IwT6sTI3HLP49gteyDQNim38Ycfr
	 wkhPvCwP2c6KqWP62pYhTcTq/d9/K7QWI14YZx7iK7D20eYg/s3EzH5pV6y2g3zl020Wp
	 8pPs+/nJeNtR6umB2ENrzq8IaD5WrQrCg/7VLR+ZYL+h1Lh4EPO8aXgYZjkzZW6jv1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZuigU9saXKVpKprvTK9RFSEESbyODwLi48vjprws/r8=;
	b=Gc8MIi2BFReRlkZwAS6QuY3ANe5yiZir5GcEtjFxUK75EgxPTLlfZ+oIWaco1H78bBAg
	 GwzgublRCTAOMf+HW6YDzzNglZXE4drbGTm6df5J10qRFSY+HLTPDjCGdGb2x2A5YrXKY
	 EFzZFfH5qphAtFpIgZA7M0P3lC5w4AtccmamRfu8RyBOHCGsEfQtzy7IM2xRPO+dLVROE
	 c3hsnWv/SgbYCqSfvOFzfGSoEYaE4CZgCdYMr5UrZtxeHVhJgn9Kl0xeOv/qRiYR15geR
	 4KKKnHXHrFAk2ZZ6heWoOCHp4XIoHWqvx+/+ZWsXQ/R1uBXL6d0r+XqZJ3+Lmn2mWMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PwZlR8Du;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885F7606A322;
	Fri,  4 Dec 2026 03:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PwZlR8Du
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E16C1F000CE;
	Fri,  4 Dec 2026 03:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796355741;
	bh=ZuigU9saXKVpKprvTK9RFSEESbyODwLi48vjprws/r8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PwZlR8DuBR3CmnShnMVDoL+tyAmv36FQ2Qoev2Fdp+fxyHbSkXDUfM1bL1d3y+pQS
	 5YUcN9YZlsp532MtDiWBCUeRSxV77r12451coOT5ULa/UZdyHiYSMDe/57tKjBSzTS
	 3WXa1Rk5gMcNiz0DZ6Pq6alvKvzw2yUhakLnvcdOKe/xb8OU0+/FnCSxQxcS/rD0/s
	 xRT3JzqDvSZnMyk3YQlqFe4d3Viv8TvFInxhiepj4/ZprUVzYLdT9Wz9M47kW1D3Y1
	 4hQBbQswXUSu139elfCMEaWR84YZHF1J9A5yrBPQlyB8T2YAEPvYoa+IJXeAe4WV+X
	 nagU3iWXliu8g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kees Cook <keescook@chromium.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Jean Delvare <jdelvare@suse.com>,
	linux-hwmon@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/4] hwmon: (nct6775-platform) Explicitly initialize nct6775_sio_names indexes
Date: Thu,  3 Dec 2026 22:42:16 -0500
Message-ID: <20261204034157.2461916-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204034157.2461916-1-sashal@kernel.org>
References: <2026120242-flick-armful-dbb4@gregkh>
 <20261204034157.2461916-1-sashal@kernel.org>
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

From: Kees Cook <keescook@chromium.org>

[ Upstream commit efe86092ab316db8d3c6e98f57b193511a09a073 ]

Changing the "kinds" enum start value to be 1-indexed instead of
0-indexed caused look-ups in nct6775_sio_namesp[] to be misaligned or
off the end. Coverity reported:

*** CID 1571052:  Memory - illegal accesses  (OVERRUN)
drivers/hwmon/nct6775-platform.c:1075 in nct6775_find()
1069                sio_data->kind == nct6793 || sio_data->kind == nct6795 ||
1070                sio_data->kind == nct6796 || sio_data->kind == nct6797 ||
1071                sio_data->kind == nct6798 || sio_data->kind == nct6799)
1072                    nct6791_enable_io_mapping(sio_data);
1073
1074            sio_data->sio_exit(sio_data);
vvv     CID 1571052:  Memory - illegal accesses  (OVERRUN)
vvv     Overrunning array "nct6775_sio_names" of 13 8-byte elements at element index 13 (byte offset 111) using index "sio_data->kind" (which evaluates to 13).
1075            pr_info("Found %s or compatible chip at %#x:%#x\n",
1076                    nct6775_sio_names[sio_data->kind], sioaddr, addr);
1077
1078            return addr;
1079     }
1080

Initialize the string list with explicit indexes.

Cc: Guenter Roeck <linux@roeck-us.net>
Cc: Rob Herring <robh@kernel.org>
Cc: Jean Delvare <jdelvare@suse.com>
Cc: linux-hwmon@vger.kernel.org
Fixes: 10a0575ea09d ("hwmon: nct6775-i2c: Use i2c_get_match_data()")
Signed-off-by: Kees Cook <keescook@chromium.org>
Link: https://lore.kernel.org/r/20231116140144.work.027-kees@kernel.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Stable-dep-of: 73d857b33cdf ("hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-platform.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/hwmon/nct6775-platform.c b/drivers/hwmon/nct6775-platform.c
index 9e68c99250afc..0631898a30703 100644
--- a/drivers/hwmon/nct6775-platform.c
+++ b/drivers/hwmon/nct6775-platform.c
@@ -23,19 +23,19 @@
 enum sensor_access { access_direct, access_asuswmi };
 
 static const char * const nct6775_sio_names[] __initconst = {
-	"NCT6106D",
-	"NCT6116D",
-	"NCT6775F",
-	"NCT6776D/F",
-	"NCT6779D",
-	"NCT6791D",
-	"NCT6792D",
-	"NCT6793D",
-	"NCT6795D",
-	"NCT6796D",
-	"NCT6797D",
-	"NCT6798D",
-	"NCT6796D-S/NCT6799D-R",
+	[nct6106] = "NCT6106D",
+	[nct6116] = "NCT6116D",
+	[nct6775] = "NCT6775F",
+	[nct6776] = "NCT6776D/F",
+	[nct6779] = "NCT6779D",
+	[nct6791] = "NCT6791D",
+	[nct6792] = "NCT6792D",
+	[nct6793] = "NCT6793D",
+	[nct6795] = "NCT6795D",
+	[nct6796] = "NCT6796D",
+	[nct6797] = "NCT6797D",
+	[nct6798] = "NCT6798D",
+	[nct6799] = "NCT6796D-S/NCT6799D-R",
 };
 
 static unsigned short force_id;
-- 
2.53.0

