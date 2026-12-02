Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205603;
	b=QCbLtm5tZmOIBynzcwLCIObSNGgcGiTXK1fwGaOaie/PU4oJD9jKa7MlQPLNIFQBEbET
	 Jq+i9t2vD2pkyUST47th7/ulQGwvYDmsGDlVnFvv81wQOxTktTPzDcUvyGTsIJbCDBWUb
	 xjOKcDdANOsDJUNWMrzvU2nXOAIZHnwGm6575iN0md8PwvC2UCuW2iPyCPC6KJ7V0W+kR
	 /Nzs9COxTgQ9VqEhscq4NmmY5cCaWAxUHkV0xW9/MDwzgIGKNrLZN8F8Q/2sqSqVNkDc4
	 5iNEvHp5TddMQykZOZweAJTJzH93h6Io9RxQ8I7jWTasG+MEHXqm+loC/zyN2jzreQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=;
	b=EEVeudf0tc7IIqFM2Y5E516/yru/PdAm3BAAWUD/OD6W2ilgVTx8UqW3AB2BzQgl5Axm
	 pjpZR4sL8xR2aAmWvVDGjt1DCy9fI8FIxLlgQWxdWevmVEw+4926bCqaPzEL26da/5g0b
	 PE4KK3Jxvv2rldhapCkOyKHMpMGVx4+OungmeQdzr1VNxyAytli1bNWQhlUlPr/B0HUEw
	 OqeNCwwR/a0xOp9uh5rgX51AJvbHLpEKjm4QC4mKIMHx0wBvfoKCmi4aitgVtn7PchmWX
	 srJy3jS8YfCYBbQK1G6Uw/yARFV3AF05Wl5YJXHHd9hEscN3ZPRI+2qvaijO4at3i2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCVbQ8cY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dMk5PsME;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3579C606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3579C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCVbQ8cY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dMk5PsME
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6Ei2382949
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:00:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xqbltZpLe7JYrvYEpOzlSq
	ThlLKXwtzYake1awCJSD8=; b=kCVbQ8cYxSGY4e/FRBPRsiss8pp3Bchp5l1cvV
	PH8c0v2e953qJN4RNS97oAYoVc+6BmApORfAcX/s9I5qazYLBZDVf0LXo9xOKnKy
	krAMtB3zcz75ARcUnVvulTuXNF6rYfUyfRW/MMtXhF72gvY5TRAh7pbKGgF6lxuI
	IzEXX7xrfrn/hU3kWUHrObhN8M+EgxdykhZyHLwOlx5tfqC+hb8TG8KCgzlwug6G
	t86feQxvVHZ4ylQWS4PEd1/TQqCwn+sNUQyPhFjDjEPFEEDq8hQ5qxUmsDG7MFhB
	ogHH8k9D+HaipJOuONh/Sk20lGBX4xaOHXbzDYSF/s8k2ggQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jqs9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:00:01 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92104826f9bso232300996d6.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205601; x=1796810401; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=;
        b=dMk5PsME4+ASDOy6YgWQD4iCU57DxrXp/51Z0rpu/DC+7huJUtO4bGnFE3phJF5wr7
         rNqfMkmgOspsgLlWmPbkSkr6Eckl1nIBM56NEFXvgY9sYlElfVjv0yyqsAfOwLzvlwR7
         4YSwpLVwoYP/BDzt8u+Rc9kUj7w8qLTJvLw1BiClWMO6dv9s6nGrsQYDYso9wdiVUQCJ
         t/fkHX5Pu3zWXftJM79jXu7WvZuc6dMeMmm4uBFnF0udPgVsWLO/rdmxMxnUgURqqFoq
         0IfQQ2cG59LeBTrmW7+hCqHRknHTZhpigw4akkI7/CXYbmt2GLGc8keTLKbkvviats8F
         RI/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205601; x=1796810401;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=;
        b=lc0iaAVxhvrlNSJbWx4HJaYHIJfqYcPmNJWpcqN7fa7acg93/FykbE8bi+6be6pzbQ
         pxt7Jcu5dSeKe/Gb5ddzr8m6fOLpjVvSEwu0RJ7OJKFfL75YOtivL68n27EegHzwK5su
         BT8lr9c1GJkc64GMSrgeFnAVgyx/EEP8s3v3D+TIGJBPBNJrn9i++oEJCGNfjLxx3elu
         Ww+CDWU7lo4HrNRiiupJbfDCgtUHx5Y7g4hZFeJyJeZGP2sc3lGeObhjXBr/NJTc7bP1
         rc9xXyaqBZBo7lDsgOX5dgUBklgxVhfFeATBB4aqNLz9ytescRfVLJqqc9Jw2IwUsLPQ
         JA7w==
X-Forwarded-Encrypted: i=1; AL+hErFFzFfem9vncckLiTjwKBoBG6lZGi7h2aFrCukQRiLU5gnHHWXuAkX6SPqhHzDYTKyDd2NoBl4PtS8NLQKi@vger.kernel.org
X-Gm-Message-State: APuU4Z+34Mm2SawcgbS/SwVSwcZDwEPM2bKMUyiKDiZ0XlFobEIky0p9
	Un6dA8cvbHXpvjcRrvq/lWZIuao9B3upCAX0/ngk7+cIqyY8FFDycUEUExT3ZGvQjlSOf/8VpUD
	7ul3MZmekBGK+e0Y0W5OAwcjD2SKeKRNG+iRMeUrsMG3WYr359AIUYY2xNasr3X9b5K6A
X-Gm-Gg: AZFdTZcd7MX5gnV37icft6W0oI3ReZ11ZyWurpsEL0lYsuB8W03HaLSd73Bv6s7ZhZP
	L8vK+Xbv/p1smItSvha/3uWCpaYM2eRw5DQWCWs48cHrAWo0wklEOSl2dsuoVM0KPNyXhzqrRTn
	iLltJCpuglJ3KaTznuajExsVwTRl2oV68rb8hLHIhLSclGGQW7+SDjGjyySzZH3Q95+xXRi3j2E
	fCt+L4O7HZWMo/J/zwImVozImf6IS552D/Pel2hIYFB1+N+ZpakwPYhnx1jDwGBVR9PmqkyD6BV
	6xUWw+zp5i/wsfStnu/3cnmWJp5/JN8ai9HSmnURhh6MOhp0z8bXkMivAWZOpfswhatwtlTy74y
	kXvRD0kzv/aiHDaUhZml5cMmuU88mkFspMDb6SwGo1zMbfUNNGChoaaF2KCGLigYJPwhjL2ImvS
	95QrTZujbzNhc666uRy2nTXeN6prg9uZ8S0PaTTGWGoA==
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771625316d6.5.1796205600687;
        Wed, 02 Dec 2026 02:00:00 -0800 (PST)
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771624936d6.5.1796205600133;
        Wed, 02 Dec 2026 02:00:00 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.01.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:59 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v8 00/23] Add CAMSS support for SM8750 and Eliza
Date: Wed, 02 Dec 2026 17:59:32 +0800
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAATsD2sC/4WOyw6DIBREf8Ww7jWAgqSr/kfjgvCoJFWUq6aN8
 d+LdtFlN5OcWcyZjaBLwSG5FhtJbg0Y4pBBXQpiOj08HASbmXDKBWNcgrYWcBnHmGbwMYHRPSL
 EAbBXjaAgqDS1dZW0SpG8Mibnw+s03NsvJzctWTT/yi7gHNP7fLE2R3sIJWOs/itcG6CgvOeaM
 VUJL28RsZwW/TSx78scpN33/QNSQbJY6gAAAA==
X-Change-ID: 20251126-add-support-for-camss-on-sm8750-506c4de36d88
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Atiya Kailany <atiya.kailany@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=5886;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=fIDj6ehHO/7E9TH0kfk6BodpsKLKIS8vgk/qmD2ahe4=;
 b=EOEtxqXOlNtgh+8XOc85gUI5EsWJglwZ58DcQt5gGXC5LAWPOCwJAiUD13lVz6G/VJUjDfcan
 TmhDB1LJBGGBFmypM4clU7uC4GQtxWfktvQhGJ2lHFpTfoleD2xvwPX
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fec22 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9sjLsKIueb3xIhnBvT8A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX4m/MA1+YYAPP
 08uZ4gT+ry6SNuRTS+cLZHRWmj9wZAguq4G1gcrFjvYDROgG48jFTjGcjwl7sr6Flkn86iyLKGj
 kdxVnRaiRRsP4NvlKjyCg/MuF+l/3pM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+sDkb2rzzeAD
 rOJIPdzLAUvmxunkq+17DrnTy71dbu7ImU6fptzvvaZeCyopXANZzd+HOlVZfp/ZeN7Dzu/2F7B
 zIC997WVsuNkUVgyCs2z3mb+SM06Wu7ygWDjdWNCXM3fyzszMIMxMz8QmsFyYl3n5xFtRiPQJsb
 HovM/j3KnEmY7KOtF35TpRgFdfCo3SV7yiI2iq4Lp0rJ+XH5Va7EsT93VUnqZxVH9VGONV1Hao0
 hFS750RBLrVo8O+YCo/geOHn5Ls9dAwcNF52FgUUawTrdiSqDGxry+tHasjEO3VTMWC0vz1aEYZ
 jnCwjPBwa5UVndzhO9zgKztnQLEkQrLmsR5zdCTra3/+BqVEcHUY9P5HZqsz1mRCamf60qx2e52
 REbQ80c90ZKmjUtIgkIOk/NDfJjih7cKhccRPkwetE6MmKgrJwlgmndjlBdJeX4mP6rw6svNFND
 N/5+fb4XE2q6D49Mibw==
X-Proofpoint-ORIG-GUID: ECNHkueLDeSvXjko3NjztGH9bedqG7xI
X-Proofpoint-GUID: ECNHkueLDeSvXjko3NjztGH9bedqG7xI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

This series adds CAMSS support for the Qualcomm SM8750 and Eliza SoCs.

SM8750 has CSID 980 and VFE 980. Eliza has CSID 970 and VFE 970, which
are register compatible with 980 apart from the VFE RDI write master
client IDs, so Eliza reuses the SM8750 CSID and VFE support. Both SoCs
have TPG v2.3.0. The CSIPHYs are described as standalone
phy-qcom-mipi-csi2 devices, linked to CAMSS through the OF graph.

SM8750 has 6 CSIPHYs, 3 CSID + 2 CSID Lite, 3 VFE + 2 VFE Lite and 3 TPGs.
Eliza has 4 CSIPHYs, 3 CSID + 1 CSID Lite, 3 VFE + 1 VFE Lite and 2 TPGs.

Changes in v8:
- Rebase on next-20261201.
- dt-bindings: phy: Make qcom,sm8750-csi2-phy fall back to
  qcom,kaanapali-csi2-phy (same CSI2 PHY IP) and drop the
  "phy: qcom-mipi-csi2: Add SM8750 support" patch.
- dt-bindings: media: Use data-lanes = <1 2 3 4> in the examples and
  align the descriptions with qcom,kaanapali-camss.
- csid: 980: Issue a single reg update after the AUP address updates. -Bryan
- csid: 980: Drop the unused lane_cnt in RDI configuration.
- tpg: Drop the TPG gen1 version gate change, v2.3.0 is already covered
  by the existing 2.2.0 check; retitle to "Add TPG support for SM8750".
- Eliza: Add Eliza specific CSID/VFE clock rates following the Eliza
  camcc frequency plan.
- Eliza: Select the RDI write master base by VFE version (970/980).
- dts: sm8750: Use the kaanapali CSIPHY fallback compatible.
- dts: Drop clock-lanes from the CSIPHY endpoints.
- dts: eliza: Add MCLK4 pinctrl.
- dts: New patch: sm8750-mtp: Enable S5KJN1 camera sensor.
- Reword several commit messages.
- Link to v7: https://lore.kernel.org/r/20261114-add-support-for-camss-on-sm8750-v7-0-8ff2a11835f6@oss.qualcomm.com

Changes in v7:
- Rework the bindings: describe the SM8750 CSI2 PHY with its own
  "qcom,sm8750-csi2-phy" compatible (plus the matching phy-qcom-mipi-csi2
  entry) and move the CSIPHYs out of CAMSS as sibling PHY devices linked
  through the OF graph. Drop the Reviewed-by tags of the CAMSS binding
  - Krzysztof
- Add the "top" register region to the CAMSS binding, a PM clock list for
  SM8750, and include the CSID clock scaling patch - Loic
- Clean up the CAMSS binding (reg-names, clock names, unused clocks and
  interconnects, iommus description) and reuse the SA8775P TPG resources
  - Vladimir, bod
- Rework CSID 980 and move VFE 980 into its own camss-vfe-980.c with
  dedicated SM8750 resources, dropping its Reviewed-by - bod
- Drop the two-phase CSIPHY patch, the CSIPHYs are now handled by the
  standalone PHY driver
- Add the SM8750 DTS and Eliza support (bindings, driver and DTS)
- Link to v6: https://lore.kernel.org/r/20260721-add-support-for-camss-on-sm8750-v6-0-a5f841061d18@oss.qualcomm.com

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
Hangxiang Ma (10):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add SM8750 CSI2 PHY
      dt-bindings: media: qcom,sm8750-camss: Add SM8750 CAMSS
      media: qcom: camss: Add SM8750 compatible
      media: qcom: camss: Add PM clock definitions for SM8750
      media: qcom: camss: csid: Add support for CSID 980
      media: qcom: camss: vfe: Add support for VFE 980
      media: qcom: camss: Add TPG support for SM8750
      arm64: dts: qcom: sm8750: Add CAMSS and CSIPHY block definitions
      arm64: dts: qcom: sm8750: Add CCI definitions
      arm64: dts: qcom: sm8750: Add camera MCLK pinctrl

Loic Poulain (1):
      media: qcom: camss: csid: Scale the clocks with the CSI-2 link rate

Wenmeng Liu (12):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Eliza CSI2 PHY
      dt-bindings: media: qcom,eliza-camss: Add Eliza CAMSS
      dt-bindings: i2c: qcom-cci: Document Eliza compatible
      media: qcom: camss: Add Eliza compatible
      arm64: dts: qcom: sm8750-qrd: Enable S5KJN1 camera sensor
      arm64: dts: qcom: sm8750-mtp: Enable S5KJN1 camera sensor
      arm64: dts: qcom: eliza: Add CAMSS and CSIPHY block definitions
      arm64: dts: qcom: eliza: Add CCI definitions
      arm64: dts: qcom: eliza: Add camera MCLK pinctrl
      arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
      arm64: dts: qcom: eliza-mtp: Enable rear camera
      arm64: dts: qcom: eliza-evk-imx577-camera: Add DT overlay

 .../devicetree/bindings/i2c/qcom,i2c-cci.yaml      |   2 +
 .../bindings/media/qcom,eliza-camss.yaml           | 283 ++++++++
 .../bindings/media/qcom,sm8750-camss.yaml          | 298 ++++++++
 .../bindings/phy/qcom,x1e80100-csi2-phy.yaml       |   9 +-
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     |  84 +++
 arch/arm64/boot/dts/qcom/eliza-mtp.dts             | 187 +++++
 arch/arm64/boot/dts/qcom/eliza.dtsi                | 533 +++++++++++++++
 arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi         |  81 +++
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts            |  71 ++
 arch/arm64/boot/dts/qcom/sm8750-qrd.dts            |  71 ++
 arch/arm64/boot/dts/qcom/sm8750.dtsi               | 755 +++++++++++++++++++++
 drivers/media/platform/qcom/camss/Makefile         |   2 +
 drivers/media/platform/qcom/camss/camss-csid-980.c | 473 +++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.c     | 212 ++++--
 drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-980.c  | 219 ++++++
 drivers/media/platform/qcom/camss/camss-vfe.c      |   2 +
 drivers/media/platform/qcom/camss/camss-vfe.h      |   1 +
 drivers/media/platform/qcom/camss/camss.c          | 385 +++++++++++
 drivers/media/platform/qcom/camss/camss.h          |   2 +
 21 files changed, 3631 insertions(+), 44 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20251126-add-support-for-camss-on-sm8750-506c4de36d88

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

