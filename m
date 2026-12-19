Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.237.72.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661475;
	b=wZ9V0FVmmNJgJm364f35si6EZQhUu66MmnGkKX2mk/S3gErVi6yxe9Pt8S0U3mkPH7BJ
	 8goJsqzozxoAX58iTpP2KAXWo9kiWbxZtwmLO73esZgNOuJrWRUc0BYxoTBtWW++UrULP
	 QuiC+d6NAQ5UG14cqW8UytO/NPfARRgKEvmqPisomYCGHs/pHWtLKirePyKk/4EAEoU/Y
	 zAgsSCaF6bJMoMAHZbRPmPVHsJWL/gn+17RLaneSgvmijGa4E0t71qeIMsFjm0p/1jmqa
	 7oaG1xqniR11m1Pf3zskkvexhqNO348qfdsMZBF4Kjbc5ogq7PXjFgtkCx12NE785Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661475;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rnVKirfi41m6vXdlqjOYTxBxURajEg+d2rETByUN1Ws=;
	b=DfI0Cfsfizv4UwhEOYirC4AzJZNl+qDvEaw2WoZUtMwky7vGd6tiwqvtOOpP/gGGXy8N
	 ZpBX6joj6LLgNXFwNVqk0PelN0GafZG1bEw5coZyTIzFo6Gc5rtY+zWz98RyRDd/HFABY
	 OVVilDefTJo+2SBg1VElPduJcE2+RD7bBM1erLD5hrdb/XHLBnYLacpW7smZKzTchUxpT
	 oaJCC0uICFSQI6LBprKYd71NqrS/LjexV+2RotTe1AJDc+wq/py+JbUn9PZ8xD6QPABos
	 awR1tjdz96b1oMqE5HS6Bx+Efz0Z/FaUsr+fLy9Ovu0FDfzn8zhm/yhfQ9rIZevf4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=52.237.72.81
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.237.72.81])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2900606A333;
	Sat, 19 Dec 2026 06:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2900606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=rnVKirfi41m6vXdlqjOYTxBxURajEg+d2rETByUN1Ws=;
	b=6uPg6yl1faVREbQOHU9zQYpnfw1/ddkyQEPl0ue5mUFtFjNMKQ3uiyM8cQ9Onp
	yrziEWS6tPYKVUpThGXFPP2aCbVqns/le+dvaEnb/NC5JQ53XbYtGPYLzuoweHQX
	gjmpCkQYLMhRDwk0dDtQGmdnGfETwqDdQjkjGG0vv1kyc=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkDmLSESIyZrj94DAA--.15939S2;
	Sat, 19 Dec 2026 14:24:19 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Andy Walls <awalls@md.metrocast.net>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
    linux-media@vger.kernel.org,
    stable@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] media: cx18: Free the main control handler on cleanup
Message-ID: <179764594228.5948.15373332085854198585@stu.xidian.edu.cn>
Date: Sat, 19 Dec 2026 10:05:42 +0800
X-CM-TRANSID:BLQMCkDmLSESIyZrj94DAA--.15939S2
X-Coremail-Antispam: 1UD129KBjvJXoW7KF1UXw4UZryrWr18GryfZwb_yoW8AF18pF
	Z0yFWakFW8tFWjgF4DA3W29Fy5Aws3WFWjkw12qwnrZF13Aan5ury8Za4UKw15ArZ7ZFWY
	yFy3tryDuFW5JFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBG14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2jI8I6cxK6x804I0_JrC_JFyl8cAvFVAK0II2c7
	xJM28CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE
	2Ix0cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE
	52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJV
	WUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	M4x0x7Aq67IIx4CEVc8vx2IErcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GF
	1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JU4BT5UUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUMCWslR4FJoAAAsg
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

cx18_init_struct1() initializes cxhdl.hdl with cx2341x_handler_init().
Neither the probe error path nor cx18_remove() frees this handler.
The handler freed on removal belongs to the A/V decoder, and
v4l2_device_unregister() does not release the main handler.

Free cxhdl.hdl on both paths before freeing the cx18 structure so its
controls and hash table do not leak.

Fixes: a75b9be1c2fb ("[media] cx18: Use the control framework")
Cc: stable@vger.kernel.org
Reported-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
Closes: https://lore.kernel.org/linux-media/179742132090.16192.4858346173448053119@stu.xidian.edu.cn/
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/media/pci/cx18/cx18-driver.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/pci/cx18/cx18-driver.c b/drivers/media/pci/cx18/cx18-driver.c
index 214fac7af61e53cbd8149d7f9609d006650d5ab0..d96445a6dde246fdda2018d75930c820c880ce93 100644
--- a/drivers/media/pci/cx18/cx18-driver.c
+++ b/drivers/media/pci/cx18/cx18-driver.c
@@ -1125,6 +1125,7 @@ static int cx18_probe(struct pci_dev *pci_dev,
 err:
 	CX18_ERR("Error %d on initialization\n", retval);
 
+	v4l2_ctrl_handler_free(&cx->cxhdl.hdl);
 	v4l2_device_unregister(&cx->v4l2_dev);
 	kfree(cx);
 	return retval;
@@ -1288,6 +1289,7 @@ static void cx18_remove(struct pci_dev *pci_dev)
 			kfree(cx->vbi.sliced_mpeg_data[i]);
 
 	v4l2_ctrl_handler_free(&cx->av_state.hdl);
+	v4l2_ctrl_handler_free(&cx->cxhdl.hdl);
 
 	CX18_INFO("Removed %s\n", cx->card_name);
 
-- 
2.34.1

