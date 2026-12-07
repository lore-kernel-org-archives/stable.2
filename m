Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648326;
	b=awIvXp6SdCSPLF4jCjax/kfr6JqAGHPNTrVoLtOLGxS7f7gntihoafstCrwY+wcC+GEP
	 Er+de2j7jkHknfqXyu7Cfpe7gNCCMaf9PVPY8pAdA4o/URF97owZ/X60JuXK2ocD6Lcw6
	 MSK73XyduiST7SRIqzPBLqJui6RKeJdRqV9ws/p05rRDuGLeFKgqVO709Her3paplQ+d6
	 RG3d2TAOc2vha0DIQ9d62fEKegoBetE06WeHFn9EK6a+WBD2rbrCSfYAffXfQiVqaOun2
	 2wIlrOkMQoGsknfW6l9wOR/InGnyXCwrcqlyqTXXEX/8gXBTJTAb1fgc/a2+2FqL8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wIZi/Hsf+wCrTJUqP++0ZYOcMCfIi1a3e8skhxEIbYs=;
	b=gW28LIUBT9rR8pLjYyMGt7htatWnS+4rCwJbm4VtkctCe68/0wvWstttiJJL2ir/IZMs
	 7kQCtsZlhGQHMWur1M6yEuNSZjDNKL9el3aVq5fWkraki9c0RW/3jVU3FCM6vpKrqVoS7
	 q0C/ugCF1v+BAKoTWhfcPQgrX2DutMnqfddljKT9viUAIpSg347Z8xGi5yaFlBE993Z2O
	 r6EqKxfK3Ge4eGlbRKlW73UKZ2nIJNCukZKuOiUhhbPoJK7kki9P624aaWd4OfHypyAy8
	 DWGMNjx105glD2f0eot9T+YwD6TayDqi2f0JTLUZwmQacJmWC6IjR8R4/rlft/RvtqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osKRLjqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B52B606A31D;
	Mon,  7 Dec 2026 12:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osKRLjqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57BCD1F00936;
	Mon,  7 Dec 2026 12:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648325;
	bh=wIZi/Hsf+wCrTJUqP++0ZYOcMCfIi1a3e8skhxEIbYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=osKRLjqwSdDRo60nmRyqYq+/rE+/uII4EA7ZLNApNQT9gEnV75pks4wQU4DIBI2Yo
	 8F5yGhUHs/lsc2JwO9UnYabWQ/6kvuPRYvsdkak95Yf7hhMYBO6TmU5VT2AZSKUJfa
	 htCQbBPVwx+WvNp4bL2//3630NX6wlf0FJtQ6E6xCR6Y7aaDiwAnSatojS1dIQPHbP
	 Up0nGPmlj8rM3Lo4BmdbDNjSKIvClxOb7zi8zrJzASz2SLXE/obZk5m5ycPEnjt0n+
	 kqE+mHHXidn5xLFKo1OoDsazzbNYHZBrr3oYvuqTq4J83inTVMFi10c6GBkzLksPXX
	 LugsbRIXrZRdA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/9] ALSA: usb-audio: qcom: Fix QMI initialisation and teardown ordering
Date: Mon,  7 Dec 2026 12:57:32 +0000
Message-ID: <20261207125829.3434236-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207125829.3434236-1-lee@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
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

qc_usb_audio_probe() registers the QMI handle and server before
initialising uaudio_qdev and publishing uaudio_svc, and ignores the
return value of qc_usb_audio_offload_init_qmi_dev().  Early QMI
callbacks can dereference NULL uaudio_svc or uaudio_qdev, and allocation
failure triggers a NULL dereference on uaudio_qdev->auxdev.

In addition, both the probe error path and qc_usb_audio_remove() free
uaudio_qdev before qmi_handle_release() drains pending QMI work, and the
probe error path leaves uaudio_svc dangling after freeing svc.

Initialise uaudio_qdev (checking for errors) and assign uaudio_svc
before qmi_handle_init(), and release the QMI handle before clearing
uaudio_svc and cleaning up uaudio_qdev on error and removal.

Fixes: 326bbc348298 ("ALSA: usb-audio: qcom: Introduce QC USB SND offloading support")
Closes: https://sashiko.dev/#/bug/linux-a45db245-57fe-4d84-b133-e2e151bf0504
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/usb/qcom/qc_audio_offload.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/sound/usb/qcom/qc_audio_offload.c b/sound/usb/qcom/qc_audio_offload.c
index 26b61f53fe19..10da7b63b19c 100644
--- a/sound/usb/qcom/qc_audio_offload.c
+++ b/sound/usb/qcom/qc_audio_offload.c
@@ -1967,35 +1967,38 @@ static int qc_usb_audio_probe(struct auxiliary_device *auxdev,
 		goto free_svc;
 	}
 
+	ret = qc_usb_audio_offload_init_qmi_dev();
+	if (ret)
+		goto free_qmi_hdl;
+
+	uaudio_qdev->auxdev = auxdev;
+	uaudio_svc = svc;
+
 	ret = qmi_handle_init(svc->uaudio_svc_hdl,
 			      QMI_UAUDIO_STREAM_REQ_MSG_V01_MAX_MSG_LEN,
 			      &uaudio_svc_ops_options,
 			      uaudio_stream_req_handlers);
 	if (ret)
-		goto free_qmi_hdl;
+		goto cleanup_qmi_dev;
 
 	ret = qmi_add_server(svc->uaudio_svc_hdl, UAUDIO_STREAM_SERVICE_ID_V01,
 			     UAUDIO_STREAM_SERVICE_VERS_V01, 0);
 	if (ret)
 		goto release_qmi_hdl;
 
-	uaudio_svc = svc;
-
-	qc_usb_audio_offload_init_qmi_dev();
-	uaudio_qdev->auxdev = auxdev;
-
 	ret = snd_usb_register_platform_ops(&offload_ops);
 	if (ret < 0)
-		goto release_qmi;
+		goto release_qmi_hdl;
 
 	snd_usb_rediscover_devices();
 
 	return 0;
 
-release_qmi:
-	qc_usb_audio_cleanup_qmi_dev();
 release_qmi_hdl:
 	qmi_handle_release(svc->uaudio_svc_hdl);
+cleanup_qmi_dev:
+	uaudio_svc = NULL;
+	qc_usb_audio_cleanup_qmi_dev();
 free_qmi_hdl:
 	kfree(svc->uaudio_svc_hdl);
 free_svc:
@@ -2019,12 +2022,12 @@ static void qc_usb_audio_remove(struct auxiliary_device *auxdev)
 	for (idx = 0; idx < SNDRV_CARDS; idx++)
 		qc_usb_audio_offload_disconnect(uadev[idx].chip);
 
+	qmi_handle_release(svc->uaudio_svc_hdl);
+	uaudio_svc = NULL;
 	qc_usb_audio_cleanup_qmi_dev();
 
-	qmi_handle_release(svc->uaudio_svc_hdl);
 	kfree(svc->uaudio_svc_hdl);
 	kfree(svc);
-	uaudio_svc = NULL;
 }
 
 static const struct auxiliary_device_id qc_usb_audio_table[] = {
-- 
2.56.1.915.g69d5ec7298-goog

