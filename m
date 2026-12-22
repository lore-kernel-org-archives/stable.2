Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925646;
	b=Q6ll0+wP12DZLq0nkdlU9kkhQQRPo2CD7v7o6mRL58QMspA1BwufWif0D29LQZGN1fRs
	 TcCokw7RuoOltRnwpJHdK4mLO4dC41VgMalbFBdn2y40VYWcv1WW7TiqKVWhKrAOAG9E0
	 LbMbcloPI0GvRgizXZrc5xjoB+zshN6mka2NRNV6h7tlSSWffUAFJgHmdQ6YOXcUVkOQ+
	 h7wIDOIy3391nwOYLGgAwDPVykZEaDOQSKX1FNb7PJbQzEqNjkQRxxEKvs6PXoqFzqLkP
	 SpudbLFqDF3rh07WAC8ZL2D0TiKTyoYxgoglg+/uaKm86/pglI+7Dm8vKMw1KI4rhvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uS13qqQOzPzKkVP4F9NOWQ/EjiXX40ukjGmP5Xyct58=;
	b=KMoCn4pEZek9MlLSH0nIygOZyPDsL9wudsDosnye9FgJq5tvmq86yy2eseRwgMzMfKFx
	 4i+EJdltChgYRcCt/5qF2xu4tv4FaL1gnfh5K+XVINwDGVjnQvXfXQ5Z1i/x1KA6DOnZd
	 Dk2tbKawnHXY0u3J+BIClmzPdM0GYxG4av/IC3UkR3iI23AAdEnKi/4xLPaVmjkPF4dg8
	 B58Spc6xP+hzBpO3EI+aJr6ITlEke4zfdBnMFQE6LVlH6d5Dr4h3FLEPM5MlMUe3wfW07
	 AmkldzWPPBni9BOe5lWxJXibcFy1J3VvmSjTjtbpDq+s/TqBOO+JijZ8jMrKw0JvNFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3qEqLAP;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9BF606A6BD
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 07:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B9BF606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3qEqLAP
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efdb556955so175687f8f.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 23:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925645; x=1798530445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uS13qqQOzPzKkVP4F9NOWQ/EjiXX40ukjGmP5Xyct58=;
        b=p3qEqLAPULLmMUVt96FtJwpB9ADFtyQ10ujMlhsI3BfnWrWBEemMuRQLR8TwINqSn8
         lml9z6DQLFmqW+GwM5gLcre2yC5DeHoYfeprZ500gqXRHOYJb9E3AzCsSBnqopehhOWx
         4Q6ihb3L3wLRl5MvHIK2cGisvK0t6mO5VlH6+rPtKRSPyNonSFxRexsofdhvtasCVcdU
         mR/3glZTkJBvmlPMWSHgUMUuqHlpSlTw6Kt5xwAw7lSGp+MEZYK2Jhom3fWqEB8uKRqI
         SAjobQ6eD3GYM9AOJTo8hUum2C+vG9TcaQCuIVSTOvRLj/Ci3hYDSGUOPLad6s5mgmHp
         It/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925645; x=1798530445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uS13qqQOzPzKkVP4F9NOWQ/EjiXX40ukjGmP5Xyct58=;
        b=0sy3DwYPX7yOwvgOnQhNEDg282yVNWXkKIWpx5KZkIE6+bJgE1Gllw6SUPaXyJU1qG
         YAZyaVeQY7xUR7U8QfdGcjLYpWR+2EwZtUjpmdb3DjP8T4fRiTBu1C1houMPBw/nsVdf
         rqoRlq531AaVDSyzfYnkapVdLAproOVSKjj8RS7J/TTSfEkIiGuAP0m5vlqn+ipvEQrv
         LOqYe5dCZ4JkerjlQV4ul6BeefUIhvuFPI/n/AqVRh91w7B1mmXWACE99RyRtYfS4HJm
         haK38pK+2DzX2Q/410hsy3GnSW5QWtHIeHkRkSLmFqqqOTwSlWcx3Pc8eYCk/09BRP1E
         bS5w==
X-Forwarded-Encrypted: i=1; AL+hErGSxJlZEwGvsSUSRgZSlQmyRAhAF3NhVHiyqK24PTPZ0zMIGv6BqV9iivBPWiQvIiR37Kbkuvw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVu0gPWjn5PAFhzihHg6ODrwrGGKm6J+dZroTQGK8jqm3eNLbT
	W1Ac8JNWa3yb0ynJmas9KLIIyz1n790jjaUzHzPYGzDCpFvg4BiEC905
X-Gm-Gg: AZFdTZco7VL2y/8uVAZj04emixLcVQ6Vxf2SoymDvige74brWpdPUNtV2Sw/CeALMkQ
	Acv/rUvvDVPorVmq2V1GdAT0pHJV66TPYgSwPfuHIoIuFi4uM6Ry080KVuQXoOvYnDDOIVd/Ntq
	alCvZS9EutPIoRs8RAev0vGdHbZlVCOOFIad7kmHQc7HmiAAt+qgKWC4qeTHZkQCyeI4NtCaJUk
	O2z+6u42BcPlN9+AW/WiEFHt+1XqFwDtT4PCzGxZU7RLIGeiifwnJuH1lGJ3ZA6KoXXowfym8xm
	MasRoHBnlblOBb/YvWpuPGGHJqcKItXDXQ5t2aPPhR8/o3u5t4yeiI6Vs7T7DP9/NTV0cU+yjAm
	2PbwT80lZl2dU6yvNQ0FXQ3Fl1yXssw1YH00XAmYNCegDc6dsSVeomPM5LRMxIA4zIopAP1vir7
	U1E10uX6HGp5R/BwZ8Ez3sLVbSIVapkOZi2bzrYtWE3vdPRZX3j/eEJLF76WEC7K8vwgqxITM11
	xQkO1CLcmkA9yeCpNaXG2IitZ8RyDoT7m4EV/nPMmA9NgzRuXXpwLOXmUsaAOlnrCFQesFWhQmG
	CkD7xxExdJMSozDVssl8MTi4zga3ibSeEFbkb9krykRWN7jsesqDdlgF+7fsgZcQfCn94RMaprg
	fAHn6CrJ8+I7dFtZOw9GOWkqy5A==
X-Received: by 2002:a05:6000:2997:10b0:4b7:760c:70db with SMTP id ffacd0b85a97d-4effb7a700cmr1342665f8f.4.1797925644742;
        Mon, 21 Dec 2026 23:47:24 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm18540519f8f.19.2026.12.21.23.47.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:47:24 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: asjizon@gmail.com,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] platform/raspberrypi: vchiq: Deliver a completion before releasing it
Date: Tue, 22 Dec 2026 11:47:04 +0400
Message-Id: <20261222074705.175565-2-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222074705.175565-1-asjizon@gmail.com>
References: <n>
 <20261222074705.175565-1-asjizon@gmail.com>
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

vchiq_ioc_await_completion() releases the message of a completion and
drops the service reference taken for a CLOSED notification before it
copies the completion record to userspace with vchiq_put_completion().

If that copy fails, the loop breaks without advancing
completion_remove, so the same completion is handled again by the next
VCHIQ_IOC_AWAIT_COMPLETION call, or by vchiq_release() when the file is
closed. The message is then released a second time, and the reference
of a CLOSED notification is dropped a second time, which can free the
service while it is still in use.

Release the message and drop the reference only once the completion
has been copied to userspace, so that a completion that is handled
again still owns both.

This was found by code review with an AI assistant (Claude) while
auditing the VCHIQ character device. It has been build tested only
(W=1, arm64 defconfig with VCHIQ_CDEV): there is no runtime test or
reproducer, as it needs the VideoCore firmware on real hardware.

Fixes: 71bad7f08641 ("staging: add bcm2708 vchiq driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jizon S Arakka <asjizon@gmail.com>
---
 .../raspberrypi/vchiq-interface/vchiq_dev.c   | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
index f1c9c0d4b..ac81014fe 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
@@ -539,17 +539,10 @@ static int vchiq_ioc_await_completion(struct vchiq_instance *instance,
 				break;
 			}
 
-			/* Now it has been copied, the message can be released. */
-			vchiq_release_message(instance, service->handle, header);
-
 			/* The completion must point to the msgbuf. */
 			user_completion.header = msgbuf;
 		}
 
-		if ((completion->reason == VCHIQ_SERVICE_CLOSED) &&
-		    !instance->use_close_delivered)
-			vchiq_service_put(service);
-
 		user_completion.cb_userdata = completion->cb_userdata;
 
 		if (vchiq_put_completion(args->buf, &user_completion, ret)) {
@@ -558,6 +551,21 @@ static int vchiq_ioc_await_completion(struct vchiq_instance *instance,
 			break;
 		}
 
+		/*
+		 * The completion has been delivered, so it will not be seen
+		 * again: only now release the message and drop the reference
+		 * that was taken for a CLOSED notification. Doing this before
+		 * the copy above would do it twice if the copy fails, because
+		 * the same completion is then handled again by the next call
+		 * or by vchiq_release().
+		 */
+		if (header)
+			vchiq_release_message(instance, service->handle, header);
+
+		if (completion->reason == VCHIQ_SERVICE_CLOSED &&
+		    !instance->use_close_delivered)
+			vchiq_service_put(service);
+
 		/*
 		 * Ensure that the above copy has completed
 		 * before advancing the remove pointer.
-- 
2.39.5

