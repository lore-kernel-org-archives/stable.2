Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747773;
	b=kuwPGzy83KSwpE9xCAkza+UILqC6z57PE+PNBTKZXOttAmt5l0Xecv3Hnopu+Xq37bMw
	 fTr2ajaJT84StPxePtUOKBerCbw1Ni9znTX89Gf01YJMdtVqI6JmAFPHqwR14fxxmtQyt
	 BUqjI6XuGIFa19p8edxFOY67jh5Mh0tRKygPj05ThNqoCMRLsW/T5Www6dwduQXIMyY9L
	 kouRtsnYwuuIc9jMeZAJ5CP4NerTY6tFnH47PCPRoMpS8xcJBf52pb86atUt8DV75BJ54
	 WXkc8eApUWAHz490MBttCf51retXp24E1qMRMIiwByThhXx3toLtgMc+0hNRfEOJ57Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zKXSaGJ3r3RfK3Yufh8TRqpga7uWsFs1XWqVPWHhpgM=;
	b=iHTXbwGnzZDxqmXswfrHZyUOXt6EJJA9eUxOSWU20eNRi3jA9dAAWJMAhvyUU04XnsTA
	 4iUOfpndMHyJHRb4l/Rvpbmbky4hYL1CXeunV+9WTUFkhJgWcfzaUjcSdahO0E0WHl1ap
	 26SGBuKFL7uvd0KLGnpKzPiV5vAl33amnpzqIiT3v8b1wFStOQk8dEaXpnUmwNHtHI2nX
	 5H4PsPMXS3xMqsB2c16+dtd2xjIaeEy9ERAruAyz9wsc/MN9hX9uTI/L85Cy+Ey6lbyzD
	 GWcPwEaJEbbe2TRyzlg7/LGtA/g8XL3iugcC0RZxvxWyGg/3IQUxH49BNC/tjpSiWOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjyaUTab;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D05606A339
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D05606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjyaUTab
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so5189737d50.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 08:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747772; x=1797352572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKXSaGJ3r3RfK3Yufh8TRqpga7uWsFs1XWqVPWHhpgM=;
        b=OjyaUTabMV2+qHd6lInUmfhqNsI7DQVaptSaoHQ0NckuyptcFTfM3wZowUm5SwnsAm
         9QcEHqp7QQZlYMZqEx8iRiDBWmwMVhmKXmFxQBTts+l9MPKTqfi2nwkM5BJLkkN0r4MS
         +JwL3BmBe/vFqvzaSmINUUWdS5e79DTOEx66TlSS0bgKz1k4OluhRBwCo4jGH/aP0+C8
         IRRBzlUqrqTHLF7mlsL/z2ME2VKkt7l0kqy8QlJz+21cTbt1U9kVxdb81D0Xq0A/Rnj9
         2zV+DZCa3gJNmnWnzOL/U28MgYb/haAnxg+IWqRDr5gKoFJOPYyExqq0dfSuwPtUXvpA
         dG+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747772; x=1797352572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zKXSaGJ3r3RfK3Yufh8TRqpga7uWsFs1XWqVPWHhpgM=;
        b=a1IP0OhgtHrFgLyk7pUiQuK4r1emaKljFLrQa3SakD3Fr7sDcMOISMB39f8IFOUHO/
         s8f7OhgnUl0XF9gml1Z5QKgTPrX9i341CeHAM6rfdyx1rLKuF5Qgw4NRmHZ6Hw1nPjx9
         CegZOvBYQX3yR52MxRn0UjB4ZX6seg8yshzboKELUgDO8/hSpb5MSQGPZD0p9dASrlZy
         ypxqZ/DtnB2juZLx3b6zQ7nQzeJUrplw0qBSYAXPgppi0jP2WrVH2gCxYz160/GPg++X
         gOalxxpjVjEtjnI3y4H/yuUNVlbJiuB4HEvSwj15FEFH37PMZd8TqTLVq+uuX2bMsZti
         VqDA==
X-Forwarded-Encrypted: i=1; AL+hErGVyhyBmRkuNQP+51KhN7rR9rUFYeRAjC3VgsX5ZjeikK1Nji4fDMCZZcNzKQSSPD2TsjGozyY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcdYStaCIIbsS8SkZ1LfBu3RlKLi8TKJ1rdP9J0reqrcQcHc05
	adXpc4ZaVYjYGNQmn8Hzu9vq32F+MjYHKs8vQHpOZvIZgBB80XMjeyNT
X-Gm-Gg: AZFdTZeQNwW7sWFYteE8J0Ol2T973bwN0+rQIZvVyR3ZKQZjPqpYcnOkjXbAcTbzWdR
	LyOZr5eeH2ARZdamKhFC0XANn+NuG71/Sn7u8Kz15KzcVPp94ak8eTid5cGC1HAIkLtmypbDz53
	ziJ1QR2NWnbLeIOF3ZuRYjxco4Il6o6LGOTIfTIJubwliLuySRlnpzCrpboSv+wTcVSJPFJL2FS
	2TKrcZme8utH5+zivmogf4Xhu3Q4gCC2Ca+k8JdSLKEoswdofpBYrkzec0nu0lDmZJhWOpNbu9K
	K9WGcgC0e8vSDVxrVon9wZBX3qMhDvL7m3SdCR8E9fWgmNDHdVaBxydOOBaA7TwUJytmxkceL2f
	dnaXpymRMozVdJh8M5eBzDVrPYmgiTUQOJg4bP335/07rUuLTBI0PjxTHsZ3bqr+CzwrZVbuwXJ
	Abkg9kX4+nf9gD5h0wH+B+go/2ugTB4Murru8MSBbxeORW468C7bJI027PkBA6jYOdtPCwN8bEQ
	wbiPFYCBnP+ZjnBR96NpZ4ZNgjBmgUziyObOLsPQr4JipS3ALkC6ROouaqDHYxDmX2L1eCR3k1+
	1bBlEN43oueUyixGofQIiHHRSzqrfVbnYB6vO40OiINa5FukD5EHXjjaZO+m9w==
X-Received: by 2002:a05:690e:11cd:b0:67e:d925:f584 with SMTP id 956f58d0204a3-67f7245e3bcmr4935821d50.93.1796747771598;
        Tue, 08 Dec 2026 08:36:11 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadd53esm8008d50.13.2026.12.08.08.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:36:11 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: James Widner <jameswidner2@gmail.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] iommufd/selftest: Reject real devices before mock_dev conversion
Date: Tue,  8 Dec 2026 16:36:09 +0000
Message-ID: <20261208163610.1069158-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208011000.GT1074888@ziepe.ca>
References: <20261208011000.GT1074888@ziepe.ca>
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

IOMMU_TEST_OP_DEV_CHECK_CACHE and IOMMU_TEST_OP_TRIGGER_VEVENT resolve a
user-supplied iommufd device ID and convert the resulting struct device to
struct mock_dev without first checking that it belongs to a selftest mock
device.

A real VFIO PCI device embeds struct device in struct pci_dev instead. The
mock-only field accesses then overlap unrelated PCI state. On the tested
x86-64 debug-kernel layout, TRIGGER_VEVENT changed BAR0 metadata from
0xfeb80000-0xfeb9ffff to 0xfeb80000-3.

Reject non-mock devices before either conversion and release the held
iommufd object before returning an error. Use to_mock_dev() after the check
for consistency with the other selftest paths.

The change passed an exact-current full-kernel vulnerable/fixed A/B. The
vulnerable kernel accepted both unsafe paths and reproduced the BAR0
mutation. The patched kernel returned -EINVAL, kept BAR0 intact, retained
VFIO usability, and produced none of the relevant warnings.

This finding, its tests, this fix, and this changelog were prepared with
substantial assistance from language-model-based coding tools.

Fixes: 576ad6eb45d6 ("iommufd/selftest: Add IOMMU_TEST_OP_DEV_CHECK_CACHE test command")
Fixes: b3cc0b7599cc ("iommufd/selftest: Add IOMMU_TEST_OP_TRIGGER_VEVENT for vEVENTQ coverage")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
 drivers/iommu/iommufd/selftest.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/selftest.c
index 25387969ab75..6ca2a1ef9067 100644
--- a/drivers/iommu/iommufd/selftest.c
+++ b/drivers/iommu/iommufd/selftest.c
@@ -1303,7 +1303,11 @@ static int iommufd_test_dev_check_cache(struct iommufd_ucmd *ucmd, u32 idev_id,
 	idev = iommufd_get_device(ucmd, idev_id);
 	if (IS_ERR(idev))
 		return PTR_ERR(idev);
-	mdev = container_of(idev->dev, struct mock_dev, dev);
+	if (!iommufd_selftest_is_mock_dev(idev->dev)) {
+		iommufd_put_object(ucmd->ictx, &idev->obj);
+		return -EINVAL;
+	}
+	mdev = to_mock_dev(idev->dev);
 
 	if (cache_id > MOCK_DEV_CACHE_ID_MAX || mdev->cache[cache_id] != cache)
 		rc = -EINVAL;
@@ -1788,6 +1792,10 @@ static int iommufd_test_trigger_vevent(struct iommufd_ucmd *ucmd,
 	idev = iommufd_get_device(ucmd, cmd->trigger_vevent.dev_id);
 	if (IS_ERR(idev))
 		return PTR_ERR(idev);
+	if (!iommufd_selftest_is_mock_dev(idev->dev)) {
+		iommufd_put_object(ucmd->ictx, &idev->obj);
+		return -EINVAL;
+	}
 	mdev = to_mock_dev(idev->dev);
 
 	down_read(&mdev->viommu_rwsem);
-- 
2.43.0

