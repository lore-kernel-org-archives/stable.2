Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452588;
	b=AFpMdhIFbTVbzf1vGfCgSakFSi8P+9E0TpuVYCFr7h+ssQQUixbpm15t4dIjuKbsOrP8
	 8NcQCri9NEf2GJcHVZgm/frqEff+QKen05xXLXOpVoKNcjO2eZdQxhSPfLC/eySnYCzq8
	 L4p/KGqhkY7pAkGcR2r0N9hciPkZRqvVjReQvSqfzwvwwyN4koDJDFShANyNx2LcnjpNj
	 eBYvpKivgcWiTB/TqXCAjsKiMNGicRCwFUJRikwuXpHicxNmNWpPUbBaRfrjtpOgXpeSx
	 P1KZhG6qVMFpp+KJ7og9egEjvRA25wivft7Ib7EhVmAJvlRpr7IVttKhWPOD9Lc6Jyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/KCzl5cam/dg5pY5d6E2FkOefxMQDFeGvgvy1zUNyyI=;
	b=abZ5EbRM3OeIkiJrd1dI4lIsuJICwSzvPTWr3K2aIjduVXW64iOqZvJgniLZjSTaCpPy
	 n2S4SveG9BXCMSarflwzCb8jMk2U6vLG8zpoM5sTRr00dMHEeePvXL8q2IHjr2/pjt4t1
	 T3rAMwKRHsfvYp5w8qXYj5rriADYGzVe5JHV2TjmXAIm6DCkvDjuqwREhMtBhRBEqpVKp
	 l/f2l02YeTR3ub3CS7vfOc9iXxs9j4MmmWBvPb6MmRtSU67IegdE6w5Vx207181wS3Sou
	 LuxjjqgOWFYH6X0aaE4wJQkmsRhtW9fjrNSYtF84vG5vTYEzI7zsi7R5/kAzKC9mjKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scMJHSOd;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65453606A335
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 06:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65453606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scMJHSOd
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3289204c88.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 22:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452588; x=1797057388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/KCzl5cam/dg5pY5d6E2FkOefxMQDFeGvgvy1zUNyyI=;
        b=scMJHSOd2+DovVNRsRNtUjG/QtDcHxc4UBIJ7N/7JhMcLjT/WTdXZavcGNJQs1769m
         zCV4UfbAuUIhKt0vPac0nkLsNs8VKB1s5qGrpQwmQ5X6vG1P3sZsrFEcRjV3xTahSeOm
         WASdFxQ66eR9SwfMjxnKbp6RGwzcNaqP4U8XgZddgTQWw25xvaiYvpAoO58En9c2IByd
         1ayfEKoaVYv1p9qpO41E1q9Bhm9QsQsYnLQzd4hVcYPt+Vck5dBiQJ7lP/5A7rmaBmlx
         xLPvo6XGd0sgsV5wnCxGWhbtwt1UNFSc3tdlLhK11QS4yV4IXuU32T42LCEDYwhYCjRS
         oy4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452588; x=1797057388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/KCzl5cam/dg5pY5d6E2FkOefxMQDFeGvgvy1zUNyyI=;
        b=KnzEE4OKOvlClAIyAiIybJ/Fhovgpob2BCxxxYDQepwXOjDzyzOBLePZoXDcJ/WQaw
         OurfPRdWAck+hznbC0fammFT8FlPS+mTm8nLfo1mZNyavXTg+npnUDGc3mcN/5NKmt3W
         42UItFPMy27Xvvr0WT48ieqg7NaaV7FjEjTF5w5L8Sz1R2NmoKwzrin8hdqeh0UzeRvE
         zckBhlFlD7YzG1+3iSJKX4pEudTkZqKjH0pwPvCq4l7svRsXKkF4ij4UPbiJydOQtKsm
         qOOkSlofMP6g4uQpFKoGXGpEuGg76/jRC2rcYw0hCEmLDA8xDqhUYEkITm/z6ZwaOQj3
         p7Vg==
X-Forwarded-Encrypted: i=1; AL+hErEqXAGtjudftn8P64U3L795cKuVslqu2XgIwkdt2ITMTMFeCJm0KPS9CCyR8E8DbM86Fv1LxMo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PYaE9UPomvM3Kw+UDqW8MlZADzv6Pd0sS3tQQjvD6+T7YLfOx
	Qqkfc/hzdGUjV8DvKc4h6L6h9m8mTr8vBP/Qeqwhf39EKG4o8ay51kwQ
X-Gm-Gg: AZFdTZecV1DXZ6LC1ZMrLY8F1356NKb034cORkwPLg9OK9SuPIBxhEkQPHiK+EPlpya
	g44eYtG8BvsH0PNo1IIwG8TBuB8dttXfC1GgSLma/YS1sQHU2qKUw0YPS3wE88EP0UoI/s2W3Sk
	MaqG5ANxGzAcwpgU7SU1+LLOJ6j5HtStj7l9WLNcp1VJgX/UlQW4vya3+QmXLfHPWDccb2YMEhz
	A9M0nr7kWlteJtQ0jChBrgqWSqkjoQP+Waze9uVLNcldpu8I1Tlpusl2410VsiEadd6o6Pj3cl7
	p9RVs6absyNx1s7Gnzyv94glhrsJu8qF7nO5CRd9YgpAtC90ReaEj9P/r0YenSgsw7UPXt+tf7a
	GHgriu/73dodHahHD3JAJXx7qgEToKt20CaBZWSM4l7vbvL7tOCs0A2WTUw//mJfKeCBH/wQBOM
	KLDoMMSl8G5A87mDk9IPND23RM2jIYlB37DbdLpo2/Yb8cvioVYLUdE9B2DrUkWNnF2LAy2tbwH
	IsQ5Fyec6web49rJZrk8ukyo0Oms8BB2sM2tDYmlFi7sowlH4qUFMPooO8HO0MquC8F3vtrF40W
	CtFAu0rLEkbZn2rFeAceV3yNGaBKT15kXnr/3i2tOH0KfHM/yat0JujqVHcmwClEfxk=
X-Received: by 2002:a05:7022:b19c:10b0:1b3:ba92:145a with SMTP id a92af1059eb24-1b5d70e3880mr4166976c88.19.1796452587547;
        Fri, 04 Dec 2026 22:36:27 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm13623915c88.5.2026.12.04.22.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:36:27 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: btusb: Fix double free of ISO skb when reset races disconnect
Date: Fri,  4 Dec 2026 22:36:09 -0800
Message-Id: <20261205063610.2523018-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063610.2523018-1-praneethb2002@gmail.com>
References: <20261205063610.2523018-1-praneethb2002@gmail.com>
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

btusb_mtk_release_iso_intf() can run twice on the same device. An HCI
command timeout schedules btusb_mtk_reset() as cmd_sync work and that
reset releases the MediaTek ISO interface through this helper. The USB
disconnect path calls the same helper via the disconnect callback, and
btusb_disconnect() runs that callback before hci_unregister_dev() drains
the cmd_sync work. When a command timeout and a USB disconnect overlap
both calls can see the same non-NULL btmtk_data->isopkt_skb and each pass
it to dev_kfree_skb_irq(). The second free of the skb is a double free.

Change the entry test of BTMTK_ISOPKT_OVER_INTR to
test_and_clear_bit(). The first caller performs the cleanup. A caller
that loses the race finds the flag already cleared and returns without
touching the skb or the interface. The trailing unconditional
clear_bit() of the flag is now redundant and is removed.

A losing caller on the disconnect side no longer frees the skb itself.
It still waits for the reset work inside hci_unregister_dev() before it
finishes.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 489304e67087 ("Bluetooth: btusb: mediatek: add intf release flow when usb disconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3 and
    checked against the source with Claude Opus 5.5. I reviewed the patch
    and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.
    
    Leon Romanovsky's series (v5 02/33, 2026-12-03) fixes the locking on the
    claim side in btusb_mtk_claim_iso_intf(). This patch is about the
    release side.
    
    usb_driver_release_interface() expects the USB device lock, and the
    reset path does not hold it. This patch does not add it. Taking it in
    the reset work would deadlock with btusb_disconnect(), which waits for
    that work in hci_unregister_dev(). So that part is left as is.

 drivers/bluetooth/btusb_main.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 7d510c399ec3..1fca69477292 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -3056,7 +3056,7 @@ static void btusb_mtk_release_iso_intf(struct hci_dev *hdev)
 	if (!btmtk_data)
 		return;
 
-	if (test_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags)) {
+	if (test_and_clear_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags)) {
 		usb_kill_anchored_urbs(&btmtk_data->isopkt_anchor);
 		clear_bit(BTMTK_ISOPKT_RUNNING, &btmtk_data->flags);
 
@@ -3072,8 +3072,6 @@ static void btusb_mtk_release_iso_intf(struct hci_dev *hdev)
 			btmtk_data->isopkt_intf = NULL;
 		}
 	}
-
-	clear_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags);
 }
 
 static int btusb_mtk_disconnect(struct hci_dev *hdev)
-- 
2.25.1

