Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249943;
	b=HKn32j8Vfl6sFqjX9sP9c+FkR8WwNZ/48BjPCCruNX0JHnHLS+FUXmNqrbiuzYN3yu5j
	 0yGfovB7T/e8LuZxhyczJgshefX5gpukVf4dc3Gj3AMscHO64CXtrAQRzLbxNelo5g2vt
	 4qupnUGwkG25CcqmXz2VSe8jHDvFmlsu/v5oMLTvI2AFkqUGUtc4BDehNJBe75C60UAP/
	 BCOqxuRn6NCD09EE3ddM+8ox90sXbKgHL0OQW4ZB1rZ/FFdrKOpJVyeQeSjhDz5oIOCJG
	 uMIsjdYDuFl838e9Gx0Q/kYQwntrdsPykCNNQO037qeLJONOuVm9MJIcy7wqeifM5Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249943;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=wPSUyltlRRGfZVX6gODK2APCfHJIulsGn8tXdA0Ot3g=;
	b=neH+a2KZCGZ+TFaWrxemYgQ3VRTWrgJYJm9y27/tYSlm1t4r4dAdHEutSPfiVVyebDoi
	 HYms0k8m8WV48il5R8N1Ikfla0holbJrt0q1qKGwk5fNM7nYfGy3BlfK/N7L/6YPRhAyC
	 JAOIvQlL8gMoOfo/6G4osWG3yPo8ud0NLK76waBi580fLFd9xakmTRTjb2G5MqRUsvmHR
	 SKa2p9FdDeeWyvuFYIjP6uZnRoSXmCNtYlQWEwULiri/fLzpGQ0Mv3fyyR9cT/ZBSt48G
	 +1Peqz62Qv5ws0j1LQU6vKQjzmt4olzKy3hMleo1epxRIJWxgBefRVjeov7hGAv8WQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZW9+bxiP;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2980F606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2980F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZW9+bxiP
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=wPSUyltlRRGfZVX6gODK2APCfHJIulsGn8tXdA0Ot3g=;
	b=ZW9+bxiPGoAYNBkIfAthbFxtudokec6L0Cd+24WZc/ZuKDz8vUrWaSTJhoTtXsdQK3rtxJRv/
	WJkmcM5x8qxqFckjKrxGXGaXELdgj6puaeKJu3xQIiwPeKEzCFzRgoUR6frYcvpg2n8o7UGn946
	TFpHbwMH8mbu5KDFd/cfPpA=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jnzNz4F1JzKm91;
	Mon, 14 Dec 2026 20:04:03 +0800 (CST)
Received: from dggpemr200001.china.huawei.com (unknown [7.185.36.96])
	by mail.maildlp.com (Postfix) with ESMTPS id 30ED84055B;
	Mon, 14 Dec 2026 20:05:36 +0800 (CST)
Received: from huawei.com (10.50.85.155) by dggpemr200001.china.huawei.com
 (7.185.36.96) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:05:35 +0800
From: Ran Hongyun <ranhongyun1@huawei.com>
To: <cve@kernel.org>
CC: Christian Brauner <brauner@kernel.org>, Al Viro <viro@zeniv.linux.org.uk>,
	"Eric W . Biederman" <ebiederm@xmission.com>, <stable@vger.kernel.org>,
	<yangerkun@huawei.com>, <chengzhihao1@huawei.com>,
	<chengzhihao@huaweicloud.com>, <ranhongyun1@huawei.com>, <wozizhi@huawei.com>
Subject: [CVE-2026-98980] Request to reject: fix reverted in mainline
Date: Mon, 14 Dec 2026 19:55:05 +0800
Message-ID: <20261214115505.3446374-1-ranhongyun1@huawei.com>
X-Mailer: git-send-email 2.52.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 dggpemr200001.china.huawei.com (7.185.36.96)

Hi Linux kernel CVE team,

CVE-2026-98980 points to this fix:

  8189ab688f5a "namei: don't reveal overmounted entries in refwalk"
  Fixes: 8ed936b5671b ("vfs: Lazily remove mounts on unlinked files and directories.")

The fix has since been reverted in mainline:

  214897acc8c2 Revert "namei: don't reveal overmounted entries in refwalk"

with the rationale:

  "This bug class is bigger than can be fixed with this simple patch.
   Back out of it and give us some time to fix this properly."

Both are in v7.3, so the fix was only ever in v7.3-rc7 and never active in any
released supported tree; the CVE's fix reference is therefore stale. Please
move CVE-2026-98980 to REJECTED via the CNA remediation process, or, if the
issue is still a valid security bug, tell us so it can be re-pointed to the
eventual proper fix.

Thanks,
Ran Hongyun
