Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928825;
	b=NujBrkNvfNQVzQzskG/vy40QfYY9tYR0Z7zg2iCTDQVc6MqUC/XdDnmO6HJSdhXZSl0+
	 N/KAr7azCfssn+FmQdBTIw57O3hdJQc4V2fhUQ4+5GFyvA/PxeTzqIQlS81WQqK8qZBkW
	 ug4muyty0QKHWLuvaStK1XfVYdC/IUTlhczS2msuiunyLjBs/dnL3x1yJc9jIk4iJjNuD
	 TBsJrIU2FNbVTwlvVLNXTrFDtuO/poaEdA2LgNHIDMOawkp+Scl/AFrRVMBEmtDHJ/C6z
	 LS4907SwdlHQNc+yrl/gkYcJCm5QbRHwLymnEoMjID33GZybxwEgfyAJitSxi1tZOyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928825;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xWqX6RH0aGZBnrkq9HNHj1+rs00amC7A+fmjs5ruKnM=;
	b=lYIHjtvLDBznm2nCPcFVwfVo3GkhdJcjOXgaNDf+U8YU2pUQRe5LFGiJn/I7UJQ30NVT
	 BiEhurc8htIP9etrfkUSGuhRSKm1tJPi5e98ecTGBuSWXI0D5DN+XtJkX7asN95vXuBZ4
	 DbUf3Y+NRUsSAjNqaZN9YOUqJNK0d7xCSuFIPyo0XZ6HrP6FwhCTUx5yJ8ggIeTUjluch
	 N/s3faN2uCfYa7DbBKDVhzNa10jVG30TZd9iGZLJz7QgTRhXLFTLx9clfco6FkZm4VJVm
	 YNvt1QrNYgbDH2uOabeiKBI3UiSObl0GOiHSzlqFP0srDJgPsY9jOyr4bhg0SECIxAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="Z/9uxSOJ";
	arc=none smtp.remote-ip=115.124.28.51
Received: from out28-51.mail.aliyun.com (out28-51.mail.aliyun.com [115.124.28.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F210606A31A;
	Tue, 22 Dec 2026 08:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F210606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Z/9uxSOJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797928816; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xWqX6RH0aGZBnrkq9HNHj1+rs00amC7A+fmjs5ruKnM=;
	b=Z/9uxSOJ1q8J/D9nFHFrtxxoad5F5eH5cmVu5XS42EMEAIx+E2zxhgLltxS9nd4LDBwF7vuT4eeNLJrm8tKd0J3JPg9jX7GfPHetD3CeBdUlIJPApJxn27X79gsFfmhb2Ex3BMLZH/Vcbbyb+i9DS7k6hu9M/ALsdJSZrhG/hVk=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07949702|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00341263-0.00105182-0.995536;FP=12494479776297936591|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kTS8Ksz_1797928814;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTS8Ksz_1797928814 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:40:15 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] clk: scmi: check the parent indices reported by the firmware
Date: Tue, 22 Dec 2026 16:40:14 +0800
Message-ID: <20261222084014.895803-1-liuwb@xiaopeng.com>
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

Each firmware-reported parent index is used as an index into hws[],
which has one entry per clock. An out-of-range parent makes the driver
read outside hws[] and store an invalid pointer.

Skip clocks whose parent list contains an out-of-range index.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 65a8a3dd3b95 ("clk: scmi: Add support for clock {set,get}_parent")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/clk/clk-scmi.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-scmi.c b/drivers/clk/clk-scmi.c
index 1903b4e8442d..120d16c850a9 100644
--- a/drivers/clk/clk-scmi.c
+++ b/drivers/clk/clk-scmi.c
@@ -433,9 +433,25 @@ static int scmi_clocks_probe(struct scmi_device *sdev)
 			if (!sclk->parent_data)
 				return -ENOMEM;
 
+			bool parents_ok = true;
+
 			for (int i = 0; i < sclk->info->num_parents; i++) {
-				sclk->parent_data[i].index = sclk->info->parents[i];
-				sclk->parent_data[i].hw = hws[sclk->info->parents[i]];
+				u32 parent = sclk->info->parents[i];
+
+				if (parent >= count) {
+					dev_err(dev, "invalid parent of clock %d\n", idx);
+					parents_ok = false;
+					break;
+				}
+
+				sclk->parent_data[i].index = parent;
+				sclk->parent_data[i].hw = hws[parent];
+			}
+
+			if (!parents_ok) {
+				devm_kfree(dev, sclk->parent_data);
+				hws[idx] = NULL;
+				continue;
 			}
 		}
 
-- 
2.50.1

