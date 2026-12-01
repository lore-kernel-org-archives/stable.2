Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167913;
	b=W0cfEJGsDx02aiIZyRYYOOKFm0i65TdJmA5F4sOhy6u9mAJfFx6bDRglQ3P8sWhQqtd1
	 OhfcJYj1eubyqkKHnV/H1rviaRMzsBo5ARCeZUCP32/ymvb1oSi+eOmPzOgVyUjUCmKzG
	 fPV/yl3PN9bivQFMALO3OM111CCmG9W4b1+FaxCGbrdlNZdaNPQD/a3+dFTC10BtOKEZT
	 6UyJK03F+TqECIJpLWZ8p0kZjV/nt6gXDcJ6yUHkm8aN4Mq4iVJa0tmUjfz5GfE6zLTJM
	 7boK75ckZTEJINmXNabPzHHSN2Hj4vl+vpVdoY7r7YeQdJ4U7UP+cExoOKQzS/wULLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0UNocoDATYpBH01i05aPSIACY5FSekPrxbbnptHEjn4=;
	b=5i31+A/aJ3sxpMOQVMr5s7fQGWV8HFcArUr5Fkr1Yzz8truxKsU268nWN+l7s7VqJqyH
	 /lgkYi5MMRHxkEcoAoQzLKrIAeq0myyEKDuowk41Jkoc9H5QxwH1/jGlZYxe999aybI6o
	 Q6pZLoaGZeEuceox0IYPD772jrcQQlU7reb2/M7tVrjB253EpDjDLdWkTEV5zUnTJjxup
	 vf9FpIu+UVfrMtU3c/FooHA+iZA6YQvq1YJZer8+jzRo5KZABPdMpOxHqz5qWe0Cbz1Am
	 3RrZdLkgCueneTAkhssJm6PyYh6rrIMLWImQsPjemjPejjE4xjmHx23LYZ52vJwct1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpyKfSKB;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32701606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 23:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32701606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpyKfSKB
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso125231875e9.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 15:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167911; x=1796772711; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0UNocoDATYpBH01i05aPSIACY5FSekPrxbbnptHEjn4=;
        b=BpyKfSKBuDGIn4HGyll1tnyH7R9uSrPAU6xn8cNO829VlMPV7/wfL2b3o9kV1LsQvi
         850nC9DyExbWHdvdBOXakF4i5RKSMpCI/w+iuWMFtywwwbiuWWWpDd8oPOXx5p586quh
         3quBr4Bh6I3EZirXNVay97YDR7uqTLcliisyr5Xi+c4wE5VVz3Av9ii4LDrLg8LEkIBx
         eaJQl5AsYY6b1h0h5AzPyTuxHcGBNPwcNa0PtZG4koXgDUCRohbw26BR51548X+lKa4K
         /VmTdCBUdWw49wKqR6e+uQ1LDasWkRbepHS7RdTg+4ruv1yxVw4ad6yQlptebJv+ij9C
         +d/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167911; x=1796772711;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0UNocoDATYpBH01i05aPSIACY5FSekPrxbbnptHEjn4=;
        b=QRhIGsBwl+be5brP7ZfWuRMYuHymz/MxuatDV1emiCzVH47NY1k8UOofD9KssXeW4+
         DjQzTMbYgVbmR0XecXZSRBowbsJpPRwyW2VnHI2xAJnWNTNQJ1wB0O6TZPXOopmDN6vf
         slEez/Tr3jUzXU+DJvRtj1FZy7oX922JyDPjlA9uT3sBsicyNAfGPknsuMSM4PhhVPWZ
         sc9w8FOqKFMp01WRtcZmFjSuYBIrATf3QYYpkKTFONwN08vMB6TejgMq69bFhNicbRU2
         GU76GaOd20Rh0NrHfBlT/QG93zF1SdMW93SejidF2eB2rmjULDZT3NPoK5DQ+OLUIhx0
         YnuA==
X-Forwarded-Encrypted: i=1; AL+hErG4NuuR1+uOVSJ6RUtD/f7KhhRJhFi6SdyugN3KdlMEkK6nTq3B3IVmFqETMbPDshLzrbG+eXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+R2FcF5QlE5MytLZU5QlFKkWmW5neyKbakkhMeE3J3jcqmqd70
	gxP+Mo0f8NmsR4Qy05nO0XFLrM00dWAUIBI+hpvx+FCJa889c2geMG4q
X-Gm-Gg: AZFdTZdaxtwH6g77h/oBKNQ1CIbpt2InqSsDAAoT0ZUiLp2NMFGa2xhr/KSzJgwqcnt
	kxjIdbHfByizOtr4fkcks9GipKegXGq7Jcm0enyjxCqsXn9rFzvfAScP2Jj8SijYg9c1SuuU8Yt
	gc1EEP65lJ8kTV6mCLdpM3F0i35n/jcpczXn3GOZv2yckyh/0ZYEpROD2CalQrcr9OZCa9XH5EK
	TDH+rKsG37fdPqARR6RXe9j+V6vNzThotLI1ttep7Q7TwCAGCsfhf4oTBztrNVGsQ7hO8FdBSCT
	y2UnnJwR/62SoGHhikQthCufp5NmoPV3s2ft64K8FdDNIDzv4SxNQm+QbU8iXsBEeAt1FSyY5Li
	vuohd2Q5E4KCwcOeOiVp7tVy8XHWLXxidOO+RkApsb3TiYk7NWNLN8+rTecWl7eSLnl8bqm9ve/
	cDSMC0UWmNsmQHs5v2jZwaxQvICPAM/9Pt2ArbxGbm7tOPPtvdd2mL9AueTx152dQt+vwwzUQtn
	9ctXg7ZcRCDTiQm68KN327b531TKWWyeIBO2ZrooBKNh2Z1Q+KRO12cQd51jNcE1BBStb77rKpC
	RXkwE0mIElrbUPYDKCgbYSRB8PE=
X-Received: by 2002:a05:6000:4283:b0:492:ea10:b073 with SMTP id ffacd0b85a97d-4abaf74016emr76984213f8f.18.1796167910556;
        Tue, 01 Dec 2026 15:31:50 -0800 (PST)
Received: from [127.0.1.1] ([85.105.252.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680483sm73983323f8f.28.2026.12.01.15.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:31:49 -0800 (PST)
From: Bartu Alev <bartualev@gmail.com>
Subject: [PATCH 0/3] platform/asus: asus-wmi: harden
 asus_wmi_evaluate_method_buf()
Date: Wed, 02 Dec 2026 02:31:41 +0300
Message-Id: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbWFxarFuem6mbWpaYo5tUmqabYmmemmRpaJRslmKkBNRXUJSallk
 BNjM6FsIvLk3KSk0uARmkVFsLAJHQMrV1AAAA
X-Change-ID: 20261202-asus-wmi-eval-buf-d97eb912c6d2
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Bartu Alev <bartualev@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2

During review of the TUF keyboard RGB readback series [1] (and earlier
noted in the fan floor series [2]), two defects and follow-up cleanup
opportunities were identified in asus_wmi_evaluate_method_buf():

1. It dereferences output.pointer in switch (obj->type) without checking
   for NULL, even though acpi_evaluate_object() returns AE_OK with
   output.pointer == NULL when a method returns no object.
2. In the ACPI_TYPE_INTEGER case, it assigns the u32 firmware value
   directly to signed int err. Values with bit 31 set alias negative
   errnos (e.g., 0xffffffff becomes -EPERM), while positive integers
   (such as ASUS_WMI_DSTS_UNKNOWN_BIT, 0x2, seen on ASUS hardware)
   can propagate to sysfs/kernfs via fan_curve_enable_store() as a
   positive byte count instead of an error.

This series separates those fixes from the TUF RGB readback feature and
splits the changes into three logical patches:

1. Fix the NULL dereference and integer decoding in plain C, using
   manual kfree() and top-of-block declarations without touching the
   asus_wmi_evaluate_method_locked() call site. Keeping this patch
   free of cleanup.h (__free) dependencies allows it to apply cleanly
   to active -stable trees down to 6.1 LTS.
2. Convert the helper to __free(kfree) and take ownership of
   output.pointer immediately after asus_wmi_evaluate_method_locked().
   This removes the out_free goto and also frees return_buffer->pointer
   if ACPICA fails in acpi_ut_copy_iobject_to_eobject() after
   acpi_ut_initialize_buffer() has already allocated it.
3. Add kernel-doc for asus_wmi_evaluate_method_buf(), documenting its
   parameters, partial-copy behavior when replies are shorter than
   @size, and all error returns as a ReST list.

[1] https://lore.kernel.org/all/20261029-asus-tuf-rgb-v4-v4-0-0d3b877d2c30@gmail.com/
[2] https://lore.kernel.org/all/20261101-asus-fan-floors-v4-v1-0-b8d1c31a99a9@gmail.com/

Signed-off-by: Bartu Alev <bartualev@gmail.com>
---
Bartu Alev (3):
      platform/asus: asus-wmi: Fix NULL deref and integer handling in asus_wmi_evaluate_method_buf()
      platform/asus: asus-wmi: Use __free(kfree) in asus_wmi_evaluate_method_buf()
      platform/asus: asus-wmi: Document asus_wmi_evaluate_method_buf()

 drivers/platform/asus/asus-wmi.c | 63 +++++++++++++++++++++++++++++++---------
 1 file changed, 49 insertions(+), 14 deletions(-)
---
base-commit: f09fec5a32d43dd3f9e32d531d05422a9f6191d0
change-id: 20261202-asus-wmi-eval-buf-d97eb912c6d2

Best regards,
--  
Bartu Alev <bartualev@gmail.com>

