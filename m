Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994528;
	b=Cbo7HQt2bpT5gJ7eRMaYUoRr1zZ/vzgxNeSA7Rov+C8lxB39rDQGLafXN0+K9RGSs8Lc
	 S/Vs5S4Fx/19YIkBW32AJbTjt5mbWL5RKina8ZXy+NCPObsU5YpJt9L2qXjiifyndwQ30
	 QCxNp/y8VW/O76mI/XiAEU405hwRScFZHxc3E7iXENq/e4QR9x/0ZrEZ3mOpG1a+CjX9P
	 cT77SIo70LSit7i3HWn4eYCikXLzjRC7kjK9uWe5kwq0wIm5GFNTnunQHmsncWDX6vFcI
	 oR03BOcVb7OSjz+bNqV8XxJXWaglWh2QMx9DvQTu1KwBge0Ea2zF2zsUZDDsywURQ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994528;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=O6/+wHGIof3ZUOjbRtHi2enirdGwj94YzhjiLP4WtEk=;
	b=gpHBsSL5esw1T6BxmvGBHcHJd75MWoHB5vsU4NlvC1swTGg+Jv3XQbPKzwZ6AWlfOxGg
	 c2HHKmYE7ntEPHS7d6oCbxzQJG8oAUn0iHwgTR5u40UM1133T6kZkKJ7sYOsa0aFhPLX/
	 oZAolU5XEj0P1tpJHAWuNNkTip0HhuKb+H7jurAPHADVaMpq2x413mB2ibKd/utdVUTNU
	 2dy+8ZbLcTEUvsT1XcJ6u1faSTuAzWoZHliqreBhD5Dk9U8381NMzJmb1DQP4obJB/h2G
	 kaysTTnnZcrspPg6IihxvBveUMLaCob+TmUnDuCKCFn4SKekl4yw4On+OUF5RKyN91A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcnUCoPd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFC0606A32D;
	Fri, 11 Dec 2026 13:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcnUCoPd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B622C1F00A06;
	Fri, 11 Dec 2026 13:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994528;
	bh=O6/+wHGIof3ZUOjbRtHi2enirdGwj94YzhjiLP4WtEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KcnUCoPdkKGHP/zQYk+/m6PpuzqCQCBIYJJ6iWLBq9fBRvbZFxeLQCrFbMyf4K8OV
	 xLnevhFBwwlj+oR5/uLrSRuLj1Yh1+YnfSJqLVrrelzwebWJE3krllDLjqS+aSGFib
	 VdH7fq8T50rrejsNWdFql0+OP66jADuLSs72S6psM4ktOrIsaLkTzmWjbvlpQLcd7k
	 b8agHtpKX3lXj0PGTBiw5KjyZcTzpi+YCrM+D27GJkjV2szL26bS2mjm8aFM00HvtI
	 pgsN/KMietW2JqxQ5wtjGzY7ctDhtUpJYK+TnrbNSPk1gTuRXa4xXx/angW5j9+lpX
	 pDjMpf1G5avtA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Markus Grabner <line6@grabner-graz.at>,
	Greg Kroah-Hartman <gregkh@suse.de>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/11] ALSA: line6: Drop oversized capture packets in handle_audio_in()
Date: Fri, 11 Dec 2026 13:07:10 +0000
Message-ID: <20261211130835.3757133-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211130835.3757133-1-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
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

handle_audio_in() logs an error when fin->actual_length exceeds
line6pcm->max_packet_size_in, but then continues and passes the
oversized fsize to line6_capture_copy(), reading out of bounds past the
URB transfer buffer.

Use dev_err_ratelimited() and skip the malformed packet with continue.

Fixes: 1027f476f507 ("staging: line6: sync with upstream")
Closes: https://sashiko.dev/#/bug/linux-97fadb1e-1279-45f4-911d-9b4f0f59a5c1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/usb/line6/capture.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/sound/usb/line6/capture.c b/sound/usb/line6/capture.c
index fa98c26cf77d..f72d1be5c38b 100644
--- a/sound/usb/line6/capture.c
+++ b/sound/usb/line6/capture.c
@@ -180,9 +180,10 @@ static bool handle_audio_in(struct urb *urb)
 		fsize = fin->actual_length;
 
 		if (fsize > line6pcm->max_packet_size_in) {
-			dev_err(line6pcm->line6->ifcdev,
-				"driver and/or device bug: packet too large (%d > %d)\n",
-				fsize, line6pcm->max_packet_size_in);
+			dev_err_ratelimited(line6pcm->line6->ifcdev,
+					    "driver and/or device bug: packet too large (%d > %d)\n",
+					    fsize, line6pcm->max_packet_size_in);
+			continue;
 		}
 
 		length += fsize;
-- 
2.56.1.987.g2ec0ab4260-goog

