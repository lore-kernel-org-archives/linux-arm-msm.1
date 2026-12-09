Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785010;
	b=1QKH3OIoKORCpWEm67ckeUx3GXt1WWYNgRxd1RQOsM498Hwky9TCZr4o34E7gXUTJWO2
	 DwfGPQz3tKJzEZXE4q3jqEkJMxOEogBYT56rz4uJ02sy33wdL26rfhJ023jidQ5hkbtht
	 4SzIKFK26lJ9RArC5U0h2SRMekZk3/T6KfSGnI33YC81T6JH9DtNvj+jW3l+Fpus19CPG
	 yQplihKWaUbARq4L/pNirfZGojzOnknEWXmvRs0IvEqSH8bh796V92Uxw/wevschNfjPC
	 APOI+ukYWgkboKdS2mxQKeax54aaUYFhcJfNtpFwh+neYisVgnkY2JtDCBJV5J/ZQ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785010;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QJ90IMcYtyl7LxhXtg4ongdhdzSsaAHWt0vhQAND6UM=;
	b=SSYM3D0oMVwk3DgURpG5Vq56zl65aXntN+wY4lo2sohvrmNC64xZI5EimexJupVn1Cc7
	 103qfTCl/xsBBX396Ms7brq3BCyuNlgUJPDhliuFj6FYpq5VrKeBW0m6xfZYS9r3q+Vg+
	 os3ZjinrVCkLtrD0oeZ7D/TvTRn/T6DQl8v9gXZmNgXASJCckQq+0cDxJy9KqKk6qxHql
	 0L02rj6IigTinJLoU4VeoU/CRbGGVGUSJ5L1ansl51ZhsrwyymRSc8sPhrJAyLNE6gSkN
	 T5VEy+wkUwj6WytNI5qFnJT6YCT4Z0PU6EuwByWQxZ+ZXHDj85D5nQDff/uYu6OfB8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKpz+QIY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yg2lSJDT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841FF606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 02:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKpz+QIY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yg2lSJDT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kjm8e025313
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 02:56:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=QJ90IMcYtyl7LxhXtg4ongdhdzSsaAHWt0v
	hQAND6UM=; b=YKpz+QIYQNUJssL8u9OAib85XJjKdZtUTL+KEWwd2mTuIIXUhKB
	2BWIbWRDp6IgH1w8OVF9H6hMT4GyqChB83cp+vhbMxu7IPzn7rHa5pC/tlE899zC
	PAaRFMl4xSalv2tdLr+c7GiimEZjNHI/pFLyIbbD5xL4ibf+b7UuOsfS48owzjOy
	iNma3EV+hVMu+NG7JbtpPk8x/maGMLUPJOjvpqvE3JE+iD0FZG9iurcw6/bWxHsN
	J399nqEYG6IJh8WklWOFQ3sNMXk35VZdpApNQAyLTUjHyDoXfUh9tULriGw6g2He
	nLHDCsmKYBMcq58l+fqKZ3pNRsRxckE1SsA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerer9bvt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:56:49 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d6036854so1146522c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 18:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796785009; x=1797389809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QJ90IMcYtyl7LxhXtg4ongdhdzSsaAHWt0vhQAND6UM=;
        b=Yg2lSJDTvpZTG3/G+/gBUQuFdv+lf1aDsUZTKqHu0F8jNDiEU7XnetGCnpDY7ZAhXO
         majU5CbdUn4+89GWuqFqQJ77Yse4Miw+rR6sXOozucLvddcpsiTEyhQCtYMR1TbykQ9N
         LfVnuUFxmqmm4H87+hbM2MUqo27Std7qXBUoPOSwtPJwDuG/D2ua9/SIUDC+7ljMOj1A
         2PmxWFHSRL82o4/rDuMgCSDenhVNSqdXXHLcjn8yKXXqccUwlw2gWxjK2buL7jTzbOJR
         Hcz+N7W490fm/9RJQQr0c2VfpGMJYtNuq9Ku2sYx9/Zh9o0dr/bNx3/aQANeb0xcafwI
         ViHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785009; x=1797389809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QJ90IMcYtyl7LxhXtg4ongdhdzSsaAHWt0vhQAND6UM=;
        b=Xkcnp4BKNSW4LobZjUX8JIqAxyUkiF7of4P/mzwi94BMgf6vpCjwS3oYera3/MNteK
         OogI688CdCPSc6G9yt6Cj1dooRF36YJSjyW5CmF7Rz/7H2cVp4gZS3T9bvyOniAqaJfZ
         LjqkdaIZPaDco3vkl5CdbjPbXgLXKYzNwhJA0Og2RqNmYF+x2Ogfwl3Cw9OMRZ9oBN47
         pz4nYeuoBNlldhOZ8OvmUKag784q2Cn/LMQ+SxB5UgJmnwpCKEUGWU0bsMPajw1cP0IK
         QzTaN3w0cNxvum3jwqDKrg/m3jzxK7CVra/J33SFbSxwmNKtdukAhHkx7inXsggS9ct8
         o2iA==
X-Forwarded-Encrypted: i=1; AL+hErGLFDpn9qY+w1tk2m/Htew3q0Y2t9nMVyEISCREQ31pvTgFfTWyP28eGmU3hh6FscS8dH4c8JXbV/jwSvEY@vger.kernel.org
X-Gm-Message-State: APuU4Z/ddlTwwtJbRh59htplfpw9KlGwm/3Up7S+0Hk5PDWw3aZZWdak
	G6Eayr2+6zNKOdJIJLhuLrLlRNS39R7PZzPjYKZ0efxR7VccrT7IQw8wj3gmSvjz4SbsAt6gzgp
	rlt9CucnHX4kcBv9DurL4PnN72SCuzD3qj8UbtGOqmHH52yPMrIxJ4rI7G56gSsnGT1bG
X-Gm-Gg: AZFdTZeBWuTAIJKa7K3+yCbJPJw9j5Gg9RDA0djVcyNa9lXaRBqGG3lIuIDJTJNzjzs
	GG4faEQVrvvspCafAv8/xr9osRh/Xm/uSzHyBLoODEs7lA52GCae+344CTSIJX7zfb0MjeoWaYw
	0VJ4I11BsqHUNVLRS1lDbW2BlTrQgfiwPItvHA2xyKJI0z5FuT3rtaQl4KSAlZVAKntoSpZiHPN
	8prcEWEkeN5dveem0Suhrdh2NH5rYNIZlZmBdQ2Cbtqh3iMfcTfApmGm3h84b9jTEmh7rVgnert
	WSYb9/vjHfRK+jnJDovrVfZLY87zSpDID1JQ2+8paMzhUPBWlRACfrE7XDa/Z9aB0sPQrwH1vs2
	aJg/uVz4ZypreJvJrsfN5MPsFzswkY3ZK5D0cUTsuMu7TDYpFRcXaFGCoho3yuJeJHQfrSEcskh
	lgMyfHP0h2olazIzx9dM4X5uwvBbrNdrju
X-Received: by 2002:a05:701a:c9cd:10b0:1b5:c3a5:3f5 with SMTP id a92af1059eb24-1b5fe809d5emr948572c88.10.1796785008861;
        Tue, 08 Dec 2026 18:56:48 -0800 (PST)
X-Received: by 2002:a05:701a:c9cd:10b0:1b5:c3a5:3f5 with SMTP id a92af1059eb24-1b5fe809d5emr948555c88.10.1796785008345;
        Tue, 08 Dec 2026 18:56:48 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm3383311c88.7.2026.12.08.18.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:56:48 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers
Date: Wed,  9 Dec 2026 10:56:42 +0800
Message-ID: <20261209025642.233148-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfX/yO6IMSMYH6r
 baSXhZ5uMvyV1f1yQvr4tqGxjJDiAjJNJW8fYEvWQoVPuBiPIfnw88dqwk0n4Geh35jaCE1ozj8
 UqRc2z2sie1Ciirr6O2UIIo0BXia25GrxRwv1R2S4ZYmvUbgAqVvMFIoQFMZj/SbIqrWGxDGf7B
 cNaaXlgZB9WZOwyx089lFbE16yjkZ7Nh1LHJIjkoBW0UVkuiWs9v/SXs1L47tqTdVGl29CRX1nK
 AjqlSNRz7Zjrcfjvf9KBaWbxe7TzboXTZFSqKmwUlyiJVW0/lL0iMKLqZBVaZ2GMlihh1Sr5por
 9vvAZATTdH0wycwe/SRXKXZwYgk9eBZzgCDeq99ILamHyX0ll8Atpu9RSRpAn/8uuJJLzQacjfr
 jj5zyPACkGD8hTKG4FfThee3/HxjZEQEqwyfV36aCjWI5HUJy/jSpg8ux1BpG8e0VyBq9Q1krHR
 0HEMsvQ2zOfirFG9ekQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfX2hJB+fJ/fEp0
 diLpOQH3Qf4i4KmrZyf5pVbljSJFG8dOfyXoIQpx42jxXujbHdzyoPNUFARgCx+7ARWH/xKU/2d
 iD7OTsZDfulJAJ9nCsvVJBlVVMjC6IM=
X-Proofpoint-ORIG-GUID: KmFmOexnp3QzB9Pywr40QxPMIXy704-i
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b18c371 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Y4Inp1xfyx_JXr0qu3kA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: KmFmOexnp3QzB9Pywr40QxPMIXy704-i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090008

From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

Qualcomm Nord RIDE and RRD boards use the PCM1681 audio codec for
playback and the ADAU1977 codec for Capture. Enable both drivers
as modules in arm64_defconfig.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7..2b815cdf0b63 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1102,6 +1102,7 @@ CONFIG_SND_USB_AUDIO=m
 CONFIG_SND_USB_AUDIO_QMI=m
 CONFIG_SND_SOC=m
 CONFIG_SND_SOC_USB=m
+CONFIG_SND_SOC_ADAU1977_I2C=m
 CONFIG_SND_SOC_APPLE_MCA=m
 CONFIG_SND_BCM2835_SOC_I2S=m
 CONFIG_SND_SOC_FSL_ASRC=m
@@ -1122,6 +1123,7 @@ CONFIG_SND_SOC_MT8195=m
 CONFIG_SND_SOC_MT8195_MT6359=m
 CONFIG_SND_SOC_MT8365=m
 CONFIG_SND_SOC_MT8365_MT6357=m
+CONFIG_SND_SOC_PCM1681=m
 CONFIG_SND_MESON_AXG_SOUND_CARD=m
 CONFIG_SND_MESON_GX_SOUND_CARD=m
 CONFIG_SND_SOC_QCOM=m
-- 
2.43.0

