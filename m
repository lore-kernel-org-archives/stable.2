Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369532;
	b=LJlwT7xR8wEo4DZLilDRVQG1g6CZBZjzGOkERDJr1Br+nhFAJ/4Xy8XY6hQvXMlZqfgQ
	 6ixfVNl3ei4qM8goOMsgtUYyuvJ7MrKV7ghzwzyJzXW95VvIBESau9bkhx7UnSdjsyP7J
	 kdCDHbJx7VpDrIiU21NdD/PNQimONVMIVPHKpwgaa/5Esgm4nE4adKg5Tro+tWUfYXh4H
	 kcbpxfw8NC/Qtawr5+NpRg9DPAnwE2MAo5rI/Td8gzh49xMYMkT73QVG+Q8aeuHm35cVA
	 r3LDd8ZQ/uiXsFBGusyy4nxBUlLOdBjgpGvL9JxjG1ERhY7Ir1irXq6gXvM6l/kXBtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369532;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jA2xb5p4Wg7bgMjLSDxbs2GtQRmyq/iXyGLfoixr8l0=;
	b=wrGZNMfbCnUrNJLkd7b3C4KFiOaU/Ik0C/SRi1NXOHlgxhfPFMhpMnfjCuVrlOh7g3u3
	 608XN+X9vqZEHUDgtUVNVHFWH02ahoXAMz+VmiDUOFMH2TOLcka+Wi6ww3uDEfNL0Yiy8
	 tmhxY5Co2w3zo6W3nqzFJlnEXllhCUY8G704nSyq3M2H/F1RKFDA4vhxzi4fRB294ljm9
	 tGe6ZU/bYv0hiat6w1PbC8JRlWNlF+kpCKXs48VUe/EJ+Fqz36erGj0L3bb7aHn/YVi4N
	 JfTtnEPyxJkDRcPf1V9PMYZrcJvk/1D37ri2ZZKH47VbDEp7YETXmIKdQosBckvU61A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 779B9606A32C;
	Fri,  4 Dec 2026 07:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 779B9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=jA2xb5p4Wg
	7bgMjLSDxbs2GtQRmyq/iXyGLfoixr8l0=; b=ySoqGNjFa5wV7DxgHBPdDU16m9
	oyBEPVhmdCxk1Jisq34wY/7v1LxRC6D/kEETGiNUY4RUdH3hzh2SfUzAMNDXKhi7
	Dz47gqr/nFylw7p0e4kQ+NPX1w5dHCI0WS4mhY1vHzJqRZzZ4VH8d8S8np3flNgY
	masy5cXZO4F9mH6Xc=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkCGzQJobBJr82SKAg--.25214S2;
	Fri, 04 Dec 2026 15:31:53 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
	Bradford Love <brad@nextdimension.cc>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH 0/2] media: fix two DVBSky frontend teardown crashes
Date: Fri,  4 Dec 2026 15:31:49 +0800
Message-Id: <20261204073151.9330-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BLQMCkCGzQJobBJr82SKAg--.25214S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Xr4DJF4fCFW8Cw4ruw13twb_yoWDWwb_u3
	95Jw1DZw4vqa1aka9FyF4jk3yUJFWDX34ktF1DtF1UArW8XFn8Zr1vvr1rGa4xGFWjkF98
	K3Z5Xr1ru3W2kjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbV8YjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwCY1x0262kKe7AKxVWUAVWUtwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJV
	W8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF
	1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6x
	IIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvE
	x4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvj
	DU0xZFpf9x07j5ID7UUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgURD2sRiE1fzQACs2

This series fixes two independent crashes that show up on DVBSky S960
hardware when the frontend is torn down.

Patch 1 fixes the dvbsky frontend attach error paths. When the tuner or
CI attach fails, the driver releases the demodulator i2c client but
leaves adap->fe[0] and the client pointer in the private data. The
dvb-usb-v2 core then calls dvb_frontend_detach() on the released
frontend, and the probe error path releases the same client again from
dvbsky_frontend_detach().

Patch 2 rejects the 3103C chip id unless the device was bound through
the m88ds3103c id. Other bindings do not create the auxiliary dt i2c
client that m88ds3103_sleep() uses when it stops the frontend thread.

YuanZhe Liu (2):
  media: dvbsky: fix frontend attach error paths
  media: m88ds3103: reject 3103C chip id for other bindings

 drivers/media/dvb-frontends/m88ds3103.c |  9 ++++++++-
 drivers/media/usb/dvb-usb-v2/dvbsky.c   | 16 ++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)

-- 
2.34.1

