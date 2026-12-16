Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423999;
	b=qtQLePB+7Q07BxDY+55LncDg2rE51xxzAp+5xAo8UnosziQQciB6+Vosa7OHhh8dgSDV
	 R51RC3gObAuRQA1cVyX9fgH0WDgNXjK/Qkzrp5jWq/T1Nu6CYxdfaCkbye7DPH/d7ckvt
	 wwOvH1Kn7Zutlbx4CMPiKcHU9ceL4gSlUckCvOoDEU0v0+F1GmvgIawH2oDjmuAy9PoLT
	 PIW913Xn8QFIolL0j84urIzZ7DESWgk9mtSKUAZuIsTEkuQNGCAAaXSFg2vfcysX6yI6A
	 qe2EGJqXTd/t6nrnpWQuBJT3WNewzNEJV6rNM0HpTnaoFbPCI+IBBdSO0GzLIDZELiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
	b=w+KVOY148MvEamf25RTf/nR/ABAqlRLMlHU/Kihr9kItfW5TAnBjFBuA+k+e9o30Xfk5
	 C+HnBdT2hiNTEDq5t559+K72AwzZng1uc50SOTbrUqj/DjBFZ6G7mjsF+u/A8J00LwelM
	 KUmykuYX9QmdHpQnXMfNTmVGSmb16n0AaMCQBha+ovOICBRIG1JpwBuFfziF2xd6gPJe4
	 sjT5rdwQq2/h1/4X0e/GBnU5UXcFq9wNszMtsQuWliesa5cJlGql7C54/658e8E0SLRVZ
	 85c9evz693BhrTcXm175YIfNNoNho3tgrNoDnjC09ThLHhBxCDHHwkMpS9rN27cz0kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBKoRkWU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1ysxwaw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD0E606A324
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD0E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBKoRkWU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1ysxwaw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6UF3380538
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=; b=FBKoRkWUdlmkZjVD
	RVLuvczLfwfhOlOgDRgBcXkSCIS+KQ6pRuDgDpypzRZhM5v3CVH19/YFlaHGgCcZ
	bE1TMYS8uTpoqTpj8IUb74QUJSCTfA0t8MAlDDrF5L23CTVfE3eclNBOFI4I74yh
	qTyhIlYeAe4Toa4seYuT5cA1sTKVxGh6UUlVYQjN/ApC4tmdWKCCyXtObABNDwX3
	HyAMYHMUsdi4VdjczKhDVctuuQr5uEwEWrU2AQC0YHUSMI5jibw10xGUvk1Oi2h6
	iuy9DHClQ3E03QcwLkFFekMskCH8Xy+4w9pc15r3YThKpFJCFkhluUoiD+HaaghS
	r8IQoQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a92ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b574438300so2456955a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423997; x=1798028797; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
        b=V1ysxwawjNspKSHaBdwo297wS9XZhYm4noJHu5KFTpyJygzqetx56158NkYnWOeiFq
         qyVJjhtI7zWASKxYOnSX/Yg/YnxlPKgyq7HHn0C5/lUUHmHDfEPhcr1GuD22gihTb8Ue
         ShwN/FHe2YF8pSGlenp5BE9vhO2/V1ApuaxlBShe2cNPyc6dYbeCLqU4QtdLcYEG0TJE
         PBSlD5H/ZcX0Avxh/VXcUqJ0WaIm1WR2cf5duO3xJnvJWf1akoOsA1DDl+yiX1gMPlUT
         baZSYc3NJxFwmf/l2PcaSoHa5kZTGJpftXwjPVEHJbObXqFv/koSm2VjiNO/pn8VAazj
         Jp0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423997; x=1798028797;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
        b=TIeDdVIsD9GicwhfvE+LfiZEZAEyA7mntKsYIHA68m1zg9cLlfzEyOVCIZPMoslXDH
         BekpwLN2wfCoks/0Xei/+WzzZZ1DR1VckoP9QDE6Y9EG5uUvONB4gUstVZuyeoPZnEkb
         XOwIEvwb2DN9RqEKj39nNlMhBitsdykLMumWiEu3BnEm+irpP8GFVuX0p08xzISZo0zx
         RJ+oke1JzE9q80lex4HSv7JkAD3ZiQkOttJnVLbzsmB87vNW8ak21wWHL8eVETnrLgtS
         ccO6Vtw2Cp0aggZQ8GvJ2xwZYME8na4teOFKMWlN6OVYtqMz+uKl+sUHRLEPpwzPNCF4
         Cfmg==
X-Forwarded-Encrypted: i=1; AL+hErEJ89VR7TtsRBhiEF/hecqk4pXIMG6KzB0go8JjPIueRxCQqX95qQN+XhdGK2CBxvsgjYnJImrI18JHoXKf@vger.kernel.org
X-Gm-Message-State: AB4q+uGZWdCbRXZa5X9pIkkzEk4+GY9AhuC0JagjmufpHYL3ZAW+eIAX
	+PF7dQC0/6MauH2qIw9kmcZISH0Wz2C02FRmNuywSpvtMNx73Ssd+8nTByqdufYS5HQsC/WuImD
	8trWfQmdtC9w0ESbIBbD5D6Njc5G0A5DyCqaYqlHZkS7dt/iMXvc8CL+NXCfImStTchOV
X-Gm-Gg: AZFdTZcjYRlM+0V/kAUPoeBJMq0Ciu/DFMApjVZVG0hgNHMkQnf9T1iCiL/CMf4pbCJ
	hiW0ZH3VrjDLKSAIoxmyZyEDbrZY70nmRA+bZuxGzpTeA588UGb+khEewVA4bGih8nCpGDkFFEn
	YVAXcq9a1/RmZ4h6HVqzrQDH1inwYs5jVFSgFdTLh4kVvWpUrse6AWvw5KfD8mpKNuafBpoodox
	jgfyeAlr2d74y1CEt2s1TgTidNV2XiuvfeOv2uXUm7r04W+ekn/emoDyOkwJmDQaeQKhiLbEIsB
	RxcK/LW57WWec+Bc2xYIZObGE/3M6N9+mEVebN7hVIoGjhBwcORIRwIM5Gq7fk+4EISzAPHiN0O
	DBmZDbh2NGtVedzA30o9cYfdDfVfQl1O+zRBZ+7i4Q+TKg5k6CuhfpzRxmZIk5AIC0YyGffyIsg
	RWe3kZOGNq6+/cYz0=
X-Received: by 2002:a17:90b:1dc8:b0:3b9:47df:93a6 with SMTP id 98e67ed59e1d1-3b947df94c2mr2129504a91.32.1797423997232;
        Wed, 16 Dec 2026 04:26:37 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b9:47df:93a6 with SMTP id 98e67ed59e1d1-3b947df94c2mr2129478a91.32.1797423996749;
        Wed, 16 Dec 2026 04:26:36 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:36 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:43 +0530
Subject: [PATCH v3 08/10] arm64: dts: qcom: qdu1000: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-8-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22837d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pCDFdeNEuqTB-y8mxvIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 99K0yqhljR0pltXXX4aGVr34VRJEfzCM
X-Proofpoint-GUID: 99K0yqhljR0pltXXX4aGVr34VRJEfzCM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX0V8V+ug1ijKn
 hGbqb1aFId5+Oj3qilSUuslN9e4SExQuO3hEQZGx6Rru6aknw1YFXQAzCH8mIpCrUvdE88B+7Dk
 nspuJIWiHYUI1/d19xtUGTo+D8zPDEI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX1w2mT1OW7h1P
 rTFXJBiq1cnJze/+a3OiQmsU1gvvuZ950iYGGTzVbrSAXJtimGBx8SANyBGlCa3itpUIdLTAQ1G
 dRpQn73Z/3X+qaDlBH15iVwJgF2P17VLNcBhWT6hSzHg7ACt8LugWTeW1Aced/iZgdCvRTDeARq
 G7e3J6JHV4vpPTrpvHzuOQzOmIGYAwk1QMEbFLimfa8y5HpJZQv7AtifNIwNNNGlnVula3GscFT
 ljvvO2CPldo7g343AUV5wKRlGe7w97/hba5TGpATeLiepAy1whIgKYPXEpgT9Ik8JwJ/CxBOmqz
 uKrZJ7J659DgL4Az63ra1rNB7UUGu42htlDGL3eHaQouB4vYlRvujNXBWzebw3mQdvLey+N/Caq
 6UF7wuDqIppcJbGFVePsuCWMVWEQ+OcqBpW8T2EvVUomkTMEUDH2cRWSTavL0KwTL98P5HIJ81s
 tQX1TKxIzCvSK5SPWug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm QDU1000
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qdu1000.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qdu1000.dtsi b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
index 30a18360ef2a..8bda7245f207 100644
--- a/arch/arm64/boot/dts/qcom/qdu1000.dtsi
+++ b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
@@ -877,6 +877,20 @@ system_noc: interconnect@1640000 {
 			#interconnect-cells = <2>;
 		};
 
+		ptp@1da0000 {
+			compatible = "qcom,qdu1000-tscss";
+			reg = <0x0 0x01da0000 0x0 0x2000>,
+			      <0x0 0x01db0000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+
+			clocks = <&gcc GCC_TSC_CFG_AHB_CLK>,
+				 <&gcc GCC_TSC_CNTR_CLK>,
+				 <&gcc GCC_TSC_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSC_CNTR_CLK>;
+			assigned-clock-rates = <500000000>;
+		};
+
 		tcsr_mutex: hwlock@1f40000 {
 			compatible = "qcom,tcsr-mutex";
 			reg = <0x0 0x1f40000 0x0 0x20000>;

-- 
2.34.1

