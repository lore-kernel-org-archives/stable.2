Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911146;
	b=maXzLnAfq/Dl+CoqhlSmvCCY6Jc8Lvls8/08HNeQ1MjiZbcLxCXv66AYTgKiVryQ6AMw
	 31Wn+a6mLrTFeriFzNIQsnQUrnVu9RGBGSFbKkRvK/O89MMrxfHZrAyJx+XDlFdo7PP3Z
	 4UhoTf9wtjzt9rQk/V/FuzQE8fnbxhdiEODb78BXpY1ODox3eOkXOSOnFWfNDwNJTQBr+
	 qBxRRDqU/ssAbpj12J034CbohucuS2GN0iDvmvlnpcx14wLSAMaTqy/ONUHh4VpLR7OH8
	 wWNj7P8gl1xS5hdbHuhm3Dd7mku4ST7QebWtzXwFPvZDGE5838aI3rJOm/EGRcbopNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=eyJgUGtDLADN4qv5VOZN/ffbG0fgKcyLhYiNHDA3uJ4=;
	b=UECdTdx6AcFS/HYeirEAoNg9EMQTWMjr+YCCgr8O89jTGMdOBVrBRSny/HUjziWOp9P6
	 ilczo6wA+4Jcp5+HCw+Id8oqNvdEyfBbH9vlFv94NN7xvmNY1bciPAwyaU+f8vgxiDTy7
	 wH1US1qzmyJhNTwIzRYpaclviY9U7aOLrRhYzmwEH3lZibIFRNrjWDXQ53HTPfyrICsk1
	 7z9sJHT87T7wta4NZUKM6y741Yapaa9TIAprm91kaJr4EAaczGtr6Vl0OUBB2lbdfwlfU
	 +Y/7T3NdCGbMv/3HGvRaQpGgSiZu8TnP1kS8wtjtiIPJqEsBmHQv3xrZ28MSm7ZRvYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=AcGw9988;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389F9606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=AcGw9988
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38190551625so3362102eec.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796911145; x=1797515945; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eyJgUGtDLADN4qv5VOZN/ffbG0fgKcyLhYiNHDA3uJ4=;
        b=AcGw9988XF2U8gUySxvIE0nb7zlBR50xCQGoZvCDJnRqDZS7jZA+syyOILlOgpBoNY
         BVyMX+z2ZXauM99oSnuXr8EZSeaHUJC+VPbBQX4pEXSmfb+kPNESXCbqKvecKU7erGEy
         pLDDJiW/kUpgmITg2RWHxZoykuBHTH4SMNEMEUUTu7zflbUd+yCkZ/dZmCOHVrz1rq+k
         HM1/m1xiHU9E/2pogooYaTzzNK/PHnIHH13yNPo+AsX3UMlV15OLO+vn682y4FIE2Qfy
         g/dfY6wuMyY4mUMaRst4e9J9AkD2tS0lZslAB+0Qz0RzHo7kJVQMmEzj4jGb76wh2ytr
         nAPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911145; x=1797515945;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyJgUGtDLADN4qv5VOZN/ffbG0fgKcyLhYiNHDA3uJ4=;
        b=b7fsd5SRBMcyMECQR8u5/culd1hUakZ1HBYJND9mhJeeSJkUCb5rOHtgm1oajnWkoi
         1niOyq7IMSxGYDL5yFZuLQrbJ4nz4lOn44wqLPahbN2IZz/vZXqIz26iFrgyMTYWaxNl
         yyL0NVzjbht0Ns6PLGU3WEx72qe95GLnA+XBVNefwRoR2ACtGH97cgr1A57fc/LmPLkR
         LDtK8EIpwheN5Dt0RmM4R32+/YDg/jT1kW5pf2dFpUuju9shXQDzOrlK8ab3KAbTyIBH
         WnnUfXeZrnyy8NwrX7ShDlSU44SgyQsfhbcEovmiUNAcU16cfgbo5edf+yqw08omlT//
         /ZQA==
X-Gm-Message-State: AB4q+uHD0p0hRBUCuICZgsQw97btjNKj/dF71wKy+0Pk9B7dvdMj7bfp
	xt36wQgb7uIxWp6UK/qVPeWXbOsJls2X4jJiBNfoGPjE/Jdwi6CQOb09QI8mgISf8S/Zl6RHtMK
	vbQi8
X-Gm-Gg: AZFdTZfUKD8iJ2R+zXZkYYhfsEyhcu2C32n6SoPUJs3Rf4hZiBvDHhlKQTEc1cmpah2
	W38ypZy7gtL5p4Gnkb9khgSbp+/1oMRzBBuYsCvZfEa4vX7np7AHDLQA4uDvAy/vrGkWImpwpF8
	JPyPWwyulvfRyCjBdTkA+eJWICUlY67W9qJ6QcEskt7o6qMpBQsZjkSBJLER3zk7kGqa+Dp1S/K
	aUTJ6ZdKOzgnihRM9iolGIbFXbzwZWzXjeVrbjDXRVKWEfJx39EoDo9/hGpGkItZs2jcXylDghE
	959xFQEKQ2cZzsHp0jpxYz42xywGeEm+x6a+A/DEJLjSu6fzIUQ5uzxVYTnjEcXdzLPcX38clYj
	v7dJcTpXF35ZamLwZXyoVnABRJ0PRct629sJlfXcwZL8yv8gRSvLaShGU27mt5e61suWRwH6L0Q
	XvVS4ODiLjU4zO4+MqTE8VWNvql1Z4xNpUHlquqZssm4S4P8UlcmE3Xt3p3Rxw/ZXK8B48/7fAb
	8XixBXmGe8BCcTXI1KSWAYSLbWD6BzhJwJurdxEQ9/IO77Xfj8fcOKgeV6/imulN2CCrXOnNywu
	pesZctuKDLjjMBu0P+2pdA==
X-Received: by 2002:a05:7300:f894:b0:387:235e:da0a with SMTP id 5a478bee46e88-389bc5b43aamr5691533eec.22.1796911145058;
        Thu, 10 Dec 2026 05:59:05 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm17849048eec.28.2026.12.10.05.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:59:04 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: [REGRESSION] stable-rc/linux-6.1.y: (build)call to undeclared
 function
 'ucsi_sync_control_common'; ISO C99 and...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 13:59:04 -0000
Message-ID: <179691114354.38397.9938875832285450643@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.1.y:

---
call to undeclared function 'ucsi_sync_control_common'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration] in drivers/usb/typec/ucsi/ucsi_acpi.o (drivers/usb/typec/ucsi/ucsi_acpi.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
drivers/usb/typec/ucsi/ucsi_acpi.c:232:8: error: call to undeclared function 'ucsi_sync_control_common'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  232 |         ret = ucsi_sync_control_common(ucsi, command, cci, val, len,
      |               ^
  CC [M]  drivers/usb/gadget/function/f_printer.o
drivers/usb/typec/ucsi/ucsi_acpi.c:251:18: error: use of undeclared identifier 'ucsi_acpi_read_version'
  251 |         .read_version = ucsi_acpi_read_version,
      |                         ^~~~~~~~~~~~~~~~~~~~~~
drivers/usb/typec/ucsi/ucsi_acpi.c:252:14: error: use of undeclared identifier 'ucsi_acpi_read_cci'; did you mean 'ucsi_acpi_read'?
  252 |         .read_cci = ucsi_acpi_read_cci,
      |                     ^~~~~~~~~~~~~~~~~~
      |                     ucsi_acpi_read
drivers/usb/typec/ucsi/ucsi_acpi.c:49:12: note: 'ucsi_acpi_read' declared here
   49 | static int ucsi_acpi_read(struct ucsi *ucsi, unsigned int offset,
      |            ^
drivers/usb/typec/ucsi/ucsi_acpi.c:253:14: error: use of undeclared identifier 'ucsi_acpi_poll_cci'
  253 |         .poll_cci = ucsi_acpi_poll_cci,
      |                     ^~~~~~~~~~~~~~~~~~
drivers/usb/typec/ucsi/ucsi_acpi.c:254:21: error: use of undeclared identifier 'ucsi_acpi_read_message_in'
  254 |         .read_message_in = ucsi_acpi_read_message_in,
      |                            ^~~~~~~~~~~~~~~~~~~~~~~~~
drivers/usb/typec/ucsi/ucsi_acpi.c:256:19: error: use of undeclared identifier 'ucsi_acpi_async_control'; did you mean 'ucsi_dell_sync_control'?
  256 |         .async_control = ucsi_acpi_async_control
      |                          ^~~~~~~~~~~~~~~~~~~~~~~
      |                          ucsi_dell_sync_control
drivers/usb/typec/ucsi/ucsi_acpi.c:226:12: note: 'ucsi_dell_sync_control' declared here
  226 | static int ucsi_dell_sync_control(struct ucsi *ucsi, u64 command, u32 *cci,
      |            ^
6 errors generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:c8ce827874469357600848f718f1af815270491c
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  06c436a160d47831b7e3a5fe9f29a6a3c41b160b

# Builds where the incident occurred:

## defconfig+allmodconfig on (arm64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a918e1849c4b872e745ef

## i386_defconfig+allmodconfig+CONFIG_FRAME_WARN=2048 on (i386):
- compiler: clang-21
- config: https://files.kernelci.org/kbuild-clang-21-i386-allmodconfig-6b1a91f41849c4b872e748f2/.config
- dashboard: https://d.kernelci.org/build/maestro:6b1a91f41849c4b872e748f2

## x86_64_defconfig+allmodconfig on (x86_64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a919b1849c4b872e746e5

#kernelci issue maestro:c8ce827874469357600848f718f1af815270491c

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
