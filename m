Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.50.58.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638922;
	b=IU+N6ZftVpCbZvbmiggpQQckQROxsJnMNvxGN11m+ZSrVUZ1CCAAbhkZ1T7hkOSHaARI
	 lcbTe+15xN4O71WRDfpkRZkqYDllbEM3fJ0nYRzQWpUJ0JGw7tCab2au592nmblI4RYiq
	 If11OrihkgjOeBVHSEPcrVWDTL+ORHX5eXw2lB55h6QDokT+0gDJcwId3zucdgbPkgSvF
	 HQ3QUkdPwX1Yn8DVPTu+KaHeeOE0XxqNlrzxZdXeq7GOrNu+ECnw9b9BwiZ3URD1L3sQG
	 HmEG82bxVx+ZXnhkMgUYA/xcPAhucQEbH+EufbaiLRB7NZleDcuiVPzhk90SlVwM75A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638922;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=;
	b=4ViQjXlwr1Dqan3PbtjjaSZHUejaGN+I5ozI4znjv/AOVlG00I/zAPjCH/DZpFNzLp2i
	 lVORKVGFZzOv+/qVSGbqLAQicht1Q7ye9ke2BwYOOla/YPnkkjnzZ8YBPEiSB1Wvl+V10
	 do7+/rGRogvKESPhG+7+9WRM6SATosR+pmqM82vrZK5f5X1Lf13kzPxvsUqUQnKTSXW1A
	 Dxbaza9A26RglOKdpqu94hPWxXKWRmn1PJa6tVkLGhHBvemAySoLcUjHBkFpUpGX+aQAj
	 Tld4Vo/O3xTg9TqJgipJJssKOSDVsoEa2Kkww6uJb9iGtrMblj3qrrHn3YpUT0Kg9ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linecorp.com;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=KvdBqa6P;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=awXTfU6S;
	arc=none smtp.remote-ip=116.50.58.190
Received: from cluster-m.mailcontrol.com (cluster-m.mailcontrol.com [116.50.58.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2124606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 10:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2124606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linecorp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=KvdBqa6P;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=awXTfU6S
Received: (from mailcontrol@localhost)
	by rly13m.srv.mailcontrol.com (MailControl) with ESMTP id 6B7ALrRj994604
	for stable@vger.kernel.org; Mon, 7 Dec 2026 10:21:53 GMT
Received: from rly13m.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALjQG994339
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Mon, 07 Dec 2026 10:21:53 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly13m.srv.mailcontrol.com (MailControl) id 6B7ALj7M994336
	for stable@vger.kernel.org; Mon, 7 Dec 2026 10:21:45 GMT
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by rly13m-eth0.srv.mailcontrol.com (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALhqg994293
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Mon, 07 Dec 2026 10:21:45 +0000 (UTC)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b588e4bd7fso3999493c88.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 02:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796638903; x=1797243703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=;
        b=KvdBqa6PCYTbHEx0XGYMGhl8iu+YyAz6qL05ZJbx0K/rDbAIBrN4GQVqw7aU5sFcNa
         bxh0v3ytWnFoW2nv4GvgtaZuqrMht5nKS2n46yoO/j2UPiFKrKUjV/GymrSM5lrPem0s
         83ICJppvuF7PZALSR7I9QUYINs7IhmgFGYwuA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638903; x=1797243703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=;
        b=QDxtXs/GUHe9HOhNjDxijwDTxCAYDTLxdJ5C7whyKdt7hG5fJFG4yHqa+Fyq/6qmXZ
         OhyHZC4BtX1b9eh0lZ5njB3IzezH7nk/Vie7LaBIgI60acCTeWwEI7fV91RQ9PbU9NMe
         zwsPtHkDAMRQwoPti5Pk999PwBEiQpc/MdzYpnXzRlZxEedDrYu1/WDzbeG5Es1tICjG
         If3mFjQX7tMeN8CFj+gqpcwEKiWUABsowBIKtDnkSvUElfd8g81OlzeVgznlUXbbrGul
         4tysXjN87VZQkWhSjFag/uuAN0qyZpwgOHEDRMvX/wfbNQV+KywIywS7pKMVp275QmgX
         Qzag==
X-Forwarded-Encrypted: i=1; AL+hErGE8sCL7osv2A4mnDe/WRZMKnSy1qsTrK+UsEFWQ6y+pOTPDwzbeF02HvpGcaIXUA+Mf0hnkCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ryIHdHUBFBom6lCDgOWUR4SAOA5u2f3DwI8RnwvgOE/7dYusl
	jqAzdG99gmoMXoh59XkTaSCDwQSCMQ+d+kDifAihv5gGeM5GTV3vRNvF0HPK75TVCl9HTjth1KO
	cn961KJu0b1MzPOAXUBn1KyNTdQOPSlolsLQn/GYw6Q/lAF3vnSXwrrZ6XJhrrAMbw8242SoTJz
	5hj/vyk+nZ
X-Gm-Gg: AZFdTZeZOiNNXBpgQcGW7zApX2BfdkFluOGzwSFq6hFZJd8XPyooh5g/ZHToLbSCrve
	G1Ln6OsjFLyRCMqak5GZWfyey89J4hGn8dOFQrNxho2hSnUWw4MiO9LadIr2ArTUni1GJ5IggXY
	FCs0X79vqmWUR32ZhGimuUZy6LCvB5L4/jgXq4/2qPi6OSi3jj8MxMqCBw3yHKCkntIVZxJigi5
	zE2Xr/TJ3lpRJJMdGaxo9LFCTiyGbVzji8kU22nXaE1C2IV4M0HvoQ0Ve2cFqlkVwP1hmQ+tjNz
	vKak2o67mSx3vxvhbh1MzpK7ltuId03a9YYzsMhMOVprwkNkYVCFNlFoQY7mxu0RD6ksARZDCg8
	t+pXD14dV9uSGI6vSak2xrRZlJ/CSkBBWPlNHH1z6Snuxap0j59XYIfMdka6aYLY=
X-Received: by 2002:a05:701b:4591:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5d7127a23mr9200153c88.22.1796638903022;
        Mon, 07 Dec 2026 02:21:43 -0800 (PST)
X-Received: by 2002:a05:701b:4591:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5d7127a23mr9200130c88.22.1796638902392;
        Mon, 07 Dec 2026 02:21:42 -0800 (PST)
Received: from [127.0.0.1] ([103.2.246.228])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm33712217c88.2.2026.12.07.02.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:21:42 -0800 (PST)
From: Kenta Akagi <kenta.akagi@linecorp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Date: Mon,  7 Dec 2026 19:21:16 +0900
Message-ID: <20261207102116.70518-2-kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261207102116.70518-1-kenta.akagi@linecorp.com>
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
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
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjYzODkxMzpGUEtleTEucHJpdjoARRn+WEo4CkV127rvYLcTIR/pN/6tKVU478FYwPZt4DC6bLBDixIzt5g0tKt7w+YBqpVLbeazTJBiZnQSSyC3gCZPU6Q37qMGjYwUc14NU2UuYeV+4RfLlheFPcFCYEs/xxDlesYy5yjEGrRRwuunrpj9H0GpzFvAshE4tIOxZj4h2k+P7jgBVLAAfOBTGPIQK5g2x/qexp95bA1Wko8nmBCWbxMppnLF4X2fxMJigBJ/g3MELTOiovv0ynJIWI3wbKy841gspip0WplA0ZXe/z0ESiHy548SvewyKr/2Ig6MVfAWeZiEktwUAqH17IAE4A4mCSdfapXh3zcURsIL
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 74.125.82.71
X-Mailcontrol-Refers-To: 6B7ALjQG994339
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:to:cc:subject:date:message-id:in-reply-to:references:mime-version:content-transfer-encoding; s=fpkey82084-1; bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=; b=awXTfU6SiMDvPR8M5qRKptMwp3bUZDfcWAboYjoXu9D6APx33Bs/9bi/srwCRrWL4fDqJI0Xp2tix6/fghycb2afxyqpiS9ZFzbSPQpbpYbBxVBj5vl/0dxM7dsgMXwnfDXGGUoktApmqIvCXlgpf6fSuGOB4ZxSPb3QsBb7rPdNt4P8L2dSI0pvP3HckEXH2HbmdgxuDibkfu0nvzd7k4mjo0GEy+gR/hpcURd8FwkWpn9HudxXCV1/QCZn7QlrG9Yk9rvjsFYXmpQYHh5rrWWhc00kTcvQnofYuE7kAjTHHWhWR8GEoWN1V9f/PbXgQ1y8zMqNzogaqR4D4oZCfA==

Commit 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating
command buffers") added a command-wide SGL length check before buffer
allocation. The check rejects lengths above NVMET_TCP_MAXH2CDATA,
currently 4 MiB. ICResp MAXH2CDATA only limits the data in each H2CData
PDU; it does not advertise a maximum command transfer size.

However, nvmet-tcp does not provide get_mdts, so Identify Controller
reports MDTS=0 (no maximum transfer size) by default. An initiator can
therefore submit commands transferring more than 4 MiB, which the target
rejects with NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR.

Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.
The existing allocation protection and per-PDU limits are unchanged.

MDTS and MAXH2CDATA describe different limits, but nvmet_tcp_map_data()
also uses NVMET_TCP_MAXH2CDATA as a command-wide allocation limit.
Match the advertised MDTS to this existing limit so initiators avoid
submitting commands that the target rejects.

MDTS enforcement remains a follow-up. Passthrough is unchanged:
nvmet_passthru_override_id_ctrl() may report MDTS > 10, but no failure
has been reproduced.

Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating command buffers")
Reported-by: Alfonso Kuen <gerencia@idkmanager.com>
Link: https://patch.msgid.link/20260829013900.10392-1-gerencia@idkmanager.com/
Cc: stable@vger.kernel.org
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
---
v1: https://lore.kernel.org/linux-nvme/CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com/
No changes from v1, except for the trailers.
---
 drivers/nvme/target/tcp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index b649eb61cb7b..d2c1a91a3352 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -25,6 +25,7 @@
 #include "nvmet.h"
 
 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
+#define NVMET_TCP_MAX_MDTS		10 /* 4 MiB with CAP.MPSMIN == 0 */
 #define NVMET_TCP_MAXH2CDATA		SZ_4M
 #define NVMET_TCP_BACKLOG 128
 
@@ -2302,6 +2303,11 @@ static ssize_t nvmet_tcp_host_port_addr(struct nvmet_ctrl *ctrl,
 			(struct sockaddr *)&queue->sockaddr_peer);
 }
 
+static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
+{
+	return NVMET_TCP_MAX_MDTS;
+}
+
 static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.owner			= THIS_MODULE,
 	.type			= NVMF_TRTYPE_TCP,
@@ -2313,6 +2319,7 @@ static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.install_queue		= nvmet_tcp_install_queue,
 	.disc_traddr		= nvmet_tcp_disc_port_addr,
 	.host_traddr		= nvmet_tcp_host_port_addr,
+	.get_mdts		= nvmet_tcp_get_mdts,
 };
 
 static int __init nvmet_tcp_init(void)
-- 
2.51.2


