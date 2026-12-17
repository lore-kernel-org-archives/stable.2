Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492096;
	b=Ox4CWt9jDxcKgmJQDzIPeXoHVOURdP0vsupmX7hqmMz2nNJw+g9lQiFlCcjAL+TIYAIx
	 597/fhdra+YfasbMHfvnMhEvXTNQ/n1l7ovYJE5KfxowVSPYcudXDW+WcQmqRDyagSr4E
	 mBrpJypisJwV8GLUWA4u/KhxGPh64vm9f41ksTBbZv1YaUtmzh6xpZWyw7nCUdkRirMXc
	 sCHaiTESZREeF7xv76XzGee06drt58wUyy7ubqdlK4mFebL7DlkJE2ElXlgg6Ujpzxhrr
	 K69gZ84KEv45z0QJjvCO6NbacrC4W2vqjGH4H6oz2lNQfGmqxpx4VWgk9auHXeKsJTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492096;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ylagpe4A7Bi1N3z1IkEQEVu0LfkiMBNuwXSu6q6Rwq8=;
	b=KPbcTF/+J+wwLv/k5XNj5HtTf2ql4MjwzrHihhOsbCHVSfvFoSAF8DMydnuyv4v9jqlW
	 3TOAFPISnKL/0Z/9FXQ4tsvfPkItQsTqMMzB1U/Mhnqa05aexQFt6YXy2fhSXv7fipkeV
	 FeRIPQeIzuvlE4xBe0WcuAP3K7Wsw58q5qvRQTQIpNDjNBSHgR4NQmX8ozMt2/a/b8jX8
	 u+DkJU9zbk2CnRVjhCT8Fua2Lq5Nv2MzL9kFrVAZCBxU/24WAHWZt28TIBA5C9h+TGajG
	 MAonax8IoIVE0azzNclWsOkEIJEVM3VMwaao3RnxVaWJEyVo4GP13ZhltsOuq6sRGdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=kikm0ley;
	arc=none smtp.remote-ip=115.124.28.1
Received: from out28-1.mail.aliyun.com (out28-1.mail.aliyun.com [115.124.28.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC738606A6A7;
	Thu, 17 Dec 2026 07:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC738606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=kikm0ley
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797492085; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Ylagpe4A7Bi1N3z1IkEQEVu0LfkiMBNuwXSu6q6Rwq8=;
	b=kikm0leylFW/yZcV+ly8rIUSo6MipFj4lE1mDOvo+y+x6OKlNd0HkGeCuPL5o1dhihQi6Q4z0yjUVGiiFNnfgMwqKqXBvI4yZVm7PBD99IWaqe+kyezf5S89vgFublBYB0UtXx6hL7dzKe2wXbMeEL/VILbUuRJhVaykuCNVy1A=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.5571056|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00103699-0.000176263-0.998787;FP=14951944607688814054|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kPufDze_1797492084;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kPufDze_1797492084 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 15:21:24 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] pinctrl: rzn1: count a group only when it has pins
Date: Thu, 17 Dec 2026 15:21:23 +0800
Message-ID: <20261217072123.2323163-1-guozh23@xiaopeng.com>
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

rzn1_pinctrl_count_function_groups() counts the subnodes of a function that
carry the pins property, and that count sizes two arrays:

    func->groups = devm_kmalloc_array(ipctl->dev,
                                      func->num_groups, sizeof(char *),
                                      GFP_KERNEL);

The filling loop then walks every subnode, including the ones without the
property, and stores the name of each of them:

    for_each_child_of_node_scoped(np, child) {
            func->groups[i] = child->name;
            grp = &ipctl->groups[ipctl->ngroups];
            ...
            i++;
            ipctl->ngroups++;
    }

A subnode without pins makes the loop store one entry more than the count,
which writes past the end of both arrays.

Skip the subnodes that the counting step does not count.

A userspace copy of rzn1_pinctrl_parse_functions(), given a function node
with one child that has no pinmux property, is reported by
AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  WRITE of size 8
  0 bytes to the right of 16-byte region

Fixes: 4e53b5004745 ("pinctrl: renesas: Renesas RZ/N1 pinctrl driver")
Cc: stable@vger.kernel.org
Reviewed-by: Weibin Liu <liuwb@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/pinctrl/renesas/pinctrl-rzn1.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pinctrl/renesas/pinctrl-rzn1.c b/drivers/pinctrl/renesas/pinctrl-rzn1.c
index fb874867dbfb..8627ec49439d 100644
--- a/drivers/pinctrl/renesas/pinctrl-rzn1.c
+++ b/drivers/pinctrl/renesas/pinctrl-rzn1.c
@@ -791,6 +791,9 @@ static int rzn1_pinctrl_parse_functions(struct device_node *np,
 	}
 
 	for_each_child_of_node_scoped(np, child) {
+		if (of_property_count_u32_elems(child, RZN1_PINS_PROP) <= 0)
+			continue;
+
 		func->groups[i] = child->name;
 		grp = &ipctl->groups[ipctl->ngroups];
 		grp->func = func->name;
-- 
2.50.1

