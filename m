Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603448;
	b=Ig2EX2o7KbDkHQt5JD614ebJ1KpNnIw6HcBem4znUbxP6vS7o5nkNvr/eSuqZQk1FGgw
	 2LLB5VrcBOypjezbj2Y81xr9QZqB9Aocx+/9rM47lVNURqiWrvY09DRV9MKVsUS7FnwKX
	 L2Zt5xHlKxpAwch4gFLwQeeyV+HKFYRKjqTW8I5Hw8ISFON6ftq/lGl6SMsgRvEcBQn0S
	 BlrCMchIi6Qt2qx6GnxvN7tDDkofCVtKQXzQXE5D1SO9T5FtQ+D+LL9HZoNd67uN1LTAK
	 xdMOAkFXWhlst8U+WpVNQzigCu/zssjoYB345lou2Xgp9biKMP4UeL70KRrYgxUPkBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
	b=G/hzLkPFOxKwC3Q3mX8LoB3gGLKgacv2KIj6leOebH/TRjh6aYEg+2l6C1tJFC9NJb43
	 ekstsFdcLEFHkHJy8FoAXAabeLjrMRSKWOkGAjBLdRWIn9KZH1pzinRQLtQE1sHJDj+Fb
	 XuvSUKQlvlCihHmwQiHnXCXptX1bATTrRKk+x0gbSH1+mTJMff2eMKmB0ziqZHY7a2/pP
	 O40LrQhLlQgzFU2i5OEzhyi9mrNsmhpVSfud6rjNlYhrsa9V8J0P7DiMj06WihlfTwiEZ
	 cYlBXl2clDwb6T35TTmBvRMkH/vewjYj+JTg937k8YyNhbp5KSaM4PwOglZcXiaXFSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLuRwHpX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdpk+HP8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD01060A2602
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD01060A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLuRwHpX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdpk+HP8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbGP4303338
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=YFqb2yHmJht
	92o0d6nvykLLGUiR24GpBOglq9EWIeQA=; b=CLuRwHpXR8OJVr75tXATCjcHRWU
	8gORPChnHtX4CxWns1NbnIIJ8+5vv/NsytlJ/tYG+XMi2p5F9G6Dg3gXVbMQgZfL
	rFYevvZ5tz1sN9GzdvTGKid11XAz+3mphZtmF+Vb4Md3tWnXnePVVym1CGPfYQwG
	RhcagFxjJPHWjfrPDmguJzlM9rl1ppLkbTIl9kB12op97L2Qfi7teYAt/8laSHpP
	KYCw6p/2aresHS1oCqtRcF8uBQCRy2iOI/u4+wWxD/15a2uD63j6Yot4arroiCSP
	ylLWbO70vXUWVRt4GcX1BaSch60s1OlKFvPlCQeHI4x4b1k2Rprwtw/mWHA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0bj7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:27 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a1985a74bbso500722241.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603446; x=1798208246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
        b=hdpk+HP8YSwkiSvioIcFHop7+U9aqX3W3ksXg9NWCjMYVEryEqQ1vaD5m7svc6uT78
         8uj3vGKHYYi6cpH5zRjw8EaKvw8VtZVPolrc8HBaNH1flKazrqjGXNI1dmR/UGATCSzn
         IOXU9BsZyKynqgwSj3r6lviYEZJlk8/ZYFLOmdB6p5cr/PPweBnNWM7G/vbUW7M8KWlv
         fpBCEjog4gf/8tafyw051bRU7uI+YKYvZfaRGCHiPblYdBs9DDawZmW0XpiAL8WhflMk
         Y7+NFGfAaOhMdAxiDGl5jt3v4+I014Pz98XbMmXrT/kplOP8/tE4yyimjv9uwBTQ3XFV
         z5xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603446; x=1798208246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
        b=KVD3sLRrwbfPuaJNY28Ekkgq8wc17XdLNoVri+hfIDJM9K87BW4XrpS2P6uaskmDc1
         Y9AitudtR8rMtrMUKp0Sg6G1wu8Df0icMZewPR84BHy9ICLAWYlEkOsV3ms/1xSGRA00
         vb9L34q/JsI/FxuMR2rY5yehA4dkvPnLqETb7Zb1JAqlEV1rR6NY1Ca/r5AsT0M7l3tr
         GIeszSfIxyUB7pCQmLZscey1Hn87O6eC0LV7E0XICoeh06953E1idp0uBukWyHPWRY9P
         uFPZIKkgRPiXorrIyd5GK0fnXUgreNcnWCZUYjAp50hYO5V58D0oyYPEg048EnbI+PfN
         +3zw==
X-Forwarded-Encrypted: i=1; AL+hErHGN8STqS8WuQSgIy8bWePLOqnXXDQe5xxyTRM3uX/cppFz72vM+ZxX82TemS6utfdTWm4sVZ7IcnFcGa7S@vger.kernel.org
X-Gm-Message-State: AB4q+uE0afea6I66mtbmyqn4fxQyykPQpjwFjCHXCw5rySVPFicYHrmA
	qOffM9Eevy9RIxe0HCW/e2NaF5RJ8hU9QsTfwd4lO37AFbGMNFr9mdFwG5Diz/fffKRnlG+M+A+
	6R/pDSE/xvBMgCrc+kAKWpD8yR0XKFCEDP5sAOkqdXRwJ3t3Hd3TEgdeJ1yatN2q6QCcI
X-Gm-Gg: AZFdTZe7lxqPqIat5x/eYj1tjIIbO5e97mjWbT9eDcmcCVW2kbrOhI1/sawvcFyUCd/
	b2ZWxepNwhf49DsApg42IIjScDD6AuHUkQUyrpQf0ds77xHCZ4lOW8GGYP3IxLWyZfawdM/GBIm
	pom7c4Y3VXY0Fsdh5I+OIwMjLElLR8ABBaOUhHxjQ5e3UB6rqx8VtTYKG9qzhxCag7OP0gmK086
	YjyLFjhAIB2ysppcuVnIyawNkTntGngVYRxtndIL201BiBmTGCJjCrCiSKhEx/1M1Qiy7H/Jjgz
	ef+bwid1f583jBhE2WR3vvd0OgLGVntkgbJAxxJpjT+Tqmg24e6jqwysB2qcatDtiSK5vYTQDaX
	lKJgk+WhXvpW38HSjRk4F15UF2VUsSQZ+PW2BGquFPzezNC8YJQrg41fN9MYc5CTCEF1NRfT6X7
	KdPmadpzxa
X-Received: by 2002:a05:6102:a4f:b0:7d2:7707:e6ce with SMTP id ada2fe7eead31-7dd8afb381emr10861137.9.1797603445960;
        Fri, 18 Dec 2026 06:17:25 -0800 (PST)
X-Received: by 2002:a05:6102:a4f:b0:7d2:7707:e6ce with SMTP id ada2fe7eead31-7dd8afb381emr10826137.9.1797603445480;
        Fri, 18 Dec 2026 06:17:25 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:24 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:02 +0200
Message-Id: <20261218141704.3506896-9-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b254077 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Hf3ziJuzjxKbxx8xgMMA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: Lq8AJ-NQjzLI60d8jDev_dCL7h1ReqF9
X-Proofpoint-ORIG-GUID: Lq8AJ-NQjzLI60d8jDev_dCL7h1ReqF9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX83Ko9DZz9gqu
 x1AGh6PpKQ4OUpXexSVF+jAXQvBSCuB12kMGLeD1e+LGKVQa+kY1bT0ap/q6n86GZR2zMZPHs/x
 sOmxMtRExXWk97LYMJRBgLQ0ChPqHtFSgp8PdXTUj79yZCXwLNs59TZgufUnnpaiuY322Wz92Dp
 TFvDpUlP3NNM/t93DJ05GQbMyUWowbcbNTXmr8cMr3jKz7timXR6W7dlnvmWxi8/7q1zFlYtHoy
 yfEee3PKrfgyKEIQG1+byMCWjNH+Ja4UGjPZS+TGiVa/aVPjQYteUuyWLsuuFQd92e0evHwUjun
 7DF1Jg3UIQHCt56Brds64Pmaz/sEfVzxhOiE0ccDDaTYnPEeoBO/g05LFCi9QLNoNvZyZS1X2Fu
 6WnCWXzHV7GM5ANiqBUHWShUF6DYFQegsLATvdcWbaUTiWhrTULILScLT4pq5OAxKODbuoL4oiB
 iHFAp6NdhnkjHbwS+9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX7zoZdbGMkFgL
 ITQDvum/muqDvRfiDf2WJ1m17qLSwtqtzVe3y0guFO81v2X8W8MqxNrGil9YCFppQKB7oI/Zkax
 Dl2YkvapllpXgydl5i3jeAKE6Bx1cJI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..85f7ac2de269 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,50 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		cam_icc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-camicc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "ahb",
+				      "axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			status = "disabled";
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+			};
+		};
+
 		cci0: cci@ac4f000 {
 			compatible = "qcom,sm8250-cci", "qcom,msm8996-cci";
 			#address-cells = <1>;
-- 
2.34.1

