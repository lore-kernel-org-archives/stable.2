Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648338;
	b=RwLxGO0FoAxzrgQ2VYhZGGWzJBDW4BrFdQOVuIH3YxdihHSWcVcx4vjD2oZbBRZ7d9VK
	 bxOt1t9bjCz9Bp7685Hv5yiB9ZMQL/GOoh26mLtDwvPg2ILLZ2NJzJ+sCol4RYxFXppP4
	 +OuTpahNGZatvMSI4eElByzoJmL1Opv9pKc2g6eqED+jwzIKfob/1vy9zjrlULlMR/4yU
	 ArKiPowGkDa7wmadoqpiNa2d/HeF5ouFWINpEY3voOABsLkMJIJ+LYR9Idq/6eT/l6v0Z
	 UjAbz5f+kGPgSTD/cf35+97h+NsX+p60YardLc+CdcojhF64p6RncFBHK9L/uC+Aqkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lNCpP7q7N2Vwlj12AySXZ9lAasdIgHAduyh5vfvszP4=;
	b=P/yU0GwbWVIfQAXEwHbeCeKMzMGdYfnOfprG8rKMguh1l3xG1Y5vpwHbS0olp+eEbV4l
	 y/OS1bbxhxroP10ubNTJdE5x1sioujAMiti281+kpSH6Z+SiS5upuSZAxHG5GKCbTz76t
	 0oc78TxiYEG6h2E/njVPPv8ME9AcTdHPTxano62Ao6QR2P3QsrHijNcJuUACD3Njh60SB
	 5ZeL+xjnsIGHfz50oWCvV8cunmYwFp6WxhIPspenzLIMxpmU/QVwO2p6Rq0Kalgf83qAb
	 XXqIcHk4U9qNR+6I4AEONIK0secGUHoP9Ft0Y/BtyQgz0TGYbY1XGKNdq1x66KrXPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWglxH9y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC63606A330;
	Mon,  7 Dec 2026 12:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWglxH9y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41E071F00936;
	Mon,  7 Dec 2026 12:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648337;
	bh=lNCpP7q7N2Vwlj12AySXZ9lAasdIgHAduyh5vfvszP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BWglxH9yC2SXMMLIFSZOzlrCAZ4wBkzQ1BphNPTpb3MrwWnDXTpAMlSg1pXUmnzyi
	 w1avzLPF+eHns+lgRJCwr9LcFHlRvVb9RyjlBR6IO8kK83WHgCcxXxezBH+LBaNrqi
	 1aTOzMy2UJUAwnlHQmgf7SFFVZJCRGAIidP1IjJopSgGotBne3UAanAaHqCIP3cPqE
	 8am6S+H7yKUkZnqtwGeZikYKWuYaL1W1kR0GSYDAZbJXAAVzCk1F4NIauKnLHQftpZ
	 nzA/R7JC/b/kDYrPJjbfjsSLbwL6NLJYfsv/63syPdnp+UTzAhEqurnKbhJwn4HhsU
	 oqQ3yU109aKaw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mark Brown <broonie@kernel.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/9] ALSA: usb-audio: qcom: Force final offload teardown on auxiliary remove
Date: Mon,  7 Dec 2026 12:57:34 +0000
Message-ID: <20261207125829.3434236-5-lee@kernel.org>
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

qc_usb_audio_offload_disconnect() only unregisters the xhci sideband
and frees dev->sdev when chip->num_interfaces == 1, assuming USB
disconnect will invoke it once per interface.  During auxiliary driver
removal in qc_usb_audio_remove(), however, it is called once per card
while multi-interface USB audio devices still have
chip->num_interfaces > 1, skipping teardown and leaving dangling
sideband registrations and leaked allocations.

Extract __qc_usb_audio_offload_disconnect() with a force flag and pass
true from qc_usb_audio_remove().

Fixes: 326bbc348298 ("ALSA: usb-audio: qcom: Introduce QC USB SND offloading support")
Closes: https://sashiko.dev/#/bug/linux-818a28ff-6b23-4277-b6af-7b1fcb44ade2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/usb/qcom/qc_audio_offload.c | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/sound/usb/qcom/qc_audio_offload.c b/sound/usb/qcom/qc_audio_offload.c
index 07eb8443e103..54d07534955b 100644
--- a/sound/usb/qcom/qc_audio_offload.c
+++ b/sound/usb/qcom/qc_audio_offload.c
@@ -1874,15 +1874,8 @@ static void qc_usb_audio_cleanup_qmi_dev(void)
 	uaudio_qdev = NULL;
 }
 
-/**
- * qc_usb_audio_offload_disconnect() - platform op disconnect handler
- * @chip: USB SND device
- *
- * Platform disconnect handler.  Will ensure that any pending stream is
- * halted by issuing a QMI disconnect indication packet to the adsp.
- *
- */
-static void qc_usb_audio_offload_disconnect(struct snd_usb_audio *chip)
+static void __qc_usb_audio_offload_disconnect(struct snd_usb_audio *chip,
+					      bool force)
 {
 	struct uaudio_dev *dev;
 	int card_num;
@@ -1913,7 +1906,7 @@ static void qc_usb_audio_offload_disconnect(struct snd_usb_audio *chip)
 	 * If num_interfaces == 1, the last USB SND interface is being removed.
 	 * This is to accommodate for devices w/ multiple UAC functions.
 	 */
-	if (chip->num_interfaces == 1) {
+	if (force || chip->num_interfaces == 1) {
 		snd_soc_usb_disconnect(uaudio_qdev->auxdev->dev.parent, dev->sdev);
 		xhci_sideband_unregister(dev->sb);
 		dev->chip = NULL;
@@ -1923,6 +1916,19 @@ static void qc_usb_audio_offload_disconnect(struct snd_usb_audio *chip)
 	}
 }
 
+/**
+ * qc_usb_audio_offload_disconnect() - platform op disconnect handler
+ * @chip: USB SND device
+ *
+ * Platform disconnect handler.  Will ensure that any pending stream is
+ * halted by issuing a QMI disconnect indication packet to the adsp.
+ *
+ */
+static void qc_usb_audio_offload_disconnect(struct snd_usb_audio *chip)
+{
+	__qc_usb_audio_offload_disconnect(chip, false);
+}
+
 /**
  * qc_usb_audio_offload_suspend() - USB offload PM suspend handler
  * @intf: USB interface
@@ -2027,7 +2033,7 @@ static void qc_usb_audio_remove(struct auxiliary_device *auxdev)
 	 */
 	snd_usb_unregister_platform_ops();
 	for (idx = 0; idx < SNDRV_CARDS; idx++)
-		qc_usb_audio_offload_disconnect(uadev[idx].chip);
+		__qc_usb_audio_offload_disconnect(uadev[idx].chip, true);
 
 	qmi_handle_release(svc->uaudio_svc_hdl);
 	uaudio_svc = NULL;
-- 
2.56.1.915.g69d5ec7298-goog

