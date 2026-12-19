Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678800;
	b=pdNwNlPiI2/P3qFqeQEsyn4T/Em8o5zoenll0A2Oaans34p3BxjtUHLFMbHdRpN6swUb
	 UC0ccu7gCFd4rG84zCOPyIu5bA9Vd2VPh0fsb3NNjWhFyWmv054rcrTwNlsy2dFtNmii5
	 XTCLo11dvaZRYai8f6umFtpFwEManeTmUdT17ZqzxKV3rC7kj0hRoD+24p4K4uAhZtCVt
	 vpl95fKYg1P+kZepMjbjgxSGaYafRFCTGhu4GOPhMKgLlhIUYFO0IO3zQ4tY5ykYJRH8k
	 ZZbHPkgKgM2PLbJOItEsIzGcBQsH/xUqTm+2VdFe5En3c2DuZHpRccjLnhZbiOWoFtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
	b=qNokwNAKOAl1UxbmhXi+KyxKgJ+8FZHaALp2ygVEog8hC4n5SVvJP/8xbsnw7bj4KlUk
	 6RdFF7IpaqaEXaIEkc8LaBzhdDWpcMD8+2nqSYMcGK+fE2sEgnaUP897cD9fYApfda/7e
	 N6fEd4BKrP5HqdS92jj0XQ1tKaWwYGxMeqxFeTLgiAPjdVKN81SGYd6w1kn9q81iIjJIH
	 e+KTru7X3vz0d5qd3wl4HIaKL4g4cyC8H7Oh0S0JkU/XCwamAVsxmx66iSo7898Jx+taM
	 rAd8gSrxytA3U7LxK716XzlsS9A56p42ioycAlUCurS4NwGyny1wkSNF6ldZvh3sUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ok+jIe/Y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ayOeWbXH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0DC606A699
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0DC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ok+jIe/Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ayOeWbXH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tlr03004122
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=; b=Ok+jIe/YTuCcLJsA
	gXWM2upAofl05nKLMCv4eJPB+UGX6CTHvhpdsnq0pTzswirR50LG9ggKjmrgRsi6
	n8oWXoPV8L95CdNHFqNTLeXatdWLli7IaZOqxRVa5aCLgcReQZq9x8VdETl7zSJG
	EGsLp56BalAkKYnSj6NFKtkCiMsaxJZvy3mYziMoT+T9Opee4eAwRyx+SlG32abQ
	+rjZN1XuCmP1xK0N3IX1DwLK1LHYVsFMbsNSOOrQFRE2DLJnLYn6hXUbTlwLeu5u
	pf2eEViD7YRw9vfOi9vr3UE7SmRLZy1912PrOa6SUf17uUjlnFFxJN3LLioec0Gc
	V1WNYw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rjbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:19 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7d3639f5so505192685a.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678798; x=1798283598; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=ayOeWbXHYm21FPQZ4a2uM+R+oRjCIQXFFYDTuds8vLV+Kfhr4yc4bkLYsj8f6Ys38+
         43Uv8K0a8TjJnVe+PkoPLIzLx6Ak52a/pNck6Bv/fNKJbZUnC63/T+gry7+km5Nraj7k
         ApVKh4EnUxjIcV3E4yJuqSpFjnVvfSX5H639I+s6Ti2Nvo1FUOxVIX25imSrJZ7zm3bn
         0tPQfJ8HHGJM1F0HHt8VKLzQabArJncTJ+P8nG8ZoqwBISD8dDcikzIS4rH/i1xECVRz
         vb3yQVFF5RDpOm57nKEA8zjIr50S2ND4rWhjFW6hu0U6YR6tmX1ACYkHMvvNuj4b+kVX
         RVQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678798; x=1798283598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=OpEOMp9u3DuZEybRzpmR0+GM0A9PBQPq3uEFFifh4wyJBe9tEFN3Uu6ouNsihrrHbt
         dSOwG4u+zd/RubFtDZD2yjlnrwzJ4F9NlvwVneh861i0mvI3gcpFIt0lFzZ0B19OdPnT
         BubPR7ifU+zJy9Oxph7Lox+uBGLE9EmQQekl+sjXqxFcotTJL1L+0sQszs9RjfIEDurf
         fiQqggihYmb+RGlVCLNYkWDUD8vE8vFBg88xnTtb/IPQUXRi6IBsB/H2uZSeLnXzDsuo
         lEGmccOsA0pcjTq12EXos7PuKKAt//6vxpap6fLvWtRdg6z4JI8YBJj4GlZH5Q+ASe5s
         9WDg==
X-Gm-Message-State: AB4q+uGU4ow0uD2fwJ9hpQmd4gtX4WqGKq1FEkHphYU0T7jnGOpUHPij
	EiZwY6aqhZIDIX4OLNlcIZ0N0uS9toD4bgVx00+GanoYM14LJbF5Z9UswvTdNkWSYe2AGHdciT4
	02WQrlRQ3cd7unuU27+wM8SN/cH5NbQN/MJ3oYV32J8O7aT4IafZMZebcvXPmp6dhNRzb
X-Gm-Gg: AZFdTZeftIoJLBiWE0ZgBL4kXpkZ87eB0HlLt+3T9OX66ti/CHXzuUhpopd7BPA8w/U
	cvhiDswgrzEYPqXEHo7fkaHE4xxjpt+24+6uriQOOQTPkvzL3bVjrU15cC02OH30sO7MdgAl5jE
	yDNJJmetiI3LiC1GEweM0sgLpAvfdMkY1zWd9S7fDPc2nCCkkt2NXDH6QJQqPVSh6/b5euh1uC9
	KcaqGU0VD5GlSpXZ6G+oteSkpo4JLrdQopZUxBC4EmLNgE2of/BEVWtyADGrC5W75QBZh3zRPBW
	fyxMa79AHTerKFMFEQzpC4SdCWQUepuHEWn4Qo97oSOrVlODu58qUgReIbrt09PDsMkir6FWqb3
	LYSoSzqhTI87uvLCq+SDdMFpbshmHpByEi0mP9lH5RagdntN9QzYhW5Ggmvs7ZwchfmxWLhdZhP
	WGfxWbIxxq2lIq7S6v8fTkRhDorZ+3ZpsjPpnLx1mhXjYg/qDEQovRSJ+iyirIN+Ihrj5ej5Gn
X-Received: by 2002:a05:620a:294d:b0:94c:9c51:c9cc with SMTP id af79cd13be357-9520c3223d9mr150361585a.71.1797678798067;
        Sat, 19 Dec 2026 03:13:18 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:94c:9c51:c9cc with SMTP id af79cd13be357-9520c3223d9mr150357985a.71.1797678797583;
        Sat, 19 Dec 2026 03:13:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:01 +0200
Subject: [PATCH v4 5/6] arm64: dts: qcom: sm8150: add MDSS reset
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
Message-Id: <20261219-sm8150-display-card-v4-5-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=7Ha6ZUJgTdpjTWQV/iyxV1r5GbJunwW8JqkvzZYGBsc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Za2h5tMY25nVsWrjrOtqebcYv3TZ+DR/rD2Dnkcx++a
 8l6+GFLJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmIuPJ/j9ioqPI6QQ2Nftf
 T6yiV2s7XHljxvcg+1jCfRUud/fyKIu+G0kzDa+9DF2quX7xQYmlrF0Flq9vTPNn11uqeLCO5dq
 q+aovQx6kh6TfX7IrVPw+kx3/v/tct356LFFhS9PznmCh9pZ19sd1nBPXBYkkax49sFwswkymtL
 UiL9A51pJPWyBiBrOUuPDHDPvjf2LCMhaF3BXc1Ft0ro9LS0950zfZY9I5JSozr35I9NtqUbRjc
 vppBz5fn6gLzypTF88z945x7bp4TOR4ycx7ri/3cHVPPv7XN+7SD78lESfiRKKq49a+XqJ8W3/p
 XqYz6u5hgYx8gjqhbtGGn12XTn9deaVQ5ZblzmORrf91AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXwtcE8C2d8cIJ
 KvtXCFB5QXHFNR3Lkcd3Dj3PpOv2+VaZNp6xIIw5NdV6Yl+h0XLaiO95b+mq3K+abyZzx1hUGH3
 /754GoqsqOZPqhXxv5Gwh/8Hu36K8w4=
X-Proofpoint-GUID: Ws_HiMMQ8LbC4p54zwHWcNFwXwM7l4oG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX/VckAdYsIq1D
 lm4KMEqCKOIEDQpdp+TmAfqOAPcbxrOE/gNqSWjaaNes8grgc4hTDMAog+cdoBWQMnZ6ALiEcnA
 IoV1b8V2CL6iIR8xDNnkPZuHnaiRz0FgnFUxwNENeB/i1V4ZDLcL1992hEz/S8bsnaIPU5AkNgl
 gcMcnuXdLLo3+k0aqvG/AJTzLZKXizFSLOyyr8fdcMTBuWV37oubA3mAEowhuQP6U9zmERUAGNk
 lJhD7YFq0+0rzbi0hS1ec3HrCgui0SMu0suQPg1mOOrLYGj0q72qf42yZcDC4vHg+ES0dOBZvLl
 O1Uq0QCxxP+eArhRMhuq5WaYbYsy91LFk1dYeNLOw5eXVWiQ4xNn77yn8Go8/Z2+3jnWSUmZr/p
 sT7f32PRkC5EKe0FWKaUpKQQaGiNyu/QRQPDcOYIlshDFeHWa4lCARlPzQhUauBP/HyQy0LVEln
 Y1GrNoPL4iDEmKwcukA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b2666cf cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Bz10KyuN3JYNdhx7gBUA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: Ws_HiMMQ8LbC4p54zwHWcNFwXwM7l4oG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The bootloader can leave the display running, as it does on the SM8150
HDK with the display card attached. Describe the MDSS reset so that the
driver can bring the hardware into a known state before using it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index 5bf385abb1e6..d33846b7ace7 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -3832,6 +3832,7 @@ mdss: display-subsystem@ae00000 {
 
 			iommus = <&apps_smmu 0x800 0x420>;
 
+			resets = <&dispcc DISP_CC_MDSS_CORE_BCR>;
 			status = "disabled";
 
 			#address-cells = <2>;

-- 
2.47.3

