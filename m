Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953797;
	b=Q1zIbpAznSreKur3gCLzWcSxueY5d4VRDVJnj/CS1+R7jZj+drpEE0/cqYGjGQWd3/rP
	 ML7PHurwk9Vr0QaMkXJ/Nyfa/Zfny8aDfXvJteT/NeOwv1xdc9TTyTKYmnOSQKXOE/vz0
	 9wp1V1dmiN/bUf5yMQdcn+adZh6O5Fk7D/aahFnvpZqlzRfFJ1L5piLOOcqFSh3TjrBzt
	 vP3lYIAIvdaaMiQqbnLCZuvzR5XomY8Md6/DX2LPqZ7m7WH+ZmHL4WJ9oNpZbSwePo3Yd
	 hSbHddJRpeKnrEgpMp2qYnvobFg3D83a4DuWQoDJvhrcc7+C8h32ElcoJUlKckmjfSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vu9XKqDp0LP6uGK5xUuP361pu1vusz2m9ncOjKVpz3M=;
	b=dflky95qXz+zPC2O9QmOl+Kc1FfNEF0svfj2AGmDGQOZ7UckmwIskOFjl4WlGfcs4z87
	 q/Rh5/6s6EyobiZEwrLO0oK5sZxubB2VYYaGEAu4laPM0RK0mlvH7pR4EHxKLl+zeJs6c
	 8mhPuOB712kOujs86lxpumon/oQUbWlEmSz/ykLUm1hbVaUC4SRUZ7mN4OQDEKM6KmCPO
	 CF66VNmeywq2Yx+ZWyQt8lii9Gm5i5Gy3Ws2CZWDH/qDOCf+AJkxJ1panxpqNlLNdVfeL
	 we+dbOBaM9bb6Y7Zw3CmNuQoEPYK54fDuDccFbTeIGCyUGggPSwxV8OcaIkJ1oOW8rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGMOIpfS;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAD1606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGMOIpfS
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so292723eec.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953796; x=1797558596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vu9XKqDp0LP6uGK5xUuP361pu1vusz2m9ncOjKVpz3M=;
        b=VGMOIpfSI6rMIlm8glV37a/+YYlTm0YTA1HxnDGe8J+vVZTbV+knxyUEn6/xFZXlZy
         DBbGdS+XMxDx0zFuyzlAM36bB9l6kRxV3ZPIrhxHrXfVxavwOe9d4drgLxXvtS2uY2iM
         VMgJMatZlr6O3Ok4Nkg5rBRxcRyIjnHjwbSbDiucXOB005EKz6hz6cbdSXlzwa3xkf0Q
         W7vyW/ejuh268xW5SZiuwzbIOggNdatvZ7Ji/qvJp2dQfFBVD1PqWypUHBCuw8prunnx
         6O++PUd6iBmAuQkM+b0riKSI66pn+9odLT5oFj2SZltFVB2B5xvlNWECa34rt87jyBUH
         g05w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953796; x=1797558596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vu9XKqDp0LP6uGK5xUuP361pu1vusz2m9ncOjKVpz3M=;
        b=JEXGzRhOw3eyY+UTS0FQUmuqIjMuDEwIrEY5r5fschpK8ufYnxVjUMLx+FIne6H0Jc
         CHg7HE85ipTzitxaziJkfxjCxYeaEf1bNSFHODdaIxU3X5IfsiQpLTEWvB5lZM+/bwgx
         8aQLqeUsdspgyK2JHjnNKDCJtV5cZAUn2VMxCs0M0DzsFyclYUo+qI3itAasESIayxdI
         qJxMahh2YaigBIORzHnbb/MPPgoWMvNElkHgdNK8tmXoiAxoxiaxfp8FmexEqDQvO1vX
         Fs6qHDMDfl7+8kK7gpsc6LKGPu6SzswWnvNhx1ezIbZ8bJornWnT1W7jSz3cT4kbprhh
         /zXg==
X-Forwarded-Encrypted: i=1; AL+hErEqh35xt9f5Fd5o5AGQI2aSbCLplo/QplYuRfI4aUIGY+bJPO7GHjwRje4PiQFnwtYVTAwmnW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2sTimlu/lB2h7lxR/KF9xDkSVtSCPT27F/ytvAClXQ2mlFG0c
	4OZlExeJrHDGmusOs3vj9jADvffug1ymMgTE1ZDnLhcDomTnUr9vOVyG
X-Gm-Gg: AZFdTZdtEXRlp5WVG1y1B8nhkikrO7k8d4mBSLKhup5C/Tpzoda2oTJ4h6cMHxBpISF
	6HR78tnOaBd3+vdxwWhQlF3ctEN1CdbmcPzpsO8Ray1QGdpbYVWmrWC7FlokS936m4W7HUV5cIO
	7XmebOSQa0HJqUenJhAdydHiRMY1FzST6Zun1o0mSLGzqQfRHZ3S61r7QwbAiZzUBDetQDk5TrT
	RukGa6pmN7KZ5FFPQNqXss8+KbSfeRPwj5h+jm2/MwN8WZRvpt2Pk/aGj8pNoDiT/6aizVhFGOM
	Lxj5Hk5AsufwAAIwxIlw7z1nCnIz2rKHr8veXFuaGuiF0vqV9lYM1ZwjYCR+iebMWvapXpWUUpO
	cm9L9qeP8TaDc+pMPalD50eAOUfvj/5/F2XX+HmVOdW7vEaOBu+Qm5S7qeiy8EP3RnKa93qnybw
	HwOt8ATeZMF4KlKEi2MDBeVQeGrDjbpdAmCCV33f8+4EeQcS7JohRhynluWSZqMXehOLroykIKN
	StwryWQCxXECWHorZfnRrV6pgol0ulAG3IyCKY3vHGfT33x/oszLfwr9MvANAGu7drZzNGgEBZb
	jBRNTR1B577QafUpj0aYQxXJFLWb5Gpmp8A6
X-Received: by 2002:a05:693c:2d81:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-389e34ddb72mr986310eec.3.1796953795593;
        Thu, 10 Dec 2026 17:49:55 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm808354eec.2.2026.12.10.17.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:55 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless 1/2] wifi: mt76: mt7996: synchronize HIF2 index and list removal
Date: Thu, 10 Dec 2026 17:49:46 -0800
Message-ID: <20261211014947.2958579-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014947.2958579-1-yyh94306@gmail.com>
References: <20261211014947.2958579-1-yyh94306@gmail.com>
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

hif_idx is incremented without holding hif_lock (and read back unsafely
afterward) and mt7996_hif_remove() calls list_del(&hif->list) without
holding hif_lock, racing against concurrent HIF2 probes and
mt7996_pci_get_hif2() lookups.

Protect hif_idx allocation (capturing the local idx) and list removal
with hif_lock.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/pci.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
index a7c23b33..70343f5a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
@@ -64,8 +64,11 @@ static void mt7996_put_hif2(struct mt7996_hif *hif)
 static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
 {
 	struct pci_dev *tmp_pdev;
+	u32 idx;
 
-	hif_idx++;
+	spin_lock_bh(&hif_lock);
+	idx = ++hif_idx;
+	spin_unlock_bh(&hif_lock);
 
 	tmp_pdev = pci_get_device(PCI_VENDOR_ID_MEDIATEK, MT7996_DEVICE_ID_2, NULL);
 	if (!tmp_pdev)
@@ -76,10 +79,10 @@ static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
 		return NULL;
 	pci_dev_put(tmp_pdev);
 
-	writel(hif_idx | MT_PCIE_RECOG_ID_SEM,
+	writel(idx | MT_PCIE_RECOG_ID_SEM,
 	       pcim_iomap_table(pdev)[0] + MT_PCIE_RECOG_ID);
 
-	return mt7996_pci_get_hif2(hif_idx);
+	return mt7996_pci_get_hif2(idx);
 }
 
 static int mt7996_pci_hif2_probe(struct pci_dev *pdev)
@@ -233,7 +236,9 @@ static void mt7996_hif_remove(struct pci_dev *pdev)
 {
 	struct mt7996_hif *hif = pci_get_drvdata(pdev);
 
+	spin_lock_bh(&hif_lock);
 	list_del(&hif->list);
+	spin_unlock_bh(&hif_lock);
 }
 
 static void mt7996_pci_remove(struct pci_dev *pdev)
-- 
2.43.0

