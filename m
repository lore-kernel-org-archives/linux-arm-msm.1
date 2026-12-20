Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811209;
	b=uhwTis8bsLpxrjvd48Iz6fZ3WLsbGyCmpB2IVeM5hbUtnlaU3XiRS7ItFoVgxPrJkXAR
	 nHf69X24rwK3sRh6irI/3foTFx64aGjFDrMDXFs6K/UO/OwTABwgSdCSNWsPLn9CcQMMf
	 TrYrGf9M2NZRAdKj4YtCcsxOiG/y1WnwjbkwZV2gea06Ix1J7h8KS7TVsHjLvY7bjQ7Cl
	 JWKzC8pDTW5xybi6BEignD6gFyp3kLjbDfgpstYoLkIDbB0IGgaNG2NOItljyHSV/KBae
	 UBT8IoW21+PYh9YgANMHdbL9JyH5fjq7nxF3pvFVYG8zkyGYBInuLs1TH6kXzH0HhfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=;
	b=0airQ1zyea7np0/XYzL8B3D53igkFwZV65HiHHWPSbAFDX2FU26t2bOcVhFncCgTLonI
	 ER9IgV1+ZEIJ1uHyEMhv1djSp3y8ijxZaad0xANp8QsBY9tSYHn+AaNecFXqsfSydqb+6
	 GGK3DsRBF3AB+OPKiW5FJ/96VHHykraDqXhHd4ssGcG/oo33/fLBKzhU6sBsEe+euPhY0
	 PHesh36VDaDcizHGimUtRIht3STrJ9eba93XefNrjOsD2C1+uSqkSBFD7+feBq9cHzD3T
	 hhKelnHdkWX55y5/wEbk2GhnKqvkQJ8QbL1D0OyVZmMYwYjinR6yT2rj7K2Ciz4PkZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NqUk3Fbu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ty/gXyK2";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AA8606A337
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AA8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NqUk3Fbu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ty/gXyK2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKMR8Ln2879603
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:00:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=; b=NqUk3Fbug9P2LYQl
	HbgbAMUwpqF7uV8eF7jqS3oEM0ZFGGRf/ni7n/yez+AyOovqb7MBWnAhbtpyA4o/
	u4/CAf+8ea6fhWzeFON+PKdWCC53jmUmQeCZSV6Fm/wCTN4BEc2lCJAQx38drin3
	mqkW3reBTLXDDm6XNlg6AjKKOC1sWxuYtC3aH0B9SInYbWAh6D/96ts2pRH5/htr
	WinjfGON866tMzKDUHi+rFWyH4vrq7MsWNOPOzeUpHvf9MjH33/W5lyphE1ZdwVM
	bwQuaY0Phuy/nkcXZYZTVA9BJh2gglUmaVDdZfpleQ9CK6mmh6CMHjhUIS8Ra/hF
	WqE/9Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nve39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:00:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-952cd9b0194so209381785a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 16:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797811200; x=1798416000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=;
        b=Ty/gXyK25O0fl8CYQEb7gd4JwHldtrwdnpRw8ZHSeQG/H4GBn48/c+dvF2BqfVX3Sv
         nkaZyDGO140N8o9GkFDHlrLgQH8dxTxH5dY1+93SSA+H3tAKTJ7W1MU8AdPt4i+GJC7y
         Hc3kwBLJEA88ZZKzv43Gx5ekkgtY9PFksapUGe4HiCLGWBueBHIOr8z/cgbjZ0k5aq6P
         Ib/KRDui4wrA87Qwf8LgT+ZC4cGDs3MsbD5cH5c6tfR4PnmQDfYX5DxTnUplrLQmrMfU
         5ehjLP9VoMLZOY0dmhn5y7mqT13AJX6Fj+U6E7+Ag94CJrmZCx7XPN8FqtAdSFpQXKBt
         5YfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811200; x=1798416000;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=;
        b=D/yoe0p3HV8rhdvZ5x3T/yFD75YqKLht/LZRsfmSabdH3H387rZI5Y18sTu9KHp2ZP
         2lEdqjXGhxz6/fomv83EXsWWZAC+7aAOeFaKu/f00rBvG/3WappP5AleDTW45KZUgm+N
         59ketAvgFAB4QjQImQ+LchqYjVPTnUmvrJV2SyaIOjIS16k1g29IK2zNvNfOJ2YTUar+
         KuVqQ/X1ZFESSILghcN7mzfOhke9WcPP5HaRE/mb9GEdXHkCVJvmmBSRKGbm/sjGQJNm
         QjD9H4yW2ERo46jpvZ0gVLASyWHsd1VPJ/zLlqQ3gfC0OMZE3aCvrq8WuC3J7jKwyGgo
         e3EA==
X-Forwarded-Encrypted: i=1; AL+hErHT7koOTVPmdbwNomra9IfxxYKWOSAXZXZm3TGUWNE1fNNdT+SLDkVvfglPdLdn9Gr+dz04z3JwqLWdIipu@vger.kernel.org
X-Gm-Message-State: AB4q+uFEUg8eBZg5GBiCNZKCQRF/UlIPMJEmx4CmTRh0v/m6Fb3+u7Vb
	7f1fmBFaMBjtyVge3Sh3FyaHZcJ0cAjhBUheE3pnSKYJoxJ2FYT3C4xRf+34Wh0ewbk5mpKmpxq
	PO3ERA+QRnWfH82zb0o8Dmx7bX9dtZBFjC2HhaYtDpStdOP4KZeWAwLZG7uDdcfTTJfUe
X-Gm-Gg: AZFdTZfd51sQtg+kWLHLBAZ6CqcBXzrItfkyYysgl3ZhUgpuYKeePlY2SirEhTP68Oc
	RfaVScxjiI1jmdgHmRoYNYCm15HbaDeZ54Od21zfCxwCDiI4lp+Hka2tft0xEV7MEsp6BbtAqhR
	Y/lo8ROMIN7W0nJo+fbkjrXRHRz9FoO4m6iW0PEjTMSONo+HoYAIjbQ6i4agGSLUzmWDYajlcaz
	xqK9vkEBZMXGZxO9hcpm8nP0Or+RHXc3nceH0s0Cgk4uXlQFmMqs9XPb+7ZudRDcfBibtCQruYF
	HlA2GU/+x7fDz+Bdpy8OLMQp3M7pEAG1OuTBYaclrI7y0p0ShYaWsFLdWxzcTUPMnM6swIg0c/7
	rsngfuSNNGuCdgDE/M/1Y0Unngu2612rz8Nn5KZMHCzDvvot3MKNXDbv7BbaaZ706KIHqrgP0lX
	K1XJltl61c70wdpGU9QkdWsOdb9+zeDzb5NlyqdQphqlyHxrHQgq1VC5rhrFcbFkmk5ilMv0fT
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr1093597985a.35.1797811200086;
        Sun, 20 Dec 2026 16:00:00 -0800 (PST)
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr1093594385a.35.1797811199579;
        Sun, 20 Dec 2026 15:59:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5b27sm1133675e87.35.2026.12.20.15.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:59:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
Subject: [PATCH v2 18/18] ARM: dts: qcom: msm8974: add the IOMMUs
Date: Mon, 21 Dec 2026 01:59:56 +0200
Message-ID: <20261219-msm8974-iommu-upstream-v2-18-12882002dc07@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RS26wH/cTtet5PWraTdbTnOFnS0yNR6n13kYbT+TtiQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKGu/mx5bHU7TMylMZ/unEqwbsYsngrTvgs2j2
 fYlH0zFsFaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayhrvwAKCRCLPIo+Aiko
 1eRAB/sFcs7LTYK5/9b2HdGBe1/JBNzGrdsCVMdkJ/SuJe8Nbv8AXhH5s4koDkVBkVmddOWBiSP
 riFePA6Cc+YjDT55vuG4+VEfCeSy3EFsU7z0nKI0NbCaiLnB8ymhST0A6+3WBLdlxswycsot6au
 9XRNkCyOE+sJ2iHTxEnHgJ9Hgfvy3PYiHfdQwtj8IglKZya3nxyVcUyspAANMTtqM0MjsKR8Mfa
 0bJrNt68WjY7Ox0pvOdaraJAxs/jnSHPab/yP9/x7EzRhf6YWNOlLJhXObJZww4KOg8LFx6Ga5H
 RMsWa0YC713LNdjv77NKnziipAP+vkTXtbXRvgCgTMi3cYfK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b286c00 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=5oyyMpkzxQLgYe2Amf8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: ABc3YPXkQn-I_qwc-yQtO3GptDgH2uUG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA2OCBTYWx0ZWRfX4gW2rNZp6xpv
 a+kV5ogSbM1DRoUhzvo6ZBMbwuFOt6fqfa9oxyGoYK3x+rAhmOWnzTXxE40gaHR3pJTCq7Hbjlq
 sSBKyugbUPgSUkDkIpsq4sG7jOgTRVtApljYnHZ4OYl8oX//WfYdM3KJ1+SKxXUGWnGUA5JORP9
 gprnB1QVacsQj8FthaLS1FbnKFCeifkrHgnH5JSiLmUqHq1fy8wODrDHRQ09pZwM94+WSzjYKO/
 HrtiUPCErjqm/mgFpkvW5esQBsJ4sZYQYOWhqWQe9tt8NtB4myI+oNyTjzNG7RAAhis0NfexK+b
 aUKbVDDTKjckJy00Y/o1QWZzs9o6kVTOzUW/aqfhxunLJU1XqAkywp8qfLqGZyW9gtFh1crXiKY
 HAcEwtgSGQ+CIl17tRLS85yjmehbAqu0v/2KKyI37ZM2Jlc0g4UneUYwo72pc997/mJaTDGkIRj
 C5ziLF3dh6nk7PdOcPw==
X-Proofpoint-ORIG-GUID: ABc3YPXkQn-I_qwc-yQtO3GptDgH2uUG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA2OCBTYWx0ZWRfX+w40fxhMu7jq
 2BXn78p4oZEzaKQ2NHx2bd6z652lIXvkyeGrRmQ2maaIQ6UBC0PbDFaXGsts55o8+klXCu/g7qp
 hKSXMcQZig+QgltcdwPtJSwLMAuE+ME=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200068

Since the switch to DRM_GPUVM the drm/msm driver can't work without the=0D
IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).=0D
=0D
Describe the IOMMU instances and point the GPU and the MDP at theirs.=0D
The display and Venus IOMMUs are TZ-secured and follow the MSM8916=0D
qcom_iommu convention: ranges points at the context bank array=0D
(base + 0x8000) so that context node offsets equal the context bank=0D
indices. The GPU SMMU is OS-managed and is described as an arm-smmu=0D
instance.=0D
=0D
Tested-by: Micha=C5=82 Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola=
 Moto X 2014 (MSM8974PRO-AC)=0D
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>=0D
---=0D
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 ++++++++++++++++++++++++++++=
+++-=0D
 1 file changed, 73 insertions(+), 1 deletion(-)=0D
=0D
diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/q=
com/qcom-msm8974.dtsi=0D
index e405cf754c57..6b50782b22d6 100644=0D
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi=0D
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi=0D
@@ -1969,6 +1969,8 @@ mdp: display-controller@fd900000 {=0D
 				interconnects =3D <&mmssnoc MNOC_MAS_MDP_PORT0 &bimc BIMC_SLV_EBI_CH0>=
;=0D
 				interconnect-names =3D "mdp0-mem";=0D
 =0D
+				iommus =3D <&mdp_iommu 0>;=0D
+=0D
 				ports {=0D
 					#address-cells =3D <1>;=0D
 					#size-cells =3D <0>;=0D
@@ -2136,6 +2138,28 @@ mdss_dsi1_phy: phy@fd923000 {=0D
 			};=0D
 		};=0D
 =0D
+		mdp_iommu: iommu@fd928000 {=0D
+			compatible =3D "qcom,msm8974-mdp-iommu";=0D
+			reg =3D <0xfd928000 0x2600>;=0D
+			#address-cells =3D <1>;=0D
+			#size-cells =3D <1>;=0D
+			#iommu-cells =3D <1>;=0D
+			ranges =3D <0 0xfd930000 0x1000>;=0D
+=0D
+			clocks =3D <&mmcc MDSS_AHB_CLK>,=0D
+				 <&mmcc MDSS_AXI_CLK>;=0D
+			clock-names =3D "iface", "bus";=0D
+			power-domains =3D <&mmcc MDSS_GDSC>;=0D
+			qcom,iommu-secure-id =3D <1>;=0D
+=0D
+			/* MDP_0 */=0D
+			iommu-ctx@0 {=0D
+				compatible =3D "qcom,msm-iommu-v1-ns";=0D
+				reg =3D <0x0 0x1000>;=0D
+				interrupts =3D <GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;=0D
+			};=0D
+		};=0D
+=0D
 		cci: cci@fda0c000 {=0D
 			compatible =3D "qcom,msm8974-cci";=0D
 			#address-cells =3D <1>;=0D
@@ -2191,7 +2215,7 @@ gpu: gpu@fdb00000 {=0D
 					<&ocmemnoc OCMEM_VNOC_MAS_GFX3D &ocmemnoc OCMEM_SLV_OCMEM>;=0D
 			interconnect-names =3D "gfx-mem", "ocmem";=0D
 =0D
-			// iommus =3D <&gpu_iommu 0>;=0D
+			iommus =3D <&gpu_iommu 0>;=0D
 =0D
 			status =3D "disabled";=0D
 =0D
@@ -2212,6 +2236,54 @@ opp-27000000 {=0D
 			};=0D
 		};=0D
 =0D
+		gpu_iommu: iommu@fdb10000 {=0D
+			compatible =3D "qcom,msm8974-gpu-smmu", "arm,smmu-v1";=0D
+			reg =3D <0xfdb10000 0x10000>;=0D
+			#iommu-cells =3D <1>;=0D
+			#global-interrupts =3D <2>;=0D
+			/* context faults are signalled on context interrupt 1 only */=0D
+			interrupts =3D <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,=0D
+				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,=0D
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,=0D
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;=0D
+=0D
+			clocks =3D <&mmcc OXILICX_AHB_CLK>,=0D
+				 <&mmcc OXILICX_AXI_CLK>,=0D
+				 <&mmcc OXILI_GFX3D_CLK>;=0D
+			clock-names =3D "iface", "bus", "tbu";=0D
+			power-domains =3D <&mmcc OXILICX_GDSC>;=0D
+		};=0D
+=0D
+		venus_iommu: iommu@fdc84000 {=0D
+			compatible =3D "qcom,msm8974-venus-iommu";=0D
+			reg =3D <0xfdc84000 0x2600>;=0D
+			#address-cells =3D <1>;=0D
+			#size-cells =3D <1>;=0D
+			#iommu-cells =3D <1>;=0D
+			ranges =3D <0 0xfdc8c000 0x3000>;=0D
+=0D
+			clocks =3D <&mmcc VENUS0_AHB_CLK>,=0D
+				 <&mmcc VENUS0_AXI_CLK>,=0D
+				 <&mmcc VENUS0_VCODEC0_CLK>;=0D
+			clock-names =3D "iface", "bus", "tbu";=0D
+			power-domains =3D <&mmcc VENUS0_GDSC>;=0D
+			qcom,iommu-secure-id =3D <0>;=0D
+=0D
+			/* VENUS_NS */=0D
+			iommu-ctx@0 {=0D
+				compatible =3D "qcom,msm-iommu-v1-ns";=0D
+				reg =3D <0x0 0x1000>;=0D
+				interrupts =3D <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;=0D
+			};=0D
+=0D
+			/* VENUS_FW */=0D
+			iommu-ctx@2000 {=0D
+				compatible =3D "qcom,msm-iommu-v1-sec";=0D
+				reg =3D <0x2000 0x1000>;=0D
+				interrupts =3D <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;=0D
+			};=0D
+		};=0D
+=0D
 		sram@fdd00000 {=0D
 			compatible =3D "qcom,msm8974-ocmem";=0D
 			reg =3D <0xfdd00000 0x2000>,=0D
=0D
-- =0D
2.47.3=0D
=0D
