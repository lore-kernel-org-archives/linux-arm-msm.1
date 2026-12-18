Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597379;
	b=YtvJ5+an2f1xnSvDmCPrICIQRDOkPnOfg79ZLC0YzMudJDeRmC31tA+KIomzMo3LUf3T
	 Ulokqkvj4VkCa/fBgvMLOHcCGayvUq/m9zDDyHjJlzj+kP3SQbIcx4QV1+NnS5w+CEYOG
	 wHFnY91pujpvRGFjWHTuDUEeLquLOhDwkR81FjaSGNAfxZJCfch0Sgca5MZV7OqSP/x8m
	 r4Rv0x9wbaQH7p97BQllsGi4K7hJ5LxYf/t96/ZctOuVgftklTZcT9z+ZlAwfRxLm+9Kh
	 kc9FqW+Zei3QmRRSH4Kdif0BluSi4koJ8iiClTScc1qzyHBjNPt9A9RdpPuPWdLfbmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
	b=16wj+1S8liNKib9FOmuDP5owA+BJg83h3VqXS9QNLdgsy2QhWLHjhe0kR1Ur3AQ0ByHs
	 8MgFaEPPP+2m5VKDHtbyL6h2uaodxnK26LRdjyI/N06CGt/fNVO+bmB2ulGDHcRMGLU7m
	 /VEr20Ig8E6CayxZPm0WDT2rMBnjUP6ffVYxOQHAmNSdJKQ5tJlXhXDl92Y5QmN5e0eQF
	 USe2kbkhurWXDMK2vE1Lff1huZxjy3aFggLns/v6nTI9eZG4YV2pVjwAdAmSCh0Q8C3On
	 EFYesnta4hB1KN9KiGNTj09nVdu1FWuYbTgVP0GGQucuDortQz3/cpGjd7mgvRKnuhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XgLd9ksp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+uPF1tR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A25606A682
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A25606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XgLd9ksp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+uPF1tR
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfnrB3727570
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=; b=XgLd9kspTgp+B6xO
	fFz92Nde02KXfw7FQ2UcnyYwqnxOna+bpPzH/FQbj1A7RtMmFKPhWkixO6J7PeFW
	Es2X0TQS+2bqCPGaLqQhjv4Cmg8rJt8LqHGEzznPfCOEK5+/Xbiiz4pe4ymIxfZf
	EYmdKIqpb7WtJiZrAaibBii1rPLpzfW9X+pLSN3kyG5fenZBGJHtjjFejPolZ2Po
	xfPQQjadnrQlSoEHeYfbHDAL59fIpzD/E93u88DOiaExfkUqZaW3wwYhTcs4mY3c
	53iQt/9tpEEkDF1bNw7EciITmhkrf2tdKciv1736SAvK8Y8T7b/2HtmvlxGts/Ev
	5bOakA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9fpm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:36:17 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1875506a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597377; x=1798202177; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=T+uPF1tRmXLKgwo+DcOGKZzH5xImaK/2a1O8m0Pz+DNzoILwszGUopQ6ZfBf+8A51t
         Cuc+WMvRX4uEvCFhYzloynGVD5IyB6J72xIXeUxLl7Bce8SkwcCM+Gu/Q61VNfcIfFZp
         PCcadLOCMXnO1dVkkYXtiDFLouRuSsTBBd32Sv4j/4X2rP02Tw58sMCY15H3PhI6JAFD
         QQVo/4YsXDltJKg+o1eDP8vCiBMpNJ553dhu8i5oaohFMjEBCtUiPsxT2AWp1y1lHSEN
         dLWb+LCVIR+Sid9ZUZGAMn5voF1J6zoK9XGQl5wFIwNESt1mqHOvhpPfqjnSAQBTuNtO
         Z98w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597377; x=1798202177;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=idoISDq+qMkkBmL63jmNlnxC95i8GGjsz/tY0gWYfnITKWv2h8aeP0UQ+BzoL9EleE
         vhfU/Rg06ExSNFT0I20JSSS1ZyvgB8SYCW6DeSWzTCUNYtZnyb8AtPSGeaHB6tnGE1Bp
         H8sIa3H47DHIkxpbRVYY5xrGrCm++PBvuu2vI9v+myFR/17M8M2YSkOl6oP9R3QKkfnc
         8HSlhTW+qI88Fmhigw+JrLDQxbMdk8uY60Jlp5I2o/e2PhI4pxyLwXK2g/+Euzt9oIxM
         vH8MxTqGGRPxyPOuOlNRiCKVT12mp39+GKziUIAxoJMJCBvfCztQ9sxGiOS/t+QQSoLK
         eeoQ==
X-Forwarded-Encrypted: i=1; AL+hErEmaBN/FjeVYrdts5dBx/AuFqt4J9TXLXIHo50fDBDKLkMqEjs7Z4TPAb5RZtQrcRhd9YKktCNkZ6KxRDib@vger.kernel.org
X-Gm-Message-State: AB4q+uEyyfOSgw4sBkcKswmLtASO6ZvUWRZAwY8XfzyJA0yaWsVIQSdb
	X/FsfI4o1hrVgDhADd0+GC22rQj4qjVnHcksTlVo00Fuj7vEyTYkOn5HCUNd1/S480mUhSz0nKJ
	J127GqyafaPx582YiDe4yuLTRUN28SeRnjOUe72Rd89KQwJHfP9XtCX0H8bNdKzhyVX38
X-Gm-Gg: AZFdTZdg2X+DiKXBeUEIJGVZQtQt5xqWRhCZXpPoCBa64s5QF5AJ6iCchMJWl1Fgsl/
	tPcXHN/3h8GcpVId56uq2PnUVl0tgW9c+u29EUtHuCI7Y6Yq3TyEsDWBSiQ7gYDJelA3sLN2iOe
	ui7BTtJlEha8ekKQy9fYlVhCwnTfRLQyjXmDRglCYnh5uTc8gPni4Ob5zH7+qCeTYNWqoY9pSBe
	RFP84XZIOGb+iGLwjZTb6DRZIiqQIU6khgIohNWYhnag7Y1HILcZWuYzPZa16fccIa4SGCl0Vfw
	l5rNgJ74dBKto3eppbcQwLoEGmwiyImC6wCeaGs1INXooHQtcM0hWBYL8VWN4ia7/moTLGe61Sm
	DNNjusc/yACPF6uLCAZgx/xfvwJzwlduIYZQTliSzdt2YLX9dkb6SufU3d3QwzSDv0p9Wn18UHF
	gRqaQR4fD6SdE=
X-Received: by 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b9701fbfdamr3525410a91.23.1797597376735;
        Fri, 18 Dec 2026 04:36:16 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b9701fbfdamr3525384a91.23.1797597376140;
        Fri, 18 Dec 2026 04:36:16 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:15 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:38 +0530
Subject: [PATCH v6 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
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
Message-Id: <20261218-nord-drv-dt-v6-3-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1033;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=97GWNP4IQ7JtTDZlSHIiENcj1pqRVEarHw2QvPKT/b4=;
 b=vWZ0NdCD4rhYu1UVY7bJSMcJQHwT3IuVq+xs8xoP9oBp1u6NZ8OkUki0j3ubH25BPL/g3SlD6
 x1FUp4cOHhBD/OItgCgyoxLc4eEM7SKb1f9y9uB62jSGpi6BRM6aLxV
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX6hhIKvccheW2
 3KQVrY25KfJoSWjPfs8nYLVOzmo6Cy7N5zP+CNzRPg0/7fiCyG5fnW2N0qBjr33Tqz9RUjysoOm
 BiDUKWQCKW6DdSHOVOy3W3cr0zF/hAEko+56m1fIjO/zI4mCTOAhTkpl5bQbqsEBYbh+meuLfL4
 s8vUYnD1q17oQGMjQKtQqlBwSeN5tzEzpPBZFnKaGrHQj7mdtUkYQIgMWDlt4nxN7bK+7rTchzG
 +U1l0c4oXV+N7EP9tX9/nq8hqwEWiT8Eqre4xmY39iL2QsKU8dl1ZSlACwi9JBReQ+Z1EnNhkAu
 NYu6Ack3WI3ZZonKWR5P+UvzFLixjQjaDHUHgKMuUMasVVs80F+CppzjSaeIrviryWAUy80JfvA
 jcCrR8FbVrrII9dESLeeFiFhvpVIQ6cafT+qqtDLSWjNjDR830ghsaE6AEgysys33sDAjpQQGzc
 m2uSB7DvoNlwk005niw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b2528c1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: nM2Twull6jhEg1DSrDW3lJlGT5D5IQni
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX34edagSjxl1s
 OXP34TKCTW6tFlZsmGziBy4IVvQ+bhdC+uDbK01sCACdxN3Ht0TAxC2wvWf0w6XWY6bE47ztRfw
 nLNTDs5JHsDQzgFZdBfSkNgldraSlnU=
X-Proofpoint-GUID: nM2Twull6jhEg1DSrDW3lJlGT5D5IQni
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index fc19bedfbc0a..a77d3b887fa6 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1

