Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354907;
	b=As1ANRRzEB1I3BkQgeo1joeyg3p0y0RTiZRb33KqCHmsCHZoDhlJ/m8lPgUezTER9SFM
	 55gjpa5s6nwDfPkWiZLKa3lctA0CUWlEb9nb72CntBmVBgYGYhERhJz1ZMpw5UAjiNuP6
	 uwwXyhlTQde/ZYB6oEBnku1km2MSbYrg6/uFzm1EbD7h6jKDz45mnehIfKh8L8RtCYdU3
	 2/gVDNP8AI2ohNS07aWaimTDls44XtkNKZQ7qUzKtjqqY3OKixoDkf8BMmbMXF2mNj7qV
	 v3bVuty7oGcLAlPCnngMO78ZtZwoDQJRJKBO++h7RJvPtQpSB6hSt/wOO+rVdmdcLlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
	b=Os6Sg6Ggi7WF+urNbU64Lz2h7J8/+LnOlmAgb+sQUhIoEiN6lhqMzFKQvAzMHZGDCCb1
	 eTyHg9hXT2ETO/rRryVLVBGtnHtvIJfoX0k1KbXLdfBv4fcgdG1TZcQWhK2wcjVdGkIIm
	 H7YYp+N2qEbLqgdYML6TutvIgQc36jkSFG5WqKfEOe4T6ZAFaICtx2HtONtlir8RHtxh+
	 Ha9a6oKdnx05Hew13i054QLYlFkIbcyD4MVryAViiMmXn30zyF9FUnHUlaO1ps2m8AgsZ
	 Dae7/em5MfBTSWzm5HkxCr319wytdXcp0v0bBWqEoQig1mi0HRN9UmFfcenvAsV99XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZ2vXNS8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBVM9hdF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBF5606A327
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFBF5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZ2vXNS8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBVM9hdF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwm9R1802351
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=; b=ZZ2vXNS8lln6amTZ
	TCxxSR7PmRIo19ek+j+7Fs38EynUssW1M2lw0pnr9iHGejpEcWIHmgXGETIOxYgA
	aDhl2JXseTs6hQO6dZsBup6oGVDPyfO7ZRrB5wfUZ1XNDAzmhTMgNVsktXHucWyq
	gubUtlYgXSVuuKmYN2xWQGKNJa3mZltIoghBQfiFFnECYd10Msc4Y/qM2SI39zYm
	wiVMo5JLjJQVTSy6VG71NWbivDO+XOPsBSLqz7i2oTgLukA8nwQO3zk/y8g18C37
	q5NpgAUVgrxALiXjd0dO+yrmDD9fXahJtKyOsArcZcnCQpAfBiHlyMBedAbvBm+D
	CrdXvw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40p1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:05 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990aa76e3daso200675241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354904; x=1797959704; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=jBVM9hdFcScI1PoJIhZ4wtQO62ULXnmQZvO6bFKtYiDapwlMatB0BtjCEcqD+TJWux
         adNr+IYQzAL5HwodF6JSy83LA1jGbwfuChO+/lM7C6qimR8T/U6VgrC0p0osOLWHFfmz
         +2Cg4PHsv5ScDHF3CpLsmcB6ua4pBty7U3di8csg3gu0SUDi0lix0FsEHrdzGfRInDZH
         Um2kVNWZB3+FVbBlMtlacB3LwBn41MhgTfqqnV+xAB2quksKkggsuKcE33y7hlBvocKv
         JTo9p7gOtNA3cmdvcdY72t1tyPMMD6UEFmzZJqMKsa4JCWPNJItnRy8iWI28rQBHEXWA
         PNCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354904; x=1797959704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=2vIH4HqSIhGC1M3rM+WN5iIHIksbvsRXVI3VaRLhOgpGKMnUrs7jaZ3uASoVssFC5P
         CWO/S2Hx8j7W0DPTo2TCIlHTGQ4hHaAWTsiEhMKxZb3nfDGgtDf8s3gDELJrQSabYB4C
         uN2ue1pIJIxVwdT356cgjPClgcbNrsjmVARmuL27woZ64R1gtnCXh/CQsyZi+pgu+tQH
         mq6KvVz30UPYsj2S15+Jf279/YSB+NCvNxDkOmSyNxISGE514DcjW2Zu1LAOGy5MszPH
         OA4MK671hE3liAJQSsjNsaCxbMVp3cD3P6hDoKIIAuizFVtgi900CA0rrPh8ZHTu/f1o
         Yv9Q==
X-Gm-Message-State: AB4q+uGSgGSSuqYEtRPKavF4jQUd6DWbTnvNutc1I1h8bp3sa1bbWsjH
	J/qK3wI2rQgvf7yrO48Tc3Hdqvivsr05HOaSEPdntjAcw7GmHUFkVs4jRn1LCUXKuixIcO7PH4Z
	xo1Oz88QcIg8VvuZyJrMIPKBPRrfCpdeAC5dzh76llsk0j3m3pZmr+lSON36gcjoywmiU
X-Gm-Gg: AZFdTZdnhccHoLV3rDQndHl5eEDadLPrVUa/nL7CiIvU0e6E35FAauxY3xjSu93l1gR
	IKfHwuBq99pg5uglnI3rXRQVtubl1aG0eZkp3NcIIty6OLSICEzeW5hmKI5vLVhWAtOM1DIWv8k
	5gBPOggw6lnKLOLcrPvs6qrJDmeKyEyWSx3qkeRSQ9KHCIpavuBwxJeTqGX/W/L55FCeNAKIol2
	Pgyd2Q5iiaVz/C71JvR1o5Tgmy8fbMGlHqidSNULP7LNAaTN6kTXf9jLLkWkqCPVxOoc2ig/Rqj
	jRBECHsiLxZYoNxdVrokg4oy2Jvb+KQocZolHOxlpV0Cac9dBEwVPm/jvMll4aaJ38oic3c6FNR
	NMw3rsGR3YCwMiZdWghM8a/EhqZjwumIj673iXD8muy3hEybkEnPoFJf0/IVnHwXK18TLOLqPKX
	mUQmDEOH0NcDiqlcnT+HjJYlFZ44R3ZTRMMvM7bX3tH272R+gIq1/HHQoRFxfuL4O1+LqknAZQ
X-Received: by 2002:a05:6102:6885:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7dbd0359316mr57696137.14.1797354904156;
        Tue, 15 Dec 2026 09:15:04 -0800 (PST)
X-Received: by 2002:a05:6102:6885:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7dbd0359316mr57673137.14.1797354903680;
        Tue, 15 Dec 2026 09:15:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:44 +0200
Subject: [PATCH v2 06/14] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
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
Message-Id: <20261215-msm8974-usb3-v2-6-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2033;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UoR+glayrXKR6ILxNYjXutLiehRmDeSU4RVS4R67/q8=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiaeuFnI8K8Vt63m3uF5te8nfbnmlBpWZ25Yptiivt9
 sx9ZNHQyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJVJRwMDRGzImTmLhw3ZUz
 qnu0c5h9jG7xrzCeqLOmKctL6eqOu3wC8w8mVnfleFjuPvvH6H7wh9qw5SzC6ay7Wl9sbt7o/px
 XXqsj3myKt82pxyo/++cHybjlbTebkrWhWOjzkwupR2atOBX5/H68vvjc9/llJ08fnGZedW+CoW
 BAbkW+yNIJMUWcXxg36habnevNmvlnz/EiyT9SU3SM+2VP5PFt093s8Ksvk4N1mfCqtdNsV4aGV
 DM/LheStuJ/GheZs/zYtPydgdd8+k595nOpqBNznfI+zno957sTUqb71MTq7PfsWNtXq2n5a4uU
 7a61DIqP/T68dJBvTd1/rM3foVT1rVTzdZZThW3dF4RdAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b217599 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=6sZ6Y-uS-SGwMHtcQZoA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: qbiIcwfmKNhAhdIdvH-MGAZ0CNN_7rLP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX/TU6O4IVin1m
 9KJl27/TbhhomkUXTKxE0jEiW+5JUpOkkQpLWbz4qQJdmkCxxEEUqAUFDb/3pTWECu233Jk4Mi6
 7bVHRjKGremofCscG8xnDCtfttZaXiw1E2rN/7I0INbg2C5rIFW4MxDS02CfL0YvqQhl0qmaPS9
 c5vqj7ymHt3A1t3E3rrJLrJ3PUaQoDqXwBnsLHBAeNvFw8Nex/rf5ds8iymxh7vcIo/NW0z2gQ9
 4h3gku7rQOdG2kIvFzWolpgtCEguh2Sxf6FB1z6mUTHMYZBXI8UEWxBBC5wNWx3UIgStzi0thCF
 ta3vqMOZ/6LHjJn6K+lsDr23adkMVg7Ixaww92fXY7gETFVQdijsn3DjoYzIOVyY2VB8z+EPEiV
 AaafajiWYTGNAYUCMdDYqpnlfvDT62Za1fe5sLE78pMxbkZPjSW5cjgvwXGPzc5NqfW5DkKUi9N
 saaAwsPURcGs5tXe8WQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX/G7y6itlfovC
 BKvA0wr0z0Ut9AWUzyBFpywDuObdCnWnxXlJrdF6UQ84ME4Mi8Unxvup+X23jalsGtwlhjeKvg3
 6daT48nj385O7ke3rsDKQxRuLEmzpCI=
X-Proofpoint-ORIG-GUID: qbiIcwfmKNhAhdIdvH-MGAZ0CNN_7rLP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068

RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
drops the override enable that was set just before it, and since the
switch to FIELD_PREP() the equalization value is also programmed one
bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
override disabled.

TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
for a field at [13:7]. It is harmless as the amplitude at [6:0] is
written afterwards, but fix it along with the RX_EQ one and use
FIELD_PREP() for both.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e3b1e7a1666f..ede53e1de00b 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -87,7 +87,7 @@
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
 #define RX_OVRD_IN_HI_RX_RX_RESET		BIT(12)
 #define RX_OVRD_IN_HI_RX_EQ_OVRD		BIT(11)
-#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 7)
+#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 8)
 #define RX_OVRD_IN_HI_RX_EQ(x)			FIELD_PREP(RX_OVRD_IN_HI_RX_EQ_MASK, (x))
 #define RX_OVRD_IN_HI_RX_EQ_EN_OVRD		BIT(7)
 #define RX_OVRD_IN_HI_RX_EQ_EN			BIT(6)
@@ -98,8 +98,8 @@
 
 /* TX OVRD DRV LO register bits */
 #define TX_OVRD_DRV_LO_AMPLITUDE_MASK		GENMASK(6, 0)
-#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 6)
-#define TX_OVRD_DRV_LO_PREEMPH(x)		((x) << 7)
+#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 7)
+#define TX_OVRD_DRV_LO_PREEMPH(x)		FIELD_PREP(TX_OVRD_DRV_LO_PREEMPH_MASK, (x))
 #define TX_OVRD_DRV_LO_EN			BIT(14)
 
 /* MPLL bits */

-- 
2.47.3

