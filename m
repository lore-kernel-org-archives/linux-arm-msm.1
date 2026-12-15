Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339462;
	b=0BsFCT3GkCLe9aZOI2ZR1J9RBh+Bs90o1kOE+Z3Vi7d1uKUlEokqFTRN456/YsMnzmQs
	 pn/uJDI1Gp+Omn1u+38fGwmVqXASKguSaGVDqy5w0CZxboivtgLitOXP//PwZ7LOkHY6W
	 cRAYKiLfDSshvQnHynfp17qpJ4wPwcTmeqQR4OujKPA9nC3Nnv+j4GOVYWpoTUMKGkhsr
	 a+ltlAxVMzgbjkuYKiEoTC1KQtnpFK7xNEgxoWzbPvnB6VFm/uF0fQqVGoXUHBMXd5rVW
	 eQNjo9wjKxj0uUW7PI3IEa2LdOYRu5RnC9xUoU7lBU3veMQQJ1bVWbQcD0ypNE3RX2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UCqPlSkESQ50TRXGvztyLf8WqdUeIScEqAyOZH+VQ2g=;
	b=WeIwiksb8vPeC3Mn152gldR77dYrV8H406s8I8Iv6OlO1BChN2ZMJo0rs4ngOJT9yIUB
	 h6Eg9jTvA49BtgVIrXw7ZjvsXvIVYiAxsL9P3yRZGlqAOI7ikNxgeklZMSh+DN3hG3mKW
	 W8ylEpyd5om5OEOoGRLTNw710JVgdyuZVHJ7MIDWNsHvHars+pdh8NpdqFR4/LUMRnAFr
	 drZluf4A9CoqCyD0P/P8y2pWnj0GZeXlexN8EFj4R+aqCMbXPd9Fdol2kX2RsxaOSJ/8+
	 vvMBWi6W7rQlIL+g+mbySRAWvsYHkRoS5BL9ML/Ik1LnncvJA4R6CZ2quNtE8yMgALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GDOig/AR";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gHHK+E7D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA36606A32C
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA36606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GDOig/AR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gHHK+E7D
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Gv1e726525
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:57:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UCqPlSkESQ50TRXGvztyLf
	8WqdUeIScEqAyOZH+VQ2g=; b=GDOig/AR1g3ZA+IS1uMgOmsBxB3fDLxvDnes0z
	GCtktZ1SKUdQ9sydVEx8dz+Xmxq02uhHW+rkJYOeGs3F2U4QeVRBN+H1uIu/Rqur
	Fwo3KnDj1KE3qynWLh9hiSWUb4rQUh2iQssqvZZJZCfaKGhZ8EsD3Wc4mKAKldmN
	xTPTMcu1Y921+S/og/pwUpcjhXSiRKbcRzGasixGJgg27G8gIDC5ER0a5jYDHgJa
	sx6WM1FjdBDVodgcpT05KMx8TGqnrCpIuskzbrwYLeLIg+uhVab9Yr8xoI8LvNKV
	sG0B/LM96Ff3OXuZUzXaaEV7z/pky73e4ZkrFkpjn5J9egQg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtuq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:57:40 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso774699a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797339459; x=1797944259; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UCqPlSkESQ50TRXGvztyLf8WqdUeIScEqAyOZH+VQ2g=;
        b=gHHK+E7DPNMJu/TLe6droe41XAZugVDtNA52suhKd2BG5graA/02ln8GhOmCLv7W+K
         QE3xWu0X5CNm6vpOETf2ZniqimOkJKhmHpWx4JPE6kBuNLynCR/uqB1aYr0734xuncX1
         rjeSo95bAr3Aoou9Gmd5f/OczewtdkFyq34b24a1dW6df24SgnrhkiitbMhI3Mjek32W
         voskeyttl6NXOFd9ycp8avwYe5Xvemcb7ln306L7NGP1LaBfUr3mLS7AjTydmGKkNSsz
         b3k3v38QFUroQpmaCnr108cDjbtM3tMZ97ruRXZuMBuflevSHA0IZeyYx5qC477KQtfS
         +XYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339459; x=1797944259;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UCqPlSkESQ50TRXGvztyLf8WqdUeIScEqAyOZH+VQ2g=;
        b=LBl1/d/BA1psrzhuWlWexGOnBSQL313TG1o073wHRJcEj5E9IrOLJIPt8YJTJGSNcp
         6/Jm34OHL9w9LbXAho+jKoIhDctDHNjqoGbvJK3JWHbfkldzY+JBpBJwpEo/FzD0hVDg
         zD5TC0aNbbnRQJZAQ6h42uZtUee+GN31rCp+6qnzJz7S28diK8KloHzzqvWthRRqu9TI
         tShTEmfvt+eFPP2aQuBxfO75R+Z3hhGrlQ/dar0hiNdOJPp0ESa2XcVtLa+EU9dfHrJv
         lmG5d8i4nTDuwgTClSLPEgww7iB7HjIRDv31FCWc+su4La8q/FEBVW7WTp4G8gDUSskm
         l9iw==
X-Forwarded-Encrypted: i=1; AL+hErFxZ/uiZLtQHXLbRRlqC8c8kUu6bglNGv3EwxvEcVd6sJHLtZImOqkkIGiPzuEJBZEG7+xpCVnLR7YCHLmv@vger.kernel.org
X-Gm-Message-State: AB4q+uGzJm1Witm/ZrJNhgxKk2lOMSHWDnCgU6nnmcrPRNoHukarSamX
	e5sebp/pQx3nil0GTpLoW1vbHXCktg/AqYCDCBRGKBA25xxqFCBvM74qIMPUkcOkO+H4kFDl8qX
	2mZBJOwazhxg3FIIb2+xHMV+nH8KJphqGqa0TpOe2zzKMGCJ1mlGidHqcrpsKmVEwPp3JV8XMm0
	tO
X-Gm-Gg: AZFdTZdRFpcjpBbL9oqupdcdKDqbw2ZMuTAoe0t/AYWZeG8F3XdkLDHIAz+OWRDYJRw
	vyzGbnBb6F3DWPlvyw+nMG+wedFf2mWBO294Lw7IxDhVE290+Jf/XBv1vqNNYRTfZJEbLT+dqeE
	9rR+0HZwMfdUG1OCer7LJqPBb6RZj5FmNIEQNb+AULqQZNmr4qZDrZmBgrlbPI1QWwXB9KzYPsl
	yrtBEL6u9+6hu8Nr2q9lAxolIwNjWR5Q7JUtj/sRfCUepeZwiKUTT+VKxicvYtAgYYCFquwa5pi
	YrMCbYNB5q/7+TNyLRB3+Z9bA4BFnlwRhymuZxpfVkA56diR2cvymzM0tH2sqB6MMFIMWet2+BQ
	Lm/0P11kbALIHQVAc1RFXq1bdCOibYQneZ0Ncodd/k2FtBe2IBU96UIxQK65X0LQ27FaW0Q==
X-Received: by 2002:a17:90b:4b0e:b0:3b5:32db:11c with SMTP id 98e67ed59e1d1-3b93135c47fmr2253080a91.12.1797339458841;
        Tue, 15 Dec 2026 04:57:38 -0800 (PST)
X-Received: by 2002:a17:90b:4b0e:b0:3b5:32db:11c with SMTP id 98e67ed59e1d1-3b93135c47fmr2253047a91.12.1797339458205;
        Tue, 15 Dec 2026 04:57:38 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352f1945sm3734515a91.14.2026.12.15.04.57.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:37 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:27:33 +0530
Subject: [PATCH] arm64: dts: qcom: nord: add CDSP FastRPC extended context
 bank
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
Message-Id: <20261215-nord-extended-mapping-v1-1-48ce24037036@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADw5IWsC/yXMQQ6CMBBG4auQWTuJHZWAVzEuKv3BMXFoWjQkh
 LtbYfkt3lsoIykyXauFEr6adbQCd6ioe3obwBqKSY5SO3EXtjEFxjzBAgK/fYxqA7enRvpGzmh
 9TaWNCb3O2/d2350/jxe66T+jdf0BnIwP53kAAAA=
X-Change-ID: 20261215-nord-extended-mapping-9382f824e9a6
To: Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava <quic_chennak@quicinc.com>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX3QmFIamBNY8h
 UarRl7gYP5rg7ft7lmBN0CHF5Ml2U+eLPAQ87sReKWeJZxKQmhyEBFnXpqw4wyWEbnVUIgmX5Ij
 N3F2SX/GB2lOHqeWklVox0LX/YUicfxbFruUFb/A4yyUnmxC2qBKNIOI53bYUpALxrFHxZ6gbbm
 VPT+Cn4j1GuLLbHk/+bVhVgc7yCjjw5QE7FrV3WbWuboxVGmn8LSQP5JLqJopOT/SfVDgxIR6k7
 Ze8JRe76r4tAXgQBAF9bKx1UKZTzeTgL/OFtbxd8c3X37v6w38qHOXKQODFNxBdsYtZz/fyn3r2
 HjgQneV6dV3xf1npKaBIPeSkjSaVZIH9OHNGJANtEpYVAdiCK/CubMrR8H2JOJZOFkJG9DQYTsd
 m2t0Fon4LizJqE+WEHV23G5n8aqCR+jxNu6u8TsLDSYu8wGzJ30rnxPoo8yuYrnr7vPZ9PuKQTW
 fydG6wnutQzlR5Eh48Q==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b213944 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=T6BNXQJcnjFuMx09a58A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 5XWDthbzYpqoQ3bcg61sfuh8N5dIZpT8
X-Proofpoint-GUID: 5XWDthbzYpqoQ3bcg61sfuh8N5dIZpT8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfXxI9SFxw8dWCE
 xuvnABu/lIp4fv6m3p3MKlEO6vZwIvzwnaF+Gta90eZHpmaaQOeF8GPs0rKxyF+dmnzlB8rEwf5
 PXSz1Uf505bkeDPSQjHS5sJAGIx3uNo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150051

Wire up the last compute-cb on each of nord's four CDSP instances
(compute-cb@13 on cdsp0, cdsp1, cdsp2 and cdsp3) as a dedicated
extended IOVA context bank by adding iommu-ranges = <0x4 0x0 0xfc 0x0>,
restricting allocations on that bank to the extended 40-bit range
(16GiB base, ~1TiB size).

Bump the fastrpc node's #address-cells/#size-cells to <2> on each CDSP
instance to accommodate 64-bit iommu-ranges values, and update every
compute-cb reg property accordingly.

This mirrors the extended context bank support added for kaanapali [1]
and glymur [2].

Link: https://lore.kernel.org/all/20261007-extended-mapping-dts-v2-1-fa9e14900313@oss.qualcomm.com/ [1]
Link: https://lore.kernel.org/all/20261007-extended-mapping-dts-v2-2-fa9e14900313@oss.qualcomm.com/ [2]
Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
Add extended IOVA context bank support for nord's CDSP cores,
mirroring the kaanapali [1] and glymur [2] extended-mapping series.
Each of nord's four CDSP instances gets its last compute-cb
(compute-cb@13) designated as the extended context bank.
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 124 +++++++++++++++++++------------------
 1 file changed, 64 insertions(+), 60 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..444ad54f9b2c 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -3071,12 +3071,12 @@ fastrpc {
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0301 0x0040>,
 							 <&apps_smmu_2 0x0341 0x0040>,
 							 <&apps_smmu_2 0x0361 0x0000>;
@@ -3085,7 +3085,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0302 0x0040>,
 							 <&apps_smmu_2 0x0342 0x0040>,
 							 <&apps_smmu_2 0x0362 0x0000>;
@@ -3094,7 +3094,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0303 0x0040>,
 							 <&apps_smmu_2 0x0343 0x0040>,
 							 <&apps_smmu_2 0x0363 0x0000>;
@@ -3103,7 +3103,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0304 0x0040>,
 							 <&apps_smmu_2 0x0344 0x0040>,
 							 <&apps_smmu_2 0x0364 0x0000>;
@@ -3112,7 +3112,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0305 0x0000>,
 							 <&apps_smmu_2 0x0345 0x0020>,
 							 <&apps_smmu_2 0x0365 0x0020>;
@@ -3121,7 +3121,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0306 0x0040>,
 							 <&apps_smmu_2 0x0346 0x0040>,
 							 <&apps_smmu_2 0x0366 0x0000>;
@@ -3130,7 +3130,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0307 0x0040>,
 							 <&apps_smmu_2 0x0347 0x0040>,
 							 <&apps_smmu_2 0x0367 0x0000>;
@@ -3139,7 +3139,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0308 0x0040>,
 							 <&apps_smmu_2 0x0348 0x0040>,
 							 <&apps_smmu_2 0x0368 0x0000>;
@@ -3148,7 +3148,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0309 0x0040>,
 							 <&apps_smmu_2 0x0349 0x0040>,
 							 <&apps_smmu_2 0x0369 0x0000>;
@@ -3157,7 +3157,7 @@ compute-cb@9 {
 
 					compute-cb@10 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030a 0x0040>,
 							 <&apps_smmu_2 0x034a 0x0040>,
 							 <&apps_smmu_2 0x036a 0x0000>;
@@ -3166,7 +3166,7 @@ compute-cb@10 {
 
 					compute-cb@11 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030b 0x0040>,
 							 <&apps_smmu_2 0x034b 0x0040>,
 							 <&apps_smmu_2 0x036b 0x0000>;
@@ -3175,7 +3175,7 @@ compute-cb@11 {
 
 					compute-cb@12 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030c 0x0040>,
 							 <&apps_smmu_2 0x034c 0x0040>,
 							 <&apps_smmu_2 0x036c 0x0000>;
@@ -3184,10 +3184,11 @@ compute-cb@12 {
 
 					compute-cb@13 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030d 0x0000>,
 							 <&apps_smmu_2 0x034d 0x0020>,
 							 <&apps_smmu_2 0x036d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};
@@ -3235,12 +3236,12 @@ fastrpc {
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp1";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0701 0x0040>,
 							 <&apps_smmu_2 0x0741 0x0040>,
 							 <&apps_smmu_2 0x0761 0x0000>;
@@ -3249,7 +3250,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0702 0x0040>,
 							 <&apps_smmu_2 0x0742 0x0040>,
 							 <&apps_smmu_2 0x0762 0x0000>;
@@ -3258,7 +3259,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0703 0x0040>,
 							 <&apps_smmu_2 0x0743 0x0040>,
 							 <&apps_smmu_2 0x0763 0x0000>;
@@ -3267,7 +3268,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0704 0x0040>,
 							 <&apps_smmu_2 0x0744 0x0040>,
 							 <&apps_smmu_2 0x0764 0x0000>;
@@ -3276,7 +3277,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0705 0x0000>,
 							 <&apps_smmu_2 0x0745 0x0020>,
 							 <&apps_smmu_2 0x0765 0x0020>;
@@ -3285,7 +3286,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0706 0x0040>,
 							 <&apps_smmu_2 0x0746 0x0040>,
 							 <&apps_smmu_2 0x0766 0x0000>;
@@ -3294,7 +3295,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0707 0x0040>,
 							 <&apps_smmu_2 0x0747 0x0040>,
 							 <&apps_smmu_2 0x0767 0x0000>;
@@ -3303,7 +3304,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0708 0x0040>,
 							 <&apps_smmu_2 0x0748 0x0040>,
 							 <&apps_smmu_2 0x0768 0x0000>;
@@ -3312,7 +3313,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0709 0x0040>,
 							 <&apps_smmu_2 0x0749 0x0040>,
 							 <&apps_smmu_2 0x0769 0x0000>;
@@ -3321,7 +3322,7 @@ compute-cb@9 {
 
 					compute-cb@10 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070a 0x0040>,
 							 <&apps_smmu_2 0x074a 0x0040>,
 							 <&apps_smmu_2 0x076a 0x0000>;
@@ -3330,7 +3331,7 @@ compute-cb@10 {
 
 					compute-cb@11 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070b 0x0040>,
 							 <&apps_smmu_2 0x074b 0x0040>,
 							 <&apps_smmu_2 0x076b 0x0000>;
@@ -3339,7 +3340,7 @@ compute-cb@11 {
 
 					compute-cb@12 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070c 0x0040>,
 							 <&apps_smmu_2 0x074c 0x0040>,
 							 <&apps_smmu_2 0x076c 0x0000>;
@@ -3348,10 +3349,11 @@ compute-cb@12 {
 
 					compute-cb@13 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070d 0x0000>,
 							 <&apps_smmu_2 0x074d 0x0020>,
 							 <&apps_smmu_2 0x076d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};
@@ -3399,12 +3401,12 @@ fastrpc {
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp2";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b01 0x0040>,
 							 <&apps_smmu_2 0x0b41 0x0040>,
 							 <&apps_smmu_2 0x0b61 0x0000>;
@@ -3413,7 +3415,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b02 0x0040>,
 							 <&apps_smmu_2 0x0b42 0x0040>,
 							 <&apps_smmu_2 0x0b62 0x0000>;
@@ -3422,7 +3424,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b03 0x0040>,
 							 <&apps_smmu_2 0x0b43 0x0040>,
 							 <&apps_smmu_2 0x0b63 0x0000>;
@@ -3431,7 +3433,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b04 0x0040>,
 							 <&apps_smmu_2 0x0b44 0x0040>,
 							 <&apps_smmu_2 0x0b64 0x0000>;
@@ -3440,7 +3442,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b05 0x0000>,
 							 <&apps_smmu_2 0x0b45 0x0020>,
 							 <&apps_smmu_2 0x0b65 0x0020>;
@@ -3449,7 +3451,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b06 0x0040>,
 							 <&apps_smmu_2 0x0b46 0x0040>,
 							 <&apps_smmu_2 0x0b66 0x0000>;
@@ -3458,7 +3460,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b07 0x0040>,
 							 <&apps_smmu_2 0x0b47 0x0040>,
 							 <&apps_smmu_2 0x0b67 0x0000>;
@@ -3467,7 +3469,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b08 0x0040>,
 							 <&apps_smmu_2 0x0b48 0x0040>,
 							 <&apps_smmu_2 0x0b68 0x0000>;
@@ -3476,7 +3478,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b09 0x0040>,
 							 <&apps_smmu_2 0x0b49 0x0040>,
 							 <&apps_smmu_2 0x0b69 0x0000>;
@@ -3485,7 +3487,7 @@ compute-cb@9 {
 
 					compute-cb@10 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0a 0x0040>,
 							 <&apps_smmu_2 0x0b4a 0x0040>,
 							 <&apps_smmu_2 0x0b6a 0x0000>;
@@ -3494,7 +3496,7 @@ compute-cb@10 {
 
 					compute-cb@11 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0b 0x0040>,
 							 <&apps_smmu_2 0x0b4b 0x0040>,
 							 <&apps_smmu_2 0x0b6b 0x0000>;
@@ -3503,7 +3505,7 @@ compute-cb@11 {
 
 					compute-cb@12 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0c 0x0040>,
 							 <&apps_smmu_2 0x0b4c 0x0040>,
 							 <&apps_smmu_2 0x0b6c 0x0000>;
@@ -3512,10 +3514,11 @@ compute-cb@12 {
 
 					compute-cb@13 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0d 0x0000>,
 							 <&apps_smmu_2 0x0b4d 0x0020>,
 							 <&apps_smmu_2 0x0b6d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};
@@ -3563,12 +3566,12 @@ fastrpc {
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp3";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f01 0x0040>,
 							 <&apps_smmu_2 0x0f41 0x0040>,
 							 <&apps_smmu_2 0x0f61 0x0000>;
@@ -3577,7 +3580,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f02 0x0040>,
 							 <&apps_smmu_2 0x0f42 0x0040>,
 							 <&apps_smmu_2 0x0f62 0x0000>;
@@ -3586,7 +3589,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f03 0x0040>,
 							 <&apps_smmu_2 0x0f43 0x0040>,
 							 <&apps_smmu_2 0x0f63 0x0000>;
@@ -3595,7 +3598,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f04 0x0040>,
 							 <&apps_smmu_2 0x0f44 0x0040>,
 							 <&apps_smmu_2 0x0f64 0x0000>;
@@ -3604,7 +3607,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f05 0x0000>,
 							 <&apps_smmu_2 0x0f45 0x0020>,
 							 <&apps_smmu_2 0x0f65 0x0020>;
@@ -3613,7 +3616,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f06 0x0040>,
 							 <&apps_smmu_2 0x0f46 0x0040>,
 							 <&apps_smmu_2 0x0f66 0x0000>;
@@ -3622,7 +3625,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f07 0x0040>,
 							 <&apps_smmu_2 0x0f47 0x0040>,
 							 <&apps_smmu_2 0x0f67 0x0000>;
@@ -3631,7 +3634,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f08 0x0040>,
 							 <&apps_smmu_2 0x0f48 0x0040>,
 							 <&apps_smmu_2 0x0f68 0x0000>;
@@ -3640,7 +3643,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f09 0x0040>,
 							 <&apps_smmu_2 0x0f49 0x0040>,
 							 <&apps_smmu_2 0x0f69 0x0000>;
@@ -3649,7 +3652,7 @@ compute-cb@9 {
 
 					compute-cb@10 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0a 0x0040>,
 							 <&apps_smmu_2 0x0f4a 0x0040>,
 							 <&apps_smmu_2 0x0f6a 0x0000>;
@@ -3658,7 +3661,7 @@ compute-cb@10 {
 
 					compute-cb@11 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0b 0x0040>,
 							 <&apps_smmu_2 0x0f4b 0x0040>,
 							 <&apps_smmu_2 0x0f6b 0x0000>;
@@ -3667,7 +3670,7 @@ compute-cb@11 {
 
 					compute-cb@12 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0c 0x0040>,
 							 <&apps_smmu_2 0x0f4c 0x0040>,
 							 <&apps_smmu_2 0x0f6c 0x0000>;
@@ -3676,10 +3679,11 @@ compute-cb@12 {
 
 					compute-cb@13 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0d 0x0000>,
 							 <&apps_smmu_2 0x0f4d 0x0020>,
 							 <&apps_smmu_2 0x0f6d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-nord-extended-mapping-9382f824e9a6

Best regards,
--  
Anandu Krishnan E <anandu.e@oss.qualcomm.com>

