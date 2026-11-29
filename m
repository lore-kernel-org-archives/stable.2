Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961215;
	b=ccBAapByzm3Jrb6bwdSCNOsoHvPDRyAaPxdOX/ie5+L/0ZXCisurmzsDSDAPqZ9Qzjp+
	 QuOprSFQM7IMQ2ImMGkZLbDc9tW14WJy6GlnHEyOv5zGu2XNB/JRve1/8T0Dz+BL8Ibjj
	 r1WwHV3//ffE2AUeVJCUVLRtTrLn03F4IcpKzwOypzZguDYOjEZqXnCrULg0b5eESLkat
	 +i1BhKjssBgVWTxjVPGICg/EmkdNUnpgTO4WfsCGRSEWqz6CpiK6q8kYz9vTEXCNyRfDs
	 0slxpFkHhOreWRaxgw84n74bzdNrkWFWNrfR6bozWaqP2ibjH9oUde8VINUOZEE1R0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xWWXISWThF1jLJJrf2RzSl1SbomM0g/uqWUpnE+qjPA=;
	b=t6yOhI+IZ+KO+h8aFYBqeLNeWSsOD6O/Uy98WPuybXkXU8vfJqxz4Vf2wkaDOPgK0dvb
	 eKnYWksstw36LGehzsU+j5G7NxaqSaIVGEoHBFFs76nj5Eiv6bDvTAl4U/Q9d3g+h1xBO
	 gb7dzRZq6opKcztS36zq+XQo6At29ScECAUQkglRIbIukVVlIDnY5RSwRidR7JA0EnN8D
	 I7Ng9LffZ4J7EEdWYUQb6vjvWAUQhMgG/0AJpQM/B/0gguVTrGEgokh1MT1O7+9Jb16Xs
	 aAG22RZXejtmSGs5228lMr1g99oochQqRx4bcl/HwcvHGlOFsQaO2ZlhRZeO+9cP8ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuXDk2Hx;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4B1606A325
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 14:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4B1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuXDk2Hx
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1aefd1bf74aso5642678c88.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 06:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795961214; x=1796566014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xWWXISWThF1jLJJrf2RzSl1SbomM0g/uqWUpnE+qjPA=;
        b=VuXDk2HxiHeYMD5gIcsBJC9AoB/p1g1ADphD8RZfFkFxC6QjL6UmqDKOSg0vOp7x9F
         72RUuBzV9FmK+Ljg2PXVh3Rthn9ZINFdS6CStctIEgTd9hFouCV3f1uzpYLWSMBH/Vwg
         eFYJILOi6uFfXuKnvZd+6PZIoBDd/v9zSsOn7d7OyV39NbhoS2VW/SVntA0zz/l91uH2
         IQPxwV46ZOzF74fZ9BAX73dZsXBRVzHGdEvC6z6+uegohxXTMzs1GWvu5Z+XnAVHtuZx
         7vmY5pTmBT9o5AvMiBWfuzV/aEccZQZhVWKh16opmaAO3LyQTikN+oiz+llmtql1SJUy
         XGMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961214; x=1796566014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWWXISWThF1jLJJrf2RzSl1SbomM0g/uqWUpnE+qjPA=;
        b=y+1Tod7jvdgAb/ZSRyiVIcWZt0MfoumSaubFBdtPOy0y+AOKmzk9TtPCbPkQId9EBc
         zy2vyPY9wHXUH8grLWa43jpCMIHKJ4AYyGNLZrbOyqPxrRFgRRHxTAqcjICZPg3YVHKi
         DrsDHnCe94svKSz9FC+1jx1UgrU1ZprFARkawqkp9awS9sqPS1gne8K9w2ubzb1v1F15
         r791ka+hMA56q+NvtF35Dp9+WdhVhUft4JmRTk9p7XOr8MsNwAibTiesR3GyitiwPWus
         6F4nz/+5El7f0DxGHfZMQeP/KV+5e9zs2KM67EmftuKFkFHDMJUBZLCOnPggMNDaboRv
         sRxA==
X-Forwarded-Encrypted: i=1; AL+hErGDP+OTxwGzEhVugmU9cTth2emIpvKFvylahcd1xpEXkvpJ9YGl9LSlXkxVbiJ5C4f62nyMOeA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+yuLOs6mNkzIcG9od/2gTEunSPWTQGyyBPyF6Uu3rkz1IEX+h
	ZNG1IYzVNqKhUuKujFGE7qT9JqxVR7coxtmAuEx2VqEjaN5806GA6emn
X-Gm-Gg: AZFdTZfrJ63fttx9t3fZCmqOnkh4aDkL/3844sIPl5CPnGPcWhrCSu94btGt7bXaQtt
	BlcswioEnB57f3g56aS4jPhqzLEzjWDzXO1DQXQ6vTpPw/tfkMsXpu8Kyrszsy/5DMkCqjyNasp
	d39SDYbuwrhP9d1ljKZq+HdzeCP13t4ug01gVHy3ut9n6bPmArfWRSPgjRChtGL7k9bQa5jGeSc
	DUkD0ywlGukzc/SXFR2PRR6U8mMxlAEmHWeXXl4Hx5GTLc9C1erSCrRHBcaxWj5IXFWP6mUHzF4
	acibkpaQU7tC34f4M6cCfzYvY9He26oR8JxICYIKK2nxfO3uPS0PfamgtSm2eR47V3hkHp8jkJd
	yujD08tQFvQlNGVcTxCt31tbOlpYA0fnjsqr2PVXvOesPPSb+n8q0pnBZ+pZlLABAtDcVJK6IbU
	lLuK9SPKB+C98yhfGB77NbVyWqo04ToPTChbE3Zbx8tgP7NY9D2LRsK7mWIlbBFqVRs46Lkpsto
	vh8E41SCVHe5RyIYTgKajvb9cCh3JtjQqFpmyjTJbEa9/CY1VODP/xYIm3Lncufu4tdLHTQHmuJ
	9kOj43IfsXoPHbaY71Ml7FE9R2N07GzO7nt0CzjSXMaVtVHkb95ByeV/3Ik4t8weq04uZL/j/WT
	h0mIudAgBgfqewnS0k8zL9hSRscaa71frCDEXOupSfA8WBthYYqSutSIiXA==
X-Received: by 2002:a05:701b:2319:b0:1b3:a8fc:6306 with SMTP id a92af1059eb24-1b55247e725mr26457795c88.6.1795961213927;
        Sun, 29 Nov 2026 06:06:53 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm71191594c88.12.2026.11.29.06.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:06:53 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_midi: restart IN transfers after SET_INTERFACE
Date: Sun, 29 Nov 2026 23:05:55 +0900
Message-Id: <20261129140555.651497-1-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When the host sends SET_INTERFACE for the MIDIStreaming interface,
f_midi_set_alt() calls f_midi_start_ep(), which starts with
usb_ep_disable(). f_midi_disable() is not called first, so the IN
requests stay in midi->in_req_fifo. usb_ep_disable() gives back the
queued IN requests with an error status, but f_midi_complete() only
resets req->length on a successful completion; the -ECONNABORTED/
-ECONNRESET/-ESHUTDOWN branch handles the OUT endpoint only:

	if (ep == midi->out_ep) {
		f_midi_handle_out_data(ep, req);
		/* We don't need to free IN requests because it's handled
		 * by the midi->in_req_fifo. */
		free_ep_req(ep, req);
	}
	return;

If any of them was in flight when the host sent SET_INTERFACE, it
stays in the fifo with req->length > 0; once it reaches the head,
f_midi_do_transmit() returns without queueing anything:

	if (req->length > 0)
		return 0;

Since nothing is queued on the re-enabled IN endpoint, no completion
ever resets a length and MIDI output from the gadget stays stopped
until the function is disabled (disconnect or SET_CONFIGURATION).
A writer on the gadget's rawmidi device blocks in snd_rawmidi_write().

To reproduce, fill the IN requests from the gadget while the host does
not read, then send SET_INTERFACE(1, 0) from the host and read bulk IN.

Mark IN requests given back with an error as free, and restart
transmission after SET_INTERFACE.

Fixes: e1e3d7ec5da3 ("usb: gadget: f_midi: pre-allocate IN requests")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/usb/gadget/function/f_midi.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/gadget/function/f_midi.c b/drivers/usb/gadget/function/f_midi.c
--- a/drivers/usb/gadget/function/f_midi.c
+++ b/drivers/usb/gadget/function/f_midi.c
@@ -299,6 +299,8 @@ f_midi_complete(struct usb_ep *ep, struc
 			/* We don't need to free IN requests because it's handled
 			 * by the midi->in_req_fifo. */
 			free_ep_req(ep, req);
+		} else if (ep == midi->in_ep) {
+			req->length = 0;
 		}
 		return;
 
@@ -412,6 +414,8 @@ static int f_midi_set_alt(struct usb_fun
 		}
 	}
 
+	queue_work(system_highpri_wq, &midi->work);
+
 	return 0;
 }
 
