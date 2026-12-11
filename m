Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007699;
	b=5VLqfFUsHafvnBUIEsaWAG/GlqhEkmqknJE2NyswfCcX+CqvsUoH37g/wFNGTCyvRDgZ
	 wnNAYzmD4HojYpZ1LsJ4+e8kBpaDbLmBsBn3nnQ4381M+n+6tsz/eFfjc5dnZmk5A7d/Q
	 S9OreZ59XLEde+A/gKiUm9qXQY9qtnsIvHIvruljMYjx0DzkwATTWwi5u8JaP4PActtiW
	 K9cCoYPrit0UvBJoxmQUefBOszEgkC7v6bC2gLh4FVhEUgRnpNn1JCjtygGk0LOmtyQwp
	 XX6IZK2JiRA5MOp3/MUR9r+n8nx4EiCJIU7ew+B2x84tQm8WRX/thcH3YOhVPCXdNTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
	b=GWx/IvOgAvppVZEDkppoFlj8U0iCxh9Cbm7v43d/gm+qfngLAZ7tbW/THhVV2mPRIQVe
	 8leZO///QQdIdPLVzfPBD+n0PKyVCinQ6k68B3IhDn7E4J/Ht/dL8q283Rk1trA1+LztI
	 jHGPLU4Ead5ZkBfAu1MZA28u0J6uQ6kahJYVAlrqEYK/x2lBNxV2Cis9NuI0voLuFfRzP
	 W7RFUfdvzkpTzcU6NsTZmOKnJHm1LTco+r87dkl6yXMXth7a1AKW/brndewURCpQGSYB7
	 dT6j3p8HLcSghj5bp1X+aHYOj0Nx+xsA+BIC2FZxQuQKVntvXgexYH6zzd6cRS+Idmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAYpOvTq;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C7A606A335
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C7A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAYpOvTq
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1482283a12.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007697; x=1797612497; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
        b=KAYpOvTqCt/fNCLniH+hlYvRMg3W8b3dCXIqBRl74S3YuO6J94jftQ2gBmMlNajnC4
         CS0l0u0/gkkkoEzDaLzaJMDwtx0bsEc/zN5Gbot5apOm7B/oQ5BVW7bbWTjkLCSuIEra
         eZAjVBTxSD2ijVFK6Al/J7kA1GO23rtsATwpvCSrsf9HCrtM5zc+E67rtO038AAb9eYr
         opglfrmMoSZupBRPzgT9gXbQgGE7CCoVOE7shpZMqJBWV0VB8NWAKwSHMoriMcJN0Cb+
         v+JjHiXcBkMOvDzBLCmeP11tP/ZvWO+8a15yqU7BKt0DIKDlaIKKoMhRp/hhBCxyNf3K
         xsoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007697; x=1797612497;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
        b=fefHkyFvGBFwJtpImpud55cXlTYyVR//yfgltJgxqOFN/W8J7ZWCg+lSuV1nXgeG01
         7jb9pNwBOrdDgeoAtlzhqjpH13H9hsNGAU5KaJJOXYMpLLsRkxO9Fohcnc9zGddPz8qq
         PK6UaDUBeGPpKgHV4fapffRH9n0a+Hx34yH4I8dGz+l2MfRavzmI5DWZof/Z/Zmi/LnA
         vxkKU/IysDzLWJfRnHkdR5NbG/3iXiaRxqRyZPcteQdW19wMxjnw02cCgdiG1e755LI5
         BoefYLVtlMi8uPFvYv0saN8c9scjxWUSLIuMd+AudlaxfqmxlE5uyh5FN9IdQsiVwqAa
         ujlw==
X-Forwarded-Encrypted: i=1; AL+hErErbM9z0grthlkvcYqkiVKxscAPsbewpjbfxmWcqGaJlGfEXuMtnJSbfO7JZGSzoY08cMILOpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEBec+yLTxWkwNHsq16tkCy6gPwMIGdecMhpd23iqmchBhU/wg
	/yk6f9IRc7O4/mQwBqX/nYJ0OZjPDEOD6hqiaUJjJMH+RcYfcOcAmvlFzfOWIIPE
X-Gm-Gg: AZFdTZchq6VD0plBaZgWdauJvxxzz/qtRcjDvVIZRk3GXcdqKX59KD7OU40zW31NZWS
	uhNX6fvRd16BknqlcleY2400MqBe06BSUhCbGOeHuiWxbYkT1PqkLftHkoHdnq8y4pNNRtELHR+
	ABUuzCJqof+mQzF9Xh//3kTQW5khUA2Gmihudi1ZmqRNymSiAsnuOnznQcJTsITD2MNaiw69inr
	Bpp7mvu/YZ8F2eGyzqlBscS2k3HAEzXUMt78CHv3iSdugnoX/2Boz+FZKcmOHSZ8zEb7uGs5qvN
	8wMkz0ZjhU6tOzY9ty7gF1bib3CsQK/J4v+G4Uco1C5IAaVmB/BRUsmquPEiOfKpVOXjoTrc4fL
	BIK9xxea+Rbkcb9826iFnLGwsG06PV5vuUDBri9Q0VOj7SeAdglF3kv5nW3DfMhg5kqEGW3SfY8
	S5dzqdgkN6FrhNzSByV2vmHohjtS/mdqPSEM3PZz+Jb4qZRGET9I3XxS8dgsUTkU2OqfXKPOJF3
	2TqtT4RYR7lMoRxh0PcKVsMbed160qQmQOmkPMIhnHicfi/KFtawScjTOtxd98Jw9QEi8s1GHWq
	rS1T8nK0H5PM+dXrkYZmCZxWj6IyExYwcdJ63Lah7jA=
X-Received: by 2002:a05:6402:a6ce:10b0:6bd:8508:1ce8 with SMTP id 4fb4d7f45d1cf-6c20088fc22mr1087329a12.14.1797007697581;
        Fri, 11 Dec 2026 08:48:17 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:17 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:02 +0200
Subject: [PATCH v4 5/7] dt-bindings: remoteproc: document SC7180 CDSP PAS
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-5-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Document the SC7180 CDSP Peripheral Authentication Service which is
fully compatible with the one found in SM6350.

Along with that, allow the compatibles to only contain SM6350 CDSP (or
ADSP) PAS so SC7180 CDSP can be matched by max items rule for interrupts
and power domains as well.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 .../bindings/remoteproc/qcom,sm6350-pas.yaml       | 24 ++++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
index 42e02c64347a..076906d5027c 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
@@ -15,10 +15,14 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,sm6350-adsp-pas
-      - qcom,sm6350-cdsp-pas
-      - qcom,sm6350-mpss-pas
+    oneOf:
+      - enum:
+          - qcom,sm6350-adsp-pas
+          - qcom,sm6350-cdsp-pas
+          - qcom,sm6350-mpss-pas
+      - items:
+          - const: qcom,sc7180-cdsp-pas
+          - const: qcom,sm6350-cdsp-pas
 
   reg:
     maxItems: 1
@@ -83,9 +87,10 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sm6350-adsp-pas
-            - qcom,sm6350-cdsp-pas
+          contains:
+            enum:
+              - qcom,sm6350-adsp-pas
+              - qcom,sm6350-cdsp-pas
     then:
       properties:
         interrupts:
@@ -118,8 +123,9 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sm6350-cdsp-pas
+          contains:
+            enum:
+              - qcom,sm6350-cdsp-pas
     then:
       properties:
         power-domains:

-- 
2.56.1

