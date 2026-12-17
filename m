Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510354;
	b=aS3t+ostxOn30T93rRzQaNkFjDwcSHT0+ohrDkWjzOhKQN6YTIT8tOnaAe/xGHQXoP+L
	 2nP3c2k8Q2YBTDNJ1Rh0GXv3FVGFsjlQWVGNKXuU2pzcbLT2xsJmH/zTTwhAcZZOIiDV3
	 KzWzzn7LfFHcgKSF0cwhj74zXROCfIR5dotXxSBp+p5/Fy/pFBAVrOl7XVHc3Bc7d7BnS
	 bc7k+nCe61KxB9r/fLBHETdDrTvtxfGadWh7C+rz7z8Fvf52hU+klFI5+4fBFwkhRcVgf
	 9cVrn/bEP06CHFlv8fv+uWt3mpPR+yVic+tEyo+WyBHLvptNaoeB3zhMccGBcUnLVhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510354;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version:X-Virus-Scanned:X-Virus-Status:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=5uwFbfCeVNI0kPdwA0+kq/14XFX5cqgjtJEheiYd8Ss=;
	b=dJ+sy4ru2rZrWBj5kPQNID88kwzOuDWMi8AzQuGamHzrQMJKpImlPesXslcJrBzJuH92
	 lu8CSHk+ozKMciQdCtvscQmaC951SIxnXRJ4MC3RZPf/HvbVd81csj/EOmlBN/WnmYfh2
	 dl1SWsDgHMrpmnGf+i+93szWG7uFhzsN21OA7/Lfzma3AaAtAOutKWp/IAjONBfRL05Ky
	 RzUpCnqwzAmkgGSmtbqMfRU3dZK5a95GjCebvZ2ge6doQGgcKEBZDYz/dAMFA/v3cqize
	 6Q0VemFkUJRANK/BI/XKkjD0f/4LQME3k7wOISPbvOafZqxCvzvCg4WU5eF9yjtZhNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morknet.de;
	spf=pass smtp.mailfrom=morknet.de;
	dkim=pass header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=JMz7JN43;
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FCE606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FCE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morknet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morknet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=JMz7JN43
DKIM2-Signature:  i=1; m=1; t=1797510351;
 mf=PGxpbnV4LWRldkBtb3JrbmV0LmRlPg==;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=morknet.de;
 s=s1-ionos:rsa-sha256:bD9VW2Jl9a5/8EQo6jS5Atm8Jxn/
   3Z2QPte29fSfPnhtPjtMfsVh6QJPl1U6appko1eVq0q3weLUhOTbuBupuJEmpypyDOy8pcrjxhc
   7pzbSJFe7ippLQBwsDQf4G1aLdh4YI3J7m+4tyCGr4Aoat9tfcWE0e8JqE2MOxMaZdi0Ncy/Qij
   H/t1AfXiFkY2VSpBNDpp5rcroMhgPpf+xi1wwtGpzmCKugmhQTf1uveoe4kdgWgSOSgAWDQd3YT
   oDGW4OYEtIPZqXQ2UD0haMwEjEdnys9jlpQXzRZActCTK52c/JS/tadCD+mZuEexK4Mj+GP+T5h
   6VdgsIVkvjLE0A==;
Message-Instance:  m=1;
 h=sha256:
   6F95OckhkFjRJM6oKloZvtZUaAjoeRwdazn0/YVRNss=:
   5uwFbfCeVNI0kPdwA0+kq/14XFX5cqgjtJEheiYd8Ss=,
  sha512:
   jMlnvkhP26akxzn4spf03sz55DiKk5XCPciI79UQcYvOrbfo6+KueVq8RscngAsJrGGxqL4gobaYBB26BquW1A==:
   eG7YANGtKMZWCewMmOxrNq3+QcX3JVZvHZHL381OG87fOMhUQa81ZBCtJqjz/gK43fA2t8KV47pRXhMu5DS7Vw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morknet.de;
	s=s1-ionos; t=1797510338; x=1798115138; i=linux-dev@morknet.de;
	bh=5uwFbfCeVNI0kPdwA0+kq/14XFX5cqgjtJEheiYd8Ss=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=JMz7JN43XDFb6r0UuDkcijB0KT1roexResW9FlDWvb7DcQfiFj36zrM46q+DFwJd
	 4/C7y7PEskqlbIOLJeiM7P/TZ+/Sm0DNrHNGhAA+5qnC/oDaoJxZLLfWGMWh66Dy8
	 lbC7+7YJEZg9X3761CSldw5z1nLQ7U7pmZlIWpolRhrMmb5j0zHZEcdIC2DQi1bqT
	 FUYhnKf0yJ+7VodDObV4VxvGRF9mTTMxqnSxzK3DJmAoF2pjR7YhunjRs8stBYRih
	 C1dSHe2YBBn7a4KZrYlAQY/wBtRxGxFQrgyKuDLPceck6tSzb4EEYV4mGlHw/U1XZ
	 YgSYzFCQ4njSX9TFXg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [212.227.15.167]) with ESMTPSA (Nemesis) id 1M3D7V-1xhCQR0Eqz-001zUj; Thu, 17
 Dec 2026 13:25:38 +0100
Received: from sagittarius.morknet.de (sagittarius.morknet.de [192.168.19.11])
	by mail.morknet.de (8.18.1/8.18.1) with ESMTPS id 6BHCPaZJ295431
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 17 Dec 2026 13:25:36 +0100
Received: from sagittarius.morknet.de (localhost [127.0.0.1])
	by sagittarius.morknet.de (8.18.1/8.18.1) with ESMTP id 6BHCPanX1587218;
	Thu, 17 Dec 2026 13:25:36 +0100
From: "Steffen A. Mork" <linux-dev@morknet.de>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Daniel Palmer <daniel@0x0f.com>, linux-m68k@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        "Steffen A. Mork" <linux-dev@morknet.de>
Subject: [PATCH] m68k: defconfig: Enable CGROUPS on Amiga
Date: Thu, 17 Dec 2026 13:25:18 +0100
Message-ID: <20261217122518.1587192-1-linux-dev@morknet.de>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 1.5.5 at scorpius
X-Virus-Status: Clean
X-Provags-ID: V03:K1:HlKMrZD1+IqSkXBjBheyLet4h4ObDvdhkr8XYqMRTbwR/lubr9v
 3/Yt5fCnNuri+M6grRQ6HsS0G8WAM5EPfvnaf8DRLlvTVjmxnMspV+v8pRqpLA+VTnDNxX7
 +V6uaFGdFwlWYzChJcH4wyyQyPffaylq1+rFdsK7FVCR0x4aG+Vbw1X0Lw7Jl+NEYhG671y
 GAEi/CFUZpwCYYXH/QwzA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:yckAoira2xs=;JcDaea9LxgvtOg84j3vW2Ddk2X8
 RxC8GGFXJPAvD6O2SibPXf19lVsb4vEnJvbqenA4xYvYB7txuNFdGeO8GIxbwLePXLPDf6CIg
 dyiMG/aBj6YRCWdd7tw8VgnGG8NQH/OVeAH2/anXd/YxZL3Ufamtzvdr3fMk6NAQzMnvdUxx9
 KM+a3m/RuoR1L/ZAjPe9P3ChUMwHuNnXIgJVhU2lNHlaaYS7MS1Do2KkdcoYf0bl+YRn5qRoA
 6yHeW5LLx4fcDNUYP4KB1zymIy6jWea1C++sypc/7MVT88yenG+MdNnXmXqvup9iw/XU7byLw
 uUy+FUVepWKynIBkSXRbRpldo3Jcj5YP5zg3c+d6YEj99lrWdkQUBC5BfZgwQyLkwUwVt0jpR
 /FzDPc97YoYkifNJgfJMLSvcxoYPbRQzHBX+b9eKT2aZvWdBpdl5J+F7xmisPTHgioa4miJsB
 2c7FqARTHJxyLpX98clwbol2OisND2PhufSLuhZfM8YumSPgTuqWFtAUMubS6GxlYrVCHMday
 2QbASfryog4EwlLlBtjRnNptLenGB0TBYOvfWPBU2WZn8j47QXIFPZk+yY2MfFdtTh+vgCbuR
 MGq7ex7u3RuqlshImzm2qY/D81xqplqN1GmG/cHBy7EgG9bsqVKEmaEr99Id+EhMMoCy+2J6g
 CCekpn4lWrjQtM8N+p6hObyqcvBAUB8M8/6AW0ZPTj+NhBOdkWj3fC7CGpGDVnWzZVkJOcwLF
 g3ftFFXM1PR593ZqoDCw8EXxwcYlpI5aR4SLy6ukuVMsNkFfJ0DOqgAprW1NDa/1hYzPo5r1l
 f93IWovHodLhRrqa9AmfFkp/h58RB/4tdQfuiOt8Y9vwRvf26bA+RTr7UX7KZ2Ux9PDHcWP+4
 KeNfk5BUXtINhLWq6ACQnhRdpDXFHVlLpX1KdkPHTWNCsjzxKmJMzdQ9TKflx/nOAkTx/TE7i
 BR2bMk/dZzEor/NIgTY+OHzSYEoQeZeU57IoGiZzFB+Qy+dvxnYuJcunB0LW5PFyfPDLpVkoi
 fbFhQTcNbxCd75LfzfHznAzlIwwfnJ76kQTaiy3w76vk+Z0Q7wucOtfcHBRnk4Y5VowW0gQ82
 v33TpleDJQYodVDdtt6Y3uhcB4t7uYIxiQUh2rkE1ORKIIxULh2dL5nfB61kXqK2I+BnhEPJI
 KQq1bt31B1yXjnbbgBMIJLdMfSpq1xCctgF5++/EvTbZpuejsagAFfoWvGToRkA49g28SuQJL
 wVS2t3Rm7ZRZYoH+9iUuwSDYTw3RYdeZSTGEGBK7t+Lt6FriSdFIHpCSQNxtkST1+VLGKMSgy
 mqnm4F6Zo6ol3Ji7IG3sdxuOA5T5dYMzm1dJdebXATqcF1i2qXkMOPw0fb4ew8VxbOX2bbhWx
 BFZ+Db40h5dnoWNbpeR6bX5YlKNSzo0MivKqSWtdRTFPUmRipMz/Abu2O+N6mUfE7XPa5Upy6
 DBl8fv8VZreSsNHlmgFWKxWFS3ms4WyigtgMoo/nIdgfbDybD76PdJmH/fpmGbEtKMiaT3422
 tHru8vYTeZPQW4fQ3RqO3f7e4msREILK0Z0JF2si52OjpSbKCGWpD+85c8fsvJkg0Mcs3xwXQ
 qm17LP44zcUutgaWVyXuDxoWDwXDO/QKWeGASd6JyyOMuxbQSb9bJVSAD8fEsFxHCxNW69G1r
 SaR5DcvUrUWaJTpvYEx8r/Lnx/cg/Dm/Nn+4TD8UHM1z6j/jcJ2Ufw6OHrfzHPZOSKnOYwmPj
 fHtCXwgVidzsskQGhrrgbp29kvcVOT92G64jzaZM1fe4yrwcr4AKcUWm8Dp/tsicvjwCb+RpX
 7YecR+JTrxtWUZZhDLY+0MgaM3zhfnMWsSDMSHouQzquq4VME2aoQwOzuABMa1gVMrCyu4yDx
 KYTuuLgOA6M7WQp2VQh6pjZTH4F2wwbxvEqtztgm3YtIiOTzPgw4yE6yORVMs2+P1Iv3+WY7w
 OiemgTRHUol5uBUEbHti5S6kkd3KwyxuUKWpDdKtONLg4pn4SCxAzs7SPLfsucOFBh16kOkyl
 wEOF/AQlJslkMoJa682yk4Qo1wywsg77biZnzwPblcmY7B+huEJ41yMW47RmmAztlo237/yyI
 IdWwU+LOCvhb7TFxuaSYcJa4vD5eRd3QnJrWCo7T2aCfKINjzkL6Fzqp9cRwjfvDJ7Kw8TCri
 63oDfSgt2WoHMeDSAn88vSoq+kenBwKaDVM9Ho0EJxgQK5964fomEtJirSTTcoT6CVdvEt2KC
 zY17mAdwjyAx5qx8pV5sb/9sW6dpLmAm7KsK7Buy5eZyw0+NcAgt9AlNeL2czewyaCrbMs5M/
 oSLDPAAe8Ytro4azBQGEhg9Tsjs4aK3csuAFnbiCyegXCz3aLmnWCx4Gy4dgjZtItArw+SteS
 kIZ0lhjr9pO5Jf/+8fvRyipNFFbN2PwGhkRwFlGIIy56JNvl5RLcaQoLicGLZZiHba5eG7/+h
 A1SoYCa2UCY2QZt5MYjf22xAlJuupeRLeiIMBjSrGa2B1+3gEmo9UcZko77OuW3Bx92wgAlpb
 VujPu7w0XrfxyrAJrtTZOo5pwX/gFk94KQWlAkUYF83opRmF2MglmJRvvr7FfttJhAsjj1ALR
 0dZz0N9kW1wbGmzKtRDW25JM14+5u/a28zouD77Vs4p+2tyScwOh51C2KmiNZs4hEz6TFaBZP
 bLRVxSZk1Q+K5e6QP+sKGuZ6R+yC61V+omlVvswQ+8stAbLVW1jszYIiL/a4W5m52OcvQe2QW
 XXeMGr91YMUrd+hCQLaSAAMsIgDZAk69Jbo2szq68e2v6GA4c/+f+88+QxbS6eyYAAH7WbnwV
 sz1BXqSOEmGFs69qd7HQokHTA7UcZZe213jmLNPeUAyC8/jCy1Yp58t3dO8BTxdLqk5oBCMqH
 Sxsf+jDAgPhT6nffwWOYwe1DBv/5e4lNXH1k6yAk1X7dmpghfDnwWnDEIW3Pf

On Debian/Sid, systemd is the preferred init system. It strictly
requires CONFIG_CGROUPS support; without it, systemd will refuse to
proceed with the operating system boot process. To prevent further
warnings, the options CONFIG_CGROUP_PIDS and CONFIG_CGROUP_BPF are
also enabled.

Tested-by: Steffen A. Mork <linux-dev@morknet.de> # native Amiga 2000
Tested-by: Steffen A. Mork <linux-dev@morknet.de> # FS-UAE virtual Amiga 3=
000
Signed-off-by: Steffen A. Mork <linux-dev@morknet.de>
=2D--
 arch/m68k/configs/amiga_defconfig | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/m68k/configs/amiga_defconfig b/arch/m68k/configs/amiga_d=
efconfig
index e2d474e8cb8f..c32c9627e331 100644
=2D-- a/arch/m68k/configs/amiga_defconfig
+++ b/arch/m68k/configs/amiga_defconfig
@@ -4,6 +4,9 @@ CONFIG_POSIX_MQUEUE=3Dy
 CONFIG_BSD_PROCESS_ACCT=3Dy
 CONFIG_BSD_PROCESS_ACCT_V3=3Dy
 CONFIG_LOG_BUF_SHIFT=3D16
+CONFIG_CGROUPS=3Dy
+CONFIG_CGROUP_PIDS=3Dy
+CONFIG_CGROUP_BPF=3Dy
 # CONFIG_UTS_NS is not set
 # CONFIG_IPC_NS is not set
 # CONFIG_PID_NS is not set
@@ -552,8 +555,6 @@ CONFIG_CRYPTO_USER_API_AEAD=3Dm
 CONFIG_PRIME_NUMBERS=3Dm
 CONFIG_CRC_ENABLE_ALL_FOR_KUNIT=3Dm
 CONFIG_CRC_BENCHMARK=3Dy
-CONFIG_XOR_BENCHMARK=3Dy
-CONFIG_RAID6_PQ_KUNIT_BENCHMARK=3Dy
 CONFIG_XZ_DEC_TEST=3Dm
 # CONFIG_SECTION_MISMATCH_WARN_ONLY is not set
 CONFIG_MAGIC_SYSRQ=3Dy
=2D-=20
2.43.0

