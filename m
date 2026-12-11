Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997471;
	b=COXCuOpP1jr0GT98YsraPIRb2Qq9baD3hS6xYxkfI3bERwgPGvqTi7VRVKBrzVcE0DyX
	 q71RnFmcj434SAi9PJBz0tLr+98E/ibiDmVZ3QnCSetlIsR75YkzFpMdR44R6k8c3if5S
	 gXtPuZMK6epQ+FNJsy/htGAz7g7s7vuPfkGk0BuG5qiCaHlvkoRwk4cVlSmmyi7Ev4ZbI
	 We16vboKQx31HW5YwjpvLevv8ZHbodnIwDgz9YSsW+Jr55kgicNEEhQm+qysMicLC9Tef
	 ZKLRP1XyoJ3SjHWSWgPLor26eWKm6L2U9TK6lUFk7nLEHkZ7bglW6I0i5o+0Yi7GTzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
	b=CHqdBtE/cJIiGtP225Kr4isC61cS4l8B6xAkz0oTQ4i8k5WfnG8UfLLzNoRnoIwqXu8H
	 W5cQ1CzG74p87OsWireURoAxl3abkj5O1cq2dnxGoBXNvMH4DUGb0oU3xoZti3rOPbx/S
	 3e24tQD3iINK/fFqfpCzyQsA26D0pXTUCKiYu9B1O/kl46b0/lLZz7aFbkyiB7Wql91no
	 BWYCAIfC22VsNTv4GG67jUh3mpthqBmW8jNvRNQcY3XmhwLpJlb3LFacdJBbDxQ7NVGNC
	 QGdqcwOpB1mMdK3B0LDoIOXaS2bQlA7N1MExLmVM6X4qAKSMmwbcc+r60I3t8l2LUnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZKXzU/o3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WEDZH/re";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11745606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11745606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZKXzU/o3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEDZH/re
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qEin3115273
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=; b=ZKXzU/o3otaGPlTL
	qtYboCve7T7CHHoWGQXJtUKW2pE17IzmUVqTU2NTagSkb+uQkO356NXhfYUi4R56
	Ez3dUWKwpKciRPZkt8ySRig4x1hhbYkS7rAFztjSD4t0PNlZRqi9GgcDX15hrjji
	x0dkM+yK167zLCwiNzIYI0XoYQ0V0l0vbp481GYdiQGquKWjjisjquwMYFLMVh7j
	UMibD6REmmHxeZS4zDyTr46UlApSDqJNAlgHtdFGafzyhlakEf7c2Ls1jJVQ/dTD
	qlotTDqc5suGCLsNoGmLyDdLDbzPOvatKw7k3Mo3UI3eOtvQOCzlwArAEEEmWpfC
	Ww2oFg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk7hh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:48 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso1169754b3a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997468; x=1797602268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=WEDZH/reWgB3GL28m8tvHWbZPvtUdVqnPTtrfuOr7h0DaDn94hCdy5k2HjF6vEic7z
         52CubJ4zO7RecP4j0FjNSMrVaRXNcpJQcM+sGcy/erOnle9AJhBv4fEx31mLPAexKYM7
         BGe82utRmpImYx2QIpKnnGRPhMejC1yH84MHHqfkKlDBwjlxMAz+p7lewyLEDQe+gpvO
         10HYTMoU8+jQtW+z1UaAiG3Ikgz0TAUuw8L1crfkm0HTkussmIekEPdltVN0A//Bbz9f
         YZ5ehVDuJwIOcva+Ron+FEtTFg/z/OhArinH5ImjNltXa1NnnnBRIYSWh6dgUjQPWlkz
         x5ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997468; x=1797602268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=sayDRP2NxQXDEy+uS4SgpE+pWtIt6WYd/zE7XWsmCcfoOBtgq4LNaCRJCkns5uD0Ym
         9q5+H9889zBkMh6SkI8ydDOhhYWIEfBoUwIkSWbkWeKx7WX3TxpXywDVG66Td3kDeLz/
         wO1QkPZYfNs+u/31RCTK0jL/DYATkRAMvPp8W/LtxviFQ2J5SN7sLuwvv9hJvx6Te0/p
         tAndYCuK/bwYSyAR7MmTGPpK9a2VhgH4BX6psIeDposYRINQnhAcRDNlo4Ii7sI68rrC
         9T/QZO/LU3iAnYECEMnMkfcn8yCa6fDusnJfjnoNuX0y3jqwoI1pD7neEpcnQ99/gMyA
         lfRA==
X-Gm-Message-State: AB4q+uEL7+xaFpy4eYLYB32ZJLq/jb6AzNC6FHQYT/y2m7cT8iujfTHB
	/or2lF08rn8hVVukxtMzA6srwzC+nEh9DrPsvEnLvrrAqzVO6eMCI/SKPD7P00ew616Uu3kF2Nz
	2546odhoBq3pcUuch0sWwQindckOXbgFlFgr/ODD0c/pVFifL2SeMKormlYf4B24ccsld
X-Gm-Gg: AZFdTZf/hDrHEu1ztgUfDLD/+074Py4HBdVhBm/ddY91PrWQL80jfoPbQI2M4KDR0eP
	mBniOZZ1zUmsxLoF50BtfYMpR1d8HdnVnoOBgr1wafJQD54GjKXDd/+6TAlmNntKlNm09iIjXPA
	lTGcnzi8CUHDUGDBUQ2HaXRxHWmKX9Op4K9P4BkhfO9VjqSlNwjAKPbg1U964YFnouxZGJDgR8k
	S+xR5zmkjnx4/jt7uglXkpU6lBDa99F5NukEDZxTOlU6hihS+GhtbBg+7qMicMciuIrSzFFQjXy
	LMe85EzDHcHZqiTqWNfLliq3lx4SBj69uo4rKC4gmGXXCGPFFbVsYnq06PKYXUD06EqpgvdYYR3
	opiE26kSCrQ91tS9PH9cdQOEJ50ZTYDLIkFCjiXaWTKRlHvYneSoV2BEwoPYHDh4W6wVD4Yg/ab
	V173k=
X-Received: by 2002:a05:6a00:3002:b0:8e0:d2ac:6ecd with SMTP id d2e1a72fcca58-8e7c7abb9e7mr3350977b3a.15.1796997467728;
        Fri, 11 Dec 2026 05:57:47 -0800 (PST)
X-Received: by 2002:a05:6a00:3002:b0:8e0:d2ac:6ecd with SMTP id d2e1a72fcca58-8e7c7abb9e7mr3350943b3a.15.1796997467192;
        Fri, 11 Dec 2026 05:57:47 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm1913643b3a.37.2026.12.11.05.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:46 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:27:35 +0530
Subject: [PATCH v4 1/5] dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add
 Nord compatible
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
Message-Id: <20261211-nord_ethernet_serdes-v4-1-b33a962f5daf@oss.qualcomm.com>
References: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
In-Reply-To: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997458; l=1322;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jofsL4BwJJyig2dExkL+ti9gB3WV6v1+AVTHScqDJ6w=;
 b=Dvmy4NXAMwC7ZQNv9bn9VINO/qWTyEVc0T+FbMAWakpZnA3iPdkE++TtZW0kD4/pDKHQ/HKzj
 oCxZIS0xN2UBne6IO7jzbIxZMXVevFTnMMXS1zc63V4lAOmZ9rviN+q
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXyY/XiEFamFCF
 Bggp72+UCDokjRyNSaW+eSPGgaE952P91YNz3uF3PkQsDsC0uzTiGgYUh8nWeLoSkYtTuAYUIbM
 Cqfn4J5tMXgMO+/FYwGm9d1XwUa52d+DHXEBGj26jGRBBaiZh9RjupCoOS9c15v1j5cOsUUnTKw
 lzL/AG52ic4xvcK2nnAuJdjOHxjQZtnU+kPNN4Qefezxu381IT7AkpBPFR46TjvCyLOX/JN3Tpd
 qq0wBK9q+aNm1qX0JxsgIWu2g7U6jgF+gKeLtUGF8P1LD8vagCUOaSwwKvPrkDNfQ2ssv0XMGmu
 sP9nqR/s23vNWNt5v1DDHMagU4IDFlRgK4ZlrkW92ecbn/HzCfkPUAzKNnGTNA7mZijG8CM48Z0
 per2HXnKAQngjDC2JKepbp/BlVJB3WTU4SNDD4uiIYoVbe8bJVMGwilc/kpF545Qt2sGBOuFG75
 YU7JuxVbERpqDcCqVow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXxKV+NYMg3ldz
 BQ2LuyflpgAHkMab7ITSwL+B9E2t3nqpbnRkzPVp/8cMATjjxMeEhduIAOEzPIINxrQGSGBjSrO
 bgGir16TPgAT1tmCt0Rl+d42WvZTKrY=
X-Proofpoint-ORIG-GUID: UHsiPIaFMlcDqKMNdh_js3EI09GAkmvp
X-Proofpoint-GUID: UHsiPIaFMlcDqKMNdh_js3EI09GAkmvp
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c015c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=rKA-vH6nIFnrNyLHaiQA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

Add the Qualcomm Nord Ethernet SerDes PHY. Its QMP v7 register offsets
differ from the QMP v5 offsets used by SA8775P, so it cannot use the
SA8775P fallback compatible.

Group the standalone compatibles into an alphabetically sorted enum.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
index e573abcb937d..f1dc86b2118d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
@@ -20,7 +20,9 @@ properties:
           - enum:
               - qcom,qcs8300-dwmac-sgmii-phy
           - const: qcom,sa8775p-dwmac-sgmii-phy
-      - const: qcom,sa8775p-dwmac-sgmii-phy
+      - enum:
+          - qcom,nord-dwmac-sgmii-phy
+          - qcom,sa8775p-dwmac-sgmii-phy
 
   reg:
     items:

-- 
2.34.1

