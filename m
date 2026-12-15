Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343302;
	b=BUZxKvgP1yPkGttbyQJV9UeZq725uLDgRQM72BrAtH5nDY+cKFRd1UVDHX1RlsdqDPBS
	 97sYA6VeFK2ObRI31L0nj17sBW72JQN4NsVyrDFUqmpYJGy+g3iM61HJ9q3PLl9qx5R+f
	 4pAf1skY8nU2/b6/x/+IIkbVbB5W/2qkrPrZoI1wAWp/zV4qvxwOA+gTMCd1yz11/pqr+
	 wzz1osFyYeFfvr3FqbxX3iMTpcFh5n4SZ+viN6N2cnqIYHCcGxLIsbyvan/w7qFNLEfIJ
	 xD1TTkwKKAE7R6dFSzpMMRuCeYw+zXA2MXPhPWuUHtgmHIO7eef9aFfnDsgiZwooBxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V3yzATWwd6Mq242RIhk27/uE9tSt5PPAUipdWNBKbXo=;
	b=FbPG/MaL5vrbogm+52gQqWNm4wnWApW+oaEqDLyBROh7RKFUZIkwgr/XtAOsS+Rsc4m0
	 dYec5XWfa4qs3Uynk8PG90B2nx4l2E7tfWjHpvC/+dL+DGBZYKG2XRhe5Ew3AuZMlfqkr
	 6qORVbDeY6j0rmb5CCZ8Y0SNjp4pjXo0ViKY4xLmFSgTAzxI7oMmNXbWATrOkNLg1JSF4
	 7t88kt8qSM9g9iaNPo/KnKRoGLXp69R487mvMf5FFK2mfMaIbKXctAxBcOzPaCxylIybT
	 fUjs/cs4QU4jgKSqd+3ll8s5sLQeEQe89UKI6sM2Cce215cPG+/iO1eeQRNu1Sj9OHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPg22V9a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5goVMvX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C997C606A33C
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C997C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPg22V9a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5goVMvX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2c9B2052243
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V3yzATWwd6Mq242RIhk27/uE9tSt5PPAUipdWNBKbXo=; b=SPg22V9a4lbhsqc5
	Jw5xLPTuuX3tAU3VOPvASaSsvlWBjJwjDNibTRU4yZMimybttAzxnnlX8T6LGktw
	G/jM89tJ76hgTI8+pqTgxmKe28Rgc0TvL0QK8nCoVgguobi/6T4gAdH7MyUIl5Hi
	zvmbdrkKX7FbzrMxpxe9caeHOxJC/pBUGYMF/Dmx1Z3oPtNcuu9gn6G0XVREbIKz
	BbwttYY3vjlz2X/XP6mANASuO567lG0L56osH6spTiPrsSMB7D1wAoqdcChuCNLy
	ur8cDiTDQqVovp32WXZ7N/tquZpCMaFUy8nZ+hYvlkdk39Hie5QDl9HTuxu08AQJ
	Vmm/hw==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhu31v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:30 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4db3db8687fso864017b6e.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343290; x=1797948090; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V3yzATWwd6Mq242RIhk27/uE9tSt5PPAUipdWNBKbXo=;
        b=J5goVMvXUIVZ9TQpIh/bJu5nzFXFf41rAWcZR5OgWT8nqTGmuinp6EuOLI39x9e7ib
         o0ESU4wvkE4xfDXcUxtylcThttVOYkIebCrFT3tZixPYAe4D39CCNW9/7CLgzNjK4I96
         pFiK69rZmhgd+lzfx5O2dGfx89bdcT2OTax+88d4fr0zco1iMOMuFarx5LsvAYXWeQbA
         3rko3ssoPBzvcQFqqrCQVY/VgDjmlaUfCxarwUrzdnDx1jix4jQxlM5fjy1+SuAHxHkb
         tzBK+Tt2hm4ww8Sc8PiviBHg34husyjfa78GRKXNaR+8rjYGyggyZmNUlUmAAzvEtTae
         KbkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343290; x=1797948090;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3yzATWwd6Mq242RIhk27/uE9tSt5PPAUipdWNBKbXo=;
        b=duNgMK6mfaOO8Qi6VFDYZZNWu3DFYW/c6tK12Pnpv1SAzFy4qkaJ8/aZApHdw+UzWQ
         PjqI2FqIsAnMLhpfWArs3tMiKB6WjXBg5W+rMm8W2SY5Bcyg1JxWgZ2azdbiZ9C7ue6R
         8HdHTQttz1w9LGqRopHRe6e/ryojTO0JdRi/vUhuFi2aWWwY/vR6UTcH38DBKwu0GYWu
         UMMUlwEfofn4NP8F9UtZ+17/2lfoWLq4RUNpXb7in6oPUfgElsa1ft+Duf4uuFsVmvy6
         PVdBFd0/8vNhktuIB7ADAcg0no47CjeFEjfUbB9cLHTEjbMyemCwuWrvlsz8/bEnjshe
         P5aA==
X-Forwarded-Encrypted: i=1; AL+hErGN1UwNYiAW6eeKqfO3zzL6e/B0RWLKuDgzeTxetO5ul3nei7C2vDCIrA4/Nv38zZDis5MDq/42Zc7iO1OS@vger.kernel.org
X-Gm-Message-State: APuU4Z8qIiwApvVkgWNOIxcEPlk1jLxc5ft+C3i+ZNWZefeZjd5ruAj/
	9qOQzi8hCfqtwThGhF3J96t5m/Ai8r0hsgXz2T1h501yHLUhyfg3h+uyq3dM3vDFpLfDW7AbjWt
	bz+0XTzRH5eqoQELAuaeJX/Tk+XmT+u+V/JWPkMX+eRVBdyEXd3Fb804cvsmMnW5Hcccw
X-Gm-Gg: AZFdTZfBjr27QDV9KMz9tc9uTh7QBgva1LoHXWLpebR0cfpeBF3m7Hx4hTwPqSBXA/T
	5VGXEtzwVu5dE35dMaex3FVCaHq6z7Vvqe85Fmb+wiPXm2toXP5CzMaqIlND6QxCnrntoj/V7pC
	8C6leiru/y2DevXXxI3onuOFPYVTiwwSkQLB2qCTIYiIjx2N+b0ArMUdg9uMyqZFJgUbAFwIVS3
	tdcg0rxdvl1TpQqZEK1EWTTjaxLbmvX2ZVyGRTs5uUPwrS7hr0fDitRKp944iSp7uiLBPkQORHG
	/JyLBjZzwg3iYh9eiUJPTuQgNnWUeMPSBlmlCuiYZgp3t07g7pdCuFLDVVPu1AA3n0rW0wUwIxN
	VIDHR80C1OkL7oWf2laRookpFiFzDIQPbnrdk9dHXGr2oFCkJU/eBZebxLpxKK9dbYjwps+LY5f
	F7zpuLSS7Xw0WXy4/0p8AzKGXGaO2dx+f87UHPs+NiN0hoOwFEltn9rttM25on0bGkMbWpkQ38
X-Received: by 2002:a05:6808:67c1:b0:571:ceaa:3e16 with SMTP id 5614622812f47-57fed54b31amr9919573b6e.0.1797343289755;
        Tue, 15 Dec 2026 06:01:29 -0800 (PST)
X-Received: by 2002:a05:6808:67c1:b0:571:ceaa:3e16 with SMTP id 5614622812f47-57fed54b31amr9919529b6e.0.1797343289277;
        Tue, 15 Dec 2026 06:01:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm492499e87.38.2026.12.15.06.01.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:01:17 +0200
Subject: [PATCH 1/3] media: i2c: ov7251: fix the 240 MHz link frequency
 with a 24 MHz clock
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
Message-Id: <20261215-ov7251-fixes-v1-1-b7811cf701f2@oss.qualcomm.com>
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
In-Reply-To: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1426;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IJUoQxoSxhckHSSQFOFyFyOAGDZ9zlQH58pXBBgoS6w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIUg0CMSAfGVaA5g/m33+8djYH2xm490gy2QG7
 P3NkFk4T4OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFINAAKCRCLPIo+Aiko
 1ddsB/94vaEBPW/ibsKsa+qBxPfp5BLdd5JvlfR5dyVvAKtKX85wJYciz8yVdW5I0CcbfPftusn
 U83QKuZ0/kSZFdo1bw1rg8tjIKZJ14cZWtrJyOaSA9jLL0P02hBzcBTShS6Eziq4ODHIuc9mt20
 0r/AfHt0BEezjr6e7o8XDewAeueI3u+jwwCp86KO9MhYyn8Y7iMiJDxvIAJ/5zQz3h5cLqOQ9VE
 CQGnMh8ZjrTdI8raG0tSHSVMO79rYBFDfDP+osk7QvsCUqp3G+Mp//GvwIopJwKJh5uNzM1vGCd
 mVew0gl05ZcsKPTR2PRBzGuyceHCg/k+AZXNyU5QnIv57zQj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXytcnSl/doRQp
 SAs0WPhrNnkGXHyOtSS1kjc0K/R9xEIfhQZVJCGwPg8CflM5cmaU7flLmuA5C8f1B3kueCIU+es
 Mpm4wA+PUO3G27UWRj9MB248YPMSOWw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX6Q08KJeB2DJO
 T3qzCkDi2ir7pJWgv+fGMom/RNrtP4iaUeNPi9dTdSjIDl9fhFYg3yX45HTLSkeSdhq2zScZpjn
 2Mx9exPrkj1sKuD2Qbxw76JGK3QQ3nl5SOhM4uv2F8B4tyCPkRKjOZOzF01fUPdmq7RjF3zli3U
 bPU8f/NQx+MKUbOy+GwGMEuMwtJnqbZ0Tt4GjW/q0eJfvPrxP+hcqzmTxmFyhcGFZxq1ubcK+rL
 pW4fIVphhRorsJ0qRgg09UgqEF1mRMttssxW652bQzAjBOlQZcaGvm17nGM/IFJZgDS+D2H+onG
 +SdiD9/lbUpU/Nkd+zPVTfiIkkj166uwH7hoUkJfy7ifsmhXJyH6ENr5U5UF4C2wi7sfK7tWI+J
 efKShANGv8WP2d4vuQA15ArSiYoEGw==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b21483a cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=aloEZWbALaZJbQ23LNoA:9 a=QEXdDO2ut3YA:10 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-ORIG-GUID: pEX8UMn42BE7HccbawsZWpbr4xsG1Vpr
X-Proofpoint-GUID: pEX8UMn42BE7HccbawsZWpbr4xsG1Vpr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150055

On Qualcomm RB3 the OV7251 with its 24 MHz clock and the 240 MHz link
frequency sends no frames that the CSI-2 receiver can get, as the data
lane runs faster than advertised. Sampling the CSIPHY data lane status
showed that the high speed bursts of a 640x480 line took 12% of the line
time, about 800 Mbps rather than 480 Mbps.

The PLL1 multiplier of the 24 MHz settings doesn't match the 19.2 MHz
ones for the same link frequency: with the same pre-divider and divider,
75 at 19.2 MHz corresponds to 60 at 24 MHz, not to 100.

Use a multiplier of 60. The bursts then take 20% of the line time, which
matches 480 Mbps, and frames arrive. PLL2 drives the pixel clock, so the
frame rate is unchanged.

Fixes: d30bb512da3d ("media: Add a driver for the ov7251 camera sensor")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/i2c/ov7251.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index 9b9bc1226e88..f3264140c747 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -183,7 +183,7 @@ static const struct ov7251_pll1_cfg ov7251_pll1_cfg_19_2_mhz_319_2_mhz = {
 
 static const struct ov7251_pll1_cfg ov7251_pll1_cfg_24_mhz_240_mhz = {
 	.pre_div = 0x03,
-	.mult = 0x64,
+	.mult = 0x3c,
 	.div = 0x01,
 	.pix_div = 0x0a,
 	.mipi_div = 0x05,

-- 
2.47.3

