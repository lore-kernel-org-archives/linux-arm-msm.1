Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725504;
	b=AIdME5NhE2DDtK/862UaGCTLBJKV0/Ri0yl7TSKqTJfU1jEw9QbLjXHBpXZT49srka4R
	 wwpK3msY/5bU8zWjWteo8HbbHTmrLb0HfKdbXWagSQUb29hdTu14tQRofrSjjfJrxoQ0n
	 hco920+2Ew+PtwPnPUAbLel3TjI38YFfBqxgZRpHmNQpysa6WAYc1OZV7s1jJ0ZLMtYuB
	 lE9thIEjDlKnKYU9wT3N1zzgG5BksKQfcqjwJE/D7ojEup4c200am4Ld+ZPbksPcpQrAh
	 Yk8CdIewNexsc8UujF1q0anAKRErGyEEbYUMViQA9nJjsi3BWWQiQBxaVOEsmdUZZjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=;
	b=SkJYfp1opMU+aBSyXInrkNhrUZx8Wpp8wa2az8Wk3fLhJCbmvw+DePC5xdTlTRGcnzGP
	 7gu+nxpp0/7IjDSkWoUmOnjLc6O0T+piLs2vV8mUg5e/Or0KvXD3V/Dq4TKtg+QhexFqk
	 AMWTd+9fE0ResjfqTWFyrbw/lfoSyP2uocILwGC9XOHznjE4z1AE2yT2S4BPVIAXALiiK
	 8058lsVjZPUPgRf42UTUeroxx/BUvnQkcNMZrDsnxaCU4/i+1wqxYheCHw1phIEysZ/gW
	 OL+qFyNWAH/3AXbD8LCjcirFAOSaCwYZcLT172RlTrJNxWjsp5HcqOrcMbhAs9QkU2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bVqZPpuN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fftO4rv+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52E0606A339
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52E0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bVqZPpuN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fftO4rv+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B868ajj2547881
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:25:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=; b=bVqZPpuNOMBZbFDl
	YJeB/c8A6ON/CbD43aC2nztOn5WQ/ERJ4skrdtEGXILOBYygyP7LyUrBBcTe9QPp
	MaJRZNhXvQcRDPCk+UggBtcJmau6Dqp8EEReBlNMxRMnEFQQuSf0Onqi6aM8cLcm
	+m00wKQWU2fdxhUnkIPiDsK3xYgPSWFAA1T6ZnxnKeQ1rcOlH5Y78cJbiGIPTdTr
	OHlRVNt3lslqkr0adtbu9TWrTS2IhU0Pg+Wk32TXBscgfcjQFEfmSamWF6ZTO/Cb
	UKV5WPjQ6Zy2SGoC2zIEfD9gliDPp9FXsNljWJxnmc64j8mdH8jRENDQ1wDumLAJ
	C+YrEA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3b6vt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:25:02 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9211d51dd37so99167386d6.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725501; x=1797330301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=;
        b=fftO4rv+QApGBG2gtxPBW7muyyVd+WBlLX/ZCOMZ9PhJ411plx5tw0UIUmbjVY0mUr
         Rcie8BQ5ziqp5GONhSFJUUAhLJnXxIXvAU1xv+TFM3dvwxZTzuCAp/hk8nouYPdiwATW
         lK9Dr7LhVTDxizDUka1oPQJlQhL8z1x3HkX8vfs8yEEoXpWoCE0Vo3UkG+pbWEajcV2F
         wt1LfITDv56iem0/25ty0MHN+g65r8Ndcl1OEYYCsoL8Es4ut/5GUkDcoQFjVXTD++kl
         nqaGO9EFLrU0EsFaiKYl41e4hcffnycE0Ukvzla1gi1hj5vPx12oxPadV5pOTzeP6FlI
         Pm1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725501; x=1797330301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=;
        b=dmubTzL5jCgjPEfvTpXGBRMowvtKTPd2/NvTS5dSJTShnstuXxVCkLakAffeGVMy4x
         wu9Tq5ns6uGbTcapL4tVhGeZlVERRrcn71XC9wlSjKYBNKmv+ZYoYmi3n3zalM/Lh6CV
         v/ihPdVYdE/h4soLudiUr1eNyhNjhHEe1uwK/QDX0fy1A8gMnkGIbzgx2RLyS52E1Ebc
         5UJrcLw9NCVCTgOqWWXoGQN/HRTB5RxBgG3s6dAkZkSzx2C4zywdsxwN5zZon/QCoOnH
         wwxkpTpQUa/Qbz89bmISmiB20Z8KTBxGbsPf68xbBDnPui0khTZs+O/8SYZp2upNA19/
         C0AQ==
X-Gm-Message-State: AB4q+uFMGXRfRGFzPYNzSysXIsSiRZzyVKwt8FJE+r//bzakmr4evcud
	ffHh7C7xGxVETI3BluQMDPUdLwwqwiSdz5e4sb0eop1nGQIJ2SZ8r3bmqjmBWpUfgTLsgPfxuWm
	P/54rkYn3vMCNEOyP0ozvmy8zcl0psdqicJKm3/KvDloo/Gcvz2KZM4zcp27kDI6AdVsH
X-Gm-Gg: AZFdTZd3G5Y2FQYEFp+3Bl7cfssZfFhs6LWrFP72+4uqBaH9ILhP/Md2hLuCNQb+KYw
	61I6SLk0agzZ+qOhtFYrhMaTQlz30waRWXD0du4y6pWP39LQYxuQ5djntAlTCfRecYFpe6/lDpA
	4oUzUuTvL6nDSXFGrunvYMRbrNEG/W5rpBHjNjNIUuKDEHtN9ifciKvHSwagL6Z2iuPDNScYQ9W
	2nrfZ87sk9sTCAwQv/l9R6iHhScYBWAbMRMR/sllR7KWb0z3fIluC2vDLIAqpd3kFQqOMkzd4Iy
	sq4ruVLlrmtVlmfM9u2UTZlqnYL+4KwPrB/XAm0OpUz4+TgEAyD0ypZkHzhXARy0UI+vaNAOZFA
	zyfyUM8dkPPVMwFwH6eO26yclWmOA5Agqi2zwEdN8+ckKNUiP8VJaMeTOnkwwEunft29QnapbsT
	iUPgpdRMIcmOiXFqNmbRtJ4av/Qz0I663HoX+f/g0J2g==
X-Received: by 2002:a05:6214:2586:b0:921:3766:8315 with SMTP id 6a1803df08f44-921e26b71e3mr201054906d6.35.1796725501321;
        Tue, 08 Dec 2026 02:25:01 -0800 (PST)
X-Received: by 2002:a05:6214:2586:b0:921:3766:8315 with SMTP id 6a1803df08f44-921e26b71e3mr201054646d6.35.1796725500665;
        Tue, 08 Dec 2026 02:25:00 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:25:00 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:24:00 +0800
Subject: [PATCH v4 10/10] arm64: defconfig: Enable OmniVision OG0VE1B
 camera sensor driver
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hamoa_evk-v4-10-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=743;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=TFm0eZmYUrb6P6UAvIUds3c8J3ELHcV+5EudZSZIvdQ=;
 b=TR6HM36SfEPawIj7oDQk1OOXumRT334lWY7/5DJe2zPzqd9gBA5zx4OnI/cC5+Bu/3MBWAqGh
 ibPbGNTNbaGAK7tzGdtXujg7APLPhbXun3Boa6EH/w7+SUFAySNJPcV
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXyd/Mz40lQkU8
 BlOH13gHKOGk7xQ8eu7NkyPhyHeGMkvOE6n3vtjBARZLbQH2imEvoKWIZdTaII+TpgWYmwyF2QE
 rzpSgtNJJXJ6tQt+iPE8kt1bMA8XmEcIDISveQ++DsLap98D10ivcwMdkWvcqSCdKqCGifZbxlz
 x+UB9hK2s0afzoOGg6CNir7AsNBUHIFJX3w3wCzPEiKj+dJzh/yjV/2NIVqJdUGFF0OTkrhD++m
 Iry+9snlNq8+Ws/DQb+zAVvQyVVqPNXRdfFTwLipQhMXbKyI3vYgyK7FrDqPu0KYgDWaqps9wzg
 rROYQY7qRCFIaovCWc70gsomn6nN3VpGBQb/EtzBT2UFWJ4raa09OmTCbipqX7iOxutAW/gHLwd
 cdgrHje4VKZow8heVYNTBAgqiAUNKd0RgD9IZOmsJQuZq7qMM1b7EqpmaSL3WOh+MtZeeC83NDr
 1wViMTIEBeHnJazp8kg==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17dafe cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=OzB86G_ISBgOLOuMWUoA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: Uv9lvNuOTN_hXE-WCysPQFCf_Wtuh4uL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX3tubmq/HgRnF
 ZXeV5FjVk7aY0SXU09kUymqWmo1BgNd7aa3AoN/UsKKMl0c6Gk4oYHGJ6GImTl16ySiXxW8mhF1
 A6mhPm6zKIddiQ3nZJngDqg4jD7IOuo=
X-Proofpoint-GUID: Uv9lvNuOTN_hXE-WCysPQFCf_Wtuh4uL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

Enable the OmniVision OG0VE1B driver, which also supports the OG0VA1B
monochrome sensor used on the Qualcomm Purwa IoT EVK.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7fe4d9ebb380ba4273deb13519f61..75e22e0a9836b42e1ebc5b3753ec12f9e489a65b 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -970,6 +970,7 @@ CONFIG_VIDEO_TI_J721E_CSI2RX=m
 CONFIG_VIDEO_HANTRO=m
 CONFIG_VIDEO_IMX219=m
 CONFIG_VIDEO_IMX412=m
+CONFIG_VIDEO_OG0VE1B=m
 CONFIG_VIDEO_OV5640=m
 CONFIG_VIDEO_OV5645=m
 CONFIG_VIDEO_S5KJN1=m

-- 
2.34.1

