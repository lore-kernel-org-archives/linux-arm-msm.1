Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720524;
	b=XgZWYfQHLmjGpITr4tZnvS7zHxXjpt9iDNuQdesv0VnvRU7oOAG23fgX1Qsw9/kNXGDl
	 KdgvkRgWohVQtLLfDYEfRy7Vz+am4XP5AcDo/2aL5GAl8FJQWynP43vRZ4yCh65O4CynG
	 liHopDDLGVljiIsolXjaT2D+wt4Bbv4WJWG1pysy1omMLiaQqjp98cpKnt6+U3L2M6j/a
	 /4agq46DnBpKbibguv4iWGg4o3Z8r5hFQelKeCC7NJilxk3MR4ey+ihQrfhMWgA/VYoY6
	 mUKZV31f35ceO+54bzmjfwkoqaNeBqZm+qWbaRhZI6O675OLIY0inJVC+sL6XIvJy6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
	b=pw3oAAh3u/tf2f+5+EcUZl+QL4UIZRUW7uroke4yJY2sFqXQCCyTfz5TZbSphjhfmP7A
	 nyCe23nKxFlUCaLattlXHu+gC+xu79r5r0VV29p1PU8FlAsYhaBtE7JyedMsGoS8whE80
	 WtWHTnEtEEOZylgXbUmk24blBsZxBEavDfeP066yabDgegECSK5R38QB3TzkySyFyQb7U
	 pNTryW4sLo9swmgacq9i+IT+KZxGsilGoyiiwe1uZ0zx03521SeHToDg5lJGkCYOpAPIZ
	 moKuolxiggVN6Oaw9+Mw0bkInKZ7x19MAw+4Oh5BDMXACLHXJRs53n2pJ86fVXvfxSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VQF3GN3S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAyc8Opz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3396C606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3396C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VQF3GN3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAyc8Opz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtUBr4013100
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:35:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=; b=VQF3GN3SEQ/uDvAX
	cgf8pBqJ4gRSpruw2wtmvlkXcQDRQ3voDFga9vYhjaGBVRTb4PKOKCCDF4YBfeal
	nmY3rSwvOtyQVCFYZbFwo5YNLySKEoGqMxp7QkWNJhukfWV3AjKokKxWeGkMezMk
	yBsbbeQzCowQsvS8M7oG2qQKlzI6oz3VyMA7jG+eDIrz/mWlqDA51ibT2PuGv+X1
	OiIIV+BO8WrqEfyAIjoSisgBiIp6g2/fwCI3ssaBKwJMaO40Si3ziRkCUfOAfNK0
	7hEGycH5zJI7FEada6UYZUmvER+4ELX6bRFh14B+MZZR10XnA+0YPL//vTFKLmFQ
	TQ4dLg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu419sc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:35:23 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2b36c3cfaso3466502b3a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720523; x=1799325323; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
        b=KAyc8OpznkaBuPh0uESjwh75XN2ljoRUqcvBKI0JL1OeTntYcHyJufYgE7uQJp6Jc9
         Hh9OTPDew6lVoMjrc+xR8/J+YUboMLx+495MrHfZ7IHgWpwyea6nb15qom3Is5xRvyHu
         GxJw5f9tMRQ7ORifqLyzTAxbzCGLfAFGfd3UsLiKZ1YclMpa8WhzfBe0WH14goI12eug
         BHHCxDsKzx64nZMNGJPeZMXHouaHrMhYm6p1VYR0G+2UwSHgHQyRea+7g+SgPWIOudmu
         hlxswYr1oz62DFXgkRBlSvnP/SeAgqSUuEKo/f3MStv75PiIym0io8sdcEkw9k4JIRY6
         yS2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720523; x=1799325323;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
        b=usneZprYM2Z9lJRK1IhFJ68XizvraI3DwTHFLS0L3zixSMCmnQMP71zHWB31dsYc5O
         33ZxQzQZR0drGYPATnpf6w6uQE+4vRv8qnEZeT9Z/Y7xs3MZN6Q1sMYOYUNvCR7dRQZZ
         XVxSSvILCmjgfEx61Kt+oj6KEvlW0xB9fe2Pi7Gbhj2GaV440r5RqxOrjod7unI+Trcy
         NCcUjcZsmDc/1Mw8K/ytn8CgsVceviipuI3hKMcrr1qpv/+owdxXwsxYT22epHmYfL0O
         ijQYQ3hkhHqyqnaS4MOHwboS6TejIXcDubKiZ5CEJk+R6g3Ui1qk9Z2WNLWIz4SRFewH
         +1AQ==
X-Gm-Message-State: AB4q+uEEDUxjqQd+/mmH54AIRbka/iXIrrZDpeqNooj+ACm29Qc0oObs
	wApKP2p7P9Kv4qpVv2eGCMZjXYkvkS9dvIlIMNBd4snhkS6Piasb38iLzwQOPo8ftKzi05Y6j2E
	q8xOCFyMhjYOjBiVfXZ13lfPgLIJgw+TvVhHuCDLRaNH1r6TZpgVB5VNxAe8AUzup6deTWNgJCz
	d6
X-Gm-Gg: AZFdTZde3SdRp6g0iiPBdnbp36jasXv+2n7+6vR/7KqcbIs1J5v4a6xzmO0OI0CSAck
	DwxdUJhuV+Ai9gN2mJy1XnObC1r2yAmmKjnyr0NUSZFEB3FGBzWZf8kTTsUIZqVTC9+KHRauCTg
	4UuW+ue4dE8gCMJnuTZ0H3+alFVIuMhQ3iHmbJ1RPB/qshOSvKm+v1FPgpT8eEWjSgttumC0SCk
	z5dwRhjar7odGV9npIli00xObmzzBq7KfrzV6IG/vLeVAVfyk08m5hTLt1XnVEu7hAt/Pei2FfQ
	Eo2XM3Xb8/48OkuZyO5PaT3mdnBHoyWXKU3ImOy9+hWZUJEb2U8la0pAPPNMvQZMK29/O0CEft7
	rvo6FSRTIv89eJFwKvhPD/4F92KIHsc4eQvxIVnwk9FqwvRm20RKTgNRaa6vLYXdl4UF2l7gLK2
	aSOutBNa/RkkrDDiqJeAs=
X-Received: by 2002:a05:6a00:b48:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f274da3fbbmr25536270b3a.11.1798720522938;
        Thu, 31 Dec 2026 04:35:22 -0800 (PST)
X-Received: by 2002:a05:6a00:b48:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f274da3fbbmr25536235b3a.11.1798720522333;
        Thu, 31 Dec 2026 04:35:22 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm27129217b3a.22.2026.12.31.04.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:35:22 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:05:08 +0530
Subject: [PATCH v8 1/4] dt-bindings: mmc: Add dll-presets values for HS400
 and HS200 modes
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
Message-Id: <20261231-sdhci_dll_presets-v8-1-e74ed06bbc97@oss.qualcomm.com>
References: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
In-Reply-To: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720512; l=2139;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=I8qHxzXbpWTJNc8PoDL46ncZYfMGt5XQbPeb6miIrHY=;
 b=AOf5uZe9zFgTF2geRRG3E8ilTbmA73Hdf8FfrwNVPHGz9+OyCVN+L/AVEMlE838pFZz4myjOT
 sTD614jRHHACp9pLM71P0P6ez/0bZCcPROW/+w4J3SG6pkULAWSQCIr
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX8RbPMROpFNkF
 5vXbaLWON6G7prOfHc6zUrPLV8Rmx8NVGx7BQu8WSHroYYXaSDP9bOUGpTkV3tomEEs7FwyH+2D
 Ge3Qslb5mjxf/GO9EV5HkkU96zXoqnQ=
X-Proofpoint-GUID: t_3Z2_SX-joynaF2vmXdPTF6k5Tyt2dd
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b364c0b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=swFlU4AFZD9iDPeCbEIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX/rLY9HuNfSil
 j2HUJRbwYBx8VtA6BSnw/kHkrw0KM5r66AfiN68OTu8PeYVXwqk1whkri9zA+VI1OXH7etTJQ6k
 AR6Ac3Y434VVt4oYfq8T0kxZ1OMujxImdsU9Ls1R8oKJQI/YU/Qh+evxOWpwVG2eUIRP66P6L+O
 jQLz4fQIk03CH5PYJ6ihAx4JNQj8S4MSFiKIbwbe7q1K5ndYQy8allXDN1eus78FAYVrGiNGoBE
 2DDvh/AMlTC1iKH7n0YpmbmdfvR9DFeWrDYtT5Ccp+rZabW7nq+mEFePYSPNRnTHsiNtL5jHpgj
 bjakXApG/XwoODiBiiM5QyTrN6s93zRk3C8L10YlTZugitIJFk+spGgpgP38kkOpcbcfQeQbCGN
 QAPHRsrXQEC/EM8M0zCGzGOmrVfcB1Q6EcTHmoMdAAI6BFFzZBHycNHgrhKXoQK+Qn9G8M26+Mw
 AvSDUHbBdkJWlzLgS8A==
X-Proofpoint-ORIG-GUID: t_3Z2_SX-joynaF2vmXdPTF6k5Tyt2dd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310049

Document the 'dll-presets' property for MMC device tree bindings.
The 'dll-presets' property defines the DLL configurations for HS400
and HS200 modes.

QC SoCs can have 0 to 4 SDHCI instances, and each one may need
different tuning.

Co-developed-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Co-developed-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
index cc43a3ea1d41..798c2ea4582c 100644
--- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
+++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
@@ -153,6 +153,28 @@ properties:
     description:
       phandle to the Inline Crypto Engine (ICE) hardware block for this controller.
 
+  qcom,dll-presets:
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    description:
+      Per bus speed mode DLL register presets for SDHC instances with the
+      artanis DLL. When present, these are used instead of
+      qcom,dll-config and qcom,ddr-config.
+    items:
+      - description: HS400 mode presets
+        items:
+          - description: DLL_CONFIG register value
+          - description: DLL_CONFIG_2 register value
+          - description: DLL_CONFIG_3 register value
+          - description: DLL_USER_CTRL register value
+          - description: DDR_CONFIG register value
+      - description: HS200 mode presets
+        items:
+          - description: DLL_CONFIG register value
+          - description: DLL_CONFIG_2 register value
+          - description: DLL_CONFIG_3 register value
+          - description: DLL_USER_CTRL register value
+          - description: DDR_CONFIG register value
+
   iommus:
     minItems: 1
     maxItems: 8

-- 
2.34.1

