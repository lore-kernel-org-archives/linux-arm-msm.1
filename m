Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016363;
	b=ctrNS7Lb+rBKWDuWJmqhHq2mbaY4jSptY/K8aQWnVp7QAKM2Vj5EgwxMWBd0e5qkXb0I
	 4D64DN7UJu753eDOIYx3c95CjVC7BGT+s+lySNo9DSFzIMWPKzpeZYe6DKrXmmQcx8nqn
	 OYrVKXYfMUlMotO8KUvntNkaxHdXc7NhwyCtZWk1bjgdoiviyJo1HgZ2acRqycRXGHLP7
	 4dAk3Tpxf7MMVMr0vNWdFEa/yS3mXu9TVrIfqhrU32F/L+/lADW6aNO4s04Vk5Bhd5jdX
	 jKXUWHjDllmtzamuRs9DKMe/JNQ3xNU8TN7Wmh5cpdxRJ5jQioCY/W9B+mlXZRQ9FYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
	b=D+JHwKRrjLCfc0Qbve6A7DslMPUaZLpBfRmKot0/CTwkz45g7xtB3OPEL2x5ilMzj0UK
	 A+jxL6GwW46xBhsCXwlWc7MTvWDveuI2S5l3qlocmmlCAwEkZJaZbTyQQGQx4xPSAbU6r
	 hhZuiu72gMnkN6uRQVlvclhKeoZKKlj5lXwHn9uxhaltifA69sxLEJNLfl70MkWkaxTXs
	 rbGTd3BxbO5qCDzTVFufN4902SmAbr4jmkYpQmcOJedoLeVwVD1DmOz9aIc4EuBynBGwu
	 loMokZFMxaNI77/BpILCHQkNACq0EIUs4lSaPcqY0L1Myzn3J9WgaiaGFd2sgCR9JZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3HcZxkT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nmko09+2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AFE606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23AFE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3HcZxkT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nmko09+2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pREp872386
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=; b=e3HcZxkT5BIapDBe
	aQaFOyjvVAYIrKBBwoJKSgQqUAEKJXqnOJnXSIGaergq5/el22lu/xw/KoK6/kYT
	55CDf4v++9dooHveEzWGGTX9D/pVuf/jZIUvnT4EtccvitokA7r2Zb65DpxbHlfa
	b4PZhBvTzvqF/iDe9DmP6gd4t8EsL4zxE0HFdqNflewNOYzrJ4VyEG8sgvYSnzs4
	cooIVEH3QJe9nn907E4cwu/jc81arsxjCj73PDPavDYFre+vR/OHFgEBeVMGZBaW
	njMYHYADlJuUd27ZWGS1rA8FfxXQQfQCDk6ASCWvDjSOnR4nWoU84WihKJLKREwd
	lnFl2Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj3dya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:22 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f77b3446ebso17888655ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016361; x=1798621161; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
        b=Nmko09+2OOHNcTZdQydTPZraG2VQnrShfqdd/VHOcT34CJJ1C7Weo41Jh5Q9UI4/mH
         2TKRs/t3YQTNfZ96flvUf7zBAWw0Crskv+AQX8bGH4InrRUlGDDf1c2hFm9Bj0RQCqiJ
         JHtCOAwfTwC8k2KQCcXHQoVzaBETAmfDRK1l9Fi5m0kf5DWmW0/hNLSN+e94YctEJEby
         uZgiw5l7L8lKdHvnsxmmMCTMAp+EuFu04GL0psgYCYIPmQAmnJNVPkS41EgWAG2iRj7m
         7MjtsO5ZzMlLNvqPWCkrx0Q/tpEdDbza92VeS4fXgMWGPjgv/QjWawseA0p8e3yQATnR
         BmJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016361; x=1798621161;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
        b=b4ZUDudWMC05TuERACWL2R08D2VajXv64KFnbsqEFXtVMU11XAZpvb6b7kM1dg8zGr
         NsnBeJsDrTJb/gPIAPOuY2XNkPJJQx2GZoZdeWQG9tsOZqQ1WRnStRm7bEY8vQ/kpMik
         s2n/l/5pXX8H9WaQVioOCdOYbakbHCpxsqd0ZVUdOCzTWAQc5ayLEMNPNCaqZW/cNjpV
         fumw1suGGZlbIwJlSf7j092/QiO9hBqcdswTSaq4U9h59/KidX+U3WFPZK/uEIXL4gVB
         m8ah9TaFUXzG5X7XyISo7djPAsmQ5YJYYrVwVhn+Ztsy/Ls1wj1ORO5CLMyiJY1DTxM0
         Yddg==
X-Forwarded-Encrypted: i=1; AL+hErF2yZwFWV1SEX8MMIBh7NkX6LRZ2mClw4EZQRk3n913qfH5M2z8SKVm9S1Bzk34tdKe7MMZ5CMNLPlufAGL@vger.kernel.org
X-Gm-Message-State: AB4q+uEcLfxdyo79dqQnAA0quDujGBufc2AZrj6q90qvw9vnsJogjKMi
	8HMz66AoPD1EL99MFdeWfCWSX4RLz/JpJEInbR1hBB3kOYS5fXdXaVZvyiO7AUmhCHQPooPkPdW
	/7eTvL2gNUEP82llYsjVgR6QR8BdGDgBgEYMzCPhX45jVCO087N1w0kDG/SwFPxw26gXj
X-Gm-Gg: AZFdTZcE2qevPWEepsEBS0g6jc+QYRuU7G7C18s5xuvRWwekDb4FCo05pFSpzZiycyV
	C/q49YlrDiEOdpWRYbqZfIWoMOXK+9HGHB+aD0MHh0f+RwsmOv7RilObPft4CheKAqESw+q+fNX
	xRepNX6M/J/OZXK54Uumod2WRmxwYvC08sAYA/qgxf3F11CQWN8ZXWpaG3m/ZOxlzNQy2pFXwOE
	rX4URvb0pVeDBsuzPsXYHAqyo7/u8HjTh9ppLPk9Cd4uuFXDTmvu5epo3HpgCht2WfUCV8WSv3F
	GhTxIkjk6+jVJZUdUCZVyH43yC6iv1vlwjkn3SWVwSxj0FZApXKCKIrz9MK0yxwfd2ia/O+OuzV
	ij4xNRafGiCpXzmB9PCtsgwzSx70KZiGYV+oX+eXgY58cjnirqf6aqqFdGQWMAvFsJRMvVmDZ4D
	gLyp6ZIE4CU7pCv/yBmbY0djSNu08qyA20lnUjvW0CAG46xje/vQ==
X-Received: by 2002:a17:903:388c:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f77210dd24mr42434685ad.2.1798016361225;
        Wed, 23 Dec 2026 00:59:21 -0800 (PST)
X-Received: by 2002:a17:903:388c:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f77210dd24mr42434445ad.2.1798016360782;
        Wed, 23 Dec 2026 00:59:20 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:20 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:10 +0800
Subject: [PATCH 9/9] arm64: dts: qcom: glymur: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-9-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1219;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=hpF9uC40Ei6Yuvoba8YOP8ij05uCRfoeWfmXiFpgGkU=;
 b=abWWM1QA3bPV1sdt31ia8O3PPJoZCrmwqPcChw1eZV/aCiA7CgazYzs+DmkHm1CW1gexutIdC
 qdgByUc7IDOCNow7fI5p06p69iYI8E8OG7LeHvI6FdA1nnA26dXuR21
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b8d6a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hXPkmdopfgIuQXmDa1EA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: GoSxC_MHDkiSRBsJsM_Yqg5ZdLLnvy0i
X-Proofpoint-ORIG-GUID: GoSxC_MHDkiSRBsJsM_Yqg5ZdLLnvy0i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX7mqm/8gNtjD3
 ClVpwurMIZcFhIweeGD8vV6DqpoDBwGhAl23RFGh40+027Sfiv40b+n2CO1/A3t7oXoWp1qJZcH
 6DzJDKv8YBXP75W1WZXgEtH5fiXNVDg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXwwtLqxUGVY2W
 RPg9E12k4okcP8Fo6MPI+mAFy0fscc43qM3kR3W1m/0+MZUveuvBCwvPDiloB5CiQ6guL+SuMLu
 NiQfuWfWLQYvQRnPy6l1nI8agdQuuY5fBB3KF2mYftiq2UWQiOHh0AXyj3DRkjp0q/DW022WYqU
 dSXMTqJuwSqvBXKfJBdhSvKZVRYEVUqj86IaGDlr8r1s21xudDLiO5XfbIAqDXR32P0xslb12aq
 EUbCYN67Sd12733joxETXa/fFMTXciH//AMXnqe6j5/68u/dG9R1nw6Hcvunsthci8iU/H31Sb6
 NRYxAI+9I/AoGDqADReI+wECKGWrIJ20au5Z/gTesS1GgRo58HMcfTwinYLTmCokw7HtjqSDB0x
 jSkPxwAmaREnqZ4TQey/4d9xKb1F7KeOoccrY7Q1tSzalRtUGyStOMvEKb5sIsMSZsMQZsNZWPu
 8x+YOByGo9uK3XGhDGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Glymur firmware parses 56-byte dump table entries, hence the
qcom,dump-table-56 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..d9efec42fa80 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -8233,6 +8233,13 @@ sram@14680000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,glymur-dump-table",
+					     "qcom,dump-table-56";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.43.0

