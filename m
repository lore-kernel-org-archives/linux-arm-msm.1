Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528089;
	b=0Osy4hGoV3YLowKcL4bra9YNb/WD4V9bbTaiRdT1xb8tEVNBEEXgWwfIKQ81qDhga9vG
	 TRfulDqRnI7jULA+uho+79ugZ03g0kVuLkur3P2nxscrNdp5vCSFNdhaUQ8ljUewwQO4p
	 1VsFYCHsoRbOEeZVI7lFNtK8qt5jp6GvnyslGBM8XNYV70KEEMgEpCs08CZEjDzXbpBSY
	 XVxciObwETY606c9JwDOShrvQ9LU4/vvj/4uHcDz+/1uInltz+Ly0W9Zmb7HamG+y+gSD
	 j/AJed7824ztHfwTp+aVpsvhBn1BVFbayscltAboBzR2UhBy1tyUIJHVDRUhVotsU/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=;
	b=vzjwHd7ANu9W1MJBECCJ1hJYdCuv/TK4oUWJcIActW8IMujag7/p1qZOkSghpEzo6qwr
	 U29H9eDaovTkLrNl7CQFste53JJWFx+YjyJug0H1364blCjQE7AWlSqPzKpjvsHYyHVEZ
	 suGoX9ucDEv97aUqAf/LWoWS5VRdLdfWpm/MvlIUtnOkKhMy1plPhtvP+BNtsP9uQ69Vq
	 Ubm+2pm+IPdT/csZxTMMMW36UTz/BED6jMqbiPdbz/ns7FCcLpQoDgue7qAeIlF/jvWNb
	 j+jJaHZQ/Ja/r+NiCg65E8JawPszmfpZVXunSt+EPy3xKJMS9o///Yy3Cmfqf/+QDSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TR9h2Y5f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBjYf8of;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0836606A330
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0836606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TR9h2Y5f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBjYf8of
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mDvn501815
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:08:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=; b=TR9h2Y5fiStmsmI6
	rG+0lEw+vAc+oBlfHDKqDX4u3HPvDYiYF5guR2INf3+x3HDRjR42IKJbKd+KaB6+
	mMNLS260IGtbgZaa5qpJNECN5sxbQTdYU3vnZCJVxsOLcz2GEPzxscMdmCLB6N1N
	fEyCII8SN43GXmBlHoPthn7c/jsAX7PSC16UhTuDZSl89GIWygz4rZ2TZmlkVu/u
	OB+t+sW+rmW+UnssizzW1Dxj6hHp2oYReN0oCVNjO2DEVWuH54PNKXs/Zmw0+X3u
	3kq+kL7BZVCfIfDsJktHgUL7OYajgx3JfKSSjfCQ2Fw/RGA2SRIbaB01SiqHHSpR
	FXIR0g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstspr2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:08:07 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso3496916a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 23:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528087; x=1799132887; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=;
        b=UBjYf8ofuCmJrWfD0iM0bSqKWKh/enyZXpVTfCPUi/KanraIMnJnN+roEs5bahQLMM
         miY/ceUYce2mS5YLFMwy0uazHZ7I88Oo27Snnepjo3usZ+lr11gGK4zeO3AuNxad7t7J
         JrPONPRMqnIjnii41k8S1amGgz9EOHC7Yfk0SwHJ6fUP7jqtTiGxnv4XiE3xPFfHI9/7
         YeLA4ls80FU5pvcs2taNB+dIwefjwMKLNtlad+1DFn6X28UK27ZS03MzEHtlC3NSb3sf
         BaXe+Q5I+k01KPh/fugWDeERwKsh69lNHcLfQp+F4XWAT15jVNPxtAB8Ndgn62hp7ypc
         pvag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528087; x=1799132887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=;
        b=phxsGiYhEWOndnHeWkKsD+2ldkkYe6giu6gMhMA5Edq5waZDI9+RMcZ3b2B8nq9kLy
         ShdyXPGxcOx1jzl61+51apYCmpm30ac76elPsWnIsWJomscCX7lgKSNEN8ZpcfVy9wma
         LaFyKIc1k6y4Fz6LqIugr3wc0waMZ9gWyS0ehBXIkm529Wm3a8RD7Olwb3xMKTRH5dld
         LawKL+Zi/6wVfEUO4K6d5xu69Xk1UTK3OVIi4+Hu31uiEhuiZ5lFgciqvrPOzxxQa6Pa
         6Ydc/pcVJq0w0zVGkMEG+UzsMbmB7sm84/9qoYU0bYBui/fk1BpXtJS+UxplezMM5Dpq
         Pgcg==
X-Forwarded-Encrypted: i=1; AL+hErEm+FzYoT2hw3axGE0nP2PTCjUH4Qx0jBl4SVLuwQOtrIy3+Q2FejQEL+oRj95Zm2CRQZeOsmbiyy+Nk+WB@vger.kernel.org
X-Gm-Message-State: AB4q+uG5CCMKWuUQvGic1lfY61HXQecCFa/dcjbLMdewzaZUGh4LWeTW
	9u740wViSIv3nt2nvOaVmwOfyflEwN67tp8owRsVlBgg8U1PhX1ltBBbbbQqew4p5AAen2qIJEx
	8uZKP+1wPSTyo9wTKMndU2wPeX4BhGxCyYq88E1ZXRLbwPCP/LgM1p607GMgro+1QC4SQ
X-Gm-Gg: AZFdTZeQhsH23ivmgpQMpjOX/ZFeJGlnboq9/cvk/v46tqtYdDhDAjmF5eqhQjtmi40
	8LK7edQVIL/T+LiSacmDfFa5DEsASQC2e3iqZoxKKHNU4JrZfZvWgy2qkIRQW/BueYwfXcAAwpe
	SzLj0ikXENMdSDrG1pL43zi+yt4WnvcLJtiE+RpOVGh5zLP7OZZCjUni+1LOtgVl4w89XuETCTg
	26jEjcbRHkw5xlEaDRUw0GIg9ytR8cnyUesXyZpxwYzd0y6xaDMUVDI1LZQxo1ZK5CdQqZxqypU
	BSYM5/rnDQfIv7DK4HlFn+OLGv0I3yyr5e7JYZe1v/KjvLnKduEiLxR8xE0DPUHzgL7cfoiUbT5
	4iZwY8b8TzzPVMIberM6Y+VvVXpVCRpYuftArkLcpWkpWTZ5Uv3PQ4HuBkZ2WsGtIkE/N1GO1g1
	EsPYuYwGb0KV/DRD/R
X-Received: by 2002:a17:90b:2f4b:b0:3bb:a7c5:97eb with SMTP id 98e67ed59e1d1-3bbbb488ed1mr15685764a91.11.1798528086829;
        Mon, 28 Dec 2026 23:08:06 -0800 (PST)
X-Received: by 2002:a17:90b:2f4b:b0:3bb:a7c5:97eb with SMTP id 98e67ed59e1d1-3bbbb488ed1mr15685739a91.11.1798528086320;
        Mon, 28 Dec 2026 23:08:06 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:08:05 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:22 +0530
Subject: [PATCH RFC v2 4/6] arm64: dts: qcom: sm8750: Add TrustZone
 diagnostic log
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-4-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX6ObChAOykS5f
 4yIgK2bSHE+hIZw0iXJru4DxX3J19+2oeLAqD0lqpHR33X223jS/SJ6+sgknBnaTCbqYwTA+D1L
 XL6DfdazuntpZfg4AygVDQn9XD37IZg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX0BZy+Lj6pADL
 Uqwp8N3O2A0N+ikK4qncoC3LuGHFPnUCCbDToUhXJtWCPXbVeX0Gu9XNyPT+Ltc+5Y6JwMGxzBx
 m/x4X05253WGEObO0iaggfI3/FUViFeyjmE7orgfn1n+73kQjx7fE4Ik60G28NQy22Kd3o8M8J1
 AZQexslzaCiwjN57ns/lpItwwM4qs3WL4nDMeUNUV886YKBNf1HYU68mZbfGsD04OLo8CiJ7aw6
 OjVJV7Ft7QPwqRk4MYvpD5DR15RjFmNimb0DZFvoNJjalgDMP+NGjvM6oof3ud1gelzZrv6h0eb
 kBcTwx3mgOSqjrSFy+91cikMo0mVJA/iQFFS9u6UOZeQu3LJd+mRpt5EIM0qwphQ0aIB5GoWLGu
 JzRtOKnkJK3gFFRwpw2CRC7Jb7IYc5kRP5fGxnm5mQ8zKwV3rO0IB+P1f3ezBHR+Rh4wOZjpoY1
 sYjbRSqpwV/i/jHXNSw==
X-Proofpoint-ORIG-GUID: mbPz5OAzkWlVA19hTi3_jFgke_LcJubB
X-Proofpoint-GUID: mbPz5OAzkWlVA19hTi3_jFgke_LcJubB
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b335c57 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=rlOcZcq0cjlgI_RYL5UA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Describe the IMEM location containing the TrustZone diagnostic buffer
address on SM8750.

The firmware-owned diagnostic buffer is 12 KiB and its address is
published at IMEM offset 0x720.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf..d467a50d0940 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -5777,6 +5777,21 @@ tpdm_swao_out: endpoint {
 			};
 		};
 
+		sram@14680000 {
+			compatible = "qcom,sm8750-imem", "syscon", "simple-mfd";
+			reg = <0x0 0x14680000 0x0 0x1000>;
+			ranges = <0x0 0x0 0x14680000 0x1000>;
+
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			tz-log@720 {
+				compatible = "qcom,tz-log";
+				reg = <0x720 0x8>;
+				qcom,tz-log-size = <0x3000>;
+			};
+		};
+
 		apps_smmu: iommu@15000000 {
 			compatible = "qcom,sm8750-smmu-500", "qcom,smmu-500", "arm,mmu-500";
 			reg = <0x0 0x15000000 0x0 0x100000>;

-- 
2.34.1

