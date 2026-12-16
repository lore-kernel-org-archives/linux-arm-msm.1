Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429883;
	b=HYCAxLIIdFq+DkSSBiRJKnc/kNTp/329JkxXo2uMGU+y7OCs1jKbfBqLgVQ5V9NFkIfR
	 R0JRLi8UmUg/gq4bTe40a4SmHGM8ST17iUMvS1b1FgmFqv+DT9P33KRTQi6OkIlj70pla
	 26rkXPOECyjj8ZSY2Fuc1VYD3e3hS3rqzrLPd9aCGfHi9tXSjjhPV0NXQp+150XoXEMix
	 dr+omzKnHHY6M7hNeTgDQw2sBLsdn4QLRpmqT0Zd94b1hZbIAiSC/CY9pU5RmmBP5J8f5
	 O8Y3yKMtBxlrj5f+6ovwhdbcO8pcZ2FF/DtQtoKa01R5lU8ZcBdNRqcZTHXkLS0F+GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rXK3n7cBicDDFyF4Iay0QVv23DBoczlp5i2tQLn2ceE=;
	b=oPixbAF6Rzdekv2SYBI1ME8AxOXbgnI2SIJa9rRqtNuXBbYHAD/JoYOpPCZwwRaS3kcz
	 /LPyQQ1Uqm4bQMuO7zdGYwKz3FaJZTtyBsRb9JgIri63VG7f1KmULazFyT3ytvTuWix/Y
	 ROqlDAbNj//yxQRJozZgg4TJu2rlbFnngXFgEW8azcI+IJxXAJ68bB079ldwKoZMplYtb
	 B1oiXB4EKKS9A4B+G8K6HqAqKDWqI7H/eORRlHTNbLRNH2bXcD7IymcwjvoYO2s5OrQTK
	 0F1FbnwLwyp5t6l+EZOjJRUdHGDN6PTnn59Rq+jqzPYrZVXA171mLvB8lbc3TfQIvCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QDGXBh2b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LclpYwXb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8158B606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8158B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QDGXBh2b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LclpYwXb
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBawJ8102069
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:04:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rXK3n7cBicDDFyF4Iay0QV
	v23DBoczlp5i2tQLn2ceE=; b=QDGXBh2b0etsUNO3PCXQ0GXqrar30jpSV89U+3
	fiRlb7UbyGXDukl0bTHG7PqY3KfmVBiWCh1bh3ZQJEjhYGbcw8lpvcqFiZ4wrVzv
	8AKzlpTn5tPA269LJPFe/BM1pnsVifOoH/xP9wtt4YPew5TmtY25PD101HFk9TuS
	D6zoaZunX6JS9o/DlDkiLrB8zM4cXDr3QstHoNwAmPDBmBAjAyAWHM6AeRVnM0QS
	lBIye0+vav2MSglDUbo+yR4V9Y/ygH96zsjx4+t+sjCcXORjhvv3to0OXYU8+cQd
	pA6Z1wXsyw6yBvKWKBTPJ/kRnC3GPPYPXf6Ce/pbmYTq6VIQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrq4x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:04:41 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0344a5bbcso47576e0c.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429881; x=1798034681; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rXK3n7cBicDDFyF4Iay0QVv23DBoczlp5i2tQLn2ceE=;
        b=LclpYwXbmOe0X+v20yi7NBoVtK+7O8Sde6W1S3VnCew/5p12sSIdxo/FdzjhLmRwBK
         WIZziRZ8lCG5m6dvjH+SGLJt9xFZnOfUuPWOMAfQOSR7+6NShJvtgX20nDfxx4mREW73
         MMf8/gmpw1/3r9wanmh7VZWYsiwbHXXG73N5gZgguSiTMtUbIzusY9lp32HidmQyNjJj
         ur1GjNoff5aj2h+sxeSEkIl/H1l0IxIEMcpZaQuNEjTj870ReNce7Mapc0RPiG7+zVBq
         2MDjj1En7HO6XbRT5ATiuwAblS/OVBLd//Cr7kDva9R+cg9LG/5reEVB7ZWVx+Cfwyi/
         ZdEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429881; x=1798034681;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rXK3n7cBicDDFyF4Iay0QVv23DBoczlp5i2tQLn2ceE=;
        b=TLGexz90BvTgfeCcj8ZEipdbJWlQ3xMbJuD62bVwiMOac1rG7WpUbOyi3IP8TBXhcs
         2N0/SuDSoh3of/dbEujdt5a1kt05KWK70cjgLejGil7JP3YeWe7o+ZyeDoq8lVE0f6O6
         d8GUXBkfcb2ZUM6aIyRtXMVll5pZoFk1yZLPMZGTTqMe5nQ9KLE3GezSk9K8lzaX252w
         v7J59dAS5ipIDm/yPBF+JdW8uA9QySAzClVnXwEcOYPSfsOGFNK4EH9p6XG4xcBBYMgf
         xgb4NgLMLqfpjKUR30wwTs2S9Cv0f0KQ0oCSZS+cXJVplf87U61UjrN2YkEyLhVVe6Dn
         j0rA==
X-Forwarded-Encrypted: i=1; AL+hErH/XwjzKPAMNcCxcKuwjRIiO+kLsLLDKykmLCo9l1BuAR2FdYXXAZDZ0XcZGazD0A4VIa/LqHxhz3gCTc0V@vger.kernel.org
X-Gm-Message-State: AB4q+uE1TVpB4jv6LrJFbXXCeclOTeju862JEZZ7qdme0SGKVLzI41wk
	q/AQLyZQqwtdJrTZXpM5jTEGN+yvmn0VH1S9ZN5RVQS2M4VwboRibrdEk+igeKQQ+6ut10+jbrf
	hTxewOnFFxd7pcUpeGwiAT8/K9jktIjpgixShlb386zKZQGmSuIQSHSdmqYiJIFgrf+/X
X-Gm-Gg: AZFdTZeml50kd9dixV7zOE9Yi5zqWYcbV0cxWxE4eBUiyyGPZi4BjcG9BPaDqFPCk3x
	CnuCAymkqmQQl1w/zEBRJS7Kn+/e5eI/0CtQ07b3H1rRgjXB+jfRGlXVAB61a16Na3+u+xvjMRW
	m6TA//nl7LOPX//q3Nb7BYF4hhyVlHoVFGQHdy7G2mhXJ/XZTRUD02JStaLOmdVMFeaNJwkEYfp
	itQpx6xMm2uWeAGFf6T1Aoq39ZPK29fFknKa1cioM4A/IrH8eGpRqHknHGKJ7bVzbhEPXZ4/z4D
	NV+rnpdlRymcszYtvStUvjsBq7ZlmMO/pnU4wcpX8Dln81D7CucgnjMUwUzhg53K1TYfmHHmQvd
	3WzmVNcDfojuE8VrijxbS35Cn3Y1n3cC2DHgBWbt3ik6srpaGS9T5gwE4sEpvZLeukPVlKjQh/4
	0KPo/MvIQ8i+MIm3mVoRMLce3ON24qzDreq17rDbqwIsNc4dmlRN4J8f6Zh/4Q9GlG1WPOka2W4
	w==
X-Received: by 2002:a05:6122:152:b0:5f0:355a:37c4 with SMTP id 71dfb90a1353d-5f1b852f5c6mr34957e0c.14.1797429880584;
        Wed, 16 Dec 2026 06:04:40 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:355a:37c4 with SMTP id 71dfb90a1353d-5f1b852f5c6mr34881e0c.14.1797429879733;
        Wed, 16 Dec 2026 06:04:39 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6036087f8f.49.2026.12.16.06.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:04:38 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:04:36 +0100
Subject: [PATCH] arm64: dts: qcom: nord: describe the PDP SCMI shmem as
 mmio-sram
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
Message-Id: <20261216-nord-pdp-sram-v1-1-226a9bf15e1a@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHSaImsC/x3MMQqAMAxA0atIZgO2SrFeRRzURM1gLSmIIL27x
 fEN/7+QWIUTDNULyrckuUKBqStYjznsjELFYBvrjDUOw6WEkSImnU+knox37bJ1jYfSROVNnv8
 3Tjl/daYyiF8AAAA=
X-Change-ID: 20261216-nord-pdp-sram-d8d1963bf409
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        sashiko-bot@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2405;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=yYFftKypROvqa8bHujYb+OByV/UfcAX44MaDqeR//eY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpp1DFSjUful7YA7ly/gW2Lx8OGtMV7EEHoir
 D/oRTtcgbuJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKadQAKCRAFnS7L/zaE
 w5rgD/4nbRSiHt0nTvEjwj0MtCi0t2hOirQVCFZtG2hdpsE2fZWRWywNpo4Hwv8cP6xlVC1RQzX
 3Q3kj8jkYHHgx2vcgKW4GJCialZ3m88hp6SGOSaZogQ+zMldWoa/B0Gf8KAXmPHSb8WgZXmZSWl
 HDyVvAg3tRtKGTt1nC2ztj04KvV8RhmlGCS7i0PsQdsiezQ7j9c8LUr8M5ucj8BBPPRnTJMsSYl
 j22sbVgW2nx9iPlAxSuUKGgEHwy+f+VECPTGwmPqt1COh2sFYKoU/E+PMKf0rafgR4qbVZZ72dz
 wm0ByGt6zKwb9uyXb4i+/yfJSzdV7roAZHqXAyaAc8lLjDah7k7g0IM49MUv4kfLLC/LjgM5BHk
 hMCJgBaFmwFPLsduTkR7sjbd+MLhHQCx6WLXCQiSms5/ng0Vp5FvYM3oZt3BURohcRfDPWZX7D+
 3pxqdPA0qpKEd1C9ypq8LZ2WMtmuyBUV5boC0M+S2G12ASU6WutUz7kTz1ATSqF0cTWIAjhxJql
 7aFgdwJw3W474i3jwN6OICRBU8ySTTdAILMuFmQib0Qbf4/rlAttQi2BtuzZ5EakFsRVw4MqwlO
 Be5N36f/8RSthOT4WD9CfVhwJT73y0TMydyPjNymkT8QhX6e4Ms0jJpracv/EhQE3HPpp7e23D4
 GPTxXEkeWEi96VA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b229a79 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=0WzeX1U-0Q_TL2LcBdMA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: 5jDFxVqW2gNRmKvwX5NqakyqCv-QwzhE
X-Proofpoint-ORIG-GUID: 5jDFxVqW2gNRmKvwX5NqakyqCv-QwzhE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX97jObFUK3pr8
 rE8DEZBvlq/pulWe/4iklrdkfFX5Lx3lm1lL70eXkQjl+6n50eun7EIz1hG6zRGzAIdzGuUal7S
 W3gmAwfgHhvd3ydRyrN7JC8+AouWRbViITHwsh4odXwEqTBaQu66FVUnJe658lzq3hLyQA1xlcs
 3aOfFdlREUI+SgBcbAe6uHkENx39XePLF2+lqAv5kgSQVMD4Txj9VemG32L+nmm10xoUc6jz/D9
 LcGsQ2sAeXvgGlBsGy6/g6j3w+mu/JpprIUCHFcRbfkGjY7vB7SvB9NTdZz4IwI1rYs1C3QSpVc
 6Ee/Fo/STow5Sl+tgwtJYj05cV4rk1f9tQ903GR8W/pD75o2A3mB3tEac0Q+RxgHjoBqsihcAV+
 ZCN4qTxebOtcE5+UpSyEfYax10JKrFfAla6+0BnKSie5eqUIlQpwyTM0j2GwApk5OnoPvIcN4ho
 W94wNFktl9FKymtMGgw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX+CjHSvUBMixE
 DCbFZ0OdcfD+jO0rmdDBNgxTbgFP4Rulk1sesR1PNOuqno7IJ18lVpty/bjZlPNno9fdJhTDBA+
 AchkVys7OY7c2InKKa+YRyR6gnkTt8k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

The kernel only reserves the range from the first entry of the reg
property in a reserved memory node, so the second part of the PDP region
ends up as System RAM.

The 0x80 byte shmem nodes also leave sub-page holes in the 0x87608000
page that memblock still considers free while the linear map rounds them
away.

Reserve the whole PDP region as a single no-map node and describe the
SCMI shared memory channels as sections of an mmio-sram node.

Reported-by: sashiko-bot@kernel.org
Closes: https://lore.kernel.org/all/sashiko-outbox-268742@kernel.org/
Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 34 ++++++++++++++++++++--------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc4961..7d72bf3688f65 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -669,20 +669,7 @@ resource_scheduler_mem: resource-scheduler-region@8759d000 {
 		};
 
 		pdp_ns_mem: pdp-ns-mem-region@87600000 {
-			reg = <0x0 0x87600000 0x0 0x8000>,
-			      <0x0 0x87609000 0x0 0x1f7000>;
-			no-map;
-		};
-
-		pdp0_p2a: scmi-shmem@87608000 {
-			compatible = "arm,scmi-shmem";
-			reg = <0x0 0x87608000 0x0 0x80>;
-			no-map;
-		};
-
-		pdp0_a2p: scmi-shmem@87608180 {
-			compatible = "arm,scmi-shmem";
-			reg = <0x0 0x87608180 0x0 0x80>;
+			reg = <0x0 0x87600000 0x0 0x200000>;
 			no-map;
 		};
 
@@ -3725,6 +3712,25 @@ llcc: system-cache-controller@21800000 {
 				    "llcc_broadcast_base",
 				    "llcc_broadcast_and_base";
 		};
+
+		sram@87608000 {
+			compatible = "mmio-sram";
+			reg = <0x0 0x87608000 0x0 0x200>;
+			ranges = <0x0 0x0 0x87608000 0x200>;
+
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			pdp0_p2a: scmi-sram-section@0 {
+				compatible = "arm,scmi-shmem";
+				reg = <0x0 0x80>;
+			};
+
+			pdp0_a2p: scmi-sram-section@180 {
+				compatible = "arm,scmi-shmem";
+				reg = <0x180 0x80>;
+			};
+		};
 	};
 
 	arch_timer: timer {

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-nord-pdp-sram-d8d1963bf409

Best regards,
--  
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

