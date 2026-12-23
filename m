Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018702;
	b=0J6hjsh+4hSOI2UbJOtfyg5J0d4G/8/tCyRydBsffjrLPMcLDuoiku3sFAquNUiUh8EB
	 5GBOFVCipbxSQy3K7PR5lagBcNxPXVqtt/LZl8zFWT7lC/nTiUaIKBMlG4SPRxsrdP6JZ
	 ZowXqa4fY5af+wk7qWnt6YsVqBKVeOxlcBtFJCstuAjcXcBa9Vp/g2R6Bki30gRJ1CXkS
	 TStQwpXTLpfz11C1JJt+sBgGs0ENF4UOqyf54GWUr41sOxDjXs5K+zgoFS9hcNUCq81ZM
	 zYndmCHuaFOBqslP6XD9xK/jBqE4BsLrXCKG8rgA3oNAz0n9oQ8Jqc5/BhIJuaquBuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C22Vc4CXH9yHV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=;
	b=SbgOsPJsg0pgRZApm0gmjUx+YvW7b9A/me6SM8cp6w+kwGVAZvu+PIvNr4vhz0iuV0mK
	 WvXojLtx1sid66nzc3jhi9gW/TB1J6yfdo2BW+5StUv2ft/Lx5jqnpAGwqWCIPychIw3O
	 4Gt1tjQ3gDPJZ+i10L9acMAvKLaUqEvUxCyuWRD7aQkC+6vAIbvP6x+ErNr3GvQlDkjwt
	 O8Grw/mmmt1Ffwdw8KtBaTSscr4aaSp56EzhrrpsntwOa31+IxiTei8R6U8ckbQ3IWM1S
	 Sh3tLb+u/9Tb6GPnlbhG5GiPdIlylblCiqxmDaav+cXRHyxZ2xdiW5bHFGmFyHNqCfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd9FEkTo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MLGSeIRI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F33606A68F
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F33606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd9FEkTo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MLGSeIRI
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7p3hJ2160255
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:38:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=C22Vc4CXH9y
	HV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=; b=Cd9FEkToDuN4LUpcDeEDUKL/iX0
	OusjM6602EoI818MNZ+QNKEeQ3WuYlL2Ojar5eme+PKLbbVHXINmHe/0E6Gd9+ET
	JozEgNb/EbfxHOVkom7/150XkY3OuhBSrie7iUCwi3mhiiN66l/Z4qmrMamwFzg9
	m3B9yrO2cKUstsznWb29k6hO/XWF47CCFf6xIOHXq+KfO2iAxKq/1abrDWdngAMz
	Xm6YbGPzGFEeu3ABrKJaXk/GvuOG5QrBZxnlqaSMlV0ZJ4dTBVuGto+6/0vR6Gt+
	K6SSbTyFc5CyJNHF3aSzXoqfXPm5LLtSsgxwAvMc3AMeXQGw+2TiXLC0xRQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8fh0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:38:21 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa8523538so1748795eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 01:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018700; x=1798623500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C22Vc4CXH9yHV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=;
        b=MLGSeIRItYUm8yBRE9mR7n6w8DkACYUXlGmnvR7BMW93G1JAD90JcB9zTsXxFThUDw
         m67XSZj/K4IQokvxKzxgRkOmkPy4mnANSJ5BKaLzM5oRaIzh9Z0RdBzUf5cjwiW5coaT
         Yb1XNdmM8BHUrnoK3i0q3Vvsr0XxJW7LrZn+vQ3on5bWpoUcRPtfutgovj7ClhUifmwU
         6zNIHjMujW523nArOQJV9832JQTuBFRaJgQtDfVEpOzo1brJSrMLh38GQQn4mUFSjC2b
         ZQs1pSHc/UlLUHzNRphLAXF6tOLf6bIialFfZCrbbA+BWBVy3kzlAbCyxuCg5tC2FwYK
         c5Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018700; x=1798623500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C22Vc4CXH9yHV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=;
        b=dInNLcsNaqYZG2kf/pMa6maNibuc2l21/DK1tB+dEWSTb4TyGi+CKqg3lKj86izwjI
         VEnQ6JtBy8LWud17W7MuXyNc363hB0o2tigpPTUi6/iFaYDII2sGfrROJmy3etxOrgLe
         RDeYtwba/h/O6rZ1QuUcqLQxo9czLFmbS73BOKWMuAcVYdrW7j6yhGQwo3ad5c1TQk9V
         +Tao1AzJr5BC32lLOid8+nkLfDvZrAuipuHpcvmitWr6+KUVj7niGh+mqDXiBRLpml5e
         +C5pEIEvpAwKyjOdPkWRd+SfqYDVG9Y/McOH5V4U9JgbNlzDS86+kJ9jYkncPKXzTaCw
         Z3Xw==
X-Forwarded-Encrypted: i=1; AL+hErE3qixgz3mtrycr/+uYERlYQ/X5gPpVmw55vPDpwRWauGEqp8vozWBV3YiGY7eWDphXXgj7N05ANMrucEwc@vger.kernel.org
X-Gm-Message-State: AB4q+uGvgkRn85aDl/+MCq16za+28zgemFU3TWdeO82PkhXMO6nCPC4f
	Vw4TGTyEzOTUn5p9YLKpJxhIlleCsaaeKV6PoBM9p3z9/Xs3yMAUcs1hcfRDLrf0r9wBh12EAoV
	HoGB76+pWcaPqYY+AV7QjquPHUcIHHP7Kfuf18M3TVrGr7vQl1SrtDex91KoL6h4l6ur9
X-Gm-Gg: AZFdTZevvyHgA02WWQGpvMTA5/wSmxqtcy03RNFB1HpjosSDlffzM+ctsEgB4j3t/s3
	pT1mu1zWpcu2FTRCljA+7F7cAihm/6Wx+NbuBiLOaRh3ZZYhSrejzPGircHg6/h8ReN2CoqCG8v
	D9ptLE4borE+ULYd7FhxhKORKZueqvrD5bcmIQZrpqn2+wXXj5f6Kjw2oVAr45jxjDj/YhETnVg
	nK4Mp/Jm43HLOxGZxc9nx+vorrML/sa3euhZVJxXI7kVYoQZs/Jb5emVBMSON/Z8BSQtK5r2lmZ
	oyZoS2XoUmP3ZbHLpXRWxAWwJp+HBBd1o0j9XdW1atwKbdanmHfBoQ0cB/JahtmmwXs5/VNpbj5
	KoYV0q2X7IScl09JBSN1CeyEWPt4L/GYJRGDjcZPCUgDOB+/RWjbss4D7Q2o3wrZZbp8urSKwwo
	5QRj8JS3umgX0iXXv+57cprvwQ7bHcQXIYhs2MjJB+J8M=
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr7003976eec.18.1798018700269;
        Wed, 23 Dec 2026 01:38:20 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr7003945eec.18.1798018699739;
        Wed, 23 Dec 2026 01:38:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm2902617eec.8.2026.12.23.01.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:38:19 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 2/3] arm64: dts: qcom: nord-ride-embedded: Enable Ethernet
Date: Wed, 23 Dec 2026 17:37:41 +0800
Message-ID: <20261223093742.1029267-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
References: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX/FnJqkV5O4As
 6dTcM5DtA8nORMw49kRB59HrV6Ed82ErqScBRp81JKrxrQATUK8bGDXpD7eHbEJAKEyBXeXn9Sn
 3hNI23U7BcjoPLKujdcJQ2FZpgddSEw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX5RexMW7viq3b
 +c6AjhX2dJgAryRmwojQ05Mf8s46S5mDp/6dEePaRn/fENF9wyWu8tC1eEOb/SWj7Q0rsQaeUA7
 mA0qiqmYzC/DxaUohWx9B1puRZlYFezUytz4eMQJ8QlqrpZO6puczqV1fWf9iVuMofp/BYNXYgk
 P44TQGmP8BvhoLKA5U0qazxzoHwBEYcJW7RHxQJgJro5xC9yfUMRZLQqrh63/YE40oaNCIcJv3Q
 czaKk+94BOUX3LvlAkS9IQjFIy5Sq+Ej3GG2gNbuomtxl8J0BWSozm7bgQc4kpQFO85hrTSeoRN
 8vj8fETUzoMd2nhZBrzNBQUrQQeP0KCFKIWdRTM54U8gFVBUgFJZaYYk7SCPmIgcC6c7XrfneQ3
 emLIAGROyHiOXTYJ+ubKcSbIXrmLAfm1oC4JPDfVaKjQa1gis8mvnnjUn/fDACCsqbUtmzC9oUn
 ojs/9lIrRiyCSHnU/cQ==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2b968d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=dm0kK4V7rhJzIJsTRj8A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: fpvu1SwVv3aP8jlWqtNQbx-4nPymYRee
X-Proofpoint-GUID: fpvu1SwVv3aP8jlWqtNQbx-4nPymYRee
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036

From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Enable both Ethernet ports on Nord Ride in fixed-link USXGMII 10-Gbps
mode for connection to the onboard firmware driven Ethernet switch.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 .../boot/dts/qcom/nord-ride-embedded.dts      | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..e4a41c5d29b1 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -778,6 +778,28 @@ dai@196 {
 	};
 };
 
+&ethernet0 {
+	phy-mode = "usxgmii";
+
+	status = "okay";
+
+	fixed-link {
+		speed = <10000>;
+		full-duplex;
+	};
+};
+
+&ethernet1 {
+	phy-mode = "usxgmii";
+
+	status = "okay";
+
+	fixed-link {
+		speed = <10000>;
+		full-duplex;
+	};
+};
+
 &qupv3_0 {
 	firmware-name = "qcom/nord/qupv3fw.elf";
 
@@ -831,6 +853,20 @@ &remoteproc_cdsp3 {
 	status = "okay";
 };
 
+&serdes0 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
+&serdes1 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
 &uart15 {
 	status = "okay";
 };
-- 
2.43.0

