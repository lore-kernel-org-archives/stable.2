Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=116.50.60.190
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796293963;
	b=LJI8W1HEEKcB79uVhSct996tLBugiPt42H68PhuWnqFdKp8P68wwI8JY2Ct2KPALaLh2
	 sVLwM21/4hU0iVtVcWydmSW4QZ4n619HPHbNUJYXhBzqEyCFihr4MfWaferp6k2q6P36O
	 6gfTjXFuBYw8nGefXuHFIZFCrTof3m1VJN0lUO5CjsHSPru8PERShHBmdTUSNp7kS8Bmz
	 noq88AIN4lKPIaO+p8uGyMhm3w50TOFYQxIr5jXsZxcpcs9dIXVTzD0vD3Te1haz/fiFS
	 qWEEQk6n3ZpsVbbcWMpr7+AoroMUYpc54587KTMmqAnJ4YmkGMdFEvHIjz02q2zcqUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293963;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=;
	b=oLi4KPLgrtu2XJaSY3DkuJkrq0QKzi1XdFzlo83hyRF5GTzk2iEIFYK9+NxpcBhnlPvK
	 Y87tcXTGd8JUO9WbaMvB/thNWtwi025F1p8CKOgtHfHI2slFd3sEmRScyD70XCMeOhmZ3
	 VyPLhXL4+ON3XFamiyeicMOdkUcQLTrZqczcNDUh1Fhxaarc9Oxe7+cmBh8bmUA9elHQ6
	 5vh9Lmcv2p9VTxSJebl2pwjbrQT2BhvVCnfdnuSZw4ssKDJrA53t72mmsc4j4s14K0sw2
	 UF/aMmQ2ezetQB0KcjvHjUUccKv+kfl6dNXpv9Ok72a3yn6DYLNAta3iZKfxCGdojIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linecorp.com;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=ijoiS0I0;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=KeTXxaRW;
	arc=fail smtp.remote-ip=116.50.60.190
Received: from cluster-r.mailcontrol.com (cluster-r.mailcontrol.com [116.50.60.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5501606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5501606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linecorp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=ijoiS0I0;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=KeTXxaRW
Received: (from mailcontrol@localhost)
	by rly06r.srv.mailcontrol.com (MailControl) with ESMTP id 6B3AWYMn185161
	for stable@vger.kernel.org; Thu, 3 Dec 2026 10:32:34 GMT
Received: from rly06r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3AWRrr183750
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Thu, 03 Dec 2026 10:32:34 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly06r.srv.mailcontrol.com (MailControl) id 6B3AWROl183742
	for stable@vger.kernel.org; Thu, 3 Dec 2026 10:32:27 GMT
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by [10.82.0.116] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3AWPVK183602
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Thu, 03 Dec 2026 10:32:27 +0000 (UTC)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so13994052a12.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:32:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293945; cv=none;
        d=google.com; s=arc-20260327;
        b=Pzx3xIuhkB5/3kZ5OvAPP5ODePx1XQE5TAH58o94I9f0TEw9hdDg2T4axmpNWOOfXd
         c/7wgVCd6nL3anVmmuLbZEEosGt9kGttUKnX9r+l9ZhT508H7qpXeNSbfLv3i73MauDa
         jzQzAw429J18CH8soaehmKR8holOmR8VeUDV22W3iGmv3hTrxtgD/92vyrSyx9V4NfBN
         0KR1hlw0Bby2CvuX6tjbQ6rq/ke3YL4bDDNpD+OG/KpEanFLGdgL7Up+LARQbMsO4kxs
         0o+K2D+e1SH6gqrWBdrIvy5oE7DMCbNaUzhKCoonjmTWsGJDZM1I8mUpmhseyBa/fEQm
         99cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=;
        fh=QF/nBnH2AMjo9a7rIhNWR5B2cCaebaVDh8byNP/b1e0=;
        b=TrkMdLgjSwDSRQ5M6FrH+wG2a/ARP4eMWNYy1dbFDwKXOP2jPMU4jjyuA2wb8WyS5c
         mMRcsgxp7iu7QypIa87NTS4U5x9ByhU914VkIXq1UfhtYxUrmrRTH7D2jh6F1PJqi3xH
         ImnlvHj9sbX+guUWUhvYICgx4c9Myc1v+i6mqmFv90l48EuSZKeUznW48yx9oT2x2+Qh
         h1wEugSCmCtua4vHKqKZT0JKE6tpbppKo0OdoHH0PT2ysv56F0JWCYsPCNO0Y3AbIf2x
         p2nqLPDkMWhz422dADgqyEYNzBFrG7C1z+tBYab43HFNTxyw3lnARGoG9vVmzN0VM534
         +Dkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796293945; x=1796898745; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=;
        b=ijoiS0I0YQzo44Ryc1GK644r74bEuwFtmBdaDYOS7QxqjSQFx+jRbYgvS2N3o6F21h
         m6uGnahY1Z1/MiJV5HOh4yrg9p3xXTcLB17WD3Lq80q5CEtsLbddp6yYg3sx0YOQtxzL
         Bg/Dta9N+7794/fb49Uk2i5HieAm9wnjvHwGE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293945; x=1796898745;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=;
        b=2gjsFso4DZ8dQkE/xl7US/9bAmwC6eyOv8Smn6XT5vJoRL8AioKYQf9+d59sGWM++n
         9I5duFbaHrS+w2pqdOxnMHk7FyxAfnpYtYEAbnzR5FrVdGb3Orhmo7Ai+US16dj/KXxz
         nNX213dH14pcVLU37eXb4eUy5wycU3QQcf2FdtTP6Dvw7it2PwEn+TwQHzndHcNXa4KZ
         xRUvajSDIaG2K/vsLMhCK+3euoZ51hIF0blBHC89Rag3T1Y9/PiEHc6qcZjPe5vLta1O
         Lg3d9Qm0T0pXG0Cf/f0bg0ZGIpS4u+L9eASDYo5y50/lZnxPIhlNxmJ16q4PrEOp2YaD
         WUEQ==
X-Forwarded-Encrypted: i=1; AL+hErHflDarJsBqvgX50MPCYkqtKV2U31qoeLCa7dUuL2aCrLof9CjomElWZcNZwC4Xh3y2qe2FtZQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hx2Ug3XDc0HyxfdW573x3eOb8JIPRcaqatvvKkmyZVHOIVh/W
	skLT3iWVxe8JyZJcaONOWCRGXtIb0rN3YqfatJsrshsk7HLEV40V1H0PyAfno2Ij8cqw2Asv+U7
	idVAP4fgGFL9odlMbnq+PS7tmHKDiUU5hSIZcwU0iyAxgpcpJ/0RfaxnyFIXVPHvzj09Jag7EVp
	KGWZevBdRT9ziQL8i9Xe243KohHiWUwurzJV4Nun0t6gvPVDKdFTNbPxEet7M=
X-Gm-Gg: AZFdTZf63mh2fhOsh932FW8QhBz0vvWsQ4naqLijIiBgHfE6Px93W31A6WIb7K18Axm
	Xse7kTatbM98/KnN/+Za6t1u1903JfD28JihfsJ3qOXww46XJ0qClZwI4WLAIY+3f18v5BIzhMk
	I3H9TGx/vXHKRfWBfYwAL0lDPlQMJFG9isC/uqMqdWqz17RRbqAKsZcuPM
X-Received: by 2002:a17:903:1c3:b0:2f0:41c7:9a3c with SMTP id d9443c01a7336-2f041c7b2ebmr465593495ad.8.1796293944826;
        Thu, 03 Dec 2026 02:32:24 -0800 (PST)
X-Received: by 2002:a17:903:1c3:b0:2f0:41c7:9a3c with SMTP id
 d9443c01a7336-2f041c7b2ebmr465593265ad.8.1796293944461; Thu, 03 Dec 2026
 02:32:24 -0800 (PST)
Received: from 345703897596 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 02:32:24 -0800
From: Kenta Akagi <kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
References: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 02:32:24 -0800
X-Gm-Features: Aa3M54p5TbcZ5X6XhE8WfscIdMbk0794bFEMm_LZ0TbN2B0JhIIwa9_ukMhHVUY
Message-ID: <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
Subject: [PATCH 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjI5Mzk1NDpGUEtleTEucHJpdjrQUxKn4QtyA46Sd02/Eh8IKhUmPav9VlqOzHcflCUkvVKgM7bv3mW3Ac36OCGzcgmgGnH4wXM+YJrKbqm4Hznvyz2WO3ly67EOm+LVRGZ0lrCJ/ofVSL+88voAQc3DCGrvW1lTkpsPT5bZquEP4TxSd/BfsXlR/wz1RSVATltfyR0PsUvSzayRokpGMgD4VTm8/SVW6lGbzWGYsivzzWQPyJiqvnZ/wku5JChuROcmjl56bxpn8Y9UR1HohD1wGKxqua2ygo0pzkDtydtxnuAAMlCTWaxPRtHLhcJpsKJkV6P9xJUqrv839ZGtwm2bpTJA3ci+4BMoUzOuK6jF5yYB
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.215.197
X-Mailcontrol-Refers-To: 6B3AWRrr183750
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:in-reply-to:references:mime-version:date:message-id:subject:to:cc:content-type; s=fpkey82084-1; bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=; b=KeTXxaRWIS+LnXHqSVRO5yXXbo5KxI8D4fQcM8Up+HB2uOJFnnXiUdz/S9Vt7JBZEzHDn+w7Ffp/xJ/pwTZeKUDSVMLKlk9IzAfzVnb6XVSsk7R+be2WwkRh9ezPMPmVi+EkA8nqAlrV9gYnmD6DuYOwA4UK6vczu0twRaH9TV+RIlQ82+aE4CEqhsr+7aiTlsPQ5WD37YouJShORLqzCnwrVYaaXLCEsPLLR03HnsA4p+HdQitOkp30JNtQ92E8QJKu7yacbhYUCQ4FaloAVe6YotqALx20NIxOwCfsZ3kEIM5EB9vofht5j2yND4Dch8RY7xSccMBRJiXJnA7fyw==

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

Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before
allocating command buffers")
Reported-by: Alfonso Kuen <gerencia@idkmanager.com>
Link: https://lore.kernel.org/linux-nvme/20260829013900.10392-1-gerencia@idkmanager.com/
Cc: stable@vger.kernel.org
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
---
 drivers/nvme/target/tcp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index c70804efb853..6507ebc3b5ac 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -24,6 +24,7 @@
 #include "nvmet.h"

 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
+#define NVMET_TCP_MAX_MDTS		10 /* 4 MiB with CAP.MPSMIN == 0 */
 #define NVMET_TCP_MAXH2CDATA		0x400000 /* 4 MiB arbitrary limit */
 #define NVMET_TCP_BACKLOG 128

@@ -2301,6 +2302,11 @@ static ssize_t nvmet_tcp_host_port_addr(struct
nvmet_ctrl *ctrl,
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
@@ -2312,6 +2318,7 @@ static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.install_queue		= nvmet_tcp_install_queue,
 	.disc_traddr		= nvmet_tcp_disc_port_addr,
 	.host_traddr		= nvmet_tcp_host_port_addr,
+	.get_mdts		= nvmet_tcp_get_mdts,
 };

 static int __init nvmet_tcp_init(void)
-- 
2.51.2
