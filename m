Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354898;
	b=cT5ctOxNHcUDuKVsuJMjf98Sd58vbxoakTwbzjPiT/yos1zF8XwzEa3yqIFIc/kOLAUg
	 503JWhGMQzCne3IcR5YIPC8qcs3lflr80AoGGxoIXBgk2uu+ZDVDkJnhiKbVetie1wUrd
	 U7F3Lg2rTLw+I0rZAbwBZZo7Q4mmi8YD1j0oV+iI+3bkigVHb/qpAL8zgn/GtqhHucprY
	 QGehNijaxSad2FzqUCbmul7EUfirpGFIbou5I/QfHmuRJSDhc7UxAo22n6cYEF2uyp/60
	 K/bd/WieYc0bcHde91eiL1RkwiTfRIU+JdmjTqyWtfQUf+D2Lh/s6ZPipfMEYNLBhdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
	b=5P+RJMu/mPdJk0vWXEkS4fgFy+Hufm+/08e94Eh0U/7eV6XX+WRP9s6PPRGHwQDyZZTs
	 DxzisrQPYIo2aGKWWBSL5u5vZSt5bgGw7tT0aJPXrINsIhexONQa3jQNk/USJGXuiPP8S
	 RoGJQuivJz3oB80M0u4loTKmXAKl44R/s0vSGBiYCzMUCtmzNHMd9zEme8d1yQyydIsYX
	 a722+0B0iAKROSocN1e1YOvRrgPnSQjqHsl/CbHGh+Ljy5QeQVPknGuaAr32vA2r4M10l
	 Hk8TMfrun55BdyVVO+4+a2MZFJjSbf4MMM+tkGdZ4U/PIM3kPEFpiFjlnmsp3Idkcsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSHcs1A8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hUTV9a7g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51425606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51425606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSHcs1A8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hUTV9a7g
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwx2C3110055
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=; b=NSHcs1A8MdaYJN1n
	PsoI7XHhgNHbYXbSkmRIwnc/jlohvU3Vb5sQyZ5QwoLMPQ25BlFO1ElRm+q7ig62
	h/ZUtJ++nF0Tw17HHe6QPWU58pf66blgYCGGgitH1PqrfvrMv+0MxvodtTXlXLR3
	yxK14Qg72yXwDY+h8P+im3EF7aZx0D6M4TUdTL+3g2B/3rp7hqEKkbPItU87TOfI
	2rCrz+GYH7eUKx2EDHw1sjtCWyQkHtZ5k2Ioslm2M541VuNpjBJ95LZQesgfWTu+
	QQDObu4Pj6D0ElRW012qvxe2ibNAXnW4LhKcVrzfIymUps5yzTnrBZ8j6keqlF95
	byEg7A==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy434ub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:57 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9997828d6c2so213598241.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354896; x=1797959696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=hUTV9a7gxC6jw0q2AV77V6jv810jzuNMg8pU8fK/BdSh8izBvjd+mLPIrqkLmoxjkB
         JO2LDNsPYe7JtzhR0RUDzCR1+FOjyAPoKG67H8k71aZpC32Qk2LA2Xc5GUu4kadef6VE
         SNREwOJW/s3oE9Xnvjp9PxAQQFodp1KfH1HPjZoCz3gKUJnAmCJDpGy0N2ckzLYwkjeM
         6VCjSSrVKFvpSYGITSy3l/gGI9m6LCITtjk/zpQY2BZVJSwunPU0QsadJbAgpOxUwjsH
         OPp+L/MT4IVggdly5CzADIbK0o1ptOy4njTjjvxcVIpGjazdBPgkXYbb26/CUeiDmaMV
         VNLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354896; x=1797959696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=sCcfa8FLMT1E4pOgYl+zczg+CyYE6ZwfGdPOVR4KnX461cePTh6Z+yMI+9wt4fziw1
         weSPsDtdKihflYQCf89YiabG+oheSLr5fBAsQCunO2Ai9FpQqjnnqYaoS7UOcNQ8GUJD
         xNJuJdsC5ieq9OHCUBHtOJT+2Lgvk7slB/pAWkJsdxEkZkP5LWxQm1qudc6JLJabUPaF
         o1fBUFrKtRGt+9Iq23d1DyNpXoL1ek55f7SZBqwacpAKi6LffL7kBLc/LjJjsFL7cq7z
         CSnv9rVDC5SvUVt99b5E8H/rvvggXctkf2iLSF9STy9eWmjUtlwvxSqab2uzROvVVIwD
         E4og==
X-Gm-Message-State: AB4q+uHjOfY33G8VKuZ2pa6KGsKWDoZxS/ytWxlhTVfDtmYXnBpaAIJ8
	g+bd1wYJBWRdSAxs0Era6VYywzQ+5F3Bwg0YE23zeWWJ+Iv+b+d0wFspKCeGx6hVwzaWsIYmVp+
	I29WsptxMafjb8TYvJvPFUuYESyq2aZo31AZzMsofj+armgrfvZrWB2tJZn+TOfIVdeWD
X-Gm-Gg: AZFdTZdkN9HA9K6u4EhoQ1pqMTOf8jPKwtL07MOrf8jIWwQbNrH7Vd02/eK6AwAmkDx
	EiAL8QtGsRs2+40UdGApyQUfZL4+2FHDpAk6FnMFyVAgBSbiHy6VY0AosINUh0pbOI4Y9Bp+xoE
	uP2+xtMBSkaFNfFLD1MbD+LudSDiZ/urbx+yq3E9lDAzx60mSwVKnY0e99b8BA+jJjRLnAgd3gU
	CySN7wv2fILcKClOolHoprOJU+d0zmI3Tjdba5aBCW4g+oF/JKHKVVxllchDSPFUYt1NyZ1aT0j
	Nt7z/TerrYTEJuShTBL3g1gwVSxQNlHREhJMGLrlSPBg3oCpjqKoUBhywDdB3rIeOaInbWIar3N
	Rg9ZUd403O77otnXqSQi1ABMsDXdQxiIj35aQ2XP2Uxcc3qbgdC7MJdtL0nFK4knDB9/XJAcM1g
	mOQnhcxtjx3Ejb7NDLzemyDnjAMfG1xGGp5yASjltuV+tOeYEnvCOUEus7d5m1Pk91LY3hJgTL
X-Received: by 2002:a67:e7c8:0:b0:7db:8181:f6c8 with SMTP id ada2fe7eead31-7dbd04e364bmr11789137.34.1797354896063;
        Tue, 15 Dec 2026 09:14:56 -0800 (PST)
X-Received: by 2002:a67:e7c8:0:b0:7db:8181:f6c8 with SMTP id ada2fe7eead31-7dbd04e364bmr11776137.34.1797354895556;
        Tue, 15 Dec 2026 09:14:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:40 +0200
Subject: [PATCH v2 02/14] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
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
Message-Id: <20261215-msm8974-usb3-v2-2-355309fd8af2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+KuXjLmD3YEaAKbZt2yVjOhYNPWF8c4XqR8W6lCt9kY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWD3qOS5/NJZRzNkU2fGqQJqhRvVNBVt0kcb
 IcrY0HokYeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1gwAKCRCLPIo+Aiko
 1RigCACXwDLrMPur7qC4q6CDCwF1vnQP3uFvIJ9P/SdJEeCBu/GKqX+2yEbmNWZM1qbTAvyJ/4y
 Tdzum9agKpDcz+qlDeIJ7OPjmz+uyciGmBXsk6zgN6kNj7qlO8zbPeVcvY44jQ1mDM6wVw6Nc91
 1XXcZRTIiksb3DJXvY5Sfxzw5kK6NxL6r70k9W7/KdcZOrIdCXQ24AjLOxOiTVInN7L4cArz/Gq
 Zn5vpAvMYxEzYqaxAk30GptU8Rb0rM9H3oCDNQw7f5u1JUK2sP84lGxP/qICl7g42bO5N3Y6/PI
 LZ6n3nUlWjrgrLIv70KcfP32+bBTXYufY6Ljayp4tGeXgV8N
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b217591 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=kaDxNF_GQ7L6msPqR2MA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: 6BiwJp3S7LqjxPXbptM7LrKyt1lehD9-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXzi8EyaQcUErT
 eSH1QUm1jrbf2pgxbpDyVsw1YcHY5HKSMpMJeTvdZoaB5l4glXvYIc4se4myDYMArv4heG+36QE
 Xa+hbuYW0l1C7+Enkad4NdGwanTZshMdXXAXgOxPH5PxNm7F3h9CkNe1ip6aMxztKyW+lXfYLSw
 t8D2iebTVEB8oV+d7PWrozBXzcHcS8w7RmZV4IEE5ngBhMgvj+vcfeO3Fcq33eICHgaQSSCCdH8
 zsFn02hgU4KM0BKNOLqzXO4Wxr+eLHbI+wBquSZwHmDPNgT67vjk/9Il3ghj/Pr+2f6qIoN6yYt
 xHya/xYlgB+4YFpISWSiZvYRqPd0D+6TgaWSjOQWTRAuqTLBA2Oqyve/BRIdGtPxfnFORmVMHzs
 65/+ehr8MTJek8FMcUY9zeZ6IC1Se42kvcJpuxC7mBTzkdq+64GdFRCZMm/vu7OCSd6J8YG+VtF
 I2Bcw+AhvpHeb7Ge/Ww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX8zohbPFZ7+3E
 qSlT0sXv2LV0t6jhWXaQ3b8hZGHQgiDTRSMI9krAyCBo0UwEXZqqkid5KeuYOmjJAQjJ48FmuZw
 M6oNXo8k/S25/D6vUb0C1TP2EQqmknQ=
X-Proofpoint-GUID: 6BiwJp3S7LqjxPXbptM7LrKyt1lehD9-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

The MSM8974 DWC3 wrapper contains the same QSCRATCH-controlled
SuperSpeed PHY as IPQ806x (SS_PHY_CTRL at qscratch + 0x30 with an
identical bit layout, CR protocol port for the lane registers), but the
binding only covers IPQ806x.

The analog parameters programmed into the PHY differ between the SoCs,
so add a separate qcom,msm8974-usb-phy-ss compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 6cf5c6c06072..67f86521c580 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-ss
+    enum:
+      - qcom,ipq806x-usb-phy-ss
+      - qcom,msm8974-usb-phy-ss
 
   "#phy-cells":
     const: 0

-- 
2.47.3

