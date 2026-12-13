Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148524;
	b=Eu5amTrhEx9tXuodnrcGYLAKUizD6BMHkscMa+m2yLFn5lR3olwNXc9IT3d35yvc+U+j
	 GgvJ/R7webX5DfHFyOTEqn/Vs27DN7ik67wbe5DoBMiRtfzLwyQrThZ0zInfAFVzqFx73
	 8Hecu4VAP0bg0oPKft33RRN+hzuO8PxAkJZw/0jwE004UYZQFwo2o8wRwoiXGp2mRKg96
	 5pVg2yeGX2vXsMXAZxHwFHgHcJNeWWnDk6rbuxBuaPsQk4B4Ethqhi+sO3//qyLHGA3k9
	 MKHhSfchOSp/Dm9Zke/rX59jkiq52ovisnIMl11ITaTgRLx6s6L0otGHXtigCzxFFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IQxqJT2kCw5lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=;
	b=ALU+hSKt3FW5rTmM26JN4EjEb7znxrJ5WUMuPjMBeMidENvQpvmSlo2wesDlYQxfW1AD
	 Yu84p/c/N+A6UfWLo+BPriYYS2vFbpTY0cNSBlR+2Ecc6ZZ3HnUMn/hDOYN4OiBtCfo/l
	 gYx7NbboeQHqjwsQf4RMVXtwYpu/N/HeOQJvxpZZ+uJMmyE56OalKC5hzaaAaNMq+uiBA
	 h6CwGOCSBIJCyK+vTFtBxWlyZwPTf9UAadpKPtYagqZ9DzOQ5IDjxaQoWQKL/k7nCShlw
	 cglzyIf2phL8H+5fnl0q+CyQPH25PmrYUGf7Vyy56e6rYFDgpm1HF3PIKO2X2Z7GRUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QxKGyzg9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YwOWCSig;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CA1606A688
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CA1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QxKGyzg9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YwOWCSig
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaOQb3100636
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IQxqJT2kCw5
	lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=; b=QxKGyzg9tUGzO6F8ef+swg0LKSx
	RDBquvnvlBuBAeodFfPov0RVr7i4J8s2cHWQz662jtvI5SllfejDx9C/bKSYPpxh
	6bkB2bOvgn1mDbqi2MKVrRkDCU+5KhQmaYoilvzKx5F6Co9n87XS9l8jjFaCLquj
	wbiox6IkMOAetIwpst+2IcDNS3lKvyilX+y5LJ5uL1Wa4PJRywxe9z1Ct2/242Ey
	EBCsBYV8LLKBsE9p6jC8BXPg3m4nvAUrGjPL9uirivrNl0l353ivzueT4q4xbHds
	srssNnOY3EwAuhfkFjhvcIduw+VtWOYuHb2RADWvq4GMnLE6IBdlwwnxDiw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnt8ua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:23 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so4155863eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148523; x=1797753323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQxqJT2kCw5lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=;
        b=YwOWCSigaZQchNa2IFCxuX6sxjjSudrd933r0/+ov0C586vYIquQCNTKYy7UbJx/qh
         jfZFnwjcvX6lCpfwhaM6RvOamXHNHiMTkCu5m75LpVtD0vF9lxPGHiL7aBDf6wFwcpOo
         zjkrMC6V10rnTQ/0c+SPCd7YD+r9pmXLP4tPQxoblTJHN+GYFG2LhLfoRjiXdYmjHH06
         DXcmNZnrE6FoaPnbhAXSy1DfseMZDTS96HoD+v4fOEi58LXBOpdd2TpOqrA06SBf0QMe
         qJjH374q8C0hX4IQ65A53F4NqKNCxL6pYe72KHuJWYj/BQpCZCcNv92xl0fg8iTaXvwM
         2vLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148523; x=1797753323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQxqJT2kCw5lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=;
        b=mJS81s7oLVDjoi9Seg4cLczuURWkZ9TDnNTQkdbdC3IpeaAuK5hVpdVr5OYLe9LJzb
         NvMTY/uifmDz/QDkIzMex1coTKVjcPBoRWZMKTmkrZnxgzoi6cULlK0SqOf0PGKvJ+jU
         dqc5wkjbgQVXkf5FsysPkt7RjAEulDThMYtInOGR7maR/CFr6DJ+iyLDIoNPP/fpXNKC
         jHJpmBiUVuZWVyvdhbkHoZ3vh+ZntRtg/4dVeKW/LwDRaalVdszuFnvswu6QT61ePYup
         d1P2uBfRN9YPXMVkkxoctamvQe977BBIWB+Me0eLOsuJ2+kx8pEJWAYGE8V9VIc0gFRY
         YJ0g==
X-Forwarded-Encrypted: i=1; AL+hErE6r+rz/6ZdKmAmWhEi+p1hKd3gKp8Xehji2JeW3eFBi+ajpJBdtx4kY2DKcB6uax9j0bYc0q8qMMA954Aa@vger.kernel.org
X-Gm-Message-State: AB4q+uF7FDoT7voWe0Ao6UTQ2tYUtR9+CG+1LrWsZcGlxRIopbC3FOMB
	uldx2wVxMJ57soP+KLZXMKoqAqgSkI6l8Yaec0QI7V0VOUia95B4q/tQr17mDlLdi44LkhqzA3q
	aJNXoeOul+YBo3kwXPTr9ezDTLYQqpD4AwFKNwizxsSlFYBQSlNVs1tOnYaiYZE87ETCS
X-Gm-Gg: AZFdTZf2E7HWAfSutKdfQWmQQnNu+BTh/JRJLZaNV2+WgTIb3FoCShwvROb9kw0+IHO
	s0ZJEx80c+mi47CamYz5b9ZyQYyajCyXQntGIUGKYFiskg9olleuTQSuEMelq8pOgu88aBa24IZ
	iZgFy1M8PQyw4s0nLzcbDaGzZH5sJTYunCX/FIe3NHfK03yYdugv4frzpI0tRUbOT5PMFa3dQ0S
	SfvhpmQJovIpudctKRb7C0jE0sGgc1+l0e226Pie+u9hT4qftxDxVWlzYR8P7jyY+uV2A5DrMTs
	zKsDalCYL5EwO2TxJAGzk9+n17Wf5B1ahp7SgVNDquH8sKQf/gPVRG1B2jAbWsOHk+1eE1XwqUM
	Kb5UdkRprywbEW6OIloqaOdVFwp6ZCFoiQMr6TSMButSDOjoeYRgwMedUSOPkpM2qB+Wi9mRDc6
	6vTrJmc4TtoIv27vMN8339TnRgCU0gg60/GbOmjzbRfpc=
X-Received: by 2002:a05:7300:8188:b0:389:f269:35dd with SMTP id 5a478bee46e88-389f63ee605mr5374311eec.36.1797148523229;
        Sat, 12 Dec 2026 23:55:23 -0800 (PST)
X-Received: by 2002:a05:7300:8188:b0:389:f269:35dd with SMTP id 5a478bee46e88-389f63ee605mr5374277eec.36.1797148522749;
        Sat, 12 Dec 2026 23:55:22 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:22 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 05/14] arm64: dts: qcom: kaanapali: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:32 +0800
Message-ID: <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXx23l0ldeVTz0
 m3t/C1zECQDM30jilGZucI3qtvf2jAO2XRC1fJD4XUDaqC4ZveCRT9Bn38CjbPu2vG0wWl2MbRw
 +fo2IT6DpWhjP7EP8zFObbVrPC4+U4GGMW+xITfF6he8wHlulHKJ3Kbg7OEtPsycT54Svb9mVF5
 ABd9DUeQfhrCgjDsdkUUpFHcbNl8U+tGGDzYq6KkY31yvDxcyrSloXRTdGypByvxUGITXd3HrYZ
 e+PrUPnm+YDcz0c3Pmv3RcskGEM8EMPxAebbWOFC0/MX9hQTRCcbucjVpoAWa5V2OAnuqzI9gdi
 vcFpdaNdX8TF41HfZKHb9QmumSM2LLEpVT3/BKwJMeLWGAFibkswh5ibvYi549jDR8l9a/Xjjok
 XzopMJeY4BSF2GYyI8N5fvjIsL+LH4T2WVPLI2MFWkj9itNKXbUIkee8cPG61oK6DHT+3Vxyl2v
 ddCzoZ9karebJYF8Uxw==
X-Proofpoint-GUID: WckRgT3LvStfdqBQomLvHb1veyyXmfsE
X-Proofpoint-ORIG-GUID: WckRgT3LvStfdqBQomLvHb1veyyXmfsE
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1e4f6b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX72FDUOnhwU42
 XpGCTlKpt38pc4gnqTPydQ0rIfe8mY0FZTBopFklajva7RZCTUrOehEVK0pjwEgT4wyq9PyqkRw
 lgQTCYjYWfezif/Ed603buqjPbseG4o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: bc7b4b4ab2f0 ("arm64: dts: qcom: kaanapali: Add ADSP and CDSP for Kaanapali SoC")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 9717660c465c..3138ec79865b 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -7340,9 +7340,9 @@ compute-cb@8 {
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x196c 0x0>,
 							 <&apps_smmu 0x0c2c 0x00>,
 							 <&apps_smmu 0x0c0c 0x40>,
@@ -7350,9 +7350,9 @@ compute-cb@12 {
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x196d 0x0>,
 							 <&apps_smmu 0x0c0d 0x40>,
 							 <&apps_smmu 0x0c2e 0x0>,
-- 
2.43.0

