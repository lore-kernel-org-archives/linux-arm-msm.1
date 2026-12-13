Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148511;
	b=fmwBw9+PyYWTMcnWfj+u++AgXNyjnNX5DqFEvx3BVbHi/mJ9Cp+XAo5RrFDh1+cT1tFi
	 E4IIhOgNXGDN38f7X07jSv4Ad/TEyiXmCFxmhIUAhgKs9uqB23HSvNNNRUTNYhdYhDfz0
	 TOS8g8V7wD0FPbjNCf2QZ8MxTVYzq/reTPWLFGk+vv1Fm08UHUNwianc9sfAGKszxCPJ8
	 PkRsGtbReNmgGkyr3Vt0sRmzWDzAoeF8OQbTzLHHwIlWn1TdH6iJCsHfuGyvBM8IG1nOP
	 PPpOdSJGGTZqMGeguzPG+afjRIEazStWDSvxd1LP9lTCTiTAhpyUizjc6j5NYvieyxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FAY41Ff6LUxLNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=;
	b=E517trZQj7DEpvSjNJtPo5UfffjxrtGS2tM8r+Xx8G57dZ57TFA1jTlhsYWUSAXmENH/
	 jZ7yQNpoA6RLvLpQ7QMcOgMkK4399xaEulKP0ohMqJE+tqcJIhUBV0R4oljuXk3+pH1EW
	 WNa1u/kFKB1qT7xQmP8vbRAeBa7Goi8y5QYhVB15SuzsibZvmhioTfwvz9+h2KtHdqkMI
	 qz7zJPdXXX8EpEFgqwyzekQQjOKKVBXbiS5FvflRYuPKbJhmFC8gh9zIyglIvfRGBlBne
	 OHT7ZbpMSY/7ENBzifQxe86JKCPC48B33/BtjkFClGFxbwWhWz4FR6MFhKG7pKuAP8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pw0XKcdg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LTHFrqtu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DA1606A32E
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DA1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pw0XKcdg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LTHFrqtu
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD19QCr1847925
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FAY41Ff6LUx
	LNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=; b=pw0XKcdgF5w9ZIiOd3KVNeAgwC/
	FPmNhU0tSCY/vH7FBEWooshj8OFuc7Xn4E5SUUtRr26B3Yjs+gdbTy53bOIGpSrr
	9Wh04L7DoanJ5wBusrgEGSyWKpyk8rWNKA35XqhDLv/YifjG2JmM2RYfqOQQA2om
	1wPnTiTLoY4RW+pbJM1OamLWl5wrhbG2oYi8tQqwkR0G3VtakPmqqa+l6HCuycud
	JTqi5DSTFX5r95RIqKLmtGIdX8J4quZz95Dja2rIG+atGQ2gqUZfqDmJeL4vNFhf
	CKG5zACULHe7gtphleSXXJ2dPgsLdPW+KfyMwskFkq8RYv5SdcXU06cmbPw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykva8aj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:09 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so3219894eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148509; x=1797753309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAY41Ff6LUxLNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=;
        b=LTHFrqtuvRlYvXirs09hQ3FA5gcgFytKdUymZO4tNHsKL+z5ini+nqEUDZtebIWQtS
         5aqxgp96eJm2CnvIF9ZA3pNvXFajQ2scstrszaUWy33ZY8ICJIk9pGAsl1uwPoXDEuKc
         mcg6xdjWLTV+Hsv89ju8VngWcYgpGOW+p0jvxLaKpK3cgkbEkut9jJ0zuZVCgyG9Xb8l
         xKqSjGiPrdr2rUC6Zf1NUUVXxWBBJkVWrhOrrLFnae85q+cHCSPR7mGAyUH6VxV8VVch
         o59L5xT9pXLJ3y7sI8uK5PA7tmbHp86sQPM0ObCY8YZiUiDHmOHeHh1RfFE7hIfyYNwZ
         02MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148509; x=1797753309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FAY41Ff6LUxLNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=;
        b=mrzVlBV1lYXKH6aOJZRFTBd9SQpx+C8rmNqmBwey2zHoIMvNqByAflV11JmFY7zzmB
         Bra/H0KiybDP4dYnnpFLKqmqrMMnawhC/rrLMglqrl5YoF67zqdr9J33PUmXvufojb5T
         72iAOgqZ8cgX0ueMLjqq28QuxhvPvKBQmGfoUw2xX3c+7p2+KgIrqTZNrnkdltlEZUEZ
         PIwLGLbNY+WRBnWveoCON0jZk6RLN6TEpHkCdIS2w1uw6Re/hkUH9u9u3rytt27L36i2
         Advy663Cfhq7Vw75vhZAzy19clDkccdRFHyRfBl9Ixjjrl6ltfN9kVYTfEVGkRcB0znH
         6oIA==
X-Forwarded-Encrypted: i=1; AL+hErEgUQDPmhwCyDWo68taJO8jccpBh8MaY3lSQoU06bHOvbMeAUARrcH+2NMKpkzgiM49Zimt3pOMZHqKxeQZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFn3rQ24zzf6jWWJxSPCD3UA6rDFx3tCP82ZpiRNMQ1cNPPzAd5
	avD2RguY5hIHSiUyqD5HXD27AA0Pi+3SsMHJzFPOlRWQX154kGJGJdM4zQLUXJBW3N1W0ZIczHv
	PIsxQTIhGeJJqGL+YFNV7e+TihcprfgegqdcIcyxzXHMHptqChFl0ZKaWULfeEO6jktio
X-Gm-Gg: AZFdTZc0PyMIyPuhm4yQYcNhFqnVMZms3eeaHSbcVT2G02mgGf7VwUMOlQA9n6ot3a/
	Usq6OswbBqFX3S+bEg/f+9Yp/5ety4EPpEPqrD2YMWqVl/wI/ZtOAptYSwBqqKBEr5Yh3+w9drh
	cML0LseIUKDaHLfJYPtIGQbUhCoodjf60seTrvQZBTmR98znuk7ganwCLIOhItpZnERCCmuUvi1
	Kvd2VrTodzq5kTsYwyi7xwhOQHYlZO9MEEnxFPhPSPqZebBIDE5A+q5SN3jm+qe7GYrQVRu2Mew
	PyZ8soFzdkL+5pesPjzLhI0gLjIqXUSb6tZbzgzdzeisnFbJv4gzXVvYsyPjM/s/hwkhA/YSFZj
	sShsaqtKyWBxVUx9GJHC6yp72ZoKBtHGaSK+fcPTVQnNcKh6FnN4Q9v5CjVy1UY0SkaiXcedpPa
	VtCG2QCEt6O33Wz4mrHSEeVFTOxX2NaPMUBLQ5FUxSc9E=
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3335458eec.9.1797148509122;
        Sat, 12 Dec 2026 23:55:09 -0800 (PST)
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3335426eec.9.1797148508582;
        Sat, 12 Dec 2026 23:55:08 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:08 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH 01/14] arm64: dts: qcom: sc8280xp: Fix fastrpc compute-cb nodes for cdsp
Date: Sun, 13 Dec 2026 15:54:28 +0800
Message-ID: <20261213075441.37369-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXxyI8mAEpks2I
 3HSu/dUBV5+nMF7cXDmGICd98LgpbpV65+/iJLnz8zFRzJgVNxlQCIvkrvCoVHsYqw1eTaFdeaG
 eZWfQOvutDF+z72/uGlnL98pubA1YXY=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1e4f5d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=CEVaGsWyL2Os9Q1K5KUA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 0NPlu4ltX9imPgL4PJ56HtTV9dYIANUP
X-Proofpoint-GUID: 0NPlu4ltX9imPgL4PJ56HtTV9dYIANUP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX6DzM0RNfX/sI
 b2Qu5NOHCxe3/35htOLwnh2ibv83WmLCymnhQzVF2DGSbhA3nkEwp4rVhYMG9knXfS+2sse5gSp
 1wFL2GpvbJlze3zQnwnSl+Sw8InLNoCEbpjPpmgSkk16CFmeIGR7pcCg/mSwoHegpLHS0g/0DL2
 nyzj+1QR4kNJaGXHt/fscU3cpPQZIl6F5X/Z7t9NyP+HnVf2tQUvbLzTdB9KUMzUP0WSQd7Bdsd
 mskAANsttg9s8+RLZEcUKYp4t4buHU9k9SOxKJjUwTs6BzP7+EIiMo/8pJC5zj/bRgAwKESAtd+
 0r7LyZ43BC+oRxowvOrfSBY5mN74wPoFtwwN/TJgLllh2Ci3YxNEMOMgCe4bbRh/HlTqcqshNEc
 t0Z+cIDlWKAMZTykP28a4lCmwti+r+CoSjmyI6PDZurUGI9/w+4GXA+Bj/lpOOjwKmuZUGJdGU2
 qFv8HmQ214fKPJiXV9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

The reg value of a compute-cb node is used by the fastrpc driver as the
session SID and must match the context bank (the lower nibble of the
IOMMU stream ID) it is associated with. On SC8280XP, CDSP context banks
1 to 8 are application streams, 9 is content protection, 0xa does not
exist, and 0xb to 0xf are protected application streams owned by HLOS.

The cdsp fastrpc node instead describes compute-cb@9 with stream ID
0x318b, a duplicate of the next node's, and compute-cb@10 to
compute-cb@14 with reg values of 10 to 14 for stream IDs 0x318b to
0x318f, so each session SID is off by one from its context bank.

On a Windows Dev Kit 2023, running fastrpc_test on the CDSP with other
sessions held open, to move it up through the context banks, shows the
breakage. Invokes fail on compute-cb@9 and compute-cb@10, which share an
IOMMU group, and sessions on compute-cb@11 and compute-cb@14 fault on
stream IDs 0x31ab and 0x31ae, following their reg values rather than
their iommus, and crash the CDSP:

  arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402, iova=0xfffff000, fsynr=0x30003, cbfrsynra=0x31ab, cb=18
  qcom_q6v5_pas 1b300000.remoteproc: fatal error received: EX:kernel:0x1:frpck_0_0:0x199:PC=0xf021de40:LR=0xf021ddbc
  remoteproc remoteproc1: crash detected in cdsp: type fatal error

Remove compute-cb@9, as the content protection context bank is not for
HLOS use, and fix the reg values of the remaining nodes to match their
context banks 0xb to 0xf, renaming the nodes accordingly. With this
change, the same test passes on context banks 4 to 8 and 0xb to 0xf
without SMMU faults or CDSP crashes.

Fixes: 152d1faf1e2f ("arm64: dts: qcom: add SC8280XP platform")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 29 +++++++++++---------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..cb196b016add 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -7410,44 +7410,39 @@ compute-cb@8 {
 						dma-coherent;
 					};
 
-					compute-cb@9 {
+					/* note: compute-cb@9 is secure */
+
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x318b 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
-						iommus = <&apps_smmu 0x318b 0x0420>;
-						dma-coherent;
-					};
-
-					compute-cb@11 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x318c 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x318d 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x318e 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@f {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xf>;
 						iommus = <&apps_smmu 0x318f 0x0420>;
 						dma-coherent;
 					};
-- 
2.43.0

