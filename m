Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360990;
	b=mpo49zX/3VBG10HWjxRQ+7IdezPSU49GfleQDfPlYlQRTLEm82DLcQiuiwc9mF+G787J
	 YzSJmdptAVitpmkTyBqGuVhhJvhh2SKonYyHVGvNkwJoTdshyOKfkWnyK4Sn4vBAaB7s+
	 KnvtStVR1lpVKsm8PaEVH+ioMsqlCIXHCtQZ0NzNHXneLak8Uis7URlvz4iqjDW5D9d1R
	 bGaFvAmPkRGn/bRWh23ApE0hykfBjY/Sl+wtqvW3g8udXWPMv2BoCWqhQE6HGNSsx0VrD
	 mTydmTXqLsDa257iiFn1xnA8NCQiCguUkLRNmPl+xkClHRTns8XHvjDcasfKDBo3QxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Kp5OKU4xQBYDvY89+Omcyv/sJZqWQew1KOqbvCUk3co=;
	b=Ls/aMx2adMTbGn0pdDrbJWEsmqWSmyk5Qi6aLe6GxwlWjv+zWF3B926nMrInrE7uFNSB
	 tKFK2V95i+iUgorWVMdx+FhmcW8lcqz9DBxuyvcD4cgbAWJDrH4YXX3bIbP20wpjKRmth
	 CAIXZu87aLbdbMsxoTa4esHQjPDWc/lxVi+ohgo4qzqeYnf/WaGc34m3Bp/8MNQySXbp8
	 gU+0vHHMesAc2oLRwbpt1hJr3Hz3MLDj2i7bZzAa//nNlKw/SeZu5CWDRgEZ+6a42t46K
	 XiZd2MeiVAJP4UTqGJHjEpmGzQ3HvrFKC8RCMmaZDdpSnn3ZDR2mYNOwvxKpInX0Fgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5TWtMna;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDEB8606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5TWtMna
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20C4E1F000C2;
	Fri,  4 Dec 2026 05:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360990;
	bh=Kp5OKU4xQBYDvY89+Omcyv/sJZqWQew1KOqbvCUk3co=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P5TWtMnafcAxl8C6WvzAy+U1dDzOdFw10+R40VY0v6z+33YfL+5g0hDf7eIapnLu9
	 U20GQNhWfc1iknwchNks6UG4miFraYtCEZpOKs8ehtjcFctxuzbPHGlBiYk4GlWgPF
	 AJpgtU4Ycd1D9s2pEmaGSlNo0uyPgjb71GOANIh2TR6745DULX2Nz/3x4Ct32Nu5l3
	 f31gSNDinT2tkItTPUQAfHGxyPu4eWgnXz78IngxNN6RhR0koTLk03p9s6PYPGTfJ3
	 0bbSSOGx1gigZemucCOaXvvnqO7OHu5niO6+xNm/jUj8ICzfuKuktviXqz5yWkJvWa
	 Wo+hs3mlVck0w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Easwar Hariharan <eahariha@linux.microsoft.com>,
	Keith Busch <kbusch@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	Carlos Maiolino <cmaiolino@redhat.com>,
	Chris Mason <clm@fb.com>,
	Christoph Hellwig <hch@lst.de>,
	Damien Le Maol <dlemoal@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Dick Kennedy <dick.kennedy@broadcom.com>,
	Dongsheng Yang <dongsheng.yang@easystack.cn>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <frank.li@nxp.com>,
	Hans de Goede <hdegoede@redhat.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	James Bottomley <james.bottomley@HansenPartnership.com>,
	James Smart <james.smart@broadcom.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jens Axboe <axboe@kernel.dk>,
	Josef Bacik <josef@toxicpanda.com>,
	Julia Lawall <julia.lawall@inria.fr>,
	Kalesh Anakkur Purayil <kalesh-anakkur.purayil@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Mark Brown <broonie@kernel.org>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Niklas Cassel <cassel@kernel.org>,
	Oded Gabbay <ogabbay@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Sebastian Reichel <sre@kernel.org>,
	Selvin Thyparampil Xavier <selvin.xavier@broadcom.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Shyam-sundar S-k <Shyam-sundar.S-k@amd.com>,
	Takashi Iwai <tiwai@suse.com>,
	Takashi Iwai <tiwai@suse.de>,
	Xiubo Li <xiubli@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] nvme: convert timeouts to secs_to_jiffies()
Date: Fri,  4 Dec 2026 00:09:43 -0500
Message-ID: <20261204050939.2727542-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120223-catatonic-tackiness-4d69@gregkh>
References: <2026120223-catatonic-tackiness-4d69@gregkh>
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

From: Easwar Hariharan <eahariha@linux.microsoft.com>

[ Upstream commit 6cf828d2fbebd41d26f8233624bab88e5afc323b ]

Commit b35108a51cf7 ("jiffies: Define secs_to_jiffies()") introduced
secs_to_jiffies().  As the value here is a multiple of 1000, use
secs_to_jiffies() instead of msecs_to_jiffies() to avoid the
multiplication

This is converted using scripts/coccinelle/misc/secs_to_jiffies.cocci with
the following Coccinelle rules:

@depends on patch@
expression E;
@@

-msecs_to_jiffies
+secs_to_jiffies
(E
- * \( 1000 \| MSEC_PER_SEC \)
)

Link: https://lkml.kernel.org/r/20250225-converge-secs-to-jiffies-part-two-v3-11-a43967e36c88@linux.microsoft.com
Signed-off-by: Easwar Hariharan <eahariha@linux.microsoft.com>
Acked-by: Keith Busch <kbusch@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>
Cc: Carlos Maiolino <cmaiolino@redhat.com>
Cc: Chris Mason <clm@fb.com>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Damien Le Maol <dlemoal@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>
Cc: David Sterba <dsterba@suse.com>
Cc: Dick Kennedy <dick.kennedy@broadcom.com>
Cc: Dongsheng Yang <dongsheng.yang@easystack.cn>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <frank.li@nxp.com>
Cc: Hans de Goede <hdegoede@redhat.com>
Cc: Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>
Cc: Ilya Dryomov <idryomov@gmail.com>
Cc: James Bottomley <james.bottomley@HansenPartnership.com>
Cc: James Smart <james.smart@broadcom.com>
Cc: Jaroslav Kysela <perex@perex.cz>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: Julia Lawall <julia.lawall@inria.fr>
Cc: Kalesh Anakkur Purayil <kalesh-anakkur.purayil@broadcom.com>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Mark Brown <broonie@kernel.org>
Cc: "Martin K. Petersen" <martin.petersen@oracle.com>
Cc: Nicolas Palix <nicolas.palix@imag.fr>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: Oded Gabbay <ogabbay@kernel.org>
Cc: Sagi Grimberg <sagi@grimberg.me>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Sebastian Reichel <sre@kernel.org>
Cc: Selvin Thyparampil Xavier <selvin.xavier@broadcom.com>
Cc: Shawn Guo <shawnguo@kernel.org>
Cc: Shyam-sundar S-k <Shyam-sundar.S-k@amd.com>
Cc: Takashi Iwai <tiwai@suse.com>
Cc: Takashi Iwai <tiwai@suse.de>
Cc: Xiubo Li <xiubli@redhat.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: 4a5aeebf1a00 ("nvme: avoid wrapping admin_timeout and io_timeout")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 033225df1a215..f73e42bfae9de 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4511,11 +4511,9 @@ static void nvme_fw_act_work(struct work_struct *work)
 	nvme_auth_stop(ctrl);
 
 	if (ctrl->mtfa)
-		fw_act_timeout = jiffies +
-				msecs_to_jiffies(ctrl->mtfa * 100);
+		fw_act_timeout = jiffies + msecs_to_jiffies(ctrl->mtfa * 100);
 	else
-		fw_act_timeout = jiffies +
-				msecs_to_jiffies(admin_timeout * 1000);
+		fw_act_timeout = jiffies + secs_to_jiffies(admin_timeout);
 
 	nvme_quiesce_io_queues(ctrl);
 	while (nvme_ctrl_pp_status(ctrl)) {
-- 
2.53.0

