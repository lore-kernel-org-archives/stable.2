Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382530;
	b=JfxKezOODV2Xyhey6XWJ+Zu869V/TgXcVP81xgT4y1nUr+fngXZ26pTv8Scpa8mIDb46
	 JxrNR4Emk4jAzWzsivV4ZJUawW63t+GGwYGDldZ+pPId6lx7Um0QU5lAHbGJJ1cTk6Led
	 ELq3A5yXxwJpxnyB/vmX+j4UfTxWBIeGHPAs6TgDFSS2fKEGyY3n+43UzceWLZNql2Dj3
	 d9JyFQxbPPN7REVJ26X6WG4sfdJ4qWVJgB98fIZMRl4xCOypJZEle4siDL365xfnO7fg0
	 gn6sS3pO3FlrNIcw4haTbk8TfmRuHBqQmldBxmgYt/5xIKGrkd15yYvBDAO1a0XPXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ht1eR8MdwF531d71Wzt6pRx4uEun67GukmppavpdU0I=;
	b=0TAp7kj1TdRt8iAhJgBXKl//R19qLyjWEa4kRrPn0KYxGLdgmIe0CWJSorwaI6kJpQYA
	 jqf9dFr4tlHixPYtH07vCpIO71uXIJf0XgTuPjfd68g/vRaF54FCWwTOo/Fpq5mJc16YZ
	 /kft5Y//jItQXTGV9l+CwtOyn5ACHPaeUI24NhtOKKVHaPbgiY+7FfMjneRM87LxmH2uV
	 juJkkXbL2Ly260pjgcv8uv9XRqXgjcpiXLWc64hGa+3Iigv1qtqz+czaJxtjr/4rYTDsH
	 9u46tqnjmUPTxbRZtVbgJmX+lBlPbLkdBl5GMx1f1i7J3Bz8a/4fN7umOc14JpEXKSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3O4cmch;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAED606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3O4cmch
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8601F00936;
	Wed, 16 Dec 2026 00:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382529;
	bh=ht1eR8MdwF531d71Wzt6pRx4uEun67GukmppavpdU0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A3O4cmchHrYc/gUjFuLzr34+JlwUgUcUQyafP65sOomLZRPYKS97tUnSw6rAGtxUQ
	 0Hy5QUCBiDb/ykPcsldAXTwU1SplMMmPo/7I4rXDm8lzvc4nKa682efLtqL3FjgQJq
	 bNhe3/hBHyEU7vxMAdcsMJ7VRL5ywrqVAhW/Zrqz2wLkc9nTXtUcGMD6h45JrQYHnu
	 Dj9P8WGNV0vL+aAnur6ld9g+L9gxbITQztHHGjc/c6xAf9w9ORwJaIyinY0h6NwjRu
	 3nL7CgQ+TGiaWtvTxO+I0Dbz3jIAO46ZQ8qDa7FxSvwXBzwtWTwrnhtmoKctJb8rnR
	 N4Ap/EuCSmaSA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Thorsten Blum <blum@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] thermal: sysfs: Fix indentation in create_s32_tzp_attr()
Date: Tue, 15 Dec 2026 19:55:27 -0500
Message-ID: <20261216005522.1224160-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121526-thinning-grab-3fd4@gregkh>
References: <2026121526-thinning-grab-3fd4@gregkh>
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

From: Thorsten Blum <blum@kernel.org>

[ Upstream commit 361da59d7909a63b978fa1cd19cde65c34c86ffd ]

Indent the show callback consistently with the store callback and use an
early return if the thermal zone parameters are not available.

Signed-off-by: Thorsten Blum <blum@kernel.org>
Link: https://patch.msgid.link/20261003000011.58045-3-blum@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Stable-dep-of: 52424a7805a0 ("thermal: sysfs: take the zone lock in the tzp attribute handlers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thermal/thermal_sysfs.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/thermal/thermal_sysfs.c b/drivers/thermal/thermal_sysfs.c
index 96fe5d591a0a4..47daba943a764 100644
--- a/drivers/thermal/thermal_sysfs.c
+++ b/drivers/thermal/thermal_sysfs.c
@@ -287,12 +287,12 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	name##_show(struct device *dev, struct device_attribute *devattr, \
 		char *buf)						\
 	{								\
-	struct thermal_zone_device *tz = to_thermal_zone(dev);		\
+		struct thermal_zone_device *tz = to_thermal_zone(dev);	\
+									\
+		if (!tz->tzp)						\
+			return -EIO;					\
 									\
-	if (tz->tzp)							\
 		return sysfs_emit(buf, "%d\n", tz->tzp->name);		\
-	else								\
-		return -EIO;						\
 	}								\
 									\
 	static ssize_t							\
-- 
2.53.0

