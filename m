Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648332;
	b=K0gjqmMmE8AZXQygiE1jaJ45ozBVJf4dg5ywS3mUWZ6/c0cYboxP9xQ9IMvcRhkqSDFA
	 8i/AnaGmGHUoqJsLpaJSPKRIfxBw83c7H2jgaauvHE03VtoFETi8SWk6EKpK9POML5FU7
	 xacSUSpty9tmhyE5ryDYBT16+uU3GeUJPTVrqN5rwIo+HC6uzZesBqUzZX0JR4M4jseA0
	 4ctyDS+Pt34fi38SdPfynooyerC2WUGzE5cqL2ZRy5SGPc1wJupjRzeWPco43sdYkUMwh
	 Xson41pVD6QQGn3KpD+FL8fMEuUSz78e1SWFha3Mk5ewTICBURlfLQeHLJT7aCCqxjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JNVlP3dP3JbnMQO8pxI2jy+Tg+TAgxva6k6Asgy0OPg=;
	b=UizxPIu2fji1S+vn6X3nw4S39U9lEASlxmYUeAa8qsvyhoufqfsNOkopw5+9ii9Pxk03
	 aJ6fx+bwwg1xjxd8uL65C/Dx8sPvMw1jCNWw++bMSGu3RuG0QmaG9CrMAUwwC+h6z2Nay
	 edaE0JOGlGzUcR3+Ff0csxfuSeGFMh7WwDpj54xaKTUjLy4OJXqyr3tSScODOyOdZGEeJ
	 UZFk4LgyNlEOchVP4RlI+ky7IzQ3cmoTmqBckg+FZq6g5PhkxSlH5ywWDsT1fKiMQYcaS
	 7jxe7FN/9PNEOsGPxNzrUDEsy03yCg3EyTdSXCUT3nSGTC6hDKf1I89NoshuuWAr+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4xkUkKQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12652606A321;
	Mon,  7 Dec 2026 12:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4xkUkKQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F881F0093B;
	Mon,  7 Dec 2026 12:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648331;
	bh=JNVlP3dP3JbnMQO8pxI2jy+Tg+TAgxva6k6Asgy0OPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q4xkUkKQBFet8G4/GA7K1OZvBzrztOON9OPvLfQJH5tM37/eHMt9fLpcxfBsXHuBd
	 uXnicfuhRT8LFbg6A+iSYomCPJRq3hicArwCqF2SQebEEd9YkKzjM8ewiGsVuubNsC
	 KGhqJDHY5PEPnsYhPOlRPMN639557PiSEF79i07JNFtlKPmTvWNxFqPVucV+IswZpi
	 bAV19bgyO0UEEAID3M5qpkM+U9CWCw/iKLl0ihMx+SXScvil85Aa2cX69o3N/e/KXc
	 3+QPvhm8uWvr83uMiIKMJ20Z1lDVAy6v8pf+tmlxpkzPhNO5rjvMwp1k7vDhokzaFS
	 01vfpSJe/iFLA==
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
Subject: [PATCH 3/9] ALSA: usb-audio: qcom: Fix error unwind in prepare_qmi_response()
Date: Mon,  7 Dec 2026 12:57:33 +0000
Message-ID: <20261207125829.3434236-4-lee@kernel.org>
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

After uaudio_event_ring_setup() maps the event ring at IOVA_BASE and
sets uaudio_qdev->er_mapped, failures in get_speed_info() or
uaudio_transfer_buffer_setup() jump past unmap_er and remove the
interrupter while leaving the freed event ring page mapped in the IOMMU.
Likewise, an allocation failure for uadev[card_num].info jumps straight
to unmap_er, leaking the newly mapped transfer buffer and its coherent
DMA allocation.

Unmap the event ring when no other card holds a slot (matching
uaudio_event_ring_cleanup_free()) on get_speed_info() and transfer
buffer setup failures, and unmap and free the transfer buffer when
interface info allocation fails.

Fixes: 326bbc348298 ("ALSA: usb-audio: qcom: Introduce QC USB SND offloading support")
Closes: https://sashiko.dev/#/bug/linux-86afae13-3aa4-4f89-970d-88718b853b28
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/usb/qcom/qc_audio_offload.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/sound/usb/qcom/qc_audio_offload.c b/sound/usb/qcom/qc_audio_offload.c
index 10da7b63b19c..07eb8443e103 100644
--- a/sound/usb/qcom/qc_audio_offload.c
+++ b/sound/usb/qcom/qc_audio_offload.c
@@ -1444,7 +1444,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	resp->speed_info = get_speed_info(subs->dev->speed);
 	if (resp->speed_info == USB_QMI_DEVICE_SPEED_INVALID_V01) {
 		ret = -ENODEV;
-		goto free_sec_ring;
+		goto unmap_er;
 	}
 
 	resp->speed_info_valid = 1;
@@ -1453,7 +1453,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 					   &resp->xhci_mem_info.xfer_buff);
 	if (ret < 0) {
 		ret = -ENOMEM;
-		goto free_sec_ring;
+		goto unmap_er;
 	}
 
 	resp->xhci_mem_info_valid = 1;
@@ -1467,7 +1467,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 						    uadev[card_num].num_intf);
 		if (!uadev[card_num].info) {
 			ret = -ENOMEM;
-			goto unmap_er;
+			goto free_xfer_buf;
 		}
 		uadev[card_num].udev = subs->dev;
 		atomic_set(&uadev[card_num].in_use, 1);
@@ -1509,9 +1509,16 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 
 	return 0;
 
+free_xfer_buf:
+	uaudio_iommu_unmap(MEM_XFER_BUF,
+			   IOVA_MASK(resp->xhci_mem_info.xfer_buff.iova),
+			   resp->xhci_mem_info.xfer_buff.size,
+			   resp->xhci_mem_info.xfer_buff.size);
+	usb_free_coherent(subs->dev, resp->xhci_mem_info.xfer_buff.size,
+			  xfer_buf_cpu, resp->xhci_mem_info.xfer_buff.dma);
 unmap_er:
-	uaudio_iommu_unmap(MEM_EVENT_RING, IOVA_BASE, PAGE_SIZE, PAGE_SIZE);
-free_sec_ring:
+	if (!uaudio_qdev->card_slot)
+		uaudio_iommu_unmap(MEM_EVENT_RING, IOVA_BASE, PAGE_SIZE, PAGE_SIZE);
 	xhci_sideband_remove_interrupter(uadev[card_num].sb);
 	usb_offload_put(subs->dev);
 drop_sync_ep:
-- 
2.56.1.915.g69d5ec7298-goog

