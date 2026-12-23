Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023623;
	b=qr0OHWWHligY1pxY0Zi0OKG4r9F/PZRDTg6EsjV1svEXHxMFbQq85Cksf4J7xndrk6ym
	 O2rLb1yDImD+b5pVIRzE3G5cMpnj0raOdSvh9zJWeZ0TP0Mz1XfT0byAZRqdmhuT02Y4q
	 /++Z4e8aoQv9sMozB61Oa5lpr9EDSO/XRva8VI1WepW5LqkBGPu41PhvqUxvHSVE5H7X5
	 7EKMcoOGZzPFzQwBsiB/fc0KIyWLJ/UeUV80i1WZUCZhjtP6//Xp4ZinSe+ut9aK9KOkB
	 kjHTNN2TQ1u2vdQ8nm2HGItl5qNJSMxwKrP7nwYSzgBPguYgy5S5e7+5o8fYkhbitkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023623;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
	b=AnrOfC2bpIhQK6FPCCed/kIcK/KlTXOCfQz5S7zGlc+fGotv7OZZyit+6482NaJIPzpS
	 t6udrtSP94fKXBP0+kVjt1W+21a0lLIiOXLdAw7tqSeIIPeqZE7Q9ZbVAhSiW4sxm9PBf
	 XzZ5qoTEWXEvw3EuQC+NZAmJGt1+7ykALrjuYhfldYdMYzVLSTgS6dvH1sd7ok7Hr8nal
	 +8AOoqeZs0PXwQrAU3b5WgEyIf/CLtyCNj4wSY5JBwzcC6aUqo8qA2t6bjQZcfM/TnoZ8
	 ePSP1sGefBFhyTO2vDHrCnfbYenz/q3rUTnZzYC+1GhEkf4ef2UyuWR+v2+dXoVf6Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UmoqIG++;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2LLwViT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98F3606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B98F3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UmoqIG++;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2LLwViT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN965fX985956
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=; b=UmoqIG++NAhrF5JB
	U3HG7yfkFA6QGr+G0ZmbilgseVENGen7yV49/OIevloCjRJULtp9wfJ2o8+XjBaN
	8sWJg/uImHXaRsPPB7fuuc9zXE1zQ3UuglU/HGuRk5DgO+joOskhw16oQiOx+ezi
	qTo6BgbPsLxJskh3vmGPd7gXlzXpRlhwZv9683TezOdnRXueo0NAnXfCYXw3zBd/
	g0MHItEjMhU0i0g2FruAIBTG7vORv3vDElw2v10nYVuyOVnLBhh6L8CU7QsIYiJk
	3WpeDlkoRc+LkmW6syB25qRdal6OnaI9TAzvPL1PwKp580hDgvwU8I7Z+Ln+AShU
	2eyouA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcegcjx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:22 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so1515687a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023621; x=1798628421; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
        b=N2LLwViTYWLyQpB3FdmluBfLpVVq8JvYUtNCsW6s1ZcLZaNRcRiFF3rYy31tmeA+IV
         jPz7mk3rN+X4Peu/JzOD1IFPgNjsFL08KnMEU5sqaYlDCa2ld1I0CDWORhVHKID/N2JP
         FCopqsk7sYNBKtb0RsjLRPI+3sHjtpNTN7sQzRNwKwfREobI8cE/6Hs2ngaopCSluUY9
         cCUSAimexwQxMHgmyuNQQ76GgovKmJ29f/UDJqVA86UShCcBD9Jy6Wozr9SczSLdyblc
         2b3o2VvLF9yLeG7t+QkBpVE+ZHUFcHbl+Pg+v+4jx1L2cyPNulcYFTLkF3JtrDYC81Ow
         mlig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023621; x=1798628421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
        b=YTJESJQHvxilFbNhqRw3Wz11cw7m5cBaoyMn1EDVA7ZsOjAftZ6614HdtVVo7UGkBY
         U0wT+tQg2m4GhCWsFtdF6C3cJZvjSQ/dnrRI6XcUPsT4BiYqutCNFQOjzxMVp+2bvJZh
         ZbxfMHTgpzprRCRcc8sT+l+AjaM4uAlkmgYPL9XsSf89rhxEvA/wwtmDadRAuJLs54bI
         RBKSuPfhEiNx9B3F79fKU5J1wQ88poRIWsVTF8YhjiAviGqOJZJLhvbLD6zrVvb4AXy7
         CBRjlIGTr5i6ZT0h6T8TixU6WYXWXPlDGH6egHrW3yu8AIKOOER9LyL65jTpBoJ+Im3m
         t0wQ==
X-Gm-Message-State: AB4q+uFYBX3RB8aCrWez1jOTu3zauYGR/Ar02S5zcTu+yFQxYgsHHqV9
	6Ph+/CqcLA/YmCQc9qcjeawIcif8t2lAJZs+UOkug0J/KxUwxo8+USGbjxyywtHsETWNEjyiP1a
	ymsPnxnkoUPO4VLpxFe3iVpE37Fqq9IUgAogntd0cREimv2DPLKgVC4feRYW1u9KxHc1X
X-Gm-Gg: AZFdTZd5FdinNypi5ydhCpH3g+hMBHRybMUh4yYaxc/PsPLYxCdQXm2Ya6eLU2eCI27
	MSlVNSkIxgonke3+tR6FDU67/TRkzBx0CIhzciku078A/J1DupFpyGsVicaOSthGFWYfRNMGVo+
	b02FO6ZJyMwZrRqpIzuNu3d71nb7NBQKs9gP4UFa/PIrNnfXNwfoCQ/3gB0iUWrAwEEV2W42ev5
	SwRP5DZAhiHO8Q5UfLDr5AH1FuhOOl3+hSYL2S49gMb6YU5kNyqksgp2z8dfBOLAimaDy9COQKI
	SBbTTiczQfUEZWMHy7TOAY4XLer4BUsb/884Q7xqPL10GJinXcPCtClvPUoIY57UtpgFUigBtR+
	PpudUTsk8VQYmd8GVZNgWyKXHPe0lclIUVsoe5xL4vPrL/s/7Kdb3zrnOvJsilXvZtbxmkQvQ2k
	zZ3Ao/+2PgBdPdJ3k=
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr4210856a91.11.1798023621258;
        Wed, 23 Dec 2026 03:00:21 -0800 (PST)
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr4210718a91.11.1798023619574;
        Wed, 23 Dec 2026 03:00:19 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:19 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:03 +0530
Subject: [PATCH v2 1/3] arm64: dts: qcom: monaco-arduino-monza: Fix camera
 GPIO line name for Monza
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
Message-Id: <20261223-monza_sensor-v2-1-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1667;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=GHL8H5k+hcB92I0Y0n/3KyBEo+opB21hOPZAXS0/gOk=;
 b=1gH8gMHr7MexQ5CvSWQLwRPg11P8FYkFy+SQFeO/HVI5Sc2f2P+HRGMaoH8QUwNabu8v+WHRg
 c19P3Oy9GX8Dw25yCpwrOjw+lS7E1XXwGZz3Waj01wd9lZTC+9kWB8P
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2ba9c6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BkV1-k2FpCErq2zs4woA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: Xu-9XPHBRKwjxJaRnfgGHxMmKtee6XKE
X-Proofpoint-GUID: Xu-9XPHBRKwjxJaRnfgGHxMmKtee6XKE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXwLrcK5RPZrh5
 ZLjl78xj84KxMXyTWb7Rn7BHSOaYkR2I4M6d3Pj9TdMuQ9Wy9IW0UMtQ+oNaHmfUJa02edH3O7X
 qWksMkTpzYDvnDUCXt0YCQuXaDWE2cE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX8+uY96HRe48j
 F1o10iza4X11RGyzoeGlM8+ebxMP2FDM28ucg/XfTm25G4BnvBmqe7YwRKvTvXh+pX+ESGFdc12
 UDA8oob0onVAghGlc+9txnNXTUDG7EhQJ6z+DPKMDPds8YET/drRER2t1SPU+9gq3ZYiyP6iwNN
 7LmRDeSBu1F+G0kaBLU0dy+MNJL/BIS/rSXoJuVB7d6JZgP9HpJdZc6h3uRl/9ti97P/mzTKek0
 mYleh6s3VeQBvjm7I2cT8q8rLH9GwoJhdFgROO6/l7GFAYN8MSFix1DN2Wzi6EQZvaOKULucl2T
 bmVmVTScwPk9ZZUFl0I5WuKW8RUpZ1XBbGhFeMwg/ovSb3O7LuHO/v4SZr9CX5oLoEfuvPiGdc6
 GqwdIUAA9mtn7D23QcqloCvYWrfD6Mgaq2tVYuyFxIpPgl8HRkrC35/st4iF/dFTSbVtlX51NP3
 vfNTrS2aQri0YaY1e3g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Camera 0 reset is wired to TLMM GPIO64 on Monza, but the GPIO line
name table labels GPIO65 as FLAT0_P17_GPIO. Move the line name to
GPIO64 so the debug metadata matches the actual board wiring.

Fixes: ab10953c2678 ("arm64: dts: qcom: monaco-arduino-monza: Add GPIO line names")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-276852@kernel.org/
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 51e536b6839fced4c0281b2d90e751f21e56e0dc..70df8f9e66129574c62ec7060742733898d26ad9 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -639,8 +639,8 @@ &tlmm {
 			  "", "", "MCU_BOOT0", "CYPD_SWCLK", "",
 			  "", "", "FORCE_USB_BOOT", "", "",
 			  "", "", "JMEDIA_SOC_CC0_SDA", "JMEDIA_SOC_CC0_SCL", "JMEDIA_SOC_CC1_SDA",
-			  "JMEDIA_SOC_CC1_SCL", "", "", "MCU_PG12", "",
-			  "FLAT0_P17_GPIO", "", "JMEDIA_SOC_CAM_MCLK0", "JMEDIA_SOC_CAM_MCLK1", "MCU_PG9",
+			  "JMEDIA_SOC_CC1_SCL", "", "", "MCU_PG12", "FLAT0_P17_GPIO",
+			  "", "", "JMEDIA_SOC_CAM_MCLK0", "JMEDIA_SOC_CAM_MCLK1", "MCU_PG9",
 			  "MCU_PA13_SWDIO", "MCU_PA14_SWCLK", "", "JMISC_SOC_GPIO_0", "JMISC_SOC_GPIO_1",
 			  "FLAT1_P17_GPIO", "", "JHAT_P32_PWM0", "MCU_NRST", "USER_BUTTON",
 			  "JHAT_P31_GPIO", "JHAT_P33_GPIO",  "FLAT2_P17_GPIO", "JHAT_P07_GPCLK0", "JHAT_P36_UART_CTS",

-- 
2.34.1

