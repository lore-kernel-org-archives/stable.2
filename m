Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933620;
	b=f8YI0dIjqDUEYV8SOBAPu0qHC/x07glx/SyFiqpbRSIqpBREBtREZIsT+DUNt2vYz7wo
	 OajVyBXIoNoxXASEtrQyIhYMLCXcwpCGCIPsgEKndW58ND1OWOEheOMWgxvGGNDHZXtuk
	 n2YzG/ut9Hcd3wnMToVylEsbr1HGB27CwJ8NJLoR+MNN4oTT6WDEU56qGqchZkRed70Ry
	 aizcRfNG9+WY8LyvwjiR8nnXhHeAs752paD/bZB9Ge6QjlGMO4NldE+Sq4O3DAwRSGDXB
	 hzHv7nrXnJxRICQDzySx4CMzpJ+QqlPpzczZGFefjmOoFc12ZHC1/QoC8AYyBIS55jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hf6kSM1pH6f0XYDmrAShcUbbCnHtuxPUG1Q64GvYWTg=;
	b=NRGQg9o7pq6fzq1RlqPN9jrpXrzhJGCo3TlYRqat2p0mmLrp5ED3G3X/gr3w4SHIg5TE
	 Rq8Ho/wrivDJUiUVIlP+FEfxrnUpnFLv8tvWuxA+KNzY/TrcS3aODoGwOVfhNe9SGqvAp
	 9yDbrhtN2p/rYGqC3NEyKHZsf7SRj4Bq8z4JHmOTb/uoHVkuIHUMKK4ttq6lUxxD6TQsf
	 OWsihbV7619T7cptDuECKvLO9+VKZIzMepybiljEqzaMLsySsLwDVAdqS+Np9cmCAnilp
	 S/649R1+tTVq5BqPXQSAJsItCFraxiEM9Ipa/TG5WC67FZ0XTijOFQMj5hAzyaZ+6bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdYcrGNl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCF2606A31A;
	Thu, 10 Dec 2026 20:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdYcrGNl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A20D1F00A10;
	Thu, 10 Dec 2026 20:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933620;
	bh=hf6kSM1pH6f0XYDmrAShcUbbCnHtuxPUG1Q64GvYWTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TdYcrGNlRV+LvltP91hFgyjydUPxN4M2ewmZKX2gkPIFWJNABMLGorEbfzQBc0R1v
	 aaxyc4gF8RL0r6wjctAaHgTHxxa5LuUn4WYRzOaxvo7TJmxieTdRyJD0Iu5fr/Lg5I
	 50W5Cwa0Z6aOqSqSE6OBoCff6Ps9oyyw3dRi9NmeVfkG8A0zO66GJDT4jbhqBpOs+I
	 MJ33ELru3O4zAfj369bggXRZf03Kbkj13Y02cmJfmdaeKGdAx0h62VLbyWGFNyTWWo
	 KFzkby53/wpJ604RIJGTnA+JCLOlzJC82FlNYWfte0wSKOWkQfAPkXXfTCeyz/cZMr
	 hy6PrtUGKxFlg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Alex Elder <elder@kernel.org>,
	Rishabh Bhatnagar <rishabhb@codeaurora.org>,
	Siddharth Gupta <sidgup@codeaurora.org>,
	linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alex Elder <elder@riscstar.com>
Subject: [RESEND 2/2] remoteproc: qcom: Skip unregistering uninitialised SSR subdevice
Date: Thu, 10 Dec 2026 20:13:09 +0000
Message-ID: <20261210201321.3595380-3-lee@kernel.org>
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

If qcom_ssr_get_subsys() fails in qcom_add_ssr_subdev(), the function
logs an error and returns early without calling rproc_add_subdev(),
leaving ssr->info NULL and ssr->subdev.node uninitialised.  When driver
probe unwinds or the device is later removed, qcom_remove_ssr_subdev()
unconditionally calls rproc_remove_subdev(), dereferencing a NULL list
pointer in list_del().

Guard qcom_remove_ssr_subdev() on ssr->info being non-NULL, matching the
GLINK and SMD subdevice teardown helpers.

Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
Closes: https://sashiko.dev/#/bug/linux-5594c348-0c41-4482-b001-481878256d30
Cc: stable@vger.kernel.org
Reviewed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

RESEND:
 - Collect Reviewed-by tag from Alex Elder
 drivers/remoteproc/qcom_common.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index c53190f0c537..6fd92c33392b 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -537,6 +537,9 @@ EXPORT_SYMBOL_GPL(qcom_add_ssr_subdev);
  */
 void qcom_remove_ssr_subdev(struct rproc *rproc, struct qcom_rproc_ssr *ssr)
 {
+	if (!ssr->info)
+		return;
+
 	rproc_remove_subdev(rproc, &ssr->subdev);
 	ssr->info = NULL;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

