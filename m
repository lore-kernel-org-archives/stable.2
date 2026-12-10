Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933613;
	b=j6uTKDI9tJOUHnwhnKHc7d+C53FSaO3nrF2YcU4Gn4pNZV4VOux+C2OoXWZScWfUDeou
	 0vMnZh4rF8wBMWJqquD2X3S9Z9McWhMhRanKBxiGCKKqb63jerEAzOJnUN8vMDNuu31+5
	 JCTH+rQgvVUqHCm7SHWzrt9RkEhymeIkysOEzHGuxPIKMBYGWs0LEWfZFd0wftW9ktPBZ
	 ua29NSf+ILIX0ZsY8njCqmRn0eL4S98jkAjUZnrqIU4BuJ8MZj07auRz3BmeSsx/lpy/D
	 oln265MWsPzivh7o37avUYnQCWSq7/TntK/3n8S0gg8CBiQBseyf6tTRSPUwJZgdFGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Fi374iax0UOZAIUL7MZNoHZpGUq31EmrJJN3I75Jf2o=;
	b=2WBzLmhUyTepbbx1bpMSyBbpeqOvrnyC10RX3HcS3srUyMNUj9tmeEkwXd6ZEoCf4cjZ
	 yEffzE27gxTZDFFZjaa8GnWRUEaSbK7T402ExMo7AaguOuNUW+Ujl7X8lUDBnVEHRRpRa
	 z5uhwbFVedAoD/W8fb214x3lVxSDVgNhwiok0bfD9JObuH5Doc0hyUxRf/r0gSuTZmyt9
	 bvaUiSVmcXHAFuPNeQDBbrRgQie77E97QqzPAMzdqqvJ90MWGLqY60O8Q6v8l550FU7u7
	 xukEcyvap4E/M9kN/GteYUlf+dfmFIMhdIjiT3grdUA8Ta8MG5WfULNe2nZmRCKuO8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGhQ45Xm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF15606A31A;
	Thu, 10 Dec 2026 20:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGhQ45Xm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D70F1F00936;
	Thu, 10 Dec 2026 20:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933612;
	bh=Fi374iax0UOZAIUL7MZNoHZpGUq31EmrJJN3I75Jf2o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZGhQ45XmgOPqEaYS6gSgGAqHEbn1Orj6RtYgqh0ezYYyQgWpskqlLYQRzs0f01qH3
	 eRehXrtKLQa9rWDKOpKJfYuduM9tii6744frbgvbEoeaNKMMXvgiXR5tqFAfiDdC8O
	 Vn1NgrD96uY7+en/Yg2r+jDZlzB5LoU/oz8ybFiRXm9qAqQD/VEGROEaqTdTYiAPCe
	 S56F5cZ4YuXjCGXcArAdMlF/Ili594OnJOLGFJGPlnrdZwwHtxnl6Q6KXA/mdzkLH+
	 I/7lBMu2QbKWi5WP5WY5aIAOPtI6oU1J8HPnE/HWWy2IxHhNJC3bYTp2RpRRla1W8b
	 6GUr9rWjX6shw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Uday Khare <udaykhare77@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND 1/2] remoteproc: qcom: Clear glink->node on allocation failure
Date: Thu, 10 Dec 2026 20:13:08 +0000
Message-ID: <20261210201321.3595380-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210201321.3595380-1-lee@kernel.org>
References: <20261210201321.3595380-1-lee@kernel.org>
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

When kstrdup_const() fails in qcom_add_glink_subdev(), the error path
drops the device-node reference via of_node_put(glink->node) and returns
before registering the GLINK subdevice, leaving glink->node non-NULL.
During subsequent teardown, qcom_remove_glink_subdev() checks
glink->node, calls rproc_remove_subdev() on an uninitialised list node
resulting in a NULL pointer dereference, and drops the device-node
reference a second time.

Reset glink->node to NULL when releasing the node reference so teardown
leaves an unregistered subdevice untouched.

Fixes: 44f4911ab8e6 ("remoteproc: qcom: Fix glink->node reference leak in qcom_add_glink_subdev")
Closes: https://sashiko.dev/#/bug/linux-eb8cc93d-8136-4bff-a5e7-3698dbe185ae
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/remoteproc/qcom_common.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..c53190f0c537 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -255,6 +255,7 @@ void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
 	glink->ssr_name = kstrdup_const(ssr_name, GFP_KERNEL);
 	if (!glink->ssr_name) {
 		of_node_put(glink->node);
+		glink->node = NULL;
 		return;
 	}
 
@@ -280,6 +281,7 @@ void qcom_remove_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glin
 	rproc_remove_subdev(rproc, &glink->subdev);
 	kfree_const(glink->ssr_name);
 	of_node_put(glink->node);
+	glink->node = NULL;
 }
 EXPORT_SYMBOL_GPL(qcom_remove_glink_subdev);
 
-- 
2.56.1.987.g2ec0ab4260-goog

