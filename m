Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747140;
	b=MjmyeHYn9WjGbkof1+rqy+oEe0ywjysGDoX0aRqVHkBr/aNHZ/G2OcPiIbGtghPOSYWC
	 JZ2cz5SpXVBoVJCFtVcgxonws4OBEgHVAl3INwRzsyvYFa+ZTdVRWv/N8DM701EispnNV
	 doxlhFAbVLwlgHKbwRBjVpP36jAOHNvMBTzaiHJI9ZYMSmB9wjp1vmft9r0sHhCcdPOZy
	 vfEBvCf4AVpTy42yBlnLoniNmCizxOJwsQePq2fEpPnSZwIsKZFBfmla4PJsFLP/x6Ajm
	 dAGFpE8eTwPxZlDGJCw9/ZIPt4/uW7dWRJSwSapSS/JNGUIeNXW1ptc0HZlwqi4B4gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747140;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aAHhgwj9+WQpi+YtV7c+DTL6LUr09SXb6LFsVuoSYm8=;
	b=Efo73Aeh6bJRCMMiwSFZTBRT/J7gh9s0z1E1MCov3xL3Y7cI38fb3jpUdnTkAzMEepC2
	 8JvDvfrnbkaGnjfvxpU53vxmnYd9x2T1OkZPi1e2LEcwzmVfdbLt7XLI8KwnC8uMaE/lz
	 EBqIoEvoR4p3n4nU6q2qCcTTXzYGn6vlgi7uNhWc8iC/ty/QKwAj0XWzsDzjjz4lkOxvb
	 MniwWjmN324baqIaKOR1MwMyrLGkdLfTxQUAvJVRjbxkNigrrtXDtrgNV+9vjkVhkUXMa
	 ObtKwiAG1qNSM6D05elt9vHOnIiHu7KzdQkm6zt83Q/rtuMEM2I8v3bo0Sz2prhW99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=tyKKDFbP;
	arc=none smtp.remote-ip=115.124.28.51
Received: from out28-51.mail.aliyun.com (out28-51.mail.aliyun.com [115.124.28.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AD9606A68E;
	Sun, 20 Dec 2026 06:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05AD9606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=tyKKDFbP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747126; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=aAHhgwj9+WQpi+YtV7c+DTL6LUr09SXb6LFsVuoSYm8=;
	b=tyKKDFbPh49DKPjsxTOKBKAKkO81FeM7zHWI0SpfL4wIE9wnJ4zOynohReIxy7Us4p1HfT6SOb7HdMG2GpsbVZv6nKZ4qfBshSbLcIQAlmE3HOEFTBCFnPmGZac77AdWx14YPcM2pROPJyGz6owtHtD8FvHplMuDJtgvWGGNlEA=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.165631|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00858549-0.000958895-0.990456;FP=18104457491494104194|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kS1qN-q_1797747125;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kS1qN-q_1797747125 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:12:06 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] pinctrl: mlxbf3: report one group per function
Date: Sun, 20 Dec 2026 14:12:05 +0800
Message-ID: <20261220061205.1719361-1-liuc63@xiaopeng.com>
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

mlxbf3_pmx_get_groups() hands the group array of a function to the pin
control core:

    *groups = mlxbf3_pmx_funcs[selector].groups;
    *num_groups = MLXBF3_MAX_GPIO_PINS;

The array itself holds a single name, "swctrl" or "hwctrl", and the pin
control core reads as many entries as the reported count. It therefore
walks 56 entries of a one element array whenever the groups of a function
are listed.

Report the number of groups that the function actually has.

Fixes: d11f932808dc ("pinctrl: mlxbf3: Add pinctrl driver support")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/pinctrl/pinctrl-mlxbf3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-mlxbf3.c b/drivers/pinctrl/pinctrl-mlxbf3.c
index 1b285c9ee05a..4943ba500867 100644
--- a/drivers/pinctrl/pinctrl-mlxbf3.c
+++ b/drivers/pinctrl/pinctrl-mlxbf3.c
@@ -180,7 +180,7 @@ static int mlxbf3_pmx_get_groups(struct pinctrl_dev *pctldev,
 				 unsigned int * const num_groups)
 {
 	*groups = mlxbf3_pmx_funcs[selector].groups;
-	*num_groups = MLXBF3_MAX_GPIO_PINS;
+	*num_groups = mlxbf3_pmx_funcs[selector].ngroups;
 
 	return 0;
 }
-- 
2.50.1

