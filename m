Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813769;
	b=kkwIHeRyM3j5NlBK6NpoiSCDrYzL9pVdlvb046IijXcFnlMm5KO9DyOQutEJeDzH0kNY
	 HL5OtxtUUU6rvO1NA6epGhTRLSxoaxxOX3lLS03nPNCx2n+XAjZqJugRx2505HMus/2sI
	 Lw60aqH2NGJnhnFPiaHpJQM83EzBie6M1uOcAApO2neq+mBDsDprDT6fvgTQeZ4rrC6o8
	 aretrQfbllvyNlajyJcbtTgpO7MagmghGp5mqV//d/1+UYAEM2+8wQ89jCJ28NophoBto
	 oqPpZEUaztb5sqXZ8eHOF87wa4vxKQpPuOGOaSoCS0+GSMreVpOKFRUkw2xxn89VrZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YHSsnH+BkZdn0TMU6bkiOwGqbYXoMz+glS/26ZwqTac=;
	b=kXC8BxJplwy0qqH/hdw+TCFLv9dXUJyzGOYM/RcHA0ketEtBEj2Tnt2EB6htubZ+Fg/k
	 Wj14TMLATdd9Wl0EJWPKt7YlpWrI5sgiwJ9Oqq/BV9JnBgrunSMfE7ztiL2B9g32yCIV5
	 /06lg7xh9QtZVUoZ8j2WpTkN4gF2lfbw89BXYkCddg56F3CNiR216fE9NQt68jRhhQe8/
	 wLT6j2Em2NngkBMGtGxRyp4YeFfQiU/V+rG4azU4yUgVLGsr1OflchRFuJb9uzgEuV8Rd
	 PE5bCutnYJKHx9eB4b01jqzQQiVJdGB6Sf20+9+OaKiixI+74wDbgycMpymaXtjAeGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQnoXgGK;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33568606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 14:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33568606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQnoXgGK
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so3673061a12.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 06:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813768; x=1799418568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YHSsnH+BkZdn0TMU6bkiOwGqbYXoMz+glS/26ZwqTac=;
        b=iQnoXgGKBK4LD2yQzT7Mec5id0raMEeUQxkweYAaB/iYolr0Zxj7X4nudhKGwpIy7l
         04isvMWwIYgP/u+jpIwQ+vyAOXtv7bT4Q7VZo10L3k/t09xqQU21mBpmpM3dJBcg6hWC
         wPvEv+F1/Dhj4LGpylikMXEqUkbyJMu+R48FtUww2PE7pVp3B2h5Q5tuRXzwwVbI8Pl6
         nI7WW7RvTdBeu88YL59RZSJR78pYEJYhzLVLuyzUPevQ8f7Zmq2JuXPy9x3x1dJIx/9x
         EIU2nbLUWr9JTWURS5FoyiA+CxIKw+7Wh+Hur6FlFh6KL/9IxtIa9hzOjqVfT3MN1lP3
         K41g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813768; x=1799418568;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHSsnH+BkZdn0TMU6bkiOwGqbYXoMz+glS/26ZwqTac=;
        b=tZ6kNRvR3qb5FHg4OrrzWBRzRY6Ci2rSFRlvZmDoOgyP3B/RtdEokloQK/39d6Nlup
         zsB2Jc3Fh4Od8xA1Co11bvE1bLI+kiSXMCHa2Og11UnAgC163vpBocRLYGgiAWdLlvwQ
         WB019MV6kM5TJZ5i+SOI12a1uxunkenTLnlMSKK8SddN8lmQflBd5QRi59x9cDkCHdDG
         M53tSpt9u+6ZUUWf5uUXXFXtu0C9UWQasa2W+g8pr69B6aIh9z2zuip/Td/t9sT4lMXk
         UMaDQ/dE2TwkDmnvXCmCDAX+AQ4C3/4LV6LIsgIiHHtV78rlik4i9B7mbl8Bf7jAseeJ
         EuZQ==
X-Forwarded-Encrypted: i=1; AL+hErF5nxbH9OeR2yrZ4fDXhVmlogRYS/QrXXGtDZqFcO25fqgVC1+71aQCqI/7YPVC7kxwsg6KW4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3vCVIwio0g1UQpFoth3iAKcY9iQpfMP2hPqRnrJz2zWIL5p5t
	Ft/YOCEqfeem6PmdTcUhwroeUqfeepcT2ALnIyC+YIAMsu34Tc8eL2Ug
X-Gm-Gg: AZFdTZe/+f628Y1I4phH6QcobpS5GrF3Ol8nmgAKJoKitgNAQXlTZIC3ml6biW27B9A
	pGhw1A8/IUwsB2tXEM/R0xl/9qFlxcaEo73CCHQeo9bReoicrHm0t6g6GMZ960TyiHDxnFI5hq7
	LCi/7iZC4Yn/JlUejPgdfCipH5FrXsF2UtnKhiyEoBiCIGs+M2qbiArXW2w3FrMTRbGB8GVlLgT
	EUUBX7dIatkZhl2fdQfUT3X8oXO5P2RHMYqhQ2gSV56GmPqjq56sCo7xIvi2fBbp2YjYTWEP997
	rzfzbioW48iJEyDSlQiNTKnCkyvr9X/QyWTZ2guDAymLLpSYkchZ1vzQ6+ibxkrt0wjKabSm1QU
	W9hD9Or6EsJwHpXY05TqNEIL5JO6FCi9ZfG0MzbKTcoVbfyagsutv/yB2fF275O2csJ2ryB10YB
	oWW+hPChkna7/0pVykuAToeli+YII7tDRQmzeQmn6G18rP8kgbAfSsntDwRULewwgNuaAoaRk/T
	rn7vBK5wrgMS7DIpPdLB3oY4JjpNc/14mEtVEz5q6PJkTGGgk1F1qxeMt8AgNSPz/1zXSH5al70
	xZzB6ac5I1bfjgzhVKLCxCB4Cg/H8Nj/0T4/EkSwP3bLJAZQzup1vBbshq+sunkg0Fnf3izDwWN
	oEJOo8w==
X-Received: by 2002:a17:90b:5903:b0:3bb:e710:32f7 with SMTP id 98e67ed59e1d1-3bc210545c4mr19307698a91.38.1798813768420;
        Fri, 01 Jan 2027 06:29:28 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm20078805a91.7.2027.01.01.06.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:29:28 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: kuba@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	vladimir.oltean@nxp.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH net] netdevsim: fix NULL pointer dereference in nsim_get_ts_info() on VF ports
Date: Fri,  1 Jan 2027 14:29:12 +0000
Message-ID: <20270101142912.894178-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

nsim_init_netdevsim() creates the mock PHC for PF ports only, but VF
ports use the same ethtool_ops. Querying the timestamping information of
a VF netdev passes a NULL ns->phc to mock_phc_index():

  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  pc : mock_phc_index+0x28/0x58
  lr : nsim_get_ts_info+0x3c/0x98

Any user can trigger this once a VF netdev exists. Leave phc_index at -1,
as initialised by the ethtool core, if there is no PHC.

Reproducer, with CONFIG_PTP_1588_CLOCK_MOCK enabled:

  echo "1 1" > /sys/bus/netdevsim/new_device
  echo 1 > /sys/bus/netdevsim/devices/netdevsim1/sriov_numvfs
  devlink dev eswitch set netdevsim/netdevsim1 mode switchdev
  ethtool -T <VF netdev>

Found by reading the code. Reproduced on an arm64 KASAN kernel under
QEMU without kernel modifications or error injection. With this change,
the same steps report no PHC on the VF and PHC 0 on the PF. Selftests
were not run.

Fixes: b63e78fca889 ("net: netdevsim: use mock PHC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Setup: net a3aa9c4fb370, arm64 QEMU, KASAN, NETDEVSIM and
    PTP_1588_CLOCK_MOCK built in, VF created with the commit message steps.
    eth0 is the PF, eth1 the VF. ethtool on the VF ran as uid 1000.
    
    1) Bug exists (unpatched):
        # ethtool -T eth0
        PTP Hardware Clock: 0
        $ ethtool -T eth1
        KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
        Internal error: Oops: 0000000096000004 [#1]  SMP
        CPU: 1 UID: 1000 PID: 66 Comm: ethtool Not tainted 7.4.0+ #34
        pc : mock_phc_index+0x28/0x58
        lr : nsim_get_ts_info+0x3c/0x98
        Call trace:
         mock_phc_index+0x28/0x58 (P)
         nsim_get_ts_info+0x3c/0x98
         __ethtool_get_ts_info+0x334/0x830
         tsinfo_prepare_data+0x174/0x240
         ethnl_default_doit+0x414/0x1070
    
    2) Root cause: ns->phc is set only in nsim_init_netdevsim() (PF).
    nsim_init_netdevsim_vf() leaves it NULL, and nsim_get_ts_info(), reached
    through the ethtool_ops shared by both, passes it to mock_phc_index().
    
    3) Bug fixed (same steps, this patch applied):
        # ethtool -T eth0
        PTP Hardware Clock: 0
        $ ethtool -T eth1
        PTP Hardware Clock: none
        (exit status 0, no KASAN report or oops)
    
    Not covered: other architectures, selftests.

 drivers/net/netdevsim/ethtool.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/netdevsim/ethtool.c b/drivers/net/netdevsim/ethtool.c
index 3d65be44a04e..28afb004a6ec 100644
--- a/drivers/net/netdevsim/ethtool.c
+++ b/drivers/net/netdevsim/ethtool.c
@@ -202,7 +202,8 @@ static int nsim_get_ts_info(struct net_device *dev,
 {
 	struct netdevsim *ns = netdev_priv(dev);
 
-	info->phc_index = mock_phc_index(ns->phc);
+	if (ns->phc)
+		info->phc_index = mock_phc_index(ns->phc);
 
 	return 0;
 }
-- 
2.43.0

